"""
从第 11 卷 Hot100 Word 笔记生成增量 Flyway 迁移，复用现有双区题库解析器。

只 Upsert 11-leetcode 的模块、17 个篇目和 100 道题，不改历史迁移、其他模块或用户进度。
用法：python scripts/generate_v8_leetcode_module_migration.py [--source <docx>]
"""
import argparse
import json
import re
import tempfile
from pathlib import Path

from docx_to_json import ModuleParser

ROOT = Path(__file__).resolve().parent.parent
OUT_SQL = ROOT / 'backend' / 'src' / 'main' / 'resources' / 'db' / 'migration' / 'V8__add_leetcode_module.sql'
TARGET_SLUG = '11-leetcode'


def pg_dollar_quote(text: str) -> str:
    tag = 'bagu_q'
    idx = 0
    while f'${tag}$' in text:
        idx += 1
        tag = f'bagu_q{idx}'
    return f'${tag}${text}${tag}$'


def prepare_questions(questions: list[dict]) -> None:
    """补全单题复制代码所需的集合导入，并提取实际算法提示而非通用小标题。"""
    for q in questions:
        answer = q['answerMd']
        interview = re.search(r'^:::interview\n(.*?)\n:::', answer, re.S | re.M)
        if interview is None:
            raise ValueError(f"{q['code']} 缺少口述回答")
        hints = []
        for line in interview.group(1).splitlines():
            plain = re.sub(r'</?strong>|`', '', line).strip()
            if plain.startswith(('核心结论：', '1. 关键步骤：', '2. 正确性依据：')):
                hint = plain.split('：', 1)[1].strip().rstrip('。')
                if hint:
                    hints.append(hint)
        q['hints'] = hints[:3]
        q['answerMd'] = answer.replace('```java\n', '```java\nimport java.util.*;\n\n')


def load_module(source: Path) -> tuple[dict, list[dict]]:
    with tempfile.TemporaryDirectory(prefix='bagu-hot100-') as tmp:
        parser = ModuleParser(source, TARGET_SLUG, '力扣算法题', 'code', 11, Path(tmp))
        try:
            parser.parse()
        finally:
            parser.z.close()

    questions = parser.questions
    expected_codes = [f'Q{i:03d}' for i in range(1, 101)]
    if [q['code'] for q in questions] != expected_codes:
        raise ValueError('Hot100 必须按顺序包含 Q001～Q100 共 100 道题')
    if len(parser.chapters) != 17 or any(not ch['questionIds'] for ch in parser.chapters):
        raise ValueError('Hot100 必须包含 17 个非空算法篇目')
    leetcode_ids = [re.match(r'^LC\s+(\d+)\s+', q['title']) for q in questions]
    if any(m is None for m in leetcode_ids) or len({m.group(1) for m in leetcode_ids}) != 100:
        raise ValueError('力扣原题号必须完整且不重复')
    for q in questions:
        for marker in (':::interview\n', ':::explain-divider', '```java\n', ':::pitfall\n', ':::followup\n'):
            if marker not in q['answerMd']:
                raise ValueError(f"{q['code']} 缺少必要内容: {marker.strip()}")
        if not q['hasCode'] or q['images']:
            raise ValueError(f"{q['code']} 应包含 Java 实现且不依赖外部图片")
    prepare_questions(questions)
    target = {
        'slug': TARGET_SLUG, 'title': '力扣算法题', 'fullTitle': '力扣算法题 Hot100 面试复习笔记',
        'icon': 'code', 'order': 11, 'description': parser.desc,
        'sprintGuide': parser.guide + '\nJava 代码可独立提交，ListNode、TreeNode、随机链表 Node 由力扣提供。',
        'chapters': parser.chapters,
    }
    return target, questions


def build_sql(source: Path) -> tuple[str, dict]:
    target, questions = load_module(source)
    slug_q = pg_dollar_quote(TARGET_SLUG)
    lines = [
        '-- ============================================================================',
        '-- V8: 新增第 11 模块《力扣算法题》（17 篇 · Hot100 共 100 道双区题目）',
        '-- 自动由 scripts/generate_v8_leetcode_module_migration.py 生成，全脚本幂等',
        '-- 保留其他模块、kb_question.id、用户进度、收藏、助记与已有动画绑定',
        '-- ============================================================================',
        '',
        'INSERT INTO kb_module (slug, title, full_title, icon, description, sprint_guide, sort_order, updated_at)',
        'VALUES (',
        f"    {slug_q}, {pg_dollar_quote(target['title'])}, {pg_dollar_quote(target['fullTitle'])},",
        f"    {pg_dollar_quote(target['icon'])}, {pg_dollar_quote(target['description'])},",
        f"    {pg_dollar_quote(target['sprintGuide'])}, 11, NOW()",
        ')',
        'ON CONFLICT (slug) DO UPDATE SET',
        '    title = EXCLUDED.title,',
        '    full_title = EXCLUDED.full_title,',
        '    icon = EXCLUDED.icon,',
        '    description = EXCLUDED.description,',
        '    sprint_guide = EXCLUDED.sprint_guide,',
        '    sort_order = EXCLUDED.sort_order,',
        '    updated_at = NOW();',
        '',
    ]
    for order, chapter in enumerate(target['chapters'], 1):
        lines += [
            'INSERT INTO kb_chapter (module_id, code, title, sort_order)',
            f"SELECT id, {pg_dollar_quote(chapter['id'])}, {pg_dollar_quote(chapter['title'])}, {order}",
            f'FROM kb_module WHERE slug = {slug_q}',
            'ON CONFLICT (module_id, code) DO UPDATE SET',
            '    title = EXCLUDED.title,',
            '    sort_order = EXCLUDED.sort_order;',
        ]
    lines.append('')
    for q in questions:
        hints = json.dumps(q['hints'], ensure_ascii=False)
        images = json.dumps(q['images'], ensure_ascii=False)
        lines += [
            'INSERT INTO kb_question (',
            '    module_id, chapter_id, code, priority, title,',
            '    hints_json, answer_md, images_json, has_table, has_code,',
            '    sort_order, is_deleted, updated_at',
            ')',
            'SELECT',
            '    m.id, c.id,',
            f"    {pg_dollar_quote(q['code'])}, {pg_dollar_quote(q['priority'])}, {pg_dollar_quote(q['title'])},",
            f"    {pg_dollar_quote(hints)}::jsonb, {pg_dollar_quote(q['answerMd'])},",
            f"    {pg_dollar_quote(images)}::jsonb, {'TRUE' if q['hasTable'] else 'FALSE'}, TRUE,",
            f"    {q['order']}, FALSE, NOW()",
            'FROM kb_module m',
            f"JOIN kb_chapter c ON c.module_id = m.id AND c.code = {pg_dollar_quote(q['chapterId'])}",
            f'WHERE m.slug = {slug_q}',
            'ON CONFLICT (module_id, code) DO UPDATE SET',
            '    chapter_id = EXCLUDED.chapter_id,',
            '    priority = EXCLUDED.priority,',
            '    title = EXCLUDED.title,',
            '    hints_json = EXCLUDED.hints_json,',
            '    answer_md = EXCLUDED.answer_md,',
            '    images_json = EXCLUDED.images_json,',
            '    has_table = EXCLUDED.has_table,',
            '    has_code = EXCLUDED.has_code,',
            '    sort_order = EXCLUDED.sort_order,',
            '    is_deleted = FALSE,',
            '    updated_at = NOW();',
        ]
    sql = '\n'.join(lines) + '\n'
    return sql, {'modules': 1, 'chapters': len(target['chapters']), 'questions': len(questions),
                 'bytes': len(sql.encode('utf-8'))}


def main():
    ap = argparse.ArgumentParser(description='生成第 11 模块 Hot100 的 V8 增量迁移')
    ap.add_argument('--source', type=Path, help='第 11 卷 Word 路径；默认读取 D:/八股/11*.docx')
    args = ap.parse_args()
    source = args.source
    if source is None:
        matches = sorted(Path('D:/八股').glob('11*.docx'))
        if len(matches) != 1:
            ap.error('需要唯一的第 11 卷 Word 文件，请通过 --source 指定')
        source = matches[0]
    sql, stats = build_sql(source)
    OUT_SQL.write_text(sql, encoding='utf-8')
    print(f'[GENERATED] {OUT_SQL} ({stats["bytes"]:,} bytes)')
    print(f'modules={stats["modules"]}, chapters={stats["chapters"]}, questions={stats["questions"]}')


if __name__ == '__main__':
    main()

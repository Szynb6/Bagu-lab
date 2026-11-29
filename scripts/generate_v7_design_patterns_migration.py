"""
根据 docx_to_json.py 解析出的 JSON 数据，生成仅针对 07-design-patterns（GoF 23 种设计模式，共 27 题）
的幂等 Flyway 迁移脚本：
  backend/src/main/resources/db/migration/V7__expand_design_patterns_gof23.sql

特点：
1. 采用两阶段安全原地改名（Q03~Q15 -> TMP_Q03~TMP_Q15 -> 新题号 Q04~Q27），
   避免触发 (module_id, code) 唯一约束冲突，100% 保留原有 15 题的 kb_question.id、
   用户学习进度、收藏、笔记及 7 组交互动画绑定；
2. 幂等 Upsert 07-design-patterns 模块元信息、4 个篇目与全部 27 道双区题目；
3. 按新题号兜底补绑 7 组交互动画（适配空库迁移场景）。

用法：python scripts/generate_v7_design_patterns_migration.py [--data-dir <dir_with_data>]
"""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT_SQL = ROOT / 'backend' / 'src' / 'main' / 'resources' / 'db' / 'migration' / 'V7__expand_design_patterns_gof23.sql'
DEFAULT_DATA_DIR = Path(
    r'C:\Users\17807\.gemini\antigravity\brain\702b18b2-910c-43af-b1a4-2cdde06b8023\scratch\bagu_parsed_gof23_check\data'
)
TARGET_SLUG = '07-design-patterns'

RENAME_MAPPING = [
    ('Q03', 'Q04'),
    ('Q04', 'Q06'),
    ('Q05', 'Q09'),
    ('Q06', 'Q12'),
    ('Q07', 'Q13'),
    ('Q08', 'Q14'),
    ('Q09', 'Q15'),
    ('Q10', 'Q16'),
    ('Q11', 'Q17'),
    ('Q12', 'Q24'),
    ('Q13', 'Q25'),
    ('Q14', 'Q26'),
    ('Q15', 'Q27'),
]

ANIMATION_BINDINGS = [
    ('Q09', 'dp-decorator'),
    ('Q12', 'dp-proxy'),
    ('Q13', 'dp-template-method'),
    ('Q14', 'dp-observer'),
    ('Q15', 'dp-chain'),
    ('Q16', 'dp-strategy-state'),
    ('Q17', 'dp-strategy-state'),
]


def pg_dollar_quote(text: str) -> str:
    tag = 'bagu_q'
    idx = 0
    while f'${tag}$' in text:
        idx += 1
        tag = f'bagu_q{idx}'
    return f'${tag}${text}${tag}$'


def build_sql(data_dir: Path) -> tuple[str, dict]:
    modules = json.loads((data_dir / 'modules.json').read_text(encoding='utf-8'))
    target = next((m for m in modules if m['slug'] == TARGET_SLUG), None)
    if not target:
        raise RuntimeError(f'未在 {data_dir / "modules.json"} 中找到模块 {TARGET_SLUG}')

    slug_q = pg_dollar_quote(target['slug'])
    stage1_cases = ' '.join(f"WHEN '{old}' THEN 'TMP_{old}'" for old, _ in RENAME_MAPPING)
    stage1_ins = ', '.join(f"'{old}'" for old, _ in RENAME_MAPPING)
    stage2_cases = ' '.join(f"WHEN 'TMP_{old}' THEN '{new}'" for old, new in RENAME_MAPPING)
    stage2_ins = ', '.join(f"'TMP_{old}'" for old, _ in RENAME_MAPPING)

    lines = [
        '-- ============================================================================',
        '-- V7: 扩充《设计模式》至 GoF 23 种设计模式全量口径（4 篇 · 27 道双区题目）',
        '-- 自动由 scripts/generate_v7_design_patterns_migration.py 生成，全脚本幂等',
        '-- ============================================================================',
        '',
        '-- 1. 两阶段安全原地改名旧 Q03~Q15 -> 新题号，保留 kb_question.id、进度、收藏与动画绑定',
        'DO $$',
        'DECLARE',
        '    v_mod_id BIGINT;',
        'BEGIN',
        "    SELECT id INTO v_mod_id FROM kb_module WHERE slug = '07-design-patterns';",
        '    IF v_mod_id IS NOT NULL',
        "       AND EXISTS (SELECT 1 FROM kb_question WHERE module_id = v_mod_id AND code = 'Q15')",
        "       AND NOT EXISTS (SELECT 1 FROM kb_question WHERE module_id = v_mod_id AND code = 'Q27') THEN",
        '        UPDATE kb_question',
        f'        SET code = CASE code {stage1_cases} ELSE code END,',
        '            updated_at = NOW()',
        '        WHERE module_id = v_mod_id',
        f'          AND code IN ({stage1_ins});',
        '',
        '        UPDATE kb_question',
        f'        SET code = CASE code {stage2_cases} ELSE code END,',
        '            updated_at = NOW()',
        '        WHERE module_id = v_mod_id',
        f'          AND code IN ({stage2_ins});',
        '    END IF;',
        'END $$;',
        '',
        f"-- ---------------- 模块 {target['order']:02d}: {target['title']} ----------------",
        'INSERT INTO kb_module (slug, title, full_title, icon, description, sprint_guide, sort_order, updated_at)',
        'VALUES (',
        f"    {slug_q}, {pg_dollar_quote(target['title'])}, {pg_dollar_quote(target['fullTitle'])},",
        f"    {pg_dollar_quote(target['icon'])}, {pg_dollar_quote(target.get('description', ''))},",
        f"    {pg_dollar_quote(target.get('sprintGuide', ''))}, {int(target['order'])}, NOW()",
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

    ch_cnt = 0
    for ch_idx, ch in enumerate(target['chapters'], 1):
        ch_cnt += 1
        lines += [
            'INSERT INTO kb_chapter (module_id, code, title, sort_order)',
            f"SELECT id, {pg_dollar_quote(ch['id'])}, {pg_dollar_quote(ch['title'])}, {ch_idx}",
            f'FROM kb_module WHERE slug = {slug_q}',
            'ON CONFLICT (module_id, code) DO UPDATE SET',
            '    title = EXCLUDED.title,',
            '    sort_order = EXCLUDED.sort_order;',
        ]
    lines.append('')

    q_list = json.loads((data_dir / 'questions' / f'{TARGET_SLUG}.json').read_text(encoding='utf-8'))
    q_cnt = 0
    for q in q_list:
        q_cnt += 1
        hints_str = json.dumps(q.get('hints', []), ensure_ascii=False)
        images_str = json.dumps(q.get('images', []), ensure_ascii=False)
        has_table = 'TRUE' if q.get('hasTable') else 'FALSE'
        has_code = 'TRUE' if q.get('hasCode') else 'FALSE'
        lines += [
            'INSERT INTO kb_question (',
            '    module_id, chapter_id, code, priority, title,',
            '    hints_json, answer_md, images_json, has_table, has_code,',
            '    sort_order, is_deleted, updated_at',
            ')',
            'SELECT',
            '    m.id, c.id,',
            f"    {pg_dollar_quote(q['code'])}, {pg_dollar_quote(q['priority'])}, {pg_dollar_quote(q['title'])},",
            f"    {pg_dollar_quote(hints_str)}::jsonb, {pg_dollar_quote(q['answerMd'])},",
            f"    {pg_dollar_quote(images_str)}::jsonb, {has_table}, {has_code},",
            f"    {int(q['order'])}, FALSE, NOW()",
            'FROM kb_module m',
            f"LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = {pg_dollar_quote(q['chapterId'])}",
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
    lines.append('')

    lines += [
        '-- 3. 兜底按新题号绑定 07-design-patterns 7 组交互动画（适配空库从零迁移）',
        'UPDATE kb_question q',
        'SET animation_key = v.anim_key,',
        '    updated_at = NOW()',
        'FROM kb_module m',
        'JOIN (VALUES',
    ]
    for i, (code, anim_key) in enumerate(ANIMATION_BINDINGS):
        comma = ',' if i < len(ANIMATION_BINDINGS) - 1 else ''
        lines.append(f"    ('{code}', '{anim_key}'){comma}")
    lines += [
        ') AS v(code, anim_key) ON TRUE',
        'WHERE q.module_id = m.id',
        "  AND m.slug = '07-design-patterns'",
        '  AND q.code = v.code',
        "  AND (q.animation_key IS NULL OR q.animation_key = '');",
        '',
    ]

    sql_text = '\n'.join(lines)
    stats = {'modules': 1, 'chapters': ch_cnt, 'questions': q_cnt, 'bytes': len(sql_text.encode('utf-8'))}
    return sql_text, stats


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--data-dir', default=str(DEFAULT_DATA_DIR))
    args = ap.parse_args()

    sql_text, stats = build_sql(Path(args.data_dir))
    OUT_SQL.write_text(sql_text, encoding='utf-8')
    print(f"[GENERATED] {OUT_SQL} ({stats['bytes']:,} bytes)")
    print(f"  modules={stats['modules']}, chapters={stats['chapters']}, questions={stats['questions']}")


if __name__ == '__main__':
    main()

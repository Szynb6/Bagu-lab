"""运行：python -m unittest discover -s scripts/tests -v。无需数据库或源 Word 文件。"""
import re
import sys
import tempfile
import unittest
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from docx_to_json import CH_RE, ModuleParser, W
from generate_v8_leetcode_module_migration import OUT_SQL, pg_dollar_quote, prepare_questions


class LeetcodeImportTest(unittest.TestCase):
    def test_chapter_titles_support_legacy_and_numbered_volumes(self):
        for title in ('第一篇：哈希', '第十七篇：技巧', '第1篇：哈希', '第 17 篇：技巧', '第二部分: 核心考点'):
            with self.subTest(title=title):
                self.assertIsNotNone(CH_RE.match(title))
        self.assertIsNone(CH_RE.match('1. 解题步骤与正确性'))

    def test_parser_keeps_numbered_chapters_and_java_line_breaks(self):
        root = ET.Element(W + 'document')
        body = ET.SubElement(root, W + 'body')

        def paragraph(parent, text):
            p = ET.SubElement(parent, W + 'p')
            r = ET.SubElement(p, W + 'r')
            ET.SubElement(r, W + 't').text = text
            return p

        for num, chapter in ((1, '哈希'), (17, '技巧')):
            paragraph(body, f'第{num}篇：{chapter}')
            paragraph(body, f'Q{num:03d} 【P0 必背】 LC {num} 测试题')
            table = ET.SubElement(body, W + 'tbl')
            cell = ET.SubElement(ET.SubElement(table, W + 'tr'), W + 'tc')
            pr = ET.SubElement(cell, W + 'tcPr')
            ET.SubElement(pr, W + 'shd').set(W + 'fill', 'F8FAFC')
            p = paragraph(cell, 'class Solution {')
            r = ET.SubElement(p, W + 'r')
            ET.SubElement(r, W + 'br')
            ET.SubElement(r, W + 't').text = '    boolean ok = true || false;'
            ET.SubElement(r, W + 'br')
            ET.SubElement(r, W + 't').text = '}'

        with tempfile.TemporaryDirectory() as tmp:
            doc = Path(tmp) / 'input.docx'
            with zipfile.ZipFile(doc, 'w') as z:
                z.writestr('word/document.xml', ET.tostring(root))
                z.writestr('word/_rels/document.xml.rels', '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"/>')
            parser = ModuleParser(doc, '11-leetcode', '力扣算法题', 'code', 11, Path(tmp))
            try:
                parser.parse()
            finally:
                parser.z.close()
        self.assertEqual(len(parser.chapters), 2)
        self.assertEqual([q['code'] for q in parser.questions], ['Q001', 'Q017'])
        self.assertNotEqual(parser.questions[0]['chapterId'], parser.questions[1]['chapterId'])
        self.assertIn('```java\nclass Solution {\n    boolean ok = true || false;\n}', parser.questions[0]['answerMd'])

    def test_algorithm_hints_contain_actual_recall_material(self):
        q = {'code': 'Q001', 'answerMd': ':::interview\n<strong>核心结论：</strong>哈希表保存已访问的值。\n'
             '1. <strong>关键步骤：</strong>先查补数再存当前数。\n'
             '2. <strong>正确性依据：</strong>不重复使用同一下标。\n:::\n\n```java\nclass Solution {}\n```'}
        prepare_questions([q])
        self.assertEqual(q['hints'], ['哈希表保存已访问的值', '先查补数再存当前数', '不重复使用同一下标'])
        self.assertIn('```java\nimport java.util.*;\n\nclass Solution', q['answerMd'])

    def test_quote_handles_content_with_existing_dollar_tags(self):
        value = "' $bagu_q$ $bagu_q1$ \\ ${target}"
        quoted = pg_dollar_quote(value)
        self.assertEqual(quoted, '$bagu_q2$' + value + '$bagu_q2$')

    def test_committed_migration_is_complete_and_scoped(self):
        sql = OUT_SQL.read_text(encoding='utf-8')
        self.assertEqual(sql.count('INSERT INTO kb_module ('), 1)
        self.assertEqual(sql.count('INSERT INTO kb_chapter ('), 17)
        self.assertEqual(sql.count('INSERT INTO kb_question ('), 100)
        codes = re.findall(r'\$bagu_q\$(Q\d{3})\$bagu_q\$', sql)
        self.assertEqual(codes, [f'Q{i:03d}' for i in range(1, 101)])
        ids = re.findall(r'\$bagu_q\$LC (\d+) ', sql)
        self.assertEqual(len(set(ids)), 100)
        self.assertEqual(sql.count(':::interview\n'), 100)
        self.assertEqual(sql.count(':::explain-divider'), 100)
        self.assertEqual(sql.count('```java\nimport java.util.*;'), 100)
        self.assertEqual(sql.count(':::pitfall\n'), 100)
        self.assertEqual(sql.count(':::followup\n'), 100)
        self.assertNotRegex(sql, r'(?im)^\s*(DELETE|TRUNCATE|DROP|UPDATE)\b')
        self.assertNotIn('animation_key =', sql)
        self.assertNotIn('study_progress', sql)
        self.assertNotRegex(sql, r'(?m)WHERE m.slug = .*0[1-9]-')


if __name__ == '__main__':
    unittest.main()

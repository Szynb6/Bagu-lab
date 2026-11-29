# 力扣算法题模块

第 11 卷使用 `11-leetcode`，显示名称为「力扣算法题」，包含 Hot100 的 17 个算法篇目、100 道题。`Q001`～`Q100` 是卷内编号，标题中的 `LC` 数字是力扣原题号。

## 接入方式

- 沿用 `kb_module`、`kb_chapter`、`kb_question` 和现有 `/api/modules`、`/api/questions`、`/api/study` 接口。
- 侧边栏、仪表盘、题库筛选、沉浸通读和闪卡背诵均复用现有组件与样式，按后端返回的模块数据展示。
- 每题保留口述卡片、原理详解、示例演算、Java 实现、复杂度、避坑与追问。代码块沿用 Java 高亮和复制按钮，复制内容包含集合导入，节点类型由力扣提供。
- 沿用现有收藏、助记、SM-2 评分、错题和复习进度；新增模块不创建独立的用户学习表。

## 数据迁移

后端启动时 Flyway 自动执行 `V8__add_leetcode_module.sql`，仅增量写入第 11 卷。该迁移通过模块 slug、篇目 code 和题目 code 执行 Upsert，保持已有题目 ID、用户进度与动画绑定。V1～V7 不作修改。

模块元数据缓存升级为 `bagu:modules:meta:v5`，避免读取旧版本的十卷缓存。前端重新加载后按同一份元数据展示第 11 卷，入口为 `/read/11-leetcode`。

## 重新生成迁移

```powershell
python scripts/generate_v8_leetcode_module_migration.py --source "D:/八股/11 力扣 Hot100 面试复习笔记（标准双区版）.docx"
```

生成器复用 `docx_to_json.py`，验证 100 个顺序题号、100 个唯一力扣原题号、17 个非空篇目及每题完整双区内容。闪卡提示提取实际算法步骤，不使用「关键步骤」「正确性依据」等通用小标题作为提示。

Flyway 已执行的迁移文件不应再次修改；后续题解更新应新增迁移版本。

## 本地验证

```powershell
python -m unittest discover -s scripts/tests -v
cd frontend
npm run build
cd ../backend
./mvnw.cmd test
```

启动后检查：模块列表显示第 11 卷及 100 题；通读页包含 17 个目录；题库支持按模块与篇目筛选、按 LC 原题号搜索；闪卡支持提示、代码复制、评分、收藏与助记。

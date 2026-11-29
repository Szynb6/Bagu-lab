-- ============================================================================
-- V8: 新增第 11 模块《力扣算法题》（17 篇 · Hot100 共 100 道双区题目）
-- 自动由 scripts/generate_v8_leetcode_module_migration.py 生成，全脚本幂等
-- 保留其他模块、kb_question.id、用户进度、收藏、助记与已有动画绑定
-- ============================================================================

INSERT INTO kb_module (slug, title, full_title, icon, description, sprint_guide, sort_order, updated_at)
VALUES (
    $bagu_q$11-leetcode$bagu_q$, $bagu_q$力扣算法题$bagu_q$, $bagu_q$力扣算法题 Hot100 面试复习笔记$bagu_q$,
    $bagu_q$code$bagu_q$, $bagu_q$按力扣官方热题 100 学习计划完整收录 100 道题，覆盖 17 类算法。每题包含口述思路、题意建模、推导与正确性、示例演算、Java 完整代码、复杂度、避坑提醒与高频追问，兼顾面试表达和独立手写。$bagu_q$,
    $bagu_q$全卷 100 题，Q001～Q100 为本卷编号，LC 为力扣原题号。P0 为本卷建议优先复习的基础模板与常见综合题，P1 为扩展训练；该优先级不代表力扣官方面试频率统计。先讲清状态与不变量，再独立写代码并手算边界。
Java 代码可独立提交，ListNode、TreeNode、随机链表 Node 由力扣提供。$bagu_q$, 11, NOW()
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    full_title = EXCLUDED.full_title,
    icon = EXCLUDED.icon,
    description = EXCLUDED.description,
    sprint_guide = EXCLUDED.sprint_guide,
    sort_order = EXCLUDED.sort_order,
    updated_at = NOW();

INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch1$bagu_q$, $bagu_q$第1篇：哈希（3 题）$bagu_q$, 1
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch2$bagu_q$, $bagu_q$第2篇：双指针（4 题）$bagu_q$, 2
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch3$bagu_q$, $bagu_q$第3篇：滑动窗口（2 题）$bagu_q$, 3
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch4$bagu_q$, $bagu_q$第4篇：子串（3 题）$bagu_q$, 4
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch5$bagu_q$, $bagu_q$第5篇：普通数组（5 题）$bagu_q$, 5
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch6$bagu_q$, $bagu_q$第6篇：矩阵（4 题）$bagu_q$, 6
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch7$bagu_q$, $bagu_q$第7篇：链表（14 题）$bagu_q$, 7
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch8$bagu_q$, $bagu_q$第8篇：二叉树（15 题）$bagu_q$, 8
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch9$bagu_q$, $bagu_q$第9篇：图论（4 题）$bagu_q$, 9
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch10$bagu_q$, $bagu_q$第10篇：回溯（8 题）$bagu_q$, 10
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch11$bagu_q$, $bagu_q$第11篇：二分查找（6 题）$bagu_q$, 11
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch12$bagu_q$, $bagu_q$第12篇：栈（5 题）$bagu_q$, 12
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch13$bagu_q$, $bagu_q$第13篇：堆（3 题）$bagu_q$, 13
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch14$bagu_q$, $bagu_q$第14篇：贪心算法（4 题）$bagu_q$, 14
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch15$bagu_q$, $bagu_q$第15篇：动态规划（10 题）$bagu_q$, 15
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch16$bagu_q$, $bagu_q$第16篇：多维动态规划（5 题）$bagu_q$, 16
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$11-leetcode-ch17$bagu_q$, $bagu_q$第17篇：技巧（5 题）$bagu_q$, 17
FROM kb_module WHERE slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;

INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q001$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 1 两数之和（简单）$bagu_q$,
    $bagu_q$["哈希表保存已访问的值与下标", "遍历 x 时先查 target-x，再存 x", "先查后存保证不重复使用当前位置"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>哈希表保存已访问的值与下标。

1. <strong>关键步骤：</strong> 遍历 x 时先查 target-x，再存 x。
2. <strong>正确性依据：</strong> 先查后存保证不重复使用当前位置。

<strong>加分收尾：</strong>期望 O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

返回两个不同下标，使对应值之和等于 target。保证恰有一解。

原题：https://leetcode.cn/problems/two-sum/

#### 2. 解题步骤与正确性

步骤1：哈希表保存已访问的值与下标。

步骤2：遍历 x 时先查 target-x，再存 x。

步骤3：先查后存保证不重复使用当前位置。

#### 3. 示例演算

[2,7,11,15]，target=9：先记2→0；遇7查到2，返回[0,1]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> seen = new HashMap<>();
        for (int i = 0; i < nums.length; i++) {
            Integer j = seen.get(target - nums[i]);
            if (j != null) return new int[]{j, i};
            seen.put(nums[i], i);
        }
        return new int[0];
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>返回下标而非数值；[3,3]也必须找到两个位置。
:::

:::followup
<strong>高频追问：</strong>为什么不能先存再查？会在 target=2*x 时匹配到当前元素。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    1, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch1$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q002$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 49 字母异位词分组（中等）$bagu_q$,
    $bagu_q$["排序后的字符串作为分组键", "逐个字符数组排序，再放入同键列表", "异位词排序后完全相同，反之也成立"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>排序后的字符串作为分组键。

1. <strong>关键步骤：</strong> 逐个字符数组排序，再放入同键列表。
2. <strong>正确性依据：</strong> 异位词排序后完全相同，反之也成立。

<strong>加分收尾：</strong>O(n k log k)，k为最长串长；额外 O(nk)，含结果。
:::

:::explain-divider

#### 1. 题意与建模

将只含小写英文字母的字符串按字母异位词分组，组间顺序不限。

原题：https://leetcode.cn/problems/group-anagrams/

#### 2. 解题步骤与正确性

步骤1：排序后的字符串作为分组键。

步骤2：逐个字符数组排序，再放入同键列表。

步骤3：异位词排序后完全相同，反之也成立。

#### 3. 示例演算

[eat,tea,tan,ate,nat,bat]：eat/tea/ate的键均为aet，归为一组。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<String>> groupAnagrams(String[] strs) {
        Map<String, List<String>> groups = new HashMap<>();
        for (String s : strs) {
            char[] a = s.toCharArray();
            Arrays.sort(a);
            String key = new String(a);
            groups.computeIfAbsent(key, k -> new ArrayList<>()).add(s);
        }
        return new ArrayList<>(groups.values());
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n k log k)，k为最长串长；额外 O(nk)，含结果。

:::pitfall
<strong>避坑提醒：</strong>不要把排序后的字符数组直接当Map键；数组按引用比较。
:::

:::followup
<strong>高频追问：</strong>如何优化长字符串？用26位计数及分隔符构造键，时间 O(nk)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    2, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch1$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q003$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 128 最长连续序列（中等）$bagu_q$,
    $bagu_q$["先用HashSet去重", "只有不存在前驱 x-1 时才向右扩展", "每条连续段仅从起点扫描一次，因此总访问量线性"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先用HashSet去重。

1. <strong>关键步骤：</strong> 只有不存在前驱 x-1 时才向右扩展。
2. <strong>正确性依据：</strong> 每条连续段仅从起点扫描一次，因此总访问量线性。

<strong>加分收尾：</strong>期望 O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

在未排序整数数组中求最长连续整数序列长度，不要求原下标连续。

原题：https://leetcode.cn/problems/longest-consecutive-sequence/

#### 2. 解题步骤与正确性

步骤1：先用HashSet去重。

步骤2：只有不存在前驱 x-1 时才向右扩展。

步骤3：每条连续段仅从起点扫描一次，因此总访问量线性。

#### 3. 示例演算

[100,4,200,1,3,2]：1无前驱，从1扩到4，答案4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int longestConsecutive(int[] nums) {
        Set<Integer> set = new HashSet<>();
        for (int x : nums) set.add(x);
        int best = 0;
        for (int x : set) {
            if (x != Integer.MIN_VALUE && set.contains(x - 1)) continue;
            int y = x, len = 1;
            while (y != Integer.MAX_VALUE && set.contains(y + 1)) {
                y++; len++;
            }
            best = Math.max(best, len);
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>必须遍历去重后的集合；不能从每个数都重新向后扫描。
:::

:::followup
<strong>高频追问：</strong>为什么两层循环仍线性？内层扩展按连续段分摊，每个数至多被一条段扫描。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    3, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch1$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q004$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 283 移动零（简单）$bagu_q$,
    $bagu_q$["写指针表示下一个非零位置", "读指针从左到右复制非零数", "扫描后把未写入区间补0，稳定性来自读取顺序"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>写指针表示下一个非零位置。

1. <strong>关键步骤：</strong> 读指针从左到右复制非零数。
2. <strong>正确性依据：</strong> 扫描后把未写入区间补0，稳定性来自读取顺序。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

原地把所有0移到数组末尾，并保持非零元素的相对顺序。

原题：https://leetcode.cn/problems/move-zeroes/

#### 2. 解题步骤与正确性

步骤1：写指针表示下一个非零位置。

步骤2：读指针从左到右复制非零数。

步骤3：扫描后把未写入区间补0，稳定性来自读取顺序。

#### 3. 示例演算

[0,1,0,3,12]：先写成[1,3,12,?,?]，再补0，得[1,3,12,0,0]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void moveZeroes(int[] nums) {
        int write = 0;
        for (int x : nums) if (x != 0) nums[write++] = x;
        while (write < nums.length) nums[write++] = 0;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>必须保持非零数顺序，不能随意与末尾元素交换。
:::

:::followup
<strong>高频追问：</strong>能否少写几次？用快慢指针交换，或仅在读写下标不同时写入。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    4, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch2$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q005$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 11 盛最多水的容器（中等）$bagu_q$,
    $bagu_q$["双指针从两端向中间收缩", "容量为宽度乘较短边；每次移动短边", "固定短边而缩小宽度不可能改进，所以可以排除该短边"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>双指针从两端向中间收缩。

1. <strong>关键步骤：</strong> 容量为宽度乘较短边；每次移动短边。
2. <strong>正确性依据：</strong> 固定短边而缩小宽度不可能改进，所以可以排除该短边。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

选择两条竖线，与横轴形成容器，求最大容量。

原题：https://leetcode.cn/problems/container-with-most-water/

#### 2. 解题步骤与正确性

步骤1：双指针从两端向中间收缩。

步骤2：容量为宽度乘较短边；每次移动短边。

步骤3：固定短边而缩小宽度不可能改进，所以可以排除该短边。

#### 3. 示例演算

[1,8,6,2,5,4,8,3,7]：下标1与8形成宽7、高7，容量49。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int maxArea(int[] height) {
        int l = 0, r = height.length - 1, best = 0;
        while (l < r) {
            best = Math.max(best, (r-l) * Math.min(height[l], height[r]));
            if (height[l] <= height[r]) l++;
            else r--;
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>高度不能取长边；不能按相邻柱子计算容量。
:::

:::followup
<strong>高频追问：</strong>相等时移动哪边？任意一边都安全，因固定任一边缩宽都不会更优。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    5, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch2$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q006$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 15 三数之和（中等）$bagu_q$,
    $bagu_q$["先排序，枚举第一个数", "剩余区间双指针：和小则左移入，和大则右移入", "固定数及命中后的左右数均去重，避免重复三元组"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先排序，枚举第一个数。

1. <strong>关键步骤：</strong> 剩余区间双指针：和小则左移入，和大则右移入。
2. <strong>正确性依据：</strong> 固定数及命中后的左右数均去重，避免重复三元组。

<strong>加分收尾：</strong>O(n²)；除结果外排序栈 O(log n)。
:::

:::explain-divider

#### 1. 题意与建模

返回所有和为0的不重复三元组；同一三元组内下标必须不同。

原题：https://leetcode.cn/problems/3sum/

#### 2. 解题步骤与正确性

步骤1：先排序，枚举第一个数。

步骤2：剩余区间双指针：和小则左移入，和大则右移入。

步骤3：固定数及命中后的左右数均去重，避免重复三元组。

#### 3. 示例演算

[-1,0,1,2,-1,-4]排序后得到[-4,-1,-1,0,1,2]，结果[-1,-1,2]与[-1,0,1]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<Integer>> threeSum(int[] nums) {
        Arrays.sort(nums);
        List<List<Integer>> ans = new ArrayList<>();
        for (int i = 0; i < nums.length - 2 && nums[i] <= 0; i++) {
            if (i > 0 && nums[i] == nums[i-1]) continue;
            int l = i+1, r = nums.length-1;
            while (l < r) {
                long sum = (long) nums[i] + nums[l] + nums[r];
                if (sum < 0) l++;
                else if (sum > 0) r--;
                else {
                    ans.add(Arrays.asList(nums[i], nums[l], nums[r]));
                    int x = nums[l], y = nums[r];
                    while (l < r && nums[l] == x) l++;
                    while (l < r && nums[r] == y) r--;
                }
            }
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n²)；除结果外排序栈 O(log n)。

:::pitfall
<strong>避坑提醒：</strong>去重与防止复用是两回事：下标需满足 i<l<r；本代码会排序原数组。
:::

:::followup
<strong>高频追问：</strong>为何固定数大于0可结束？后面数都不小于它，三数和必为正。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    6, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch2$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q007$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 42 接雨水（困难）$bagu_q$,
    $bagu_q$["两端维护已扫描的最高墙", "处理当前高度较小的一侧，该侧存在足够高的对边", "当前贡献为本侧最高墙减当前高度，然后向内移动"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>两端维护已扫描的最高墙。

1. <strong>关键步骤：</strong> 处理当前高度较小的一侧，该侧存在足够高的对边。
2. <strong>正确性依据：</strong> 当前贡献为本侧最高墙减当前高度，然后向内移动。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

非负柱高每列宽1，求雨后总积水量。

原题：https://leetcode.cn/problems/trapping-rain-water/

#### 2. 解题步骤与正确性

步骤1：两端维护已扫描的最高墙。

步骤2：处理当前高度较小的一侧，该侧存在足够高的对边。

步骤3：当前贡献为本侧最高墙减当前高度，然后向内移动。

#### 3. 示例演算

[4,2,0,3,2,5]：各列水量为[0,2,4,1,2,0]，合计9。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int trap(int[] height) {
        int l = 0, r = height.length-1, lm = 0, rm = 0, ans = 0;
        while (l < r) {
            if (height[l] <= height[r]) {
                lm = Math.max(lm, height[l]);
                ans += lm - height[l++];
            } else {
                rm = Math.max(rm, height[r]);
                ans += rm - height[r--];
            }
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>每列水量取左右最高墙的较小值，再减柱高；不能把柱子体积计入。
:::

:::followup
<strong>高频追问：</strong>为什么可用单调栈？弹出的低柱作为槽底，左右更高柱确定槽宽和水层高度。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    7, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch2$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q008$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 3 无重复字符的最长子串（中等）$bagu_q$,
    $bagu_q$["哈希表记录每个字符最近出现的位置", "左边界更新为 max(原左边界,重复位置+1)", "窗口始终无重复，枚举每个右端点时得到其最长合法窗口"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>哈希表记录每个字符最近出现的位置。

1. <strong>关键步骤：</strong> 左边界更新为 max(原左边界,重复位置+1)。
2. <strong>正确性依据：</strong> 窗口始终无重复，枚举每个右端点时得到其最长合法窗口。

<strong>加分收尾：</strong>期望 O(n)；额外 O(min(n,字符集大小))。
:::

:::explain-divider

#### 1. 题意与建模

求不含重复字符的最长连续子串长度。

原题：https://leetcode.cn/problems/longest-substring-without-repeating-characters/

#### 2. 解题步骤与正确性

步骤1：哈希表记录每个字符最近出现的位置。

步骤2：左边界更新为 max(原左边界,重复位置+1)。

步骤3：窗口始终无重复，枚举每个右端点时得到其最长合法窗口。

#### 3. 示例演算

abba：第二个b把左界推进到2；最后a的旧位置在窗口外，左界不能退回1，答案2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int lengthOfLongestSubstring(String s) {
        Map<Character, Integer> last = new HashMap<>();
        int l = 0, best = 0;
        for (int r = 0; r < s.length(); r++) {
            char c = s.charAt(r);
            l = Math.max(l, last.getOrDefault(c, -1) + 1);
            last.put(c, r);
            best = Math.max(best, r-l+1);
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(min(n,字符集大小))。

:::pitfall
<strong>避坑提醒：</strong>是连续子串而非子序列；代码按Java char计数，本题字符约束适用。
:::

:::followup
<strong>高频追问：</strong>为什么左界必须取max？窗口外的旧重复记录不能让左界倒退。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    8, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch3$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q009$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 438 找到字符串中所有字母异位词（中等）$bagu_q$,
    $bagu_q$["固定窗口长度为p.length", "右边加入、超长时左边移出，维护26位频次", "长度相同且所有频次相等，恰好是异位词"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>固定窗口长度为p.length。

1. <strong>关键步骤：</strong> 右边加入、超长时左边移出，维护26位频次。
2. <strong>正确性依据：</strong> 长度相同且所有频次相等，恰好是异位词。

<strong>加分收尾：</strong>O(26n+m)，字母表固定即 O(n+m)；额外 O(1)，不含答案。
:::

:::explain-divider

#### 1. 题意与建模

返回s中所有与p互为字母异位词的子串起点，只含小写英文字母。

原题：https://leetcode.cn/problems/find-all-anagrams-in-a-string/

#### 2. 解题步骤与正确性

步骤1：固定窗口长度为p.length。

步骤2：右边加入、超长时左边移出，维护26位频次。

步骤3：长度相同且所有频次相等，恰好是异位词。

#### 3. 示例演算

s=cbaebabacd，p=abc：窗口cba与bac命中，起点为0和6。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<Integer> findAnagrams(String s, String p) {
        int[] need = new int[26], win = new int[26];
        for (char c : p.toCharArray()) need[c-'a']++;
        List<Integer> ans = new ArrayList<>();
        for (int r = 0; r < s.length(); r++) {
            win[s.charAt(r)-'a']++;
            if (r >= p.length()) win[s.charAt(r-p.length())-'a']--;
            if (r+1 >= p.length() && Arrays.equals(need, win))
                ans.add(r-p.length()+1);
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(26n+m)，字母表固定即 O(n+m)；额外 O(1)，不含答案。

:::pitfall
<strong>避坑提醒：</strong>必须比较频次，不是只比较出现过哪些字符；p比s长时自然返回空。
:::

:::followup
<strong>高频追问：</strong>能否避免每次比26位？维护频次差不为0的字母种类数。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    9, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch3$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q010$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 560 和为 K 的子数组（中等）$bagu_q$,
    $bagu_q$["令前缀和为pre，则目标是找过去出现过的pre-k", "Map保存每种旧前缀和的次数，先查询再登记当前前缀", "初始化0→1，让从下标0开始的子数组也能计入"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>令前缀和为pre，则目标是找过去出现过的pre-k。

1. <strong>关键步骤：</strong> Map保存每种旧前缀和的次数，先查询再登记当前前缀。
2. <strong>正确性依据：</strong> 初始化0→1，让从下标0开始的子数组也能计入。

<strong>加分收尾：</strong>期望 O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

整数数组允许负数，统计和恰好为k的连续非空子数组个数。

原题：https://leetcode.cn/problems/subarray-sum-equals-k/

#### 2. 解题步骤与正确性

步骤1：令前缀和为pre，则目标是找过去出现过的pre-k。

步骤2：Map保存每种旧前缀和的次数，先查询再登记当前前缀。

步骤3：初始化0→1，让从下标0开始的子数组也能计入。

#### 3. 示例演算

[1,1,1]，k=2：前缀为0,1,2,3；2匹配0，3匹配1，答案2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int subarraySum(int[] nums, int k) {
        Map<Integer, Integer> count = new HashMap<>();
        count.put(0, 1);
        int pre = 0, ans = 0;
        for (int x : nums) {
            pre += x;
            ans += count.getOrDefault(pre-k, 0);
            count.put(pre, count.getOrDefault(pre, 0)+1);
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>存在负数时窗口和不单调，普通滑动窗口不适用；Map必须记次数。
:::

:::followup
<strong>高频追问：</strong>为何先查后存？k=0时先存会把长度0的空子数组也算进去。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    10, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch4$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q011$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 239 滑动窗口最大值（困难）$bagu_q$,
    $bagu_q$["双端队列存下标，对应数值从队首到队尾递减", "先剔除过期下标，再弹出队尾不大于新数的候选", "队首既在窗口内又支配其余候选，因此是最大值"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>双端队列存下标，对应数值从队首到队尾递减。

1. <strong>关键步骤：</strong> 先剔除过期下标，再弹出队尾不大于新数的候选。
2. <strong>正确性依据：</strong> 队首既在窗口内又支配其余候选，因此是最大值。

<strong>加分收尾：</strong>O(n)；额外 O(k)，不含答案。
:::

:::explain-divider

#### 1. 题意与建模

求每个长度为k的滑动窗口最大值，1≤k≤n。

原题：https://leetcode.cn/problems/sliding-window-maximum/

#### 2. 解题步骤与正确性

步骤1：双端队列存下标，对应数值从队首到队尾递减。

步骤2：先剔除过期下标，再弹出队尾不大于新数的候选。

步骤3：队首既在窗口内又支配其余候选，因此是最大值。

#### 3. 示例演算

[1,3,-1,-3,5,3,6,7]，k=3：窗口最大值依次为[3,3,5,5,6,7]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[] maxSlidingWindow(int[] nums, int k) {
        Deque<Integer> q = new ArrayDeque<>();
        int[] ans = new int[nums.length-k+1];
        for (int i = 0; i < nums.length; i++) {
            while (!q.isEmpty() && q.peekFirst() <= i-k) q.pollFirst();
            while (!q.isEmpty() && nums[q.peekLast()] <= nums[i]) q.pollLast();
            q.offerLast(i);
            if (i >= k-1) ans[i-k+1] = nums[q.peekFirst()];
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(k)，不含答案。

:::pitfall
<strong>避坑提醒：</strong>必须保存下标以判断过期；相同值可留最新的，使存活时间更长。
:::

:::followup
<strong>高频追问：</strong>为什么弹出的旧小值可永久丢弃？新值更大且更晚过期，旧值永远不会更优。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    11, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch4$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q012$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 76 最小覆盖子串（困难）$bagu_q$,
    $bagu_q$["need记录尚缺的字符次数，missing记录尚缺总数", "右扩直到missing为0，再不断左缩并更新最优", "每次缩到刚好失效，便枚举了以该右端点结尾的最短覆盖"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>need记录尚缺的字符次数，missing记录尚缺总数。

1. <strong>关键步骤：</strong> 右扩直到missing为0，再不断左缩并更新最优。
2. <strong>正确性依据：</strong> 每次缩到刚好失效，便枚举了以该右端点结尾的最短覆盖。

<strong>加分收尾：</strong>O(|s|+|t|)；额外 O(字符集大小)。
:::

:::explain-divider

#### 1. 题意与建模

在s中找覆盖t全部字符及其重复次数的最短子串；无解返回空串。

原题：https://leetcode.cn/problems/minimum-window-substring/

#### 2. 解题步骤与正确性

步骤1：need记录尚缺的字符次数，missing记录尚缺总数。

步骤2：右扩直到missing为0，再不断左缩并更新最优。

步骤3：每次缩到刚好失效，便枚举了以该右端点结尾的最短覆盖。

#### 3. 示例演算

s=ADOBECODEBANC，t=ABC：不断扩张和去掉冗余前缀，最终最短覆盖BANC。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public String minWindow(String s, String t) {
        if (t.isEmpty()) return "";
        int[] need = new int[128]; // 本题仅含英文字母
        for (char c : t.toCharArray()) need[c]++;
        int missing = t.length(), l = 0, start = 0, best = Integer.MAX_VALUE;
        for (int r = 0; r < s.length(); r++) {
            if (need[s.charAt(r)]-- > 0) missing--;
            while (missing == 0) {
                if (r-l+1 < best) { best = r-l+1; start = l; }
                if (++need[s.charAt(l++)] > 0) missing++;
            }
        }
        return best == Integer.MAX_VALUE ? "" : s.substring(start, start+best);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(|s|+|t|)；额外 O(字符集大小)。

:::pitfall
<strong>避坑提醒：</strong>覆盖必须考虑t的重复次数；仅统计不同字母种类容易出错。
:::

:::followup
<strong>高频追问：</strong>为何收缩中也能扣减冗余字符？need可为负数，表示窗口中该字符超额。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    12, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch4$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q013$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 53 最大子数组和（中等）$bagu_q$,
    $bagu_q$["dp表示必须以当前位置结尾的最大和", "对x选择单独重新开始，或接在上一段后面", "最优子数组必以某个位置结束，取全部dp最大值即可"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp表示必须以当前位置结尾的最大和。

1. <strong>关键步骤：</strong> 对x选择单独重新开始，或接在上一段后面。
2. <strong>正确性依据：</strong> 最优子数组必以某个位置结束，取全部dp最大值即可。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

求至少含一个元素的连续子数组最大和。

原题：https://leetcode.cn/problems/maximum-subarray/

#### 2. 解题步骤与正确性

步骤1：dp表示必须以当前位置结尾的最大和。

步骤2：对x选择单独重新开始，或接在上一段后面。

步骤3：最优子数组必以某个位置结束，取全部dp最大值即可。

#### 3. 示例演算

[-2,1,-3,4,-1,2,1,-5,4]：以4开头累积4,-1,2,1得到6。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int maxSubArray(int[] nums) {
        int end = nums[0], best = nums[0];
        for (int i = 1; i < nums.length; i++) {
            end = Math.max(nums[i], end+nums[i]);
            best = Math.max(best, end);
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>全负数组也必须选一个数；答案不能初始化为0。
:::

:::followup
<strong>高频追问：</strong>如何返回区间？选择重启时记录候选起点，更新全局最优时复制起止下标。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    13, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch5$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q014$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 56 合并区间（中等）$bagu_q$,
    $bagu_q$["按左端点排序", "若新区间起点不大于末段终点，则扩展末段右端点", "否则另开一段；排序保证之后不会再与更早的段相交"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>按左端点排序。

1. <strong>关键步骤：</strong> 若新区间起点不大于末段终点，则扩展末段右端点。
2. <strong>正确性依据：</strong> 否则另开一段；排序保证之后不会再与更早的段相交。

<strong>加分收尾：</strong>O(n log n)；额外 O(n)，含结果。
:::

:::explain-divider

#### 1. 题意与建模

合并所有重叠的闭区间，并返回互不重叠的区间。

原题：https://leetcode.cn/problems/merge-intervals/

#### 2. 解题步骤与正确性

步骤1：按左端点排序。

步骤2：若新区间起点不大于末段终点，则扩展末段右端点。

步骤3：否则另开一段；排序保证之后不会再与更早的段相交。

#### 3. 示例演算

[[1,3],[2,6],[8,10],[15,18]]：前两段合成[1,6]，其余独立。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[][] merge(int[][] intervals) {
        Arrays.sort(intervals, (a,b) -> Integer.compare(a[0], b[0]));
        List<int[]> ans = new ArrayList<>();
        for (int[] cur : intervals) {
            if (ans.isEmpty() || ans.get(ans.size()-1)[1] < cur[0])
                ans.add(cur.clone());
            else {
                int[] last = ans.get(ans.size()-1);
                last[1] = Math.max(last[1], cur[1]);
            }
        }
        return ans.toArray(new int[ans.size()][]);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n log n)；额外 O(n)，含结果。

:::pitfall
<strong>避坑提醒：</strong>闭区间[1,4]与[4,5]需要合并；比较器用Integer.compare防减法溢出。
:::

:::followup
<strong>高频追问：</strong>能边读边合并吗？仅当输入已按起点有序，否则需有序结构或先排序。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    14, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch5$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q015$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 189 轮转数组（中等）$bagu_q$,
    $bagu_q$["先令k对n取模", "反转整个数组，再分别反转前k个和后n-k个元素", "整体反转把两段位置交换，局部反转恢复各段内部次序"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先令k对n取模。

1. <strong>关键步骤：</strong> 反转整个数组，再分别反转前k个和后n-k个元素。
2. <strong>正确性依据：</strong> 整体反转把两段位置交换，局部反转恢复各段内部次序。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

把数组向右轮转k步，要求原地实现。

原题：https://leetcode.cn/problems/rotate-array/

#### 2. 解题步骤与正确性

步骤1：先令k对n取模。

步骤2：反转整个数组，再分别反转前k个和后n-k个元素。

步骤3：整体反转把两段位置交换，局部反转恢复各段内部次序。

#### 3. 示例演算

[1,2,3,4,5,6,7]，k=3：全反转后[7,6,5,4,3,2,1]，两段反转得[5,6,7,1,2,3,4]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void rotate(int[] nums, int k) {
        if (nums.length == 0) return;
        k %= nums.length;
        reverse(nums, 0, nums.length-1);
        reverse(nums, 0, k-1);
        reverse(nums, k, nums.length-1);
    }
    private void reverse(int[] a, int l, int r) {
        while (l < r) { int t = a[l]; a[l++] = a[r]; a[r--] = t; }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>空数组须先返回再取模；k=0时前段为空，反转函数自然跳过。
:::

:::followup
<strong>高频追问：</strong>其他原地解法？按置换环移动，需用访问总数保证所有环都被处理。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    15, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch5$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q016$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 238 除了自身以外数组的乘积（中等）$bagu_q$,
    $bagu_q$["答案数组先存当前位置左边全部元素乘积", "从右向左用一个变量累计右侧乘积，再乘入答案", "左右两部分互不重叠，合起来恰好排除自身"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>答案数组先存当前位置左边全部元素乘积。

1. <strong>关键步骤：</strong> 从右向左用一个变量累计右侧乘积，再乘入答案。
2. <strong>正确性依据：</strong> 左右两部分互不重叠，合起来恰好排除自身。

<strong>加分收尾：</strong>O(n)；额外 O(1)，不计必须返回的数组。
:::

:::explain-divider

#### 1. 题意与建模

不使用除法，返回每个位置以外所有元素的乘积。

原题：https://leetcode.cn/problems/product-of-array-except-self/

#### 2. 解题步骤与正确性

步骤1：答案数组先存当前位置左边全部元素乘积。

步骤2：从右向左用一个变量累计右侧乘积，再乘入答案。

步骤3：左右两部分互不重叠，合起来恰好排除自身。

#### 3. 示例演算

[1,2,3,4]：左积[1,1,2,6]乘右积[24,12,4,1]得[24,12,8,6]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[] productExceptSelf(int[] nums) {
        int[] ans = new int[nums.length];
        int pre = 1, suf = 1;
        for (int i = 0; i < nums.length; i++) {
            ans[i] = pre; pre *= nums[i];
        }
        for (int i = nums.length-1; i >= 0; i--) {
            ans[i] *= suf; suf *= nums[i];
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)，不计必须返回的数组。

:::pitfall
<strong>避坑提醒：</strong>不能用总乘积除以当前值，遇0会出错且不满足题意；遵循题目32位乘积约束。
:::

:::followup
<strong>高频追问：</strong>两个0怎么办？每个位置的其余元素中至少有一个0，结果全0，代码自然成立。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    16, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch5$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q017$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 41 缺失的第一个正数（困难）$bagu_q$,
    $bagu_q$["长度n的答案只可能在1到n+1", "对范围内的数x，不断交换到下标x-1的位置", "扫描第一个nums[i]≠i+1的位置，否则答案n+1"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>长度n的答案只可能在1到n+1。

1. <strong>关键步骤：</strong> 对范围内的数x，不断交换到下标x-1的位置。
2. <strong>正确性依据：</strong> 扫描第一个nums[i]≠i+1的位置，否则答案n+1。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

在线性时间、常数额外空间内找缺失的最小正整数。

原题：https://leetcode.cn/problems/first-missing-positive/

#### 2. 解题步骤与正确性

步骤1：长度n的答案只可能在1到n+1。

步骤2：对范围内的数x，不断交换到下标x-1的位置。

步骤3：扫描第一个nums[i]≠i+1的位置，否则答案n+1。

#### 3. 示例演算

[3,4,-1,1]归位为[1,-1,3,4]，下标1不是2，答案2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int firstMissingPositive(int[] nums) {
        int n = nums.length;
        for (int i = 0; i < n; i++) {
            while (nums[i] >= 1 && nums[i] <= n
                    && nums[nums[i]-1] != nums[i]) {
                int j = nums[i]-1, t = nums[i];
                nums[i] = nums[j]; nums[j] = t;
            }
        }
        for (int i = 0; i < n; i++) if (nums[i] != i+1) return i+1;
        return n+1;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>交换前判断目标位置是否已是同值，防止重复数导致死循环；会修改原数组。
:::

:::followup
<strong>高频追问：</strong>为什么交换次数线性？每次有效交换至少使一个值到达其最终正确槽位。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    17, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch5$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q018$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 73 矩阵置零（中等）$bagu_q$,
    $bagu_q$["用首行首列作为其余行列的零标记", "先单独记住首行首列原本是否含0，再标记内部0", "依据标记清零内部，最后处理首行首列，避免覆盖标记"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>用首行首列作为其余行列的零标记。

1. <strong>关键步骤：</strong> 先单独记住首行首列原本是否含0，再标记内部0。
2. <strong>正确性依据：</strong> 依据标记清零内部，最后处理首行首列，避免覆盖标记。

<strong>加分收尾：</strong>O(mn)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

矩阵中某个位置为0，就把其整行整列置0，要求原地。

原题：https://leetcode.cn/problems/set-matrix-zeroes/

#### 2. 解题步骤与正确性

步骤1：用首行首列作为其余行列的零标记。

步骤2：先单独记住首行首列原本是否含0，再标记内部0。

步骤3：依据标记清零内部，最后处理首行首列，避免覆盖标记。

#### 3. 示例演算

[[1,1,1],[1,0,1],[1,1,1]]：第1行和第1列被标记，结果中间整行整列为0。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void setZeroes(int[][] a) {
        int m = a.length, n = a[0].length;
        boolean row = false, col = false;
        for (int j = 0; j < n; j++) if (a[0][j] == 0) row = true;
        for (int i = 0; i < m; i++) if (a[i][0] == 0) col = true;
        for (int i = 1; i < m; i++) for (int j = 1; j < n; j++)
            if (a[i][j] == 0) { a[i][0] = 0; a[0][j] = 0; }
        for (int i = 1; i < m; i++) for (int j = 1; j < n; j++)
            if (a[i][0] == 0 || a[0][j] == 0) a[i][j] = 0;
        if (row) Arrays.fill(a[0], 0);
        if (col) for (int i = 0; i < m; i++) a[i][0] = 0;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能遇0立即清整行，否则新产生的0会污染判断；首行首列需要独立标志。
:::

:::followup
<strong>高频追问：</strong>是否一定要两个布尔量？可压成一个，但两个标志更直观且仍是常数空间。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    18, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch6$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q019$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 54 螺旋矩阵（中等）$bagu_q$,
    $bagu_q$["维护上下左右四条尚未访问的边界", "依次读上行、右列、下行、左列，再收缩相应边界", "读取下行和左列前再次判断边界，避免单行单列重复"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>维护上下左右四条尚未访问的边界。

1. <strong>关键步骤：</strong> 依次读上行、右列、下行、左列，再收缩相应边界。
2. <strong>正确性依据：</strong> 读取下行和左列前再次判断边界，避免单行单列重复。

<strong>加分收尾：</strong>O(mn)；额外 O(1)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

按顺时针螺旋顺序返回矩阵全部元素。

原题：https://leetcode.cn/problems/spiral-matrix/

#### 2. 解题步骤与正确性

步骤1：维护上下左右四条尚未访问的边界。

步骤2：依次读上行、右列、下行、左列，再收缩相应边界。

步骤3：读取下行和左列前再次判断边界，避免单行单列重复。

#### 3. 示例演算

3×3矩阵1到9按行排列：输出[1,2,3,6,9,8,7,4,5]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<Integer> spiralOrder(int[][] a) {
        List<Integer> ans = new ArrayList<>();
        int t = 0, b = a.length-1, l = 0, r = a[0].length-1;
        while (t <= b && l <= r) {
            for (int j = l; j <= r; j++) ans.add(a[t][j]);
            t++;
            for (int i = t; i <= b; i++) ans.add(a[i][r]);
            r--;
            if (t <= b) {
                for (int j = r; j >= l; j--) ans.add(a[b][j]);
                b--;
            }
            if (l <= r) {
                for (int i = b; i >= t; i--) ans.add(a[i][l]);
                l++;
            }
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(1)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>收缩后可能已无剩余行或列；不能无条件执行四段循环。
:::

:::followup
<strong>高频追问：</strong>可以用方向数组吗？可以，但通常需访问标记或覆盖输入，边界法更省空间。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    19, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch6$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q020$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 48 旋转图像（中等）$bagu_q$,
    $bagu_q$["先沿主对角线转置", "再将每行左右翻转", "坐标(i,j)先到(j,i)，再到(j,n-1-i)，恰好顺时针90度"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先沿主对角线转置。

1. <strong>关键步骤：</strong> 再将每行左右翻转。
2. <strong>正确性依据：</strong> 坐标(i,j)先到(j,i)，再到(j,n-1-i)，恰好顺时针90度。

<strong>加分收尾：</strong>O(n²)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

将n×n方阵原地顺时针旋转90度。

原题：https://leetcode.cn/problems/rotate-image/

#### 2. 解题步骤与正确性

步骤1：先沿主对角线转置。

步骤2：再将每行左右翻转。

步骤3：坐标(i,j)先到(j,i)，再到(j,n-1-i)，恰好顺时针90度。

#### 3. 示例演算

[[1,2],[3,4]]：转置得[[1,3],[2,4]]，逐行反转得[[3,1],[4,2]]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void rotate(int[][] a) {
        int n = a.length;
        for (int i = 0; i < n; i++) for (int j = i+1; j < n; j++) {
            int t = a[i][j]; a[i][j] = a[j][i]; a[j][i] = t;
        }
        for (int[] row : a) for (int l = 0, r = n-1; l < r; l++, r--) {
            int t = row[l]; row[l] = row[r]; row[r] = t;
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n²)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>只转置一次对称元素，内层从i+1开始；矩形矩阵不适用本原地映射。
:::

:::followup
<strong>高频追问：</strong>如何逆时针旋转？转置后上下翻转；也可先左右翻转再转置。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    20, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch6$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q021$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 240 搜索二维矩阵 II（中等）$bagu_q$,
    $bagu_q$["从右上角开始", "当前数太大就左移，太小就下移", "一次排除整列或整行，且不会排除可能的目标"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>从右上角开始。

1. <strong>关键步骤：</strong> 当前数太大就左移，太小就下移。
2. <strong>正确性依据：</strong> 一次排除整列或整行，且不会排除可能的目标。

<strong>加分收尾：</strong>O(m+n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

每行递增、每列递增的矩阵中判断target是否存在，行与行不保证整体有序。

原题：https://leetcode.cn/problems/search-a-2d-matrix-ii/

#### 2. 解题步骤与正确性

步骤1：从右上角开始。

步骤2：当前数太大就左移，太小就下移。

步骤3：一次排除整列或整行，且不会排除可能的目标。

#### 3. 示例演算

[[1,4,7],[2,5,8],[3,6,9]]查5：7太大左移到4，4太小下移到5，命中。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean searchMatrix(int[][] matrix, int target) {
        int i = 0, j = matrix[0].length-1;
        while (i < matrix.length && j >= 0) {
            if (matrix[i][j] == target) return true;
            if (matrix[i][j] > target) j--;
            else i++;
        }
        return false;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(m+n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能按整体有序矩阵直接展平成数组二分；那是第74题的更强条件。
:::

:::followup
<strong>高频追问：</strong>能从左下角开始吗？可以，大则上移，小则右移，同样每步排除一行或一列。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    21, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch6$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q022$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 160 相交链表（简单）$bagu_q$,
    $bagu_q$["双指针分别遍历A+B与B+A", "到null后切换另一条链表头", "两边总路程相同，会在公共起点或null相遇"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>双指针分别遍历A+B与B+A。

1. <strong>关键步骤：</strong> 到null后切换另一条链表头。
2. <strong>正确性依据：</strong> 两边总路程相同，会在公共起点或null相遇。

<strong>加分收尾：</strong>O(m+n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

两条无环单链表若共享尾部节点，返回第一个共享节点，否则null。

原题：https://leetcode.cn/problems/intersection-of-two-linked-lists/

#### 2. 解题步骤与正确性

步骤1：双指针分别遍历A+B与B+A。

步骤2：到null后切换另一条链表头。

步骤3：两边总路程相同，会在公共起点或null相遇。

#### 3. 示例演算

A=1→8→9，B=2→3→8→9，8和9是同一批对象：两指针消除独有前缀长度差后在8相遇。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode getIntersectionNode(ListNode headA, ListNode headB) {
        ListNode a = headA, b = headB;
        while (a != b) {
            a = a == null ? headB : a.next;
            b = b == null ? headA : b.next;
        }
        return a;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(m+n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>比较节点引用而不是val；值相同不代表相交；不适用于有环链表。
:::

:::followup
<strong>高频追问：</strong>为什么切换能对齐？两者都走过两条独有前缀，剩余到公共尾部的距离相同。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    22, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q023$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 206 反转链表（简单）$bagu_q$,
    $bagu_q$["prev表示已反转部分的头，cur表示待处理节点", "先保存cur.next，再令cur.next指向prev", "依次推进prev与cur，循环后prev就是新头"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>prev表示已反转部分的头，cur表示待处理节点。

1. <strong>关键步骤：</strong> 先保存cur.next，再令cur.next指向prev。
2. <strong>正确性依据：</strong> 依次推进prev与cur，循环后prev就是新头。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

反转单链表，返回新的头节点。

原题：https://leetcode.cn/problems/reverse-linked-list/

#### 2. 解题步骤与正确性

步骤1：prev表示已反转部分的头，cur表示待处理节点。

步骤2：先保存cur.next，再令cur.next指向prev。

步骤3：依次推进prev与cur，循环后prev就是新头。

#### 3. 示例演算

1→2→3：处理1后1→null；处理2后2→1；最终3→2→1。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode reverseList(ListNode head) {
        ListNode prev = null, cur = head;
        while (cur != null) {
            ListNode next = cur.next;
            cur.next = prev;
            prev = cur; cur = next;
        }
        return prev;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>修改next之前必须保存后继，否则会丢失未处理链表。
:::

:::followup
<strong>高频追问：</strong>递归版本空间是多少？递归深度n，所以额外 O(n)，不是常数。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    23, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q024$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 234 回文链表（简单）$bagu_q$,
    $bagu_q$["快慢指针找到前半段尾部", "反转后半段后与前半段逐一比较", "保存比较结果并恢复后半段，避免给调用方留下副作用"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>快慢指针找到前半段尾部。

1. <strong>关键步骤：</strong> 反转后半段后与前半段逐一比较。
2. <strong>正确性依据：</strong> 保存比较结果并恢复后半段，避免给调用方留下副作用。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

判断链表节点值是否为回文，采用线性时间、常数空间。

原题：https://leetcode.cn/problems/palindrome-linked-list/

#### 2. 解题步骤与正确性

步骤1：快慢指针找到前半段尾部。

步骤2：反转后半段后与前半段逐一比较。

步骤3：保存比较结果并恢复后半段，避免给调用方留下副作用。

#### 3. 示例演算

1→2→2→1：后半段2→1反转成1→2，和前两个节点逐项相等。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean isPalindrome(ListNode head) {
        if (head == null || head.next == null) return true;
        ListNode slow = head, fast = head;
        while (fast.next != null && fast.next.next != null) {
            slow = slow.next; fast = fast.next.next;
        }
        ListNode second = reverse(slow.next), p = head, q = second;
        boolean ok = true;
        while (q != null) {
            if (p.val != q.val) ok = false;
            p = p.next; q = q.next;
        }
        slow.next = reverse(second);
        return ok;
    }
    private ListNode reverse(ListNode p) {
        ListNode prev = null;
        while (p != null) {
            ListNode next = p.next;
            p.next = prev; prev = p; p = next;
        }
        return prev;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>空链表与单节点为真；有奇数个节点时跳过中点，不要把两段接错。
:::

:::followup
<strong>高频追问：</strong>为什么比较后还恢复？题目只问布尔值，恢复能保持输入结构，便于后续继续使用。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    24, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q025$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 141 环形链表（简单）$bagu_q$,
    $bagu_q$["慢指针每次一步，快指针每次两步", "快指针到null说明无环", "若有环，二者进入环后相对距离每次缩短一格，最终相遇"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>慢指针每次一步，快指针每次两步。

1. <strong>关键步骤：</strong> 快指针到null说明无环。
2. <strong>正确性依据：</strong> 若有环，二者进入环后相对距离每次缩短一格，最终相遇。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

判断单链表是否存在环。

原题：https://leetcode.cn/problems/linked-list-cycle/

#### 2. 解题步骤与正确性

步骤1：慢指针每次一步，快指针每次两步。

步骤2：快指针到null说明无环。

步骤3：若有环，二者进入环后相对距离每次缩短一格，最终相遇。

#### 3. 示例演算

3→2→0→-4且-4.next指回2：快慢指针会在环内相遇，返回true。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean hasCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next; fast = fast.next.next;
            if (slow == fast) return true;
        }
        return false;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>推进前检查fast和fast.next；不能在刚初始化时直接因二者相等就判有环。
:::

:::followup
<strong>高频追问：</strong>哈希集合能做吗？能，保存节点身份，第一次重复访问即有环，但额外空间 O(n)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    25, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q026$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 142 环形链表 II（中等）$bagu_q$,
    $bagu_q$["先用快慢指针找到环内相遇点", "一指针回到头节点，另一指针留在相遇处，两者都每次一步", "设入口前长a、入口到相遇长b，满足a+b为环长的整数倍，因此在入口相遇"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先用快慢指针找到环内相遇点。

1. <strong>关键步骤：</strong> 一指针回到头节点，另一指针留在相遇处，两者都每次一步。
2. <strong>正确性依据：</strong> 设入口前长a、入口到相遇长b，满足a+b为环长的整数倍，因此在入口相遇。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

若链表有环，返回环入口节点；否则返回null，不修改链表。

原题：https://leetcode.cn/problems/linked-list-cycle-ii/

#### 2. 解题步骤与正确性

步骤1：先用快慢指针找到环内相遇点。

步骤2：一指针回到头节点，另一指针留在相遇处，两者都每次一步。

步骤3：设入口前长a、入口到相遇长b，满足a+b为环长的整数倍，因此在入口相遇。

#### 3. 示例演算

3→2→0→-4→2：第一次相遇不一定在2；重置一个指针到3，同速前进后在入口2相遇。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode detectCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next; fast = fast.next.next;
            if (slow == fast) {
                ListNode p = head;
                while (p != slow) { p = p.next; slow = slow.next; }
                return p;
            }
        }
        return null;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>必须先证实存在环；直接从头同速走两个指针无法找入口。
:::

:::followup
<strong>高频追问：</strong>相遇公式如何得到？快指针路程是慢指针两倍，差为整圈，所以慢指针路程a+b为整圈。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    26, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q027$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 21 合并两个有序链表（简单）$bagu_q$,
    $bagu_q$["虚拟头节点统一处理结果头", "比较两条链表当前节点，较小者接到结果尾部", "有一条耗尽后直接接剩余链表，剩余部分内部已有序"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>虚拟头节点统一处理结果头。

1. <strong>关键步骤：</strong> 比较两条链表当前节点，较小者接到结果尾部。
2. <strong>正确性依据：</strong> 有一条耗尽后直接接剩余链表，剩余部分内部已有序。

<strong>加分收尾：</strong>O(m+n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

将两条升序链表合并为一条升序链表，复用原节点。

原题：https://leetcode.cn/problems/merge-two-sorted-lists/

#### 2. 解题步骤与正确性

步骤1：虚拟头节点统一处理结果头。

步骤2：比较两条链表当前节点，较小者接到结果尾部。

步骤3：有一条耗尽后直接接剩余链表，剩余部分内部已有序。

#### 3. 示例演算

1→2→4与1→3→4：每次取较小头，结果1→1→2→3→4→4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode mergeTwoLists(ListNode a, ListNode b) {
        ListNode dummy = new ListNode(0), tail = dummy;
        while (a != null && b != null) {
            if (a.val <= b.val) { tail.next = a; a = a.next; }
            else { tail.next = b; b = b.next; }
            tail = tail.next;
        }
        tail.next = a != null ? a : b;
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(m+n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>移动尾指针后还要移动对应输入指针；本代码重接原链表。
:::

:::followup
<strong>高频追问：</strong>为何用虚拟头？不用单独处理第一次插入，最终统一返回dummy.next。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    27, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q028$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 2 两数相加（中等）$bagu_q$,
    $bagu_q$["从头逐位相加并加上进位carry", "新节点值为sum%10，下一次carry=sum/10", "两条链表与最后进位都处理完才结束"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>从头逐位相加并加上进位carry。

1. <strong>关键步骤：</strong> 新节点值为sum%10，下一次carry=sum/10。
2. <strong>正确性依据：</strong> 两条链表与最后进位都处理完才结束。

<strong>加分收尾：</strong>O(max(m,n))；额外 O(max(m,n))，为结果节点。
:::

:::explain-divider

#### 1. 题意与建模

两条链表逆序存储非负整数的每一位，返回两数相加后的逆序链表。

原题：https://leetcode.cn/problems/add-two-numbers/

#### 2. 解题步骤与正确性

步骤1：从头逐位相加并加上进位carry。

步骤2：新节点值为sum%10，下一次carry=sum/10。

步骤3：两条链表与最后进位都处理完才结束。

#### 3. 示例演算

2→4→3表示342，5→6→4表示465；逐位得到7→0→8，即807。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode addTwoNumbers(ListNode a, ListNode b) {
        ListNode dummy = new ListNode(0), tail = dummy;
        int carry = 0;
        while (a != null || b != null || carry != 0) {
            int sum = carry;
            if (a != null) { sum += a.val; a = a.next; }
            if (b != null) { sum += b.val; b = b.next; }
            tail.next = new ListNode(sum % 10);
            tail = tail.next; carry = sum / 10;
        }
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(max(m,n))；额外 O(max(m,n))，为结果节点。

:::pitfall
<strong>避坑提醒：</strong>链表长度可能不同；末位仍有进位时还要建节点，不能转成int后直接加。
:::

:::followup
<strong>高频追问：</strong>最高位有0怎么办？遵循题意除数字0外无前导0，结果按逐位加法自然生成。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    28, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q029$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 19 删除链表的倒数第 N 个结点（中等）$bagu_q$,
    $bagu_q$["虚拟头节点放在真实头之前", "fast先走n步，再让fast与slow一起走到fast为末节点", "此时slow恰好位于待删除节点前，跳过其next"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>虚拟头节点放在真实头之前。

1. <strong>关键步骤：</strong> fast先走n步，再让fast与slow一起走到fast为末节点。
2. <strong>正确性依据：</strong> 此时slow恰好位于待删除节点前，跳过其next。

<strong>加分收尾：</strong>O(L)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

删除链表倒数第n个节点，保证1≤n≤链表长度。

原题：https://leetcode.cn/problems/remove-nth-node-from-end-of-list/

#### 2. 解题步骤与正确性

步骤1：虚拟头节点放在真实头之前。

步骤2：fast先走n步，再让fast与slow一起走到fast为末节点。

步骤3：此时slow恰好位于待删除节点前，跳过其next。

#### 3. 示例演算

1→2→3→4→5，n=2：slow最后在3，令3.next指向5，得到1→2→3→5。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        ListNode dummy = new ListNode(0); dummy.next = head;
        ListNode fast = dummy, slow = dummy;
        for (int i = 0; i < n; i++) fast = fast.next;
        while (fast.next != null) { fast = fast.next; slow = slow.next; }
        slow.next = slow.next.next;
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(L)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>删头节点也需支持；循环终止条件与fast初始位置必须成套匹配。
:::

:::followup
<strong>高频追问：</strong>为什么间隔n？fast比slow领先n个边，到末节点时slow之后恰有n个节点。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    29, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q030$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 24 两两交换链表中的节点（中等）$bagu_q$,
    $bagu_q$["用prev指向当前一对之前的节点", "保存a、b，将a接到b后，再把prev接到b", "prev推进到交换后的a，继续下一对"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>用prev指向当前一对之前的节点。

1. <strong>关键步骤：</strong> 保存a、b，将a接到b后，再把prev接到b。
2. <strong>正确性依据：</strong> prev推进到交换后的a，继续下一对。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

交换相邻节点，不能只交换节点值；奇数个节点时保留末节点。

原题：https://leetcode.cn/problems/swap-nodes-in-pairs/

#### 2. 解题步骤与正确性

步骤1：用prev指向当前一对之前的节点。

步骤2：保存a、b，将a接到b后，再把prev接到b。

步骤3：prev推进到交换后的a，继续下一对。

#### 3. 示例演算

1→2→3→4：第一对变2→1，第二对变4→3，拼接成2→1→4→3。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode swapPairs(ListNode head) {
        ListNode dummy = new ListNode(0); dummy.next = head;
        ListNode prev = dummy;
        while (prev.next != null && prev.next.next != null) {
            ListNode a = prev.next, b = a.next;
            a.next = b.next; b.next = a; prev.next = b;
            prev = a;
        }
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>必须保留b.next连接后续链表，注意改指针顺序。
:::

:::followup
<strong>高频追问：</strong>递归能做吗？交换前两个节点，再把旧头接向其余部分的递归结果，栈 O(n)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    30, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q031$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 25 K 个一组翻转链表（困难）$bagu_q$,
    $bagu_q$["先从组前节点探测第k个节点，不够就结束", "保存下一组起点，将本组指针反转到该起点", "组前接原组尾，新组前改为原组头，再处理下一组"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先从组前节点探测第k个节点，不够就结束。

1. <strong>关键步骤：</strong> 保存下一组起点，将本组指针反转到该起点。
2. <strong>正确性依据：</strong> 组前接原组尾，新组前改为原组头，再处理下一组。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

每k个节点为一组原地翻转，不足k个的尾部保持原样。

原题：https://leetcode.cn/problems/reverse-nodes-in-k-group/

#### 2. 解题步骤与正确性

步骤1：先从组前节点探测第k个节点，不够就结束。

步骤2：保存下一组起点，将本组指针反转到该起点。

步骤3：组前接原组尾，新组前改为原组头，再处理下一组。

#### 3. 示例演算

1→2→3→4→5，k=2：依次翻转[1,2]与[3,4]，结果2→1→4→3→5。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode reverseKGroup(ListNode head, int k) {
        ListNode dummy = new ListNode(0); dummy.next = head;
        ListNode before = dummy;
        while (true) {
            ListNode end = before;
            for (int i = 0; i < k && end != null; i++) end = end.next;
            if (end == null) break;
            ListNode after = end.next, start = before.next;
            ListNode prev = after, cur = start;
            while (cur != after) {
                ListNode next = cur.next;
                cur.next = prev; prev = cur; cur = next;
            }
            before.next = end;
            before = start;
        }
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>必须先确认整组存在；只换值不符合题意；k为正且不大于长度。
:::

:::followup
<strong>高频追问：</strong>为何反转的prev初值是after？让翻转后的组尾自动连向下一组，减少断链风险。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    31, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q032$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 138 随机链表的复制（中等）$bagu_q$,
    $bagu_q$["第一遍为每个原节点创建副本，用身份Map保存对应关系", "第二遍依据Map连接副本的next与random", "所有新指针都指向副本，因此没有共享原节点"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>第一遍为每个原节点创建副本，用身份Map保存对应关系。

1. <strong>关键步骤：</strong> 第二遍依据Map连接副本的next与random。
2. <strong>正确性依据：</strong> 所有新指针都指向副本，因此没有共享原节点。

<strong>加分收尾：</strong>期望 O(n)；额外 O(n)，另有n个输出节点。
:::

:::explain-divider

#### 1. 题意与建模

深拷贝包含next和random指针的链表，random可能指向任意原节点或null。

原题：https://leetcode.cn/problems/copy-list-with-random-pointer/

#### 2. 解题步骤与正确性

步骤1：第一遍为每个原节点创建副本，用身份Map保存对应关系。

步骤2：第二遍依据Map连接副本的next与random。

步骤3：所有新指针都指向副本，因此没有共享原节点。

#### 3. 示例演算

A.next=B，A.random=B，B.random=A：先建A′、B′，再连A′→B′及两条random，原链表不变。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public Node copyRandomList(Node head) {
        Map<Node, Node> copy = new IdentityHashMap<>();
        for (Node p = head; p != null; p = p.next) copy.put(p, new Node(p.val));
        for (Node p = head; p != null; p = p.next) {
            Node q = copy.get(p);
            q.next = copy.get(p.next); q.random = copy.get(p.random);
        }
        return copy.get(head);
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(n)，另有n个输出节点。

:::pitfall
<strong>避坑提醒：</strong>不能按val映射，多个节点可能同值；random不能直接复制原引用。
:::

:::followup
<strong>高频追问：</strong>能否常数辅助空间？把副本穿插在原节点后，再赋random并拆分，需暂时修改原链表。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    32, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q033$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 148 排序链表（中等）$bagu_q$,
    $bagu_q$["快慢指针找中点并断开链表", "分别递归排序两半", "合并两个有序链表，每层合并总工作量线性"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>快慢指针找中点并断开链表。

1. <strong>关键步骤：</strong> 分别递归排序两半。
2. <strong>正确性依据：</strong> 合并两个有序链表，每层合并总工作量线性。

<strong>加分收尾：</strong>O(n log n)；额外 O(log n)，递归栈。
:::

:::explain-divider

#### 1. 题意与建模

将链表升序排序，实现 O(n log n) 时间；此处给出递归归并。

原题：https://leetcode.cn/problems/sort-list/

#### 2. 解题步骤与正确性

步骤1：快慢指针找中点并断开链表。

步骤2：分别递归排序两半。

步骤3：合并两个有序链表，每层合并总工作量线性。

#### 3. 示例演算

4→2→1→3：拆为[4,2]与[1,3]；排成[2,4]、[1,3]后合成[1,2,3,4]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode sortList(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode slow = head, fast = head.next;
        while (fast != null && fast.next != null) {
            slow = slow.next; fast = fast.next.next;
        }
        ListNode right = slow.next; slow.next = null;
        return merge(sortList(head), sortList(right));
    }
    private ListNode merge(ListNode a, ListNode b) {
        ListNode dummy = new ListNode(0), tail = dummy;
        while (a != null && b != null) {
            if (a.val <= b.val) { tail.next = a; a = a.next; }
            else { tail.next = b; b = b.next; }
            tail = tail.next;
        }
        tail.next = a != null ? a : b;
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n log n)；额外 O(log n)，递归栈。

:::pitfall
<strong>避坑提醒：</strong>本递归版不是 O(1) 空间进阶答案；切断slow.next防止递归一直处理原链表。
:::

:::followup
<strong>高频追问：</strong>如何达到常数辅助空间？自底向上按长度1、2、4…切段并迭代合并，免递归栈。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    33, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q034$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 23 合并 K 个升序链表（困难）$bagu_q$,
    $bagu_q$["最小堆只保存每条非空链表的当前头", "取堆顶接到结果，再放入该节点的后继", "每条链表尚未处理的最小值就是其头，所以堆顶是全局最小"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>最小堆只保存每条非空链表的当前头。

1. <strong>关键步骤：</strong> 取堆顶接到结果，再放入该节点的后继。
2. <strong>正确性依据：</strong> 每条链表尚未处理的最小值就是其头，所以堆顶是全局最小。

<strong>加分收尾：</strong>O(N log(k+1))，N为总节点数；额外 O(k)。
:::

:::explain-divider

#### 1. 题意与建模

合并k条升序链表，返回整体升序链表。

原题：https://leetcode.cn/problems/merge-k-sorted-lists/

#### 2. 解题步骤与正确性

步骤1：最小堆只保存每条非空链表的当前头。

步骤2：取堆顶接到结果，再放入该节点的后继。

步骤3：每条链表尚未处理的最小值就是其头，所以堆顶是全局最小。

#### 3. 示例演算

[1→4→5,1→3→4,2→6]：按堆顶依次取1,1,2,3,4,4,5,6。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public ListNode mergeKLists(ListNode[] lists) {
        PriorityQueue<ListNode> pq = new PriorityQueue<>(
                (a,b) -> Integer.compare(a.val, b.val));
        for (ListNode p : lists) if (p != null) pq.offer(p);
        ListNode dummy = new ListNode(0), tail = dummy;
        while (!pq.isEmpty()) {
            ListNode p = pq.poll();
            if (p.next != null) pq.offer(p.next);
            tail.next = p; tail = p;
        }
        tail.next = null;
        return dummy.next;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(N log(k+1))，N为总节点数；额外 O(k)。

:::pitfall
<strong>避坑提醒：</strong>比较器不能用a.val-b.val，极端值可能溢出；输入可能为空或全是null。
:::

:::followup
<strong>高频追问：</strong>分治合并如何？两两合并进行log k轮，同样 O(N log k)，可降低堆常数。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    34, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q035$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 146 LRU 缓存（中等）$bagu_q$,
    $bagu_q$["HashMap以key定位双向链表节点", "头部为最新使用，get与更新都把节点移到头部", "超容量时删尾部旧节点并同步移除Map，维持两结构一致"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>HashMap以key定位双向链表节点。

1. <strong>关键步骤：</strong> 头部为最新使用，get与更新都把节点移到头部。
2. <strong>正确性依据：</strong> 超容量时删尾部旧节点并同步移除Map，维持两结构一致。

<strong>加分收尾：</strong>get/put期望 O(1)；额外 O(capacity)。
:::

:::explain-divider

#### 1. 题意与建模

实现get和put均期望 O(1) 的LRU缓存；满时淘汰最近最久未使用项。

原题：https://leetcode.cn/problems/lru-cache/

#### 2. 解题步骤与正确性

步骤1：HashMap以key定位双向链表节点。

步骤2：头部为最新使用，get与更新都把节点移到头部。

步骤3：超容量时删尾部旧节点并同步移除Map，维持两结构一致。

#### 3. 示例演算

容量2：put(1,1),put(2,2),get(1),put(3,3)，key2最旧被淘汰，get(2)为-1。

#### 4. Java 完整实现

```java
import java.util.*;

class LRUCache {
    private static class Entry {
        int key, value; Entry prev, next;
        Entry(int k, int v) { key = k; value = v; }
    }
    private final int capacity;
    private final Map<Integer, Entry> map = new HashMap<>();
    private final Entry head = new Entry(0,0), tail = new Entry(0,0);
    public LRUCache(int capacity) {
        this.capacity = capacity; head.next = tail; tail.prev = head;
    }
    private void remove(Entry e) { e.prev.next = e.next; e.next.prev = e.prev; }
    private void front(Entry e) {
        e.next = head.next; e.prev = head;
        head.next.prev = e; head.next = e;
    }
    public int get(int key) {
        Entry e = map.get(key);
        if (e == null) return -1;
        remove(e); front(e); return e.value;
    }
    public void put(int key, int value) {
        Entry e = map.get(key);
        if (e != null) { e.value = value; remove(e); front(e); return; }
        e = new Entry(key, value); map.put(key, e); front(e);
        if (map.size() > capacity) {
            Entry old = tail.prev; remove(old); map.remove(old.key);
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：get/put期望 O(1)；额外 O(capacity)。

:::pitfall
<strong>避坑提醒：</strong>命中get也要刷新；更新已有key不能重复建节点；本实现不提供并发安全。
:::

:::followup
<strong>高频追问：</strong>为什么单链表不够？已知任意节点后，要常数时间删除还需要它的前驱。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    35, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch7$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q036$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 94 二叉树的中序遍历（简单）$bagu_q$,
    $bagu_q$["中序顺序为左、根、右", "显式栈保存尚未访问的祖先，持续压入左链", "无左子树时弹出并访问，再进入右子树"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>中序顺序为左、根、右。

1. <strong>关键步骤：</strong> 显式栈保存尚未访问的祖先，持续压入左链。
2. <strong>正确性依据：</strong> 无左子树时弹出并访问，再进入右子树。

<strong>加分收尾：</strong>O(n)；额外 O(h)，h为树高，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

返回二叉树中序遍历的节点值列表。

原题：https://leetcode.cn/problems/binary-tree-inorder-traversal/

#### 2. 解题步骤与正确性

步骤1：中序顺序为左、根、右。

步骤2：显式栈保存尚未访问的祖先，持续压入左链。

步骤3：无左子树时弹出并访问，再进入右子树。

#### 3. 示例演算

树[1,null,2,3]：先访问1，再在2的左子树访问3，最后访问2，结果[1,3,2]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<Integer> inorderTraversal(TreeNode root) {
        List<Integer> ans = new ArrayList<>();
        Deque<TreeNode> stack = new ArrayDeque<>();
        TreeNode cur = root;
        while (cur != null || !stack.isEmpty()) {
            while (cur != null) { stack.push(cur); cur = cur.left; }
            cur = stack.pop(); ans.add(cur.val); cur = cur.right;
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)，h为树高，不计结果。

:::pitfall
<strong>避坑提醒：</strong>弹出后必须切到其右子树，否则会重新走左链；最坏链状树栈高n。
:::

:::followup
<strong>高频追问：</strong>Morris遍历能省空间吗？可用临时线索做到 O(1) 辅助空间，但须恢复树指针。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    36, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q037$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 104 二叉树的最大深度（简单）$bagu_q$,
    $bagu_q$["空节点返回0", "递归求左右子树深度", "当前深度为1加左右较大者，递归定义直接覆盖所有路径"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>空节点返回0。

1. <strong>关键步骤：</strong> 递归求左右子树深度。
2. <strong>正确性依据：</strong> 当前深度为1加左右较大者，递归定义直接覆盖所有路径。

<strong>加分收尾：</strong>O(n)；额外 O(h)，最坏 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

求根节点到最远叶子节点的路径上节点数量，空树深度为0。

原题：https://leetcode.cn/problems/maximum-depth-of-binary-tree/

#### 2. 解题步骤与正确性

步骤1：空节点返回0。

步骤2：递归求左右子树深度。

步骤3：当前深度为1加左右较大者，递归定义直接覆盖所有路径。

#### 3. 示例演算

[3,9,20,null,null,15,7]：左右深度分别1和2，根深度为3。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int maxDepth(TreeNode root) {
        if (root == null) return 0;
        return 1 + Math.max(maxDepth(root.left), maxDepth(root.right));
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)，最坏 O(n)。

:::pitfall
<strong>避坑提醒：</strong>深度按节点数计算；不要把边数和节点数混淆；极深树递归可能栈溢出。
:::

:::followup
<strong>高频追问：</strong>如何迭代实现？BFS逐层计数或栈内同时存节点与深度。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    37, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q038$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 226 翻转二叉树（简单）$bagu_q$,
    $bagu_q$["空树直接返回", "递归翻转两棵子树", "交换两子树位置，局部交换组合成整棵镜像树"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>空树直接返回。

1. <strong>关键步骤：</strong> 递归翻转两棵子树。
2. <strong>正确性依据：</strong> 交换两子树位置，局部交换组合成整棵镜像树。

<strong>加分收尾：</strong>O(n)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

将二叉树每个节点的左右子树交换，返回翻转后的根。

原题：https://leetcode.cn/problems/invert-binary-tree/

#### 2. 解题步骤与正确性

步骤1：空树直接返回。

步骤2：递归翻转两棵子树。

步骤3：交换两子树位置，局部交换组合成整棵镜像树。

#### 3. 示例演算

[4,2,7,1,3,6,9]翻转成[4,7,2,9,6,3,1]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public TreeNode invertTree(TreeNode root) {
        if (root == null) return null;
        TreeNode left = invertTree(root.left);
        root.left = invertTree(root.right); root.right = left;
        return root;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>这是原地修改树；保存左子树引用后再覆盖，避免两边误指向同一棵子树。
:::

:::followup
<strong>高频追问：</strong>迭代怎么做？BFS每弹出节点先交换左右孩子，再把非空孩子入队。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    38, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q039$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 101 对称二叉树（简单）$bagu_q$,
    $bagu_q$["定义mirror(a,b)检查两棵子树互为镜像", "空节点必须成对出现，非空值必须相同", "递归比较a.left与b.right、a.right与b.left"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>定义mirror(a,b)检查两棵子树互为镜像。

1. <strong>关键步骤：</strong> 空节点必须成对出现，非空值必须相同。
2. <strong>正确性依据：</strong> 递归比较a.left与b.right、a.right与b.left。

<strong>加分收尾：</strong>O(n)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

判断一棵二叉树是否关于根节点轴对称。

原题：https://leetcode.cn/problems/symmetric-tree/

#### 2. 解题步骤与正确性

步骤1：定义mirror(a,b)检查两棵子树互为镜像。

步骤2：空节点必须成对出现，非空值必须相同。

步骤3：递归比较a.left与b.right、a.right与b.left。

#### 3. 示例演算

[1,2,2,3,4,4,3]左右成镜像为true；[1,2,2,null,3,null,3]结构不对称为false。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean isSymmetric(TreeNode root) {
        return root == null || mirror(root.left, root.right);
    }
    private boolean mirror(TreeNode a, TreeNode b) {
        if (a == null || b == null) return a == b;
        return a.val == b.val && mirror(a.left,b.right) && mirror(a.right,b.left);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>仅比较两边的遍历值或同层值不够，必须保留空节点的结构信息。
:::

:::followup
<strong>高频追问：</strong>为什么不能同向比较孩子？对称需要跨侧配对，同向检查只会判断两树相同。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    39, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q040$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 543 二叉树的直径（简单）$bagu_q$,
    $bagu_q$["递归返回子树高度，按节点数计", "以当前节点为拐点的路径边数为左右高度之和", "每个节点更新全局最大，返回时只选择单侧高度"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>递归返回子树高度，按节点数计。

1. <strong>关键步骤：</strong> 以当前节点为拐点的路径边数为左右高度之和。
2. <strong>正确性依据：</strong> 每个节点更新全局最大，返回时只选择单侧高度。

<strong>加分收尾：</strong>O(n)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

求任意两节点路径的最大边数，路径不一定经过根节点。

原题：https://leetcode.cn/problems/diameter-of-binary-tree/

#### 2. 解题步骤与正确性

步骤1：递归返回子树高度，按节点数计。

步骤2：以当前节点为拐点的路径边数为左右高度之和。

步骤3：每个节点更新全局最大，返回时只选择单侧高度。

#### 3. 示例演算

[1,2,3,4,5]：路径4→2→1→3含3条边，答案3。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    private int best;
    public int diameterOfBinaryTree(TreeNode root) {
        best = 0; height(root); return best;
    }
    private int height(TreeNode p) {
        if (p == null) return 0;
        int l = height(p.left), r = height(p.right);
        best = Math.max(best, l+r);
        return 1 + Math.max(l,r);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>高度与直径的单位不同；不能只返回根节点左右高度和。
:::

:::followup
<strong>高频追问：</strong>为什么对子树也更新？最长路径可能完全位于某棵子树，不经过整棵树的根。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    40, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q041$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 102 二叉树的层序遍历（中等）$bagu_q$,
    $bagu_q$["队列保存当前层待处理节点", "每层开始固定size，只弹出该层节点", "按左再右加入下一层，保证横向顺序"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>队列保存当前层待处理节点。

1. <strong>关键步骤：</strong> 每层开始固定size，只弹出该层节点。
2. <strong>正确性依据：</strong> 按左再右加入下一层，保证横向顺序。

<strong>加分收尾：</strong>O(n)；额外 O(w)，w为最大层宽，不计输出。
:::

:::explain-divider

#### 1. 题意与建模

按从上到下、每层从左到右返回二叉树节点值。

原题：https://leetcode.cn/problems/binary-tree-level-order-traversal/

#### 2. 解题步骤与正确性

步骤1：队列保存当前层待处理节点。

步骤2：每层开始固定size，只弹出该层节点。

步骤3：按左再右加入下一层，保证横向顺序。

#### 3. 示例演算

[3,9,20,null,null,15,7]分成[[3],[9,20],[15,7]]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<Integer>> levelOrder(TreeNode root) {
        List<List<Integer>> ans = new ArrayList<>();
        if (root == null) return ans;
        Queue<TreeNode> q = new ArrayDeque<>(); q.offer(root);
        while (!q.isEmpty()) {
            int size = q.size(); List<Integer> level = new ArrayList<>();
            for (int i = 0; i < size; i++) {
                TreeNode p = q.poll(); level.add(p.val);
                if (p.left != null) q.offer(p.left);
                if (p.right != null) q.offer(p.right);
            }
            ans.add(level);
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(w)，w为最大层宽，不计输出。

:::pitfall
<strong>避坑提醒：</strong>处理一层时不能随着入队实时增大循环上限；ArrayDeque不允许加入null。
:::

:::followup
<strong>高频追问：</strong>为什么记录size？把当前层与新加入的下一层明确分开。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    41, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q042$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 108 将有序数组转换为二叉搜索树（简单）$bagu_q$,
    $bagu_q$["中间元素作为根", "左半区间构建左子树，右半区间构建右子树", "有序性保证BST，近似等长的切分保证高度平衡"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>中间元素作为根。

1. <strong>关键步骤：</strong> 左半区间构建左子树，右半区间构建右子树。
2. <strong>正确性依据：</strong> 有序性保证BST，近似等长的切分保证高度平衡。

<strong>加分收尾：</strong>O(n)；额外 O(log n)，不计新树。
:::

:::explain-divider

#### 1. 题意与建模

将严格升序数组转成高度平衡二叉搜索树，返回任意合法树。

原题：https://leetcode.cn/problems/convert-sorted-array-to-binary-search-tree/

#### 2. 解题步骤与正确性

步骤1：中间元素作为根。

步骤2：左半区间构建左子树，右半区间构建右子树。

步骤3：有序性保证BST，近似等长的切分保证高度平衡。

#### 3. 示例演算

[-10,-3,0,5,9]：选择0为根，两侧分别递归构建，得到一棵高度平衡BST。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public TreeNode sortedArrayToBST(int[] nums) {
        return build(nums, 0, nums.length-1);
    }
    private TreeNode build(int[] a, int l, int r) {
        if (l > r) return null;
        int m = l+(r-l)/2; TreeNode p = new TreeNode(a[m]);
        p.left = build(a,l,m-1); p.right = build(a,m+1,r);
        return p;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(log n)，不计新树。

:::pitfall
<strong>避坑提醒：</strong>偶数长度时可取任一中间元素，输出形态不唯一；区间空时返回null。
:::

:::followup
<strong>高频追问：</strong>为何不能直接按顺序插入？升序逐个插入普通BST会退化为链表。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    42, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q043$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 98 验证二叉搜索树（中等）$bagu_q$,
    $bagu_q$["递归向下传递开区间上下界", "当前值必须严格位于low与high之间", "左子树上界改为当前值，右子树下界改为当前值，继承祖先约束"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>递归向下传递开区间上下界。

1. <strong>关键步骤：</strong> 当前值必须严格位于low与high之间。
2. <strong>正确性依据：</strong> 左子树上界改为当前值，右子树下界改为当前值，继承祖先约束。

<strong>加分收尾：</strong>O(n)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

判断二叉树是否为严格二叉搜索树，左子树所有值小于根、右子树所有值大于根。

原题：https://leetcode.cn/problems/validate-binary-search-tree/

#### 2. 解题步骤与正确性

步骤1：递归向下传递开区间上下界。

步骤2：当前值必须严格位于low与high之间。

步骤3：左子树上界改为当前值，右子树下界改为当前值，继承祖先约束。

#### 3. 示例演算

[5,1,4,null,null,3,6]为false：4位于5的右子树但小于5。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean isValidBST(TreeNode root) {
        return valid(root, Long.MIN_VALUE, Long.MAX_VALUE);
    }
    private boolean valid(TreeNode p, long low, long high) {
        if (p == null) return true;
        if (p.val <= low || p.val >= high) return false;
        return valid(p.left, low, p.val) && valid(p.right, p.val, high);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>只比较直接孩子不足以验证整棵树；边界用long，支持int极值节点。
:::

:::followup
<strong>高频追问：</strong>中序遍历如何判？BST中序严格递增，维护前一个访问值即可，需处理初始状态。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    43, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q044$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 230 二叉搜索树中第 K 小的元素（中等）$bagu_q$,
    $bagu_q$["BST中序遍历即升序", "用栈迭代访问，每弹出一个节点就减k", "k为0时立即返回，不必遍历余下节点"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>BST中序遍历即升序。

1. <strong>关键步骤：</strong> 用栈迭代访问，每弹出一个节点就减k。
2. <strong>正确性依据：</strong> k为0时立即返回，不必遍历余下节点。

<strong>加分收尾：</strong>O(h+k)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

给定BST与有效的k，返回按升序排列第k个节点值。

原题：https://leetcode.cn/problems/kth-smallest-element-in-a-bst/

#### 2. 解题步骤与正确性

步骤1：BST中序遍历即升序。

步骤2：用栈迭代访问，每弹出一个节点就减k。

步骤3：k为0时立即返回，不必遍历余下节点。

#### 3. 示例演算

BST[3,1,4,null,2]的中序为1,2,3,4；k=1返回1。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int kthSmallest(TreeNode root, int k) {
        Deque<TreeNode> s = new ArrayDeque<>(); TreeNode p = root;
        while (p != null || !s.isEmpty()) {
            while (p != null) { s.push(p); p = p.left; }
            p = s.pop(); if (--k == 0) return p.val;
            p = p.right;
        }
        throw new IllegalArgumentException("invalid k");
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(h+k)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>k从1开始；题目保证有效，本代码无效k会抛异常而非伪造答案。
:::

:::followup
<strong>高频追问：</strong>频繁查询如何优化？每个节点维护子树大小，按左子树大小决定方向，平衡树中可 O(log n)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    44, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q045$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 199 二叉树的右视图（中等）$bagu_q$,
    $bagu_q$["BFS按层遍历并保持左先右后", "每层固定size，记录最后弹出的节点", "同层最后一个节点就是该层最右边节点"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>BFS按层遍历并保持左先右后。

1. <strong>关键步骤：</strong> 每层固定size，记录最后弹出的节点。
2. <strong>正确性依据：</strong> 同层最后一个节点就是该层最右边节点。

<strong>加分收尾：</strong>O(n)；额外 O(w)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

从右侧观察二叉树，返回每层最右边的可见节点。

原题：https://leetcode.cn/problems/binary-tree-right-side-view/

#### 2. 解题步骤与正确性

步骤1：BFS按层遍历并保持左先右后。

步骤2：每层固定size，记录最后弹出的节点。

步骤3：同层最后一个节点就是该层最右边节点。

#### 3. 示例演算

[1,2,3,null,5,null,4]：每层最后一个依次是1、3、4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<Integer> rightSideView(TreeNode root) {
        List<Integer> ans = new ArrayList<>();
        if (root == null) return ans;
        Queue<TreeNode> q = new ArrayDeque<>(); q.offer(root);
        while (!q.isEmpty()) {
            int size = q.size();
            for (int i = 0; i < size; i++) {
                TreeNode p = q.poll();
                if (i == size-1) ans.add(p.val);
                if (p.left != null) q.offer(p.left);
                if (p.right != null) q.offer(p.right);
            }
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(w)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>右视图并非一直沿right指针走；右子树缺层时可能看到左子树节点。
:::

:::followup
<strong>高频追问：</strong>DFS怎么做？按根右左遍历，第一次到达某深度时加入结果。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    45, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q046$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 114 二叉树展开为链表（中等）$bagu_q$,
    $bagu_q$["若存在左子树，找到其最右节点", "把原右子树接到该最右节点，再把左子树整体移到右边", "当前位置处理后向right前进，前序根左顺序得以保留"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>若存在左子树，找到其最右节点。

1. <strong>关键步骤：</strong> 把原右子树接到该最右节点，再把左子树整体移到右边。
2. <strong>正确性依据：</strong> 当前位置处理后向right前进，前序根左顺序得以保留。

<strong>加分收尾：</strong>O(n)，寻找前驱可按边分摊；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

原地将二叉树按前序遍历展开，所有left为null，用right串联。

原题：https://leetcode.cn/problems/flatten-binary-tree-to-linked-list/

#### 2. 解题步骤与正确性

步骤1：若存在左子树，找到其最右节点。

步骤2：把原右子树接到该最右节点，再把左子树整体移到右边。

步骤3：当前位置处理后向right前进，前序根左顺序得以保留。

#### 3. 示例演算

[1,2,5,3,4,null,6]展开为1→2→3→4→5→6。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void flatten(TreeNode root) {
        for (TreeNode p = root; p != null; p = p.right) {
            if (p.left == null) continue;
            TreeNode pred = p.left;
            while (pred.right != null) pred = pred.right;
            pred.right = p.right;
            p.right = p.left; p.left = null;
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)，寻找前驱可按边分摊；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能直接覆盖root.right，否则原右子树会丢失；记得清空left。
:::

:::followup
<strong>高频追问：</strong>也可用前序数组吗？可以但需 O(n) 额外空间，不满足常数空间进阶。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    46, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q047$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 105 从前序与中序遍历序列构造二叉树（中等）$bagu_q$,
    $bagu_q$["前序首值为当前子树根，用Map找其中序位置", "中序根左边元素个数确定左子树长度", "按长度拆分前序与中序区间，分别递归构建"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>前序首值为当前子树根，用Map找其中序位置。

1. <strong>关键步骤：</strong> 中序根左边元素个数确定左子树长度。
2. <strong>正确性依据：</strong> 按长度拆分前序与中序区间，分别递归构建。

<strong>加分收尾：</strong>期望 O(n)；额外 O(n)，Map及递归栈，不计输出树。
:::

:::explain-divider

#### 1. 题意与建模

节点值互不相同，依据前序和中序遍历结果还原二叉树。

原题：https://leetcode.cn/problems/construct-binary-tree-from-preorder-and-inorder-traversal/

#### 2. 解题步骤与正确性

步骤1：前序首值为当前子树根，用Map找其中序位置。

步骤2：中序根左边元素个数确定左子树长度。

步骤3：按长度拆分前序与中序区间，分别递归构建。

#### 3. 示例演算

pre=[3,9,20,15,7]，in=[9,3,15,20,7]：根3，左子树只有9，右侧以20为根。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    private Map<Integer,Integer> pos;
    public TreeNode buildTree(int[] preorder, int[] inorder) {
        pos = new HashMap<>();
        for (int i = 0; i < inorder.length; i++) pos.put(inorder[i], i);
        return build(preorder, 0, 0, inorder.length);
    }
    private TreeNode build(int[] pre, int start, int left, int len) {
        if (len == 0) return null;
        int mid = pos.get(pre[start]), leftLen = mid-left;
        TreeNode p = new TreeNode(pre[start]);
        p.left = build(pre, start+1, left, leftLen);
        p.right = build(pre, start+1+leftLen, mid+1, len-leftLen-1);
        return p;
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(n)，Map及递归栈，不计输出树。

:::pitfall
<strong>避坑提醒：</strong>依赖节点值唯一且输入合法；区间长度要统一，不能只凭前序中某个值猜左右边界。
:::

:::followup
<strong>高频追问：</strong>为何仅前序与后序不一定唯一？只有一个孩子时，无法区分它是左孩子还是右孩子。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    47, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q048$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 437 路径总和 III（中等）$bagu_q$,
    $bagu_q$["DFS维护从根到当前节点的前缀和", "在当前祖先路径Map中查sum-target，得到以当前节点结束的路径数", "进入时登记sum，退出时撤销，避免把兄弟分支错误串联"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>DFS维护从根到当前节点的前缀和。

1. <strong>关键步骤：</strong> 在当前祖先路径Map中查sum-target，得到以当前节点结束的路径数。
2. <strong>正确性依据：</strong> 进入时登记sum，退出时撤销，避免把兄弟分支错误串联。

<strong>加分收尾：</strong>期望 O(n)；额外 O(h)，最坏 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

统计二叉树中向下连续、和为targetSum的路径条数，起终点任意。

原题：https://leetcode.cn/problems/path-sum-iii/

#### 2. 解题步骤与正确性

步骤1：DFS维护从根到当前节点的前缀和。

步骤2：在当前祖先路径Map中查sum-target，得到以当前节点结束的路径数。

步骤3：进入时登记sum，退出时撤销，避免把兄弟分支错误串联。

#### 3. 示例演算

根1，左右孩子均1，target=2：合法路径是根到两个孩子，共2条；兄弟之间不能连成向下路径。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int pathSum(TreeNode root, int targetSum) {
        Map<Long,Integer> count = new HashMap<>(); count.put(0L,1);
        return dfs(root, 0L, targetSum, count);
    }
    private int dfs(TreeNode p, long sum, int target, Map<Long,Integer> count) {
        if (p == null) return 0;
        sum += p.val;
        int ans = count.getOrDefault(sum-target, 0);
        count.put(sum, count.getOrDefault(sum,0)+1);
        ans += dfs(p.left,sum,target,count) + dfs(p.right,sum,target,count);
        int c = count.get(sum)-1;
        if (c == 0) count.remove(sum); else count.put(sum,c);
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(h)，最坏 O(n)。

:::pitfall
<strong>避坑提醒：</strong>节点值大且可为负，前缀和用long；回溯时必须把当前前缀次数减回去。
:::

:::followup
<strong>高频追问：</strong>为什么初始0出现1次？相当于根之前的空前缀，使从根开始的目标路径能被统计。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    48, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q049$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 236 二叉树的最近公共祖先（中等）$bagu_q$,
    $bagu_q$["遇null或目标节点直接返回", "递归查看左右子树是否分别找到目标", "左右均非空说明当前节点最先汇合；仅一边非空则向上传递该结果"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>遇null或目标节点直接返回。

1. <strong>关键步骤：</strong> 递归查看左右子树是否分别找到目标。
2. <strong>正确性依据：</strong> 左右均非空说明当前节点最先汇合；仅一边非空则向上传递该结果。

<strong>加分收尾：</strong>O(n)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

普通二叉树中查找p和q最近公共祖先，保证两个不同节点均存在。

原题：https://leetcode.cn/problems/lowest-common-ancestor-of-a-binary-tree/

#### 2. 解题步骤与正确性

步骤1：遇null或目标节点直接返回。

步骤2：递归查看左右子树是否分别找到目标。

步骤3：左右均非空说明当前节点最先汇合；仅一边非空则向上传递该结果。

#### 3. 示例演算

根3的左右子树分别包含5和1：两边各找到一个目标，所以最近公共祖先是3。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public TreeNode lowestCommonAncestor(TreeNode root, TreeNode p, TreeNode q) {
        if (root == null || root == p || root == q) return root;
        TreeNode l = lowestCommonAncestor(root.left,p,q);
        TreeNode r = lowestCommonAncestor(root.right,p,q);
        if (l != null && r != null) return root;
        return l != null ? l : r;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>不是BST，不能按节点值比较走向；要比较节点身份；若不保证存在须额外验证。
:::

:::followup
<strong>高频追问：</strong>p是q的祖先时怎么办？递归遇p直接返回p，正好覆盖祖先自身也可为公共祖先的定义。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    49, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q050$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 124 二叉树中的最大路径和（困难）$bagu_q$,
    $bagu_q$["递归只向父节点返回单侧最大贡献", "负贡献截为0；当前节点可连接左右两条非负贡献更新全局最优", "返回当前值加左右较大贡献，避免向父层形成分叉路径"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>递归只向父节点返回单侧最大贡献。

1. <strong>关键步骤：</strong> 负贡献截为0；当前节点可连接左右两条非负贡献更新全局最优。
2. <strong>正确性依据：</strong> 返回当前值加左右较大贡献，避免向父层形成分叉路径。

<strong>加分收尾：</strong>O(n)；额外 O(h)。
:::

:::explain-divider

#### 1. 题意与建模

求非空二叉树任意简单路径的最大节点值之和，路径不必经过根。

原题：https://leetcode.cn/problems/binary-tree-maximum-path-sum/

#### 2. 解题步骤与正确性

步骤1：递归只向父节点返回单侧最大贡献。

步骤2：负贡献截为0；当前节点可连接左右两条非负贡献更新全局最优。

步骤3：返回当前值加左右较大贡献，避免向父层形成分叉路径。

#### 3. 示例演算

[-10,9,20,null,null,15,7]：以20为拐点连接15与7，路径和42。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    private int best;
    public int maxPathSum(TreeNode root) {
        best = Integer.MIN_VALUE; gain(root); return best;
    }
    private int gain(TreeNode p) {
        if (p == null) return 0;
        int l = Math.max(0,gain(p.left)), r = Math.max(0,gain(p.right));
        best = Math.max(best,p.val+l+r);
        return p.val+Math.max(l,r);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(h)。

:::pitfall
<strong>避坑提醒：</strong>全负数也必须选一个节点，best初始化为最小整数；向上不能同时返回左右两边。
:::

:::followup
<strong>高频追问：</strong>为何负贡献可丢弃？路径可以在当前节点开始，接负和只会让总和更小。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    50, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch8$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q051$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 200 岛屿数量（中等）$bagu_q$,
    $bagu_q$["扫描每个格子，遇未访问的1就新增一座岛", "用显式栈遍历整块陆地，入栈时把1改成0", "每块陆地只从第一次遇见的位置计数一次"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>扫描每个格子，遇未访问的1就新增一座岛。

1. <strong>关键步骤：</strong> 用显式栈遍历整块陆地，入栈时把1改成0。
2. <strong>正确性依据：</strong> 每块陆地只从第一次遇见的位置计数一次。

<strong>加分收尾：</strong>O(mn)；额外最坏 O(mn)。
:::

:::explain-divider

#### 1. 题意与建模

字符网格中上下左右相连的1构成岛屿，统计岛屿数量。

原题：https://leetcode.cn/problems/number-of-islands/

#### 2. 解题步骤与正确性

步骤1：扫描每个格子，遇未访问的1就新增一座岛。

步骤2：用显式栈遍历整块陆地，入栈时把1改成0。

步骤3：每块陆地只从第一次遇见的位置计数一次。

#### 3. 示例演算

110/010/001：左上三个1相连，右下1独立，总计2座岛。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int numIslands(char[][] grid) {
        int m = grid.length, n = grid[0].length, ans = 0;
        int[][] dirs = {{1,0},{-1,0},{0,1},{0,-1}};
        Deque<int[]> stack = new ArrayDeque<>();
        for (int i = 0; i < m; i++) for (int j = 0; j < n; j++) {
            if (grid[i][j] != '1') continue;
            ans++; grid[i][j] = '0'; stack.push(new int[]{i,j});
            while (!stack.isEmpty()) {
                int[] p = stack.pop();
                for (int[] d : dirs) {
                    int x = p[0]+d[0], y = p[1]+d[1];
                    if (x>=0 && x<m && y>=0 && y<n && grid[x][y]=='1') {
                        grid[x][y]='0'; stack.push(new int[]{x,y});
                    }
                }
            }
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外最坏 O(mn)。

:::pitfall
<strong>避坑提醒：</strong>只认四方向，不认对角线；本实现会把原网格陆地改为0；入栈即标记以防重复入栈。
:::

:::followup
<strong>高频追问：</strong>如何保留输入？另开visited矩阵，仍是 O(mn) 空间。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    51, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch9$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q052$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 994 腐烂的橘子（中等）$bagu_q$,
    $bagu_q$["所有初始腐烂橘子同时入队，统计新鲜总数", "BFS一层对应一分钟，感染时立即标记并减少新鲜数", "新鲜数清零返回层数，队列先空而仍有新鲜则无解"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>所有初始腐烂橘子同时入队，统计新鲜总数。

1. <strong>关键步骤：</strong> BFS一层对应一分钟，感染时立即标记并减少新鲜数。
2. <strong>正确性依据：</strong> 新鲜数清零返回层数，队列先空而仍有新鲜则无解。

<strong>加分收尾：</strong>O(mn)；额外 O(mn)。
:::

:::explain-divider

#### 1. 题意与建模

腐烂橘子每分钟同时感染相邻新鲜橘子，求全部腐烂的最少分钟；不可达返回-1。

原题：https://leetcode.cn/problems/rotting-oranges/

#### 2. 解题步骤与正确性

步骤1：所有初始腐烂橘子同时入队，统计新鲜总数。

步骤2：BFS一层对应一分钟，感染时立即标记并减少新鲜数。

步骤3：新鲜数清零返回层数，队列先空而仍有新鲜则无解。

#### 3. 示例演算

[[2,1,1],[1,1,0],[0,1,1]]：从左上扩散4层后全部腐烂，答案4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int orangesRotting(int[][] grid) {
        int m=grid.length, n=grid[0].length, fresh=0, minutes=0;
        Queue<int[]> q = new ArrayDeque<>();
        for (int i=0;i<m;i++) for (int j=0;j<n;j++) {
            if (grid[i][j]==2) q.offer(new int[]{i,j});
            if (grid[i][j]==1) fresh++;
        }
        int[][] dirs={{1,0},{-1,0},{0,1},{0,-1}};
        while (fresh>0 && !q.isEmpty()) {
            int size=q.size(); minutes++;
            for (int i=0;i<size;i++) {
                int[] p=q.poll();
                for (int[] d:dirs) {
                    int x=p[0]+d[0], y=p[1]+d[1];
                    if (x>=0&&x<m&&y>=0&&y<n&&grid[x][y]==1) {
                        grid[x][y]=2; fresh--; q.offer(new int[]{x,y});
                    }
                }
            }
        }
        return fresh==0 ? minutes : -1;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(mn)。

:::pitfall
<strong>避坑提醒：</strong>必须多源同时扩散，不能每个源独立累加时间；没有新鲜橘子时为0。
:::

:::followup
<strong>高频追问：</strong>为什么BFS得到最短时间？每层表示到最近初始腐烂源的距离，传播步长相同。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    52, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch9$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q053$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 207 课程表（中等）$bagu_q$,
    $bagu_q$["按b→a建图并统计入度", "所有入度为0的课程入队，学完后给其后继入度减1", "最终处理数等于课程总数即无环，否则剩余部分有环"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>按b→a建图并统计入度。

1. <strong>关键步骤：</strong> 所有入度为0的课程入队，学完后给其后继入度减1。
2. <strong>正确性依据：</strong> 最终处理数等于课程总数即无环，否则剩余部分有环。

<strong>加分收尾：</strong>O(V+E)；额外 O(V+E)。
:::

:::explain-divider

#### 1. 题意与建模

课程依赖[a,b]表示先学b才能学a，判断是否能学完所有课程。

原题：https://leetcode.cn/problems/course-schedule/

#### 2. 解题步骤与正确性

步骤1：按b→a建图并统计入度。

步骤2：所有入度为0的课程入队，学完后给其后继入度减1。

步骤3：最终处理数等于课程总数即无环，否则剩余部分有环。

#### 3. 示例演算

课程2门，依赖[[1,0]]：先0后1可完成；再加[0,1]形成环，不能完成。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean canFinish(int numCourses, int[][] prerequisites) {
        List<List<Integer>> g=new ArrayList<>();
        for(int i=0;i<numCourses;i++) g.add(new ArrayList<>());
        int[] degree=new int[numCourses];
        for(int[] e:prerequisites) { g.get(e[1]).add(e[0]); degree[e[0]]++; }
        Queue<Integer> q=new ArrayDeque<>();
        for(int i=0;i<numCourses;i++) if(degree[i]==0) q.offer(i);
        int done=0;
        while(!q.isEmpty()) {
            int u=q.poll(); done++;
            for(int v:g.get(u)) if(--degree[v]==0) q.offer(v);
        }
        return done==numCourses;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(V+E)；额外 O(V+E)。

:::pitfall
<strong>避坑提醒：</strong>边方向要与入度含义一致；孤立课程也要加入初始队列。
:::

:::followup
<strong>高频追问：</strong>为什么剩余节点一定有环？若剩余非空且无0入度，沿前驱不断追溯必重复节点。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    53, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch9$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q054$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 208 实现 Trie (前缀树)（中等）$bagu_q$,
    $bagu_q$["每个节点有26个孩子和终止标记end", "插入时沿字符逐层创建节点，最后标记完整单词", "查前缀只需路径存在，查单词还要求end为true"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>每个节点有26个孩子和终止标记end。

1. <strong>关键步骤：</strong> 插入时沿字符逐层创建节点，最后标记完整单词。
2. <strong>正确性依据：</strong> 查前缀只需路径存在，查单词还要求end为true。

<strong>加分收尾：</strong>每次操作 O(L)；总空间 O(26S)，S为创建节点数。
:::

:::explain-divider

#### 1. 题意与建模

实现小写英文字母单词的插入、完整查找和前缀查找。

原题：https://leetcode.cn/problems/implement-trie-prefix-tree/

#### 2. 解题步骤与正确性

步骤1：每个节点有26个孩子和终止标记end。

步骤2：插入时沿字符逐层创建节点，最后标记完整单词。

步骤3：查前缀只需路径存在，查单词还要求end为true。

#### 3. 示例演算

插入apple后，search(apple)=true，search(app)=false，startsWith(app)=true。

#### 4. Java 完整实现

```java
import java.util.*;

class Trie {
    private final Trie[] next=new Trie[26];
    private boolean end;
    public Trie() {}
    public void insert(String word) {
        Trie p=this;
        for(char c:word.toCharArray()) {
            int i=c-'a'; if(p.next[i]==null) p.next[i]=new Trie();
            p=p.next[i];
        }
        p.end=true;
    }
    private Trie find(String s) {
        Trie p=this;
        for(char c:s.toCharArray()) {
            p=p.next[c-'a']; if(p==null) return null;
        }
        return p;
    }
    public boolean search(String word) {
        Trie p=find(word); return p!=null && p.end;
    }
    public boolean startsWith(String prefix) { return find(prefix)!=null; }
}
```

#### 5. 复杂度与边界

时间与空间：每次操作 O(L)；总空间 O(26S)，S为创建节点数。

:::pitfall
<strong>避坑提醒：</strong>前缀存在不代表完整单词存在；题目字符集为小写英文，不能直接处理任意Unicode。
:::

:::followup
<strong>高频追问：</strong>如何减空间？孩子稀疏时用Map代替固定数组，或用压缩前缀树合并单支路径。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    54, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch9$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q055$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 46 全排列（中等）$bagu_q$,
    $bagu_q$["路径按位置选择一个尚未使用的数", "用used记录当前路径已选下标，选后递归", "递归返回后撤销选择，路径满n个时复制到答案"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>路径按位置选择一个尚未使用的数。

1. <strong>关键步骤：</strong> 用used记录当前路径已选下标，选后递归。
2. <strong>正确性依据：</strong> 递归返回后撤销选择，路径满n个时复制到答案。

<strong>加分收尾：</strong>O(n·n!)；额外 O(n)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

返回互不相同整数数组的所有排列。

原题：https://leetcode.cn/problems/permutations/

#### 2. 解题步骤与正确性

步骤1：路径按位置选择一个尚未使用的数。

步骤2：用used记录当前路径已选下标，选后递归。

步骤3：递归返回后撤销选择，路径满n个时复制到答案。

#### 3. 示例演算

[1,2,3]：先以1开头产生123、132，再回退产生其余4种，共6种。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<Integer>> permute(int[] nums) {
        List<List<Integer>> ans=new ArrayList<>();
        dfs(nums,new boolean[nums.length],new ArrayList<>(),ans); return ans;
    }
    private void dfs(int[] a, boolean[] used, List<Integer> path,
                     List<List<Integer>> ans) {
        if(path.size()==a.length) { ans.add(new ArrayList<>(path)); return; }
        for(int i=0;i<a.length;i++) if(!used[i]) {
            used[i]=true; path.add(a[i]); dfs(a,used,path,ans);
            path.remove(path.size()-1); used[i]=false;
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n·n!)；额外 O(n)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>加入答案必须new ArrayList复制；本题数值互异，含重复值需另外去重。
:::

:::followup
<strong>高频追问：</strong>排列与组合差在哪？排列每一层都可从全部未用元素选，顺序不同算不同结果。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    55, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q056$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 78 子集（中等）$bagu_q$,
    $bagu_q$["每到一个搜索节点先记录当前子集", "下一次只能从start之后选元素", "下标严格递增，使每个子集只生成一次，顺序不影响集合身份"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>每到一个搜索节点先记录当前子集。

1. <strong>关键步骤：</strong> 下一次只能从start之后选元素。
2. <strong>正确性依据：</strong> 下标严格递增，使每个子集只生成一次，顺序不影响集合身份。

<strong>加分收尾：</strong>O(n·2^n)；额外 O(n)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

返回互不相同整数数组的全部子集，包括空集。

原题：https://leetcode.cn/problems/subsets/

#### 2. 解题步骤与正确性

步骤1：每到一个搜索节点先记录当前子集。

步骤2：下一次只能从start之后选元素。

步骤3：下标严格递增，使每个子集只生成一次，顺序不影响集合身份。

#### 3. 示例演算

[1,2]：依次可生成[]、[1]、[1,2]、[2]，共4个。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<Integer>> subsets(int[] nums) {
        List<List<Integer>> ans=new ArrayList<>();
        dfs(nums,0,new ArrayList<>(),ans); return ans;
    }
    private void dfs(int[] a,int start,List<Integer> path,List<List<Integer>> ans) {
        ans.add(new ArrayList<>(path));
        for(int i=start;i<a.length;i++) {
            path.add(a[i]); dfs(a,i+1,path,ans); path.remove(path.size()-1);
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n·2^n)；额外 O(n)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>空集也必须加入；递归传i+1而非start+1或i。
:::

:::followup
<strong>高频追问：</strong>为什么有2^n个子集？每个元素只有选或不选两种决定。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    56, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q057$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 17 电话号码的字母组合（中等）$bagu_q$,
    $bagu_q$["用数组表示每个按键对应字母", "递归位置i只枚举第i个数字的字母", "每层选一个字符，长度等于数字串长时保存字符串"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>用数组表示每个按键对应字母。

1. <strong>关键步骤：</strong> 递归位置i只枚举第i个数字的字母。
2. <strong>正确性依据：</strong> 每层选一个字符，长度等于数字串长时保存字符串。

<strong>加分收尾：</strong>O(L·4^L)上界；额外 O(L)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

输入只含2到9的数字串，返回电话按键可对应的所有字母组合；空串返回空列表。

原题：https://leetcode.cn/problems/letter-combinations-of-a-phone-number/

#### 2. 解题步骤与正确性

步骤1：用数组表示每个按键对应字母。

步骤2：递归位置i只枚举第i个数字的字母。

步骤3：每层选一个字符，长度等于数字串长时保存字符串。

#### 3. 示例演算

23对应abc与def的笛卡尔积，得到ad,ae,af,bd,be,bf,cd,ce,cf。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    private final String[] keys={"","","abc","def","ghi","jkl","mno","pqrs","tuv","wxyz"};
    public List<String> letterCombinations(String digits) {
        List<String> ans=new ArrayList<>();
        if(!digits.isEmpty()) dfs(digits,0,new StringBuilder(),ans);
        return ans;
    }
    private void dfs(String s,int i,StringBuilder path,List<String> ans) {
        if(i==s.length()) { ans.add(path.toString()); return; }
        for(char c:keys[s.charAt(i)-'0'].toCharArray()) {
            path.append(c); dfs(s,i+1,path,ans); path.deleteCharAt(path.length()-1);
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(L·4^L)上界；额外 O(L)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>0和1不在题目输入范围；空串不能返回包含空字符串的列表。
:::

:::followup
<strong>高频追问：</strong>为什么不是字母全排列？每个位置的选择集合由该位置数字固定，不交换位置。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    57, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q058$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 39 组合总和（中等）$bagu_q$,
    $bagu_q$["先排序，用start限制后续候选下标不减", "选择a[i]后递归仍传i，允许重复使用", "候选大于剩余和时直接结束该层，剩余为0时记录"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先排序，用start限制后续候选下标不减。

1. <strong>关键步骤：</strong> 选择a[i]后递归仍传i，允许重复使用。
2. <strong>正确性依据：</strong> 候选大于剩余和时直接结束该层，剩余为0时记录。

<strong>加分收尾：</strong>设N为搜索节点数、R为结果数、D=target/min值：O(n log n+N+RD)；额外 O(D+log n)。
:::

:::explain-divider

#### 1. 题意与建模

正整数候选值互异，每个可重复使用，返回和为target的不重复组合。

原题：https://leetcode.cn/problems/combination-sum/

#### 2. 解题步骤与正确性

步骤1：先排序，用start限制后续候选下标不减。

步骤2：选择a[i]后递归仍传i，允许重复使用。

步骤3：候选大于剩余和时直接结束该层，剩余为0时记录。

#### 3. 示例演算

[2,3,6,7]，target=7：得到[2,2,3]与[7]，不会重复生成[3,2,2]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<Integer>> combinationSum(int[] candidates,int target) {
        Arrays.sort(candidates); List<List<Integer>> ans=new ArrayList<>();
        dfs(candidates,0,target,new ArrayList<>(),ans); return ans;
    }
    private void dfs(int[] a,int start,int rest,List<Integer> path,
                     List<List<Integer>> ans) {
        if(rest==0) { ans.add(new ArrayList<>(path)); return; }
        for(int i=start;i<a.length && a[i]<=rest;i++) {
            path.add(a[i]); dfs(a,i,rest-a[i],path,ans);
            path.remove(path.size()-1);
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：设N为搜索节点数、R为结果数、D=target/min值：O(n log n+N+RD)；额外 O(D+log n)。

:::pitfall
<strong>避坑提醒：</strong>候选必须为正数才能按剩余和剪枝并保证终止；可重复用元素不等于允许重复组合。
:::

:::followup
<strong>高频追问：</strong>若每个候选只能用一次？递归传i+1；若还有重复候选值，还需同层跳重。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    58, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q059$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 22 括号生成（中等）$bagu_q$,
    $bagu_q$["记录已经使用的左括号数和右括号数", "左括号少于n才可加左，右括号少于左才可加右", "每个前缀均保持右数不超过左数，长度2n时必合法"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>记录已经使用的左括号数和右括号数。

1. <strong>关键步骤：</strong> 左括号少于n才可加左，右括号少于左才可加右。
2. <strong>正确性依据：</strong> 每个前缀均保持右数不超过左数，长度2n时必合法。

<strong>加分收尾：</strong>O(n·C_n)，C_n为第n个Catalan数；额外 O(n)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

生成n对括号构成的所有合法字符串。

原题：https://leetcode.cn/problems/generate-parentheses/

#### 2. 解题步骤与正确性

步骤1：记录已经使用的左括号数和右括号数。

步骤2：左括号少于n才可加左，右括号少于左才可加右。

步骤3：每个前缀均保持右数不超过左数，长度2n时必合法。

#### 3. 示例演算

n=2：只能生成(())与()()；以右括号开头的分支根本不会进入。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<String> generateParenthesis(int n) {
        List<String> ans=new ArrayList<>(); dfs(n,0,0,new StringBuilder(),ans);
        return ans;
    }
    private void dfs(int n,int l,int r,StringBuilder path,List<String> ans) {
        if(r==n) { ans.add(path.toString()); return; }
        if(l<n) {
            path.append('('); dfs(n,l+1,r,path,ans); path.deleteCharAt(path.length()-1);
        }
        if(r<l) {
            path.append(')'); dfs(n,l,r+1,path,ans); path.deleteCharAt(path.length()-1);
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n·C_n)，C_n为第n个Catalan数；额外 O(n)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>只检查最终左右数量相同不够，任意前缀都不能右多于左。
:::

:::followup
<strong>高频追问：</strong>Catalan数是什么？合法括号结构的数量，C_n=(2n)!/(n!(n+1)!)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    59, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q060$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 79 单词搜索（中等）$bagu_q$,
    $bagu_q$["枚举起点，匹配word当前字符", "临时把当前格标记为已用，搜索四个方向", "成功或失败返回前均恢复原字符，使不同路径互不影响"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>枚举起点，匹配word当前字符。

1. <strong>关键步骤：</strong> 临时把当前格标记为已用，搜索四个方向。
2. <strong>正确性依据：</strong> 成功或失败返回前均恢复原字符，使不同路径互不影响。

<strong>加分收尾：</strong>O(mn·3^L)常用上界，首步至多4路；额外 O(L)。
:::

:::explain-divider

#### 1. 题意与建模

在字符网格中用上下左右相邻格子拼出word，同一条路径不能重复使用格子。

原题：https://leetcode.cn/problems/word-search/

#### 2. 解题步骤与正确性

步骤1：枚举起点，匹配word当前字符。

步骤2：临时把当前格标记为已用，搜索四个方向。

步骤3：成功或失败返回前均恢复原字符，使不同路径互不影响。

#### 3. 示例演算

网格ABCE/SFCS/ADEE中，ABCCED存在；ABCB需重用B，故不存在。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean exist(char[][] board,String word) {
        for(int i=0;i<board.length;i++) for(int j=0;j<board[0].length;j++)
            if(dfs(board,word,i,j,0)) return true;
        return false;
    }
    private boolean dfs(char[][] b,String s,int x,int y,int i) {
        if(x<0||x>=b.length||y<0||y>=b[0].length||b[x][y]!=s.charAt(i)) return false;
        if(i==s.length()-1) return true;
        char old=b[x][y]; b[x][y]='#';
        boolean ok=dfs(b,s,x+1,y,i+1)||dfs(b,s,x-1,y,i+1)
                ||dfs(b,s,x,y+1,i+1)||dfs(b,s,x,y-1,i+1);
        b[x][y]=old; return ok;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn·3^L)常用上界，首步至多4路；额外 O(L)。

:::pitfall
<strong>避坑提醒：</strong>不能将visited永久保留到下一条候选路径；恢复操作必须覆盖提前成功返回。
:::

:::followup
<strong>高频追问：</strong>为什么后续常按3个分支估计？刚来的前一个格已占用，不可立刻走回，实际剪枝可能更多。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    60, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q061$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 131 分割回文串（中等）$bagu_q$,
    $bagu_q$["先预处理pal[i][j]是否为回文", "从start枚举本段终点，只对回文段递归", "start到达串长时复制路径，所有段首尾相接且无遗漏"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先预处理pal[i][j]是否为回文。

1. <strong>关键步骤：</strong> 从start枚举本段终点，只对回文段递归。
2. <strong>正确性依据：</strong> start到达串长时复制路径，所有段首尾相接且无遗漏。

<strong>加分收尾：</strong>O(n²+n·2^n)；额外 O(n²)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

把字符串切成若干连续回文子串，返回全部切分方案。

原题：https://leetcode.cn/problems/palindrome-partitioning/

#### 2. 解题步骤与正确性

步骤1：先预处理pal[i][j]是否为回文。

步骤2：从start枚举本段终点，只对回文段递归。

步骤3：start到达串长时复制路径，所有段首尾相接且无遗漏。

#### 3. 示例演算

aab：可切[a,a,b]和[aa,b]；ab不是回文，相关分支被剪掉。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<String>> partition(String s) {
        int n=s.length(); boolean[][] pal=new boolean[n][n];
        for(int i=n-1;i>=0;i--) for(int j=i;j<n;j++)
            pal[i][j]=s.charAt(i)==s.charAt(j) && (j-i<2 || pal[i+1][j-1]);
        List<List<String>> ans=new ArrayList<>();
        dfs(s,0,pal,new ArrayList<>(),ans); return ans;
    }
    private void dfs(String s,int start,boolean[][] pal,List<String> path,
                     List<List<String>> ans) {
        if(start==s.length()) { ans.add(new ArrayList<>(path)); return; }
        for(int j=start;j<s.length();j++) if(pal[start][j]) {
            path.add(s.substring(start,j+1)); dfs(s,j+1,pal,path,ans);
            path.remove(path.size()-1);
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n²+n·2^n)；额外 O(n²)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>是分割整个串，每个字符必须恰好使用一次；回文表需从短区间推到长区间。
:::

:::followup
<strong>高频追问：</strong>不用回文表行吗？可以每次双指针检查，但会对同一区间重复计算。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    61, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q062$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 51 N 皇后（困难）$bagu_q$,
    $bagu_q$["逐行放置，每行只选一列", "布尔数组记录列、主对角线r-c+n、反对角线r+c的占用", "占用冲突时剪枝，回溯时同时撤销三类标记"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>逐行放置，每行只选一列。

1. <strong>关键步骤：</strong> 布尔数组记录列、主对角线r-c+n、反对角线r+c的占用。
2. <strong>正确性依据：</strong> 占用冲突时剪枝，回溯时同时撤销三类标记。

<strong>加分收尾：</strong>搜索 O(n·n!)上界，另加输出复制；额外 O(n²)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

在n×n棋盘放置n个互不攻击的皇后，返回所有棋盘方案。

原题：https://leetcode.cn/problems/n-queens/

#### 2. 解题步骤与正确性

步骤1：逐行放置，每行只选一列。

步骤2：布尔数组记录列、主对角线r-c+n、反对角线r+c的占用。

步骤3：占用冲突时剪枝，回溯时同时撤销三类标记。

#### 3. 示例演算

n=4有2种方案，其中一种每行皇后列为[1,3,0,2]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<String>> solveNQueens(int n) {
        char[][] board=new char[n][n]; for(char[] row:board) Arrays.fill(row,'.');
        List<List<String>> ans=new ArrayList<>();
        dfs(0,board,new boolean[n],new boolean[2*n],new boolean[2*n],ans);
        return ans;
    }
    private void dfs(int r,char[][] b,boolean[] col,boolean[] d1,boolean[] d2,
                     List<List<String>> ans) {
        int n=b.length;
        if(r==n) {
            List<String> one=new ArrayList<>();
            for(char[] row:b) one.add(new String(row)); ans.add(one); return;
        }
        for(int c=0;c<n;c++) {
            int x=r-c+n,y=r+c; if(col[c]||d1[x]||d2[y]) continue;
            col[c]=d1[x]=d2[y]=true; b[r][c]='Q';
            dfs(r+1,b,col,d1,d2,ans);
            b[r][c]='.'; col[c]=d1[x]=d2[y]=false;
        }
    }
}
```

#### 5. 复杂度与边界

时间与空间：搜索 O(n·n!)上界，另加输出复制；额外 O(n²)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>同一行天然只放一个，但仍需检查两种对角线；r-c必须加偏移以免负下标。
:::

:::followup
<strong>高频追问：</strong>能否用位运算？可以用位掩码表示列和对角线，减少常数，但要明确位宽限制。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    62, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch10$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q063$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 35 搜索插入位置（简单）$bagu_q$,
    $bagu_q$["用左闭右开区间[lo,hi)找首个大于等于target的位置", "中点小于target则lo=mid+1，否则hi=mid", "循环结束lo既是查找位置也是插入位置"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>用左闭右开区间[lo,hi)找首个大于等于target的位置。

1. <strong>关键步骤：</strong> 中点小于target则lo=mid+1，否则hi=mid。
2. <strong>正确性依据：</strong> 循环结束lo既是查找位置也是插入位置。

<strong>加分收尾：</strong>O(log n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

在严格升序数组中找target；若不存在，返回保持有序的插入位置。

原题：https://leetcode.cn/problems/search-insert-position/

#### 2. 解题步骤与正确性

步骤1：用左闭右开区间[lo,hi)找首个大于等于target的位置。

步骤2：中点小于target则lo=mid+1，否则hi=mid。

步骤3：循环结束lo既是查找位置也是插入位置。

#### 3. 示例演算

[1,3,5,6]查2：首个不小于2的是下标1，返回1；查7返回4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int searchInsert(int[] nums,int target) {
        int lo=0,hi=nums.length;
        while(lo<hi) {
            int mid=lo+(hi-lo)/2;
            if(nums[mid]<target) lo=mid+1; else hi=mid;
        }
        return lo;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(log n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>插入位置可以等于n，不应强行限制到n-1；注意开闭区间统一。
:::

:::followup
<strong>高频追问：</strong>数组允许重复时呢？同一算法返回首个大于等于target的下标，即lower_bound。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    63, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch11$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q064$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 74 搜索二维矩阵（中等）$bagu_q$,
    $bagu_q$["更强的跨行有序性允许把矩阵视为一维有序数组", "对[0,mn)二分，下标mid映射到行mid/n、列mid%n", "找到首个不小于target的位置后验证相等"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>更强的跨行有序性允许把矩阵视为一维有序数组。

1. <strong>关键步骤：</strong> 对[0,mn)二分，下标mid映射到行mid/n、列mid%n。
2. <strong>正确性依据：</strong> 找到首个不小于target的位置后验证相等。

<strong>加分收尾：</strong>O(log(mn))；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

矩阵每行升序，且每行首元素大于上一行末元素，判断target是否存在。

原题：https://leetcode.cn/problems/search-a-2d-matrix/

#### 2. 解题步骤与正确性

步骤1：更强的跨行有序性允许把矩阵视为一维有序数组。

步骤2：对[0,mn)二分，下标mid映射到行mid/n、列mid%n。

步骤3：找到首个不小于target的位置后验证相等。

#### 3. 示例演算

[[1,3,5],[7,9,11]]查7：一维有序表第3位映射到(1,0)，命中。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean searchMatrix(int[][] a,int target) {
        int m=a.length,n=a[0].length,lo=0,hi=m*n;
        while(lo<hi) {
            int mid=lo+(hi-lo)/2;
            if(a[mid/n][mid%n]<target) lo=mid+1; else hi=mid;
        }
        return lo<m*n && a[lo/n][lo%n]==target;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(log(mn))；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>必须有跨行有序条件；只有行列分别有序时应使用第240题的阶梯搜索。
:::

:::followup
<strong>高频追问：</strong>是否需要真正复制数组？不需要，用除法取行、取模取列即可访问虚拟数组。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    64, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch11$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q065$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 34 在排序数组中查找元素的第一个和最后一个位置（中等）$bagu_q$,
    $bagu_q$["分别二分首个≥target与首个>target的位置", "前者是左端点，后者减1是右端点", "先验证左端点确实存在目标，再返回区间"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>分别二分首个≥target与首个>target的位置。

1. <strong>关键步骤：</strong> 前者是左端点，后者减1是右端点。
2. <strong>正确性依据：</strong> 先验证左端点确实存在目标，再返回区间。

<strong>加分收尾：</strong>O(log n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

在非递减数组中找target的首尾下标，不存在返回[-1,-1]。

原题：https://leetcode.cn/problems/find-first-and-last-position-of-element-in-sorted-array/

#### 2. 解题步骤与正确性

步骤1：分别二分首个≥target与首个>target的位置。

步骤2：前者是左端点，后者减1是右端点。

步骤3：先验证左端点确实存在目标，再返回区间。

#### 3. 示例演算

[5,7,7,8,8,10]查8：lower=3，upper=5，答案[3,4]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[] searchRange(int[] nums,int target) {
        int l=bound(nums,target,false);
        if(l==nums.length || nums[l]!=target) return new int[]{-1,-1};
        return new int[]{l,bound(nums,target,true)-1};
    }
    private int bound(int[] a,int t,boolean upper) {
        int l=0,r=a.length;
        while(l<r) {
            int m=l+(r-l)/2;
            if(a[m]<t || (upper && a[m]==t)) l=m+1; else r=m;
        }
        return l;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(log n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能找到一次后线性扩展，否则大量重复时退化 O(n)；避免用target+1以防溢出。
:::

:::followup
<strong>高频追问：</strong>两个二分的差别？只在等于target时不同：找upper时将相等元素划到左侧已排除区。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    65, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch11$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q066$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 33 搜索旋转排序数组（中等）$bagu_q$,
    $bagu_q$["每轮二分至少有一半有序", "先判断左半有序还是右半有序", "用目标是否落在该有序值域，决定保留哪一半"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>每轮二分至少有一半有序。

1. <strong>关键步骤：</strong> 先判断左半有序还是右半有序。
2. <strong>正确性依据：</strong> 用目标是否落在该有序值域，决定保留哪一半。

<strong>加分收尾：</strong>O(log n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

互不相同的升序数组经过一次旋转，寻找target下标，不存在返回-1。

原题：https://leetcode.cn/problems/search-in-rotated-sorted-array/

#### 2. 解题步骤与正确性

步骤1：每轮二分至少有一半有序。

步骤2：先判断左半有序还是右半有序。

步骤3：用目标是否落在该有序值域，决定保留哪一半。

#### 3. 示例演算

[4,5,6,7,0,1,2]查0：左半有序但0不在[4,7)内，转到右半查得下标4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int search(int[] a,int target) {
        int l=0,r=a.length-1;
        while(l<=r) {
            int m=l+(r-l)/2; if(a[m]==target) return m;
            if(a[l]<=a[m]) {
                if(a[l]<=target && target<a[m]) r=m-1; else l=m+1;
            } else {
                if(a[m]<target && target<=a[r]) l=m+1; else r=m-1;
            }
        }
        return -1;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(log n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>本题元素互异；存在重复值时无法总由端点判断有序侧，可能退化线性。
:::

:::followup
<strong>高频追问：</strong>为什么一定有一半有序？旋转断点至多一个，中点两侧不可能都含断点。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    66, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch11$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q067$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 153 寻找旋转排序数组中的最小值（中等）$bagu_q$,
    $bagu_q$["维护包含最小值的闭区间", "比较a[mid]与a[right]：前者较大说明断点在右侧", "否则mid在后半有序段，最小值在左侧或就是mid，保留mid"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>维护包含最小值的闭区间。

1. <strong>关键步骤：</strong> 比较a[mid]与a[right]：前者较大说明断点在右侧。
2. <strong>正确性依据：</strong> 否则mid在后半有序段，最小值在左侧或就是mid，保留mid。

<strong>加分收尾：</strong>O(log n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

互不相同的升序数组经过旋转，返回其中最小值。

原题：https://leetcode.cn/problems/find-minimum-in-rotated-sorted-array/

#### 2. 解题步骤与正确性

步骤1：维护包含最小值的闭区间。

步骤2：比较a[mid]与a[right]：前者较大说明断点在右侧。

步骤3：否则mid在后半有序段，最小值在左侧或就是mid，保留mid。

#### 3. 示例演算

[3,4,5,1,2]：mid值5大于右端2，左界到3，最终停在值1。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int findMin(int[] a) {
        int l=0,r=a.length-1;
        while(l<r) {
            int m=l+(r-l)/2;
            if(a[m]>a[r]) l=m+1; else r=m;
        }
        return a[l];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(log n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>a[mid]较小时应令r=mid而非mid-1，因为mid本身可能就是最小值。
:::

:::followup
<strong>高频追问：</strong>未旋转时会怎样？不断把右界缩向左端，最终返回原首元素。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    67, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch11$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q068$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 4 寻找两个正序数组的中位数（困难）$bagu_q$,
    $bagu_q$["只在较短数组上二分左分割长度i，另一侧取j=(m+n+1)/2-i", "要求两侧左最大≤对侧右最小，不满足就调整i", "分割合法后，奇数取左最大，偶数取左右边界均值"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>只在较短数组上二分左分割长度i，另一侧取j=(m+n+1)/2-i。

1. <strong>关键步骤：</strong> 要求两侧左最大≤对侧右最小，不满足就调整i。
2. <strong>正确性依据：</strong> 分割合法后，奇数取左最大，偶数取左右边界均值。

<strong>加分收尾：</strong>O(log(min(m,n)+1))；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

两个升序数组总长度至少1，在对数时间求合并后中位数。

原题：https://leetcode.cn/problems/median-of-two-sorted-arrays/

#### 2. 解题步骤与正确性

步骤1：只在较短数组上二分左分割长度i，另一侧取j=(m+n+1)/2-i。

步骤2：要求两侧左最大≤对侧右最小，不满足就调整i。

步骤3：分割合法后，奇数取左最大，偶数取左右边界均值。

#### 3. 示例演算

[1,3]与[2]：短数组在2之后切开，左部{1,2}、右部{3}，中位数2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public double findMedianSortedArrays(int[] a,int[] b) {
        if(a.length>b.length) return findMedianSortedArrays(b,a);
        int m=a.length,n=b.length,l=0,r=m;
        while(l<=r) {
            int i=l+(r-l)/2,j=(m+n+1)/2-i;
            int al=i==0?Integer.MIN_VALUE:a[i-1];
            int ar=i==m?Integer.MAX_VALUE:a[i];
            int bl=j==0?Integer.MIN_VALUE:b[j-1];
            int br=j==n?Integer.MAX_VALUE:b[j];
            if(al>br) r=i-1;
            else if(bl>ar) l=i+1;
            else {
                if((m+n)%2==1) return Math.max(al,bl);
                return ((long)Math.max(al,bl)+Math.min(ar,br))/2.0;
            }
        }
        throw new IllegalArgumentException("invalid arrays");
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(log(min(m,n)+1))；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>空侧用极值哨兵；偶数均值先转long再相加，避免int溢出。
:::

:::followup
<strong>高频追问：</strong>为什么左部多一个？奇数时统一让左部包含中间元素，直接取左最大即可。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    68, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch11$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q069$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 20 有效的括号（简单）$bagu_q$,
    $bagu_q$["遇左括号就把它压栈", "遇右括号时必须与栈顶对应，否则立即失败", "遍历完栈必须为空，保证没有未闭合的左括号"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>遇左括号就把它压栈。

1. <strong>关键步骤：</strong> 遇右括号时必须与栈顶对应，否则立即失败。
2. <strong>正确性依据：</strong> 遍历完栈必须为空，保证没有未闭合的左括号。

<strong>加分收尾：</strong>O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

判断只含六种括号字符的字符串是否正确嵌套且成对闭合。

原题：https://leetcode.cn/problems/valid-parentheses/

#### 2. 解题步骤与正确性

步骤1：遇左括号就把它压栈。

步骤2：遇右括号时必须与栈顶对应，否则立即失败。

步骤3：遍历完栈必须为空，保证没有未闭合的左括号。

#### 3. 示例演算

([{}])逐层压入再逆序弹出为true；([)]在遇)时栈顶为[，返回false。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean isValid(String s) {
        Deque<Character> stack=new ArrayDeque<>();
        for(char c:s.toCharArray()) {
            if(c=='('||c=='['||c=='{') stack.push(c);
            else {
                if(stack.isEmpty()) return false;
                char left=stack.pop();
                if((c==')'&&left!='(')||(c==']'&&left!='[')||(c=='}'&&left!='{'))
                    return false;
            }
        }
        return stack.isEmpty();
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>数量相同不代表嵌套正确；右括号到来时需先检查栈是否为空。
:::

:::followup
<strong>高频追问：</strong>为什么用栈？最近打开的括号应当最先关闭，正好对应后进先出。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    69, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch12$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q070$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 155 最小栈（中等）$bagu_q$,
    $bagu_q$["主栈保存数值，辅助栈保存每一层对应的最小值", "入栈时辅助栈压入min(x,旧最小值)", "出栈时两个栈同步弹出，最小值随状态自动恢复"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>主栈保存数值，辅助栈保存每一层对应的最小值。

1. <strong>关键步骤：</strong> 入栈时辅助栈压入min(x,旧最小值)。
2. <strong>正确性依据：</strong> 出栈时两个栈同步弹出，最小值随状态自动恢复。

<strong>加分收尾：</strong>每次 O(1)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

设计支持push、pop、top、getMin均常数时间的最小栈，查询与弹出保证非空。

原题：https://leetcode.cn/problems/min-stack/

#### 2. 解题步骤与正确性

步骤1：主栈保存数值，辅助栈保存每一层对应的最小值。

步骤2：入栈时辅助栈压入min(x,旧最小值)。

步骤3：出栈时两个栈同步弹出，最小值随状态自动恢复。

#### 3. 示例演算

push(-2),push(0),push(-3)：min=-3；pop后min恢复为-2。

#### 4. Java 完整实现

```java
import java.util.*;

class MinStack {
    private final Deque<Integer> values=new ArrayDeque<>();
    private final Deque<Integer> mins=new ArrayDeque<>();
    public MinStack() {}
    public void push(int val) {
        values.push(val); mins.push(mins.isEmpty()?val:Math.min(val,mins.peek()));
    }
    public void pop() { values.pop(); mins.pop(); }
    public int top() { return values.peek(); }
    public int getMin() { return mins.peek(); }
}
```

#### 5. 复杂度与边界

时间与空间：每次 O(1)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>重复最小值也要正确保存；不能只用一个变量记最小值而无法在弹出时恢复。
:::

:::followup
<strong>高频追问：</strong>辅助栈能压缩吗？只保存不大于当前最小值的值，但相同最小值也需计次或重复存储。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    70, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch12$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q071$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 394 字符串解码（中等）$bagu_q$,
    $bagu_q$["数字逐位累计，遇[保存外层已构造串与次数", "进入内层时重置当前串和次数", "遇]弹回外层，把内层重复k次后拼接，栈自然处理嵌套"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>数字逐位累计，遇[保存外层已构造串与次数。

1. <strong>关键步骤：</strong> 进入内层时重置当前串和次数。
2. <strong>正确性依据：</strong> 遇]弹回外层，把内层重复k次后拼接，栈自然处理嵌套。

<strong>加分收尾：</strong>设L为输出长度、D为嵌套深度：本直接构造版 O(输入长+LD)上界；额外 O(输入长+L)。
:::

:::explain-divider

#### 1. 题意与建模

解码合法的k[子串]结构，支持嵌套与多位重复次数。

原题：https://leetcode.cn/problems/decode-string/

#### 2. 解题步骤与正确性

步骤1：数字逐位累计，遇[保存外层已构造串与次数。

步骤2：进入内层时重置当前串和次数。

步骤3：遇]弹回外层，把内层重复k次后拼接，栈自然处理嵌套。

#### 3. 示例演算

3[a2[c]]：内层2[c]得到cc，与a拼成acc，再重复3次得accaccacc。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public String decodeString(String s) {
        Deque<Integer> counts=new ArrayDeque<>();
        Deque<StringBuilder> parents=new ArrayDeque<>();
        StringBuilder cur=new StringBuilder(); int num=0;
        for(char c:s.toCharArray()) {
            if(Character.isDigit(c)) num=num*10+c-'0';
            else if(c=='[') {
                counts.push(num); parents.push(cur);
                cur=new StringBuilder(); num=0;
            } else if(c==']') {
                int k=counts.pop(); StringBuilder outer=parents.pop();
                for(int i=0;i<k;i++) outer.append(cur);
                cur=outer;
            } else cur.append(c);
        }
        return cur.toString();
    }
}
```

#### 5. 复杂度与边界

时间与空间：设L为输出长度、D为嵌套深度：本直接构造版 O(输入长+LD)上界；额外 O(输入长+L)。

:::pitfall
<strong>避坑提醒：</strong>次数可能多位；不能把字符3直接当数值3；简单拼接法不宜笼统声称所有嵌套下均 O(L)。
:::

:::followup
<strong>高频追问：</strong>如何减少重复复制？先构建编码语法树或长度信息，再一次遍历写出最终字符。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    71, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch12$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q072$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 739 每日温度（中等）$bagu_q$,
    $bagu_q$["单调栈存尚未找到更高气温的日期下标", "新温度严格更高时，不断弹出栈顶并填写日期差", "剩余栈顶不低于当前温度，随后压入当前下标"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>单调栈存尚未找到更高气温的日期下标。

1. <strong>关键步骤：</strong> 新温度严格更高时，不断弹出栈顶并填写日期差。
2. <strong>正确性依据：</strong> 剩余栈顶不低于当前温度，随后压入当前下标。

<strong>加分收尾：</strong>O(n)；额外 O(n)，不计答案。
:::

:::explain-divider

#### 1. 题意与建模

对每一天，返回距离下一次更高气温的天数，没有则为0。

原题：https://leetcode.cn/problems/daily-temperatures/

#### 2. 解题步骤与正确性

步骤1：单调栈存尚未找到更高气温的日期下标。

步骤2：新温度严格更高时，不断弹出栈顶并填写日期差。

步骤3：剩余栈顶不低于当前温度，随后压入当前下标。

#### 3. 示例演算

[73,74,75,71,69,72,76,73]得到[1,1,4,2,1,1,0,0]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[] dailyTemperatures(int[] temperatures) {
        int[] ans=new int[temperatures.length]; Deque<Integer> stack=new ArrayDeque<>();
        for(int i=0;i<temperatures.length;i++) {
            while(!stack.isEmpty() && temperatures[i]>temperatures[stack.peek()]) {
                int j=stack.pop(); ans[j]=i-j;
            }
            stack.push(i);
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(n)，不计答案。

:::pitfall
<strong>避坑提醒：</strong>相同温度不能算更高，比较必须严格大于；栈中存下标才能计算距离。
:::

:::followup
<strong>高频追问：</strong>为什么总计线性？每天下标只入栈一次、出栈至多一次。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    72, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch12$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q073$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 84 柱状图中最大的矩形（困难）$bagu_q$,
    $bagu_q$["单调递增栈存柱下标，栈底放-1哨兵", "遇更低或等高柱时弹出旧柱作为矩形高度", "右边界为当前i，左边界为弹出后的栈顶，宽为i-left-1；末尾补0清栈"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>单调递增栈存柱下标，栈底放-1哨兵。

1. <strong>关键步骤：</strong> 遇更低或等高柱时弹出旧柱作为矩形高度。
2. <strong>正确性依据：</strong> 右边界为当前i，左边界为弹出后的栈顶，宽为i-left-1；末尾补0清栈。

<strong>加分收尾：</strong>O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

给定宽1的非负柱高，求连续柱子中能容纳的最大矩形面积。

原题：https://leetcode.cn/problems/largest-rectangle-in-histogram/

#### 2. 解题步骤与正确性

步骤1：单调递增栈存柱下标，栈底放-1哨兵。

步骤2：遇更低或等高柱时弹出旧柱作为矩形高度。

步骤3：右边界为当前i，左边界为弹出后的栈顶，宽为i-left-1；末尾补0清栈。

#### 3. 示例演算

[2,1,5,6,2,3]：遇下标4的2时，弹6和5；高度5、宽2得到面积10。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int largestRectangleArea(int[] heights) {
        Deque<Integer> stack=new ArrayDeque<>(); stack.push(-1); int best=0;
        for(int i=0;i<=heights.length;i++) {
            int h=i==heights.length?0:heights[i];
            while(stack.peek()!=-1 && heights[stack.peek()]>=h) {
                int height=heights[stack.pop()];
                best=Math.max(best,height*(i-stack.peek()-1));
            }
            stack.push(i);
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>弹出后再取左边界；宽度不是i减旧下标；等高弹出保留后来的柱便于统一处理。
:::

:::followup
<strong>高频追问：</strong>为什么不会漏矩形？每根柱在首次无法继续扩右时结算其最大可扩宽度，最优矩形的最低柱必被结算。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    73, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch12$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q074$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 215 数组中的第K个最大元素（中等）$bagu_q$,
    $bagu_q$["维护容量不超过k的最小堆", "每次加入元素，超容量就删除最小值", "堆始终保留已处理元素中最大的k个，堆顶就是第k大"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>维护容量不超过k的最小堆。

1. <strong>关键步骤：</strong> 每次加入元素，超容量就删除最小值。
2. <strong>正确性依据：</strong> 堆始终保留已处理元素中最大的k个，堆顶就是第k大。

<strong>加分收尾：</strong>O(n log(k+1))；额外 O(k)。
:::

:::explain-divider

#### 1. 题意与建模

返回数组按降序排列的第k个元素，重复元素分别计数。

原题：https://leetcode.cn/problems/kth-largest-element-in-an-array/

#### 2. 解题步骤与正确性

步骤1：维护容量不超过k的最小堆。

步骤2：每次加入元素，超容量就删除最小值。

步骤3：堆始终保留已处理元素中最大的k个，堆顶就是第k大。

#### 3. 示例演算

[3,2,1,5,6,4]，k=2：最终保留5和6，堆顶5。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int findKthLargest(int[] nums,int k) {
        PriorityQueue<Integer> heap=new PriorityQueue<>();
        for(int x:nums) { heap.offer(x); if(heap.size()>k) heap.poll(); }
        return heap.peek();
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n log(k+1))；额外 O(k)。

:::pitfall
<strong>避坑提醒：</strong>第k大不等于第k个不同值；此处选堆解，未声称达到线性时间。
:::

:::followup
<strong>高频追问：</strong>如何做到期望线性？随机化快速选择，只递归包含目标秩的一侧，最坏仍可能 O(n²)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    74, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch13$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q075$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 347 前 K 个高频元素（中等）$bagu_q$,
    $bagu_q$["先用Map统计频次", "按频次建立0到n的桶，每个桶存该频次的值", "从高频桶向低频桶收集直到得到k个值，避免全量排序"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先用Map统计频次。

1. <strong>关键步骤：</strong> 按频次建立0到n的桶，每个桶存该频次的值。
2. <strong>正确性依据：</strong> 从高频桶向低频桶收集直到得到k个值，避免全量排序。

<strong>加分收尾：</strong>期望 O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

返回出现频率最高的k个元素，题目保证答案唯一，顺序不限。

原题：https://leetcode.cn/problems/top-k-frequent-elements/

#### 2. 解题步骤与正确性

步骤1：先用Map统计频次。

步骤2：按频次建立0到n的桶，每个桶存该频次的值。

步骤3：从高频桶向低频桶收集直到得到k个值，避免全量排序。

#### 3. 示例演算

[1,1,1,2,2,3]，k=2：频次3桶有1，频次2桶有2，返回[1,2]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int[] topKFrequent(int[] nums,int k) {
        Map<Integer,Integer> count=new HashMap<>();
        for(int x:nums) count.put(x,count.getOrDefault(x,0)+1);
        List<List<Integer>> buckets=new ArrayList<>();
        for(int i=0;i<=nums.length;i++) buckets.add(new ArrayList<>());
        for(Map.Entry<Integer,Integer> e:count.entrySet())
            buckets.get(e.getValue()).add(e.getKey());
        int[] ans=new int[k]; int pos=0;
        for(int f=nums.length;f>=0 && pos<k;f--) for(int x:buckets.get(f)) {
            ans[pos++]=x; if(pos==k) break;
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：期望 O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>按频率而非数值排序；桶内顺序不限；题目保证k有效。
:::

:::followup
<strong>高频追问：</strong>若只允许 O(k) 堆空间呢？统计频次后用容量k的小顶堆，总时间 O(n+u log k)，Map仍占 O(u)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    75, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch13$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q076$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 295 数据流的中位数（困难）$bagu_q$,
    $bagu_q$["最大堆low保存较小一半，最小堆high保存较大一半", "先按low堆顶分流，再平衡大小，使low等长或多1", "两堆有序分界且大小平衡，中位数由堆顶给出"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>最大堆low保存较小一半，最小堆high保存较大一半。

1. <strong>关键步骤：</strong> 先按low堆顶分流，再平衡大小，使low等长或多1。
2. <strong>正确性依据：</strong> 两堆有序分界且大小平衡，中位数由堆顶给出。

<strong>加分收尾：</strong>addNum O(log n)，findMedian O(1)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

支持持续加入整数，随时查询当前中位数，查询前至少有一个数。

原题：https://leetcode.cn/problems/find-median-from-data-stream/

#### 2. 解题步骤与正确性

步骤1：最大堆low保存较小一半，最小堆high保存较大一半。

步骤2：先按low堆顶分流，再平衡大小，使low等长或多1。

步骤3：两堆有序分界且大小平衡，中位数由堆顶给出。

#### 3. 示例演算

加入1、2后，两堆顶1与2，中位数1.5；再加入3，low多一个，堆顶2。

#### 4. Java 完整实现

```java
import java.util.*;

class MedianFinder {
    private final PriorityQueue<Integer> low=new PriorityQueue<>(Comparator.reverseOrder());
    private final PriorityQueue<Integer> high=new PriorityQueue<>();
    public MedianFinder() {}
    public void addNum(int num) {
        if(low.isEmpty() || num<=low.peek()) low.offer(num); else high.offer(num);
        if(low.size()>high.size()+1) high.offer(low.poll());
        if(high.size()>low.size()) low.offer(high.poll());
    }
    public double findMedian() {
        if(low.size()>high.size()) return low.peek();
        return ((long)low.peek()+high.peek())/2.0;
    }
}
```

#### 5. 复杂度与边界

时间与空间：addNum O(log n)，findMedian O(1)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>最大堆比较器避免用减法；偶数均值先转long，不能int加法溢出。
:::

:::followup
<strong>高频追问：</strong>为什么不能仅保留中间两个数？后续新数可能改变秩，需要维护两侧的有序边界。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    76, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch13$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q077$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 121 买卖股票的最佳时机（简单）$bagu_q$,
    $bagu_q$["扫描时维护此前最低买入价", "把今天作为卖出日，计算与最低价的差", "枚举所有卖出日取最大，利润至少为0"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>扫描时维护此前最低买入价。

1. <strong>关键步骤：</strong> 把今天作为卖出日，计算与最低价的差。
2. <strong>正确性依据：</strong> 枚举所有卖出日取最大，利润至少为0。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

只能先买后卖进行一次股票交易，求最大利润，允许不交易。

原题：https://leetcode.cn/problems/best-time-to-buy-and-sell-stock/

#### 2. 解题步骤与正确性

步骤1：扫描时维护此前最低买入价。

步骤2：把今天作为卖出日，计算与最低价的差。

步骤3：枚举所有卖出日取最大，利润至少为0。

#### 3. 示例演算

[7,1,5,3,6,4]：在1买、6卖，利润5；单调下降则返回0。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int maxProfit(int[] prices) {
        int min=Integer.MAX_VALUE,best=0;
        for(int p:prices) { min=Math.min(min,p); best=Math.max(best,p-min); }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能先卖后买；不要简单使用全局最大值减全局最小值而忽略先后关系。
:::

:::followup
<strong>高频追问：</strong>多次交易是同一题吗？不是，允许多次交易时需累积上升收益或用不同状态机。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    77, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch14$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q078$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 55 跳跃游戏（中等）$bagu_q$,
    $bagu_q$["维护已可达位置能扩展到的最远边界far", "若当前下标大于far则出现不可跨越断点", "否则用i+nums[i]更新far，只要覆盖末尾即可成功"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>维护已可达位置能扩展到的最远边界far。

1. <strong>关键步骤：</strong> 若当前下标大于far则出现不可跨越断点。
2. <strong>正确性依据：</strong> 否则用i+nums[i]更新far，只要覆盖末尾即可成功。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

nums[i]表示从i最多可向右跳的长度，判断能否到达末下标。

原题：https://leetcode.cn/problems/jump-game/

#### 2. 解题步骤与正确性

步骤1：维护已可达位置能扩展到的最远边界far。

步骤2：若当前下标大于far则出现不可跨越断点。

步骤3：否则用i+nums[i]更新far，只要覆盖末尾即可成功。

#### 3. 示例演算

[2,3,1,1,4]：从可达下标1把far扩到4为true；[3,2,1,0,4]在4前断开为false。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean canJump(int[] nums) {
        int far=0;
        for(int i=0;i<nums.length;i++) {
            if(i>far) return false;
            far=Math.max(far,i+nums[i]);
            if(far>=nums.length-1) return true;
        }
        return false;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>跳跃长度是上限，可选择更短跳；不能只沿当前最远落点单一路径走。
:::

:::followup
<strong>高频追问：</strong>nums=[0]为什么为true？起点已是终点，无需跳跃。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    78, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch14$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q079$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 45 跳跃游戏 II（中等）$bagu_q$,
    $bagu_q$["把一次跳跃能覆盖的下标段看成BFS一层", "扫描当前层所有可达位置，累积下一层最远边界", "到当前层end时才将步数加1并切到下一层，保证最少层数"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>把一次跳跃能覆盖的下标段看成BFS一层。

1. <strong>关键步骤：</strong> 扫描当前层所有可达位置，累积下一层最远边界。
2. <strong>正确性依据：</strong> 到当前层end时才将步数加1并切到下一层，保证最少层数。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

数组保证可到末尾，求到达末尾的最少跳跃次数。

原题：https://leetcode.cn/problems/jump-game-ii/

#### 2. 解题步骤与正确性

步骤1：把一次跳跃能覆盖的下标段看成BFS一层。

步骤2：扫描当前层所有可达位置，累积下一层最远边界。

步骤3：到当前层end时才将步数加1并切到下一层，保证最少层数。

#### 3. 示例演算

[2,3,1,1,4]：第一层覆盖1到2，其最远可达4，第二跳到终点，答案2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int jump(int[] nums) {
        int steps=0,end=0,far=0;
        for(int i=0;i<nums.length-1;i++) {
            far=Math.max(far,i+nums[i]);
            if(i==end) { steps++; end=far; }
        }
        return steps;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>循环只到n-2，终点无需再起跳；该贪心依赖题目保证可达。
:::

:::followup
<strong>高频追问：</strong>是否必须立刻选定落点？不必，只维护当前层与下一层范围即可得到最少次数。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    79, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch14$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q080$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 763 划分字母区间（中等）$bagu_q$,
    $bagu_q$["先记录每个字母最后出现位置", "扫描当前段，右边界扩到遇过字母的最远末次位置", "当前位置等于右边界时可安全切段，尽早切使段数最多"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>先记录每个字母最后出现位置。

1. <strong>关键步骤：</strong> 扫描当前段，右边界扩到遇过字母的最远末次位置。
2. <strong>正确性依据：</strong> 当前位置等于右边界时可安全切段，尽早切使段数最多。

<strong>加分收尾：</strong>O(n)；额外 O(1)，不计结果。
:::

:::explain-divider

#### 1. 题意与建模

把小写字母串切成尽可能多的段，要求每种字母只出现在一段中。

原题：https://leetcode.cn/problems/partition-labels/

#### 2. 解题步骤与正确性

步骤1：先记录每个字母最后出现位置。

步骤2：扫描当前段，右边界扩到遇过字母的最远末次位置。

步骤3：当前位置等于右边界时可安全切段，尽早切使段数最多。

#### 3. 示例演算

ababcbacadefegdehijhklij：第一段需延伸到a的最后位置8，最终长度为[9,7,8]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<Integer> partitionLabels(String s) {
        int[] last=new int[26];
        for(int i=0;i<s.length();i++) last[s.charAt(i)-'a']=i;
        List<Integer> ans=new ArrayList<>(); int start=0,end=0;
        for(int i=0;i<s.length();i++) {
            end=Math.max(end,last[s.charAt(i)-'a']);
            if(i==end) { ans.add(i-start+1); start=i+1; }
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)，不计结果。

:::pitfall
<strong>避坑提醒：</strong>不能按首次相邻重复来切；当前段所有出现过的字母最后位置都必须包含进来。
:::

:::followup
<strong>高频追问：</strong>为什么尽早切最优？到边界后左段字母不会再出现，延迟切只会合并本可独立的段。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    80, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch14$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q081$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 70 爬楼梯（简单）$bagu_q$,
    $bagu_q$["最后一步来自n-1阶或n-2阶", "两类方法互斥，所以f(n)=f(n-1)+f(n-2)", "从f(0)=1、f(1)=1开始，用两个变量滚动"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>最后一步来自n-1阶或n-2阶。

1. <strong>关键步骤：</strong> 两类方法互斥，所以f(n)=f(n-1)+f(n-2)。
2. <strong>正确性依据：</strong> 从f(0)=1、f(1)=1开始，用两个变量滚动。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

每次可爬1或2阶，求恰好到达n阶的方法数，n≥1。

原题：https://leetcode.cn/problems/climbing-stairs/

#### 2. 解题步骤与正确性

步骤1：最后一步来自n-1阶或n-2阶。

步骤2：两类方法互斥，所以f(n)=f(n-1)+f(n-2)。

步骤3：从f(0)=1、f(1)=1开始，用两个变量滚动。

#### 3. 示例演算

n=3：1+1+1、1+2、2+1，共3种。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int climbStairs(int n) {
        int a=1,b=1;
        for(int i=2;i<=n;i++) { int c=a+b; a=b; b=c; }
        return b;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>f(0)=1表示不走也是一种完成空目标的方法；本题n≤45可用int。
:::

:::followup
<strong>高频追问：</strong>为什么不乘2？前一阶与前两阶的方法数不同，只能按最后一步分类相加。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    81, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q082$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 118 杨辉三角（简单）$bagu_q$,
    $bagu_q$["逐行创建新列表", "每行首尾写1，内部位置j取上一行j-1与j之和", "依赖仅指向已经构造的上一行，所以按行递推即可"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>逐行创建新列表。

1. <strong>关键步骤：</strong> 每行首尾写1，内部位置j取上一行j-1与j之和。
2. <strong>正确性依据：</strong> 依赖仅指向已经构造的上一行，所以按行递推即可。

<strong>加分收尾：</strong>O(R²)；额外 O(R²)，主要为输出。
:::

:::explain-divider

#### 1. 题意与建模

生成杨辉三角前numRows行，每行两端为1，内部为上一行相邻两数之和。

原题：https://leetcode.cn/problems/pascals-triangle/

#### 2. 解题步骤与正确性

步骤1：逐行创建新列表。

步骤2：每行首尾写1，内部位置j取上一行j-1与j之和。

步骤3：依赖仅指向已经构造的上一行，所以按行递推即可。

#### 3. 示例演算

前5行为[1]、[1,1]、[1,2,1]、[1,3,3,1]、[1,4,6,4,1]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public List<List<Integer>> generate(int numRows) {
        List<List<Integer>> ans=new ArrayList<>();
        for(int i=0;i<numRows;i++) {
            List<Integer> row=new ArrayList<>();
            for(int j=0;j<=i;j++) row.add(j==0||j==i ? 1
                    :ans.get(i-1).get(j-1)+ans.get(i-1).get(j));
            ans.add(row);
        }
        return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(R²)；额外 O(R²)，主要为输出。

:::pitfall
<strong>避坑提醒：</strong>首尾必须单独处理，防止上一行访问越界；每行需要独立列表。
:::

:::followup
<strong>高频追问：</strong>只要第R行怎么省空间？用一个数组从右向左更新，避免覆盖上一行左邻值。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    82, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q083$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 198 打家劫舍（中等）$bagu_q$,
    $bagu_q$["处理第i间只有偷与不偷两种选择", "不偷取前i-1间最优，偷则取前i-2间最优加当前金额", "滚动保存前两项，每步覆盖全部合法方案"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>处理第i间只有偷与不偷两种选择。

1. <strong>关键步骤：</strong> 不偷取前i-1间最优，偷则取前i-2间最优加当前金额。
2. <strong>正确性依据：</strong> 滚动保存前两项，每步覆盖全部合法方案。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

不能选择相邻房屋，求可偷到的最大非负金额。

原题：https://leetcode.cn/problems/house-robber/

#### 2. 解题步骤与正确性

步骤1：处理第i间只有偷与不偷两种选择。

步骤2：不偷取前i-1间最优，偷则取前i-2间最优加当前金额。

步骤3：滚动保存前两项，每步覆盖全部合法方案。

#### 3. 示例演算

[2,7,9,3,1]：选下标0、2、4，金额2+9+1=12。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int rob(int[] nums) {
        int prev2=0,prev1=0;
        for(int x:nums) {
            int cur=Math.max(prev1,prev2+x); prev2=prev1; prev1=cur;
        }
        return prev1;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能把当前最优与当前金额直接相加，会选择相邻房屋；环形街道是另一题。
:::

:::followup
<strong>高频追问：</strong>为何无需记录具体选择？只求金额时，前两项最优值已包含未来转移所需全部信息。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    83, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q084$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 279 完全平方数（中等）$bagu_q$,
    $bagu_q$["dp[x]表示组成x的最少平方数个数，dp[0]=0", "枚举最后使用的平方j*j，尝试dp[x-j*j]+1", "所有平方正数都可重复使用，按金额从小到大计算"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp[x]表示组成x的最少平方数个数，dp[0]=0。

1. <strong>关键步骤：</strong> 枚举最后使用的平方j*j，尝试dp[x-j*j]+1。
2. <strong>正确性依据：</strong> 所有平方正数都可重复使用，按金额从小到大计算。

<strong>加分收尾：</strong>O(n√n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

将n写成若干完全平方数之和，求最少项数。

原题：https://leetcode.cn/problems/perfect-squares/

#### 2. 解题步骤与正确性

步骤1：dp[x]表示组成x的最少平方数个数，dp[0]=0。

步骤2：枚举最后使用的平方j*j，尝试dp[x-j*j]+1。

步骤3：所有平方正数都可重复使用，按金额从小到大计算。

#### 3. 示例演算

n=12：12=4+4+4，最少3项；n=13：9+4，最少2项。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int numSquares(int n) {
        int[] dp=new int[n+1];
        for(int x=1;x<=n;x++) {
            dp[x]=x;
            for(int j=1;j*j<=x;j++) dp[x]=Math.min(dp[x],dp[x-j*j]+1);
        }
        return dp[n];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n√n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>平方数是1、4、9等，不包括0作为有效选择；初始可用x个1作上界。
:::

:::followup
<strong>高频追问：</strong>可以BFS吗？把剩余和当状态，每次减一个平方，首次到0的层数即最少个数。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    84, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q085$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 322 零钱兑换（中等）$bagu_q$,
    $bagu_q$["dp[x]表示凑出金额x的最少枚数，0为0，其余先置不可达", "枚举最后一枚coin，更新dp[x-coin]+1", "金额从小到大，较小金额均已得到最优解"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp[x]表示凑出金额x的最少枚数，0为0，其余先置不可达。

1. <strong>关键步骤：</strong> 枚举最后一枚coin，更新dp[x-coin]+1。
2. <strong>正确性依据：</strong> 金额从小到大，较小金额均已得到最优解。

<strong>加分收尾：</strong>O(amount·硬币种类数)；额外 O(amount)。
:::

:::explain-divider

#### 1. 题意与建模

硬币面额均为正且可无限使用，凑出amount的最少枚数；无解返回-1。

原题：https://leetcode.cn/problems/coin-change/

#### 2. 解题步骤与正确性

步骤1：dp[x]表示凑出金额x的最少枚数，0为0，其余先置不可达。

步骤2：枚举最后一枚coin，更新dp[x-coin]+1。

步骤3：金额从小到大，较小金额均已得到最优解。

#### 3. 示例演算

coins=[1,2,5]，amount=11：dp[11]由dp[6]+1等转移，最优5+5+1，共3枚。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int coinChange(int[] coins,int amount) {
        int[] dp=new int[amount+1]; Arrays.fill(dp,amount+1); dp[0]=0;
        for(int x=1;x<=amount;x++) for(int c:coins)
            if(c<=x) dp[x]=Math.min(dp[x],dp[x-c]+1);
        return dp[amount]>amount ? -1 : dp[amount];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(amount·硬币种类数)；额外 O(amount)。

:::pitfall
<strong>避坑提醒：</strong>普通面额体系不能贪心，如[1,3,4]凑6时3+3优于4+1+1。
:::

:::followup
<strong>高频追问：</strong>为什么不先按面额降序一直拿？局部最大面额不保证给剩余金额留下最少枚数解。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    85, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q086$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 139 单词拆分（中等）$bagu_q$,
    $bagu_q$["dp[i]表示前i个字符可以合法拆分", "枚举词典单词w，若前缀dp[i-", "w"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp[i]表示前i个字符可以合法拆分。

1. <strong>关键步骤：</strong> 枚举词典单词w，若前缀dp[i-。
2. <strong>正确性依据：</strong> w。

<strong>加分收尾：</strong>O(n·Σ|w|)，总和遍历词典；额外 O(n)，不计输入。
:::

:::explain-divider

#### 1. 题意与建模

判断字符串能否完全拆成词典中的一个或多个单词，词典词可重复使用。

原题：https://leetcode.cn/problems/word-break/

#### 2. 解题步骤与正确性

步骤1：dp[i]表示前i个字符可以合法拆分。

步骤2：枚举词典单词w，若前缀dp[i-。

步骤3：w。

步骤4：]成立且当前位置以w结尾，则dp[i]成立。

步骤5：dp[0]=true提供空前缀起点。

#### 3. 示例演算

s=leetcode，dict=[leet,code]：dp[4]由leet成立，dp[8]接上code成立。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean wordBreak(String s,List<String> wordDict) {
        boolean[] dp=new boolean[s.length()+1]; dp[0]=true;
        for(int i=1;i<=s.length();i++) for(String w:wordDict) {
            int j=i-w.length();
            if(j>=0 && dp[j] && s.startsWith(w,j)) { dp[i]=true; break; }
        }
        return dp[s.length()];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n·Σ|w|)，总和遍历词典；额外 O(n)，不计输入。

:::pitfall
<strong>避坑提醒：</strong>必须覆盖整个字符串，不是找任意词出现；用startsWith偏移匹配避免生成大量临时子串。
:::

:::followup
<strong>高频追问：</strong>词典很大怎么优化？使用Trie沿输入扩展单词，或按词长筛选减少无效匹配。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    86, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q087$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 300 最长递增子序列（中等）$bagu_q$,
    $bagu_q$["tails[len-1]保存长度len递增子序列的最小末尾", "对每个x二分首个≥x的位置并替换；若无该位置则延长长度", "更小末尾更容易接上未来元素，因此可保留支配状态"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>tails[len-1]保存长度len递增子序列的最小末尾。

1. <strong>关键步骤：</strong> 对每个x二分首个≥x的位置并替换；若无该位置则延长长度。
2. <strong>正确性依据：</strong> 更小末尾更容易接上未来元素，因此可保留支配状态。

<strong>加分收尾：</strong>O(n log n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

返回最长严格递增子序列的长度，子序列不要求连续。

原题：https://leetcode.cn/problems/longest-increasing-subsequence/

#### 2. 解题步骤与正确性

步骤1：tails[len-1]保存长度len递增子序列的最小末尾。

步骤2：对每个x二分首个≥x的位置并替换；若无该位置则延长长度。

步骤3：更小末尾更容易接上未来元素，因此可保留支配状态。

#### 3. 示例演算

[10,9,2,5,3,7,101,18]：tails最终可为[2,3,7,18]，长度4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int lengthOfLIS(int[] nums) {
        int[] tails=new int[nums.length]; int size=0;
        for(int x:nums) {
            int l=0,r=size;
            while(l<r) { int m=l+(r-l)/2; if(tails[m]<x) l=m+1; else r=m; }
            tails[l]=x; if(l==size) size++;
        }
        return size;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n log n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>严格递增要求找首个≥x，而非>x；tails数组本身不保证是原数组的一条实际子序列。
:::

:::followup
<strong>高频追问：</strong>如何恢复具体序列？记录每个位置的前驱与每种长度的末尾下标，最后从最长末尾回溯。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    87, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q088$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 152 乘积最大子数组（中等）$bagu_q$,
    $bagu_q$["同时维护以当前位置结尾的最大积hi与最小积lo", "新数x可能单独开始，也可乘旧hi或旧lo", "负数会交换大小，必须用旧状态同时算出两项，再更新全局答案"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>同时维护以当前位置结尾的最大积hi与最小积lo。

1. <strong>关键步骤：</strong> 新数x可能单独开始，也可乘旧hi或旧lo。
2. <strong>正确性依据：</strong> 负数会交换大小，必须用旧状态同时算出两项，再更新全局答案。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

求至少含一个元素的连续子数组的最大乘积。

原题：https://leetcode.cn/problems/maximum-product-subarray/

#### 2. 解题步骤与正确性

步骤1：同时维护以当前位置结尾的最大积hi与最小积lo。

步骤2：新数x可能单独开始，也可乘旧hi或旧lo。

步骤3：负数会交换大小，必须用旧状态同时算出两项，再更新全局答案。

#### 3. 示例演算

[2,3,-2,4]：最大积6；[-2,3,-4]中旧最小负积乘负数得到24。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int maxProduct(int[] nums) {
        int hi=nums[0],lo=nums[0],best=nums[0];
        for(int i=1;i<nums.length;i++) {
            int x=nums[i],a=hi*x,b=lo*x;
            hi=Math.max(x,Math.max(a,b)); lo=Math.min(x,Math.min(a,b));
            best=Math.max(best,hi);
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>只记录最大积会丢失未来翻正的负积；先保存旧hi与lo，不能一项覆盖后再算另一项。
:::

:::followup
<strong>高频追问：</strong>遇0如何重启？max/min候选中含x自身，因此0自然截断旧乘积。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    88, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q089$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 416 分割等和子集（中等）$bagu_q$,
    $bagu_q$["总和为奇数立即失败，否则目标为sum/2", "dp[s]表示能否用已处理元素凑出s", "每个数只使用一次，金额从目标倒序更新，避免同一轮重复选当前数"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>总和为奇数立即失败，否则目标为sum/2。

1. <strong>关键步骤：</strong> dp[s]表示能否用已处理元素凑出s。
2. <strong>正确性依据：</strong> 每个数只使用一次，金额从目标倒序更新，避免同一轮重复选当前数。

<strong>加分收尾：</strong>O(n·sum)；额外 O(sum)，实际目标为sum/2。
:::

:::explain-divider

#### 1. 题意与建模

正整数数组能否分成两个元素不重复使用、总和相等的子集。

原题：https://leetcode.cn/problems/partition-equal-subset-sum/

#### 2. 解题步骤与正确性

步骤1：总和为奇数立即失败，否则目标为sum/2。

步骤2：dp[s]表示能否用已处理元素凑出s。

步骤3：每个数只使用一次，金额从目标倒序更新，避免同一轮重复选当前数。

#### 3. 示例演算

[1,5,11,5]总和22，目标11，单独11与其余1+5+5相等，为true。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public boolean canPartition(int[] nums) {
        int sum=0; for(int x:nums) sum+=x;
        if((sum&1)==1) return false;
        int target=sum/2; boolean[] dp=new boolean[target+1]; dp[0]=true;
        for(int x:nums) for(int s=target;s>=x;s--) dp[s] |= dp[s-x];
        return dp[target];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n·sum)；额外 O(sum)，实际目标为sum/2。

:::pitfall
<strong>避坑提醒：</strong>必须倒序；正序会把0/1背包变成可无限重复使用的完全背包。
:::

:::followup
<strong>高频追问：</strong>为什么找到一半就够？所有元素总和固定，未选元素自然组成另一半。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    89, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q090$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 32 最长有效括号（困难）$bagu_q$,
    $bagu_q$["栈底保存当前无效分割点下标，初始为-1", "左括号压下标；右括号先弹出，若栈空则重设分割点", "栈非空时当前位置减栈顶，得到以当前点结尾的最长合法长度"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>栈底保存当前无效分割点下标，初始为-1。

1. <strong>关键步骤：</strong> 左括号压下标；右括号先弹出，若栈空则重设分割点。
2. <strong>正确性依据：</strong> 栈非空时当前位置减栈顶，得到以当前点结尾的最长合法长度。

<strong>加分收尾：</strong>O(n)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

字符串只含左右括号，求最长连续合法括号子串长度。

原题：https://leetcode.cn/problems/longest-valid-parentheses/

#### 2. 解题步骤与正确性

步骤1：栈底保存当前无效分割点下标，初始为-1。

步骤2：左括号压下标；右括号先弹出，若栈空则重设分割点。

步骤3：栈非空时当前位置减栈顶，得到以当前点结尾的最长合法长度。

#### 3. 示例演算

s=)()())：首个)把分割点改为0，下标4结束的合法段()()长度4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int longestValidParentheses(String s) {
        Deque<Integer> stack=new ArrayDeque<>(); stack.push(-1); int best=0;
        for(int i=0;i<s.length();i++) {
            if(s.charAt(i)=='(') stack.push(i);
            else {
                stack.pop();
                if(stack.isEmpty()) stack.push(i);
                else best=Math.max(best,i-stack.peek());
            }
        }
        return best;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>求的是连续子串，不是能配对的括号总数；弹空后要压当前右括号作为新边界。
:::

:::followup
<strong>高频追问：</strong>为什么减栈顶能得长度？栈顶是最后一个尚未匹配的左括号或无效分割点，其后到当前都已闭合。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    90, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch15$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q091$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 62 不同路径（中等）$bagu_q$,
    $bagu_q$["到(i,j)最后一步只可能从上方或左方来", "第一行和第一列均只有1条路径", "一维dp中旧dp[j]是上方，新dp[j-1]是左方，按列正序相加"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>到(i,j)最后一步只可能从上方或左方来。

1. <strong>关键步骤：</strong> 第一行和第一列均只有1条路径。
2. <strong>正确性依据：</strong> 一维dp中旧dp[j]是上方，新dp[j-1]是左方，按列正序相加。

<strong>加分收尾：</strong>O(mn)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

m×n网格从左上到右下，只能向右或向下，求不同路径数。

原题：https://leetcode.cn/problems/unique-paths/

#### 2. 解题步骤与正确性

步骤1：到(i,j)最后一步只可能从上方或左方来。

步骤2：第一行和第一列均只有1条路径。

步骤3：一维dp中旧dp[j]是上方，新dp[j-1]是左方，按列正序相加。

#### 3. 示例演算

m=3,n=7：逐行累加后末列得到28。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int uniquePaths(int m,int n) {
        int[] dp=new int[n]; Arrays.fill(dp,1);
        for(int i=1;i<m;i++) for(int j=1;j<n;j++) dp[j]+=dp[j-1];
        return dp[n-1];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>不能使用对角线移动；本题保证答案不超过32位有符号整数。
:::

:::followup
<strong>高频追问：</strong>有障碍怎么办？遇障碍把当前dp[j]置0，其余格仍按上方加左方更新。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    91, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch16$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q092$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 64 最小路径和（中等）$bagu_q$,
    $bagu_q$["dp[j]表示当前处理行到第j列的最小路径和", "每格取上方旧dp[j]与左方新dp[j-1]较小者，再加本格值", "首行只能从左来，首列只能从上来，起点单独初始化"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp[j]表示当前处理行到第j列的最小路径和。

1. <strong>关键步骤：</strong> 每格取上方旧dp[j]与左方新dp[j-1]较小者，再加本格值。
2. <strong>正确性依据：</strong> 首行只能从左来，首列只能从上来，起点单独初始化。

<strong>加分收尾：</strong>O(mn)；额外 O(n)。
:::

:::explain-divider

#### 1. 题意与建模

非负网格从左上到右下，只能向右或向下，求路径数值总和的最小值。

原题：https://leetcode.cn/problems/minimum-path-sum/

#### 2. 解题步骤与正确性

步骤1：dp[j]表示当前处理行到第j列的最小路径和。

步骤2：每格取上方旧dp[j]与左方新dp[j-1]较小者，再加本格值。

步骤3：首行只能从左来，首列只能从上来，起点单独初始化。

#### 3. 示例演算

[[1,3,1],[1,5,1],[4,2,1]]：沿1→3→1→1→1，总和7。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int minPathSum(int[][] grid) {
        int[] dp=new int[grid[0].length];
        for(int i=0;i<grid.length;i++) for(int j=0;j<dp.length;j++) {
            if(i==0 && j==0) dp[j]=grid[i][j];
            else if(i==0) dp[j]=dp[j-1]+grid[i][j];
            else if(j==0) dp[j]+=grid[i][j];
            else dp[j]=Math.min(dp[j],dp[j-1])+grid[i][j];
        }
        return dp[dp.length-1];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(n)。

:::pitfall
<strong>避坑提醒：</strong>先处理边界，不能用默认0参与不可达方向的最小值比较。
:::

:::followup
<strong>高频追问：</strong>能原地做吗？可以把最优和直接写回grid，但会修改输入，额外空间降为 O(1)。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    92, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch16$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q093$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 5 最长回文子串（中等）$bagu_q$,
    $bagu_q$["每个位置分别作为奇数回文中心和偶数回文左中心", "左右字符相等就同时向外扩展", "每个回文都有这两类中心之一，枚举中心不会遗漏最优解"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>每个位置分别作为奇数回文中心和偶数回文左中心。

1. <strong>关键步骤：</strong> 左右字符相等就同时向外扩展。
2. <strong>正确性依据：</strong> 每个回文都有这两类中心之一，枚举中心不会遗漏最优解。

<strong>加分收尾：</strong>O(n²)；额外 O(1)，不计返回字符串。
:::

:::explain-divider

#### 1. 题意与建模

返回字符串的最长连续回文子串，多个答案时返回任意一个。

原题：https://leetcode.cn/problems/longest-palindromic-substring/

#### 2. 解题步骤与正确性

步骤1：每个位置分别作为奇数回文中心和偶数回文左中心。

步骤2：左右字符相等就同时向外扩展。

步骤3：每个回文都有这两类中心之一，枚举中心不会遗漏最优解。

#### 3. 示例演算

babad：以a为中心扩出bab，或以第二个b为中心扩出aba，长度均为3。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public String longestPalindrome(String s) {
        int start=0,best=0;
        for(int i=0;i<s.length();i++) for(int shift=0;shift<2;shift++) {
            int l=i,r=i+shift;
            while(l>=0 && r<s.length() && s.charAt(l)==s.charAt(r)) { l--; r++; }
            int len=r-l-1; if(len>best) { best=len; start=l+1; }
        }
        return s.substring(start,start+best);
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n²)；额外 O(1)，不计返回字符串。

:::pitfall
<strong>避坑提醒：</strong>偶数中心也要检查，如cbbd中的bb；是连续子串而不是回文子序列。
:::

:::followup
<strong>高频追问：</strong>如何线性实现？Manacher用对称中心复用已知回文半径，但边界实现更复杂。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    93, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch16$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q094$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 1143 最长公共子序列（中等）$bagu_q$,
    $bagu_q$["dp[i][j]表示两个前缀的LCS长度", "末字符相同则由dp[i-1][j-1]+1得到", "否则至少舍弃一方末字符，取上方与左方最大值"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp[i][j]表示两个前缀的LCS长度。

1. <strong>关键步骤：</strong> 末字符相同则由dp[i-1][j-1]+1得到。
2. <strong>正确性依据：</strong> 否则至少舍弃一方末字符，取上方与左方最大值。

<strong>加分收尾：</strong>O(mn)；额外 O(mn)。
:::

:::explain-divider

#### 1. 题意与建模

返回两个字符串最长公共子序列长度，字符保持原顺序但可不连续。

原题：https://leetcode.cn/problems/longest-common-subsequence/

#### 2. 解题步骤与正确性

步骤1：dp[i][j]表示两个前缀的LCS长度。

步骤2：末字符相同则由dp[i-1][j-1]+1得到。

步骤3：否则至少舍弃一方末字符，取上方与左方最大值。

#### 3. 示例演算

abcde与ace：依次匹配a、c、e，长度3，中间b和d可跳过。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int longestCommonSubsequence(String a,String b) {
        int m=a.length(),n=b.length(); int[][] dp=new int[m+1][n+1];
        for(int i=1;i<=m;i++) for(int j=1;j<=n;j++) {
            if(a.charAt(i-1)==b.charAt(j-1)) dp[i][j]=dp[i-1][j-1]+1;
            else dp[i][j]=Math.max(dp[i-1][j],dp[i][j-1]);
        }
        return dp[m][n];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(mn)。

:::pitfall
<strong>避坑提醒：</strong>不能在末字符不同时直接把对角值加1；子序列与公共子串转移不同。
:::

:::followup
<strong>高频追问：</strong>如何压成一维？保存更新前的左上角旧值，当前dp[j]为上方、dp[j-1]为左方。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    94, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch16$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q095$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 72 编辑距离（中等）$bagu_q$,
    $bagu_q$["dp[i][j]表示把word1前i个字符转为word2前j个的最小代价", "字符相同直接继承左上角", "不同时取删除、插入、替换三种代价的最小值再加1；空前缀初始化为长度"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>dp[i][j]表示把word1前i个字符转为word2前j个的最小代价。

1. <strong>关键步骤：</strong> 字符相同直接继承左上角。
2. <strong>正确性依据：</strong> 不同时取删除、插入、替换三种代价的最小值再加1；空前缀初始化为长度。

<strong>加分收尾：</strong>O(mn)；额外 O(mn)。
:::

:::explain-divider

#### 1. 题意与建模

把word1变成word2，允许插入、删除、替换一个字符，求最少操作次数。

原题：https://leetcode.cn/problems/edit-distance/

#### 2. 解题步骤与正确性

步骤1：dp[i][j]表示把word1前i个字符转为word2前j个的最小代价。

步骤2：字符相同直接继承左上角。

步骤3：不同时取删除、插入、替换三种代价的最小值再加1；空前缀初始化为长度。

#### 3. 示例演算

horse→ros：可替换h为r、删除多余r、删除e，共3步。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int minDistance(String a,String b) {
        int m=a.length(),n=b.length(); int[][] dp=new int[m+1][n+1];
        for(int i=0;i<=m;i++) dp[i][0]=i;
        for(int j=0;j<=n;j++) dp[0][j]=j;
        for(int i=1;i<=m;i++) for(int j=1;j<=n;j++) {
            if(a.charAt(i-1)==b.charAt(j-1)) dp[i][j]=dp[i-1][j-1];
            else dp[i][j]=1+Math.min(dp[i-1][j-1],Math.min(dp[i-1][j],dp[i][j-1]));
        }
        return dp[m][n];
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(mn)；额外 O(mn)。

:::pitfall
<strong>避坑提醒：</strong>行列表示的转换方向要固定；dp[i-1][j]对应删除源字符，不是交换字符。
:::

:::followup
<strong>高频追问：</strong>允许相邻字符交换吗？本题不允许；允许交换属于另一种编辑距离模型。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    95, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch16$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q096$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 136 只出现一次的数字（简单）$bagu_q$,
    $bagu_q$["全部元素做按位异或", "相同数异或为0，0与任意数异或为该数", "异或满足交换结合律，所以重复项彼此抵消，剩下唯一项"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>全部元素做按位异或。

1. <strong>关键步骤：</strong> 相同数异或为0，0与任意数异或为该数。
2. <strong>正确性依据：</strong> 异或满足交换结合律，所以重复项彼此抵消，剩下唯一项。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

除一个元素只出现一次外，其余元素恰好出现两次，返回唯一元素。

原题：https://leetcode.cn/problems/single-number/

#### 2. 解题步骤与正确性

步骤1：全部元素做按位异或。

步骤2：相同数异或为0，0与任意数异或为该数。

步骤3：异或满足交换结合律，所以重复项彼此抵消，剩下唯一项。

#### 3. 示例演算

[4,1,2,1,2]：1和1、2和2各抵消，结果4。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int singleNumber(int[] nums) {
        int ans=0; for(int x:nums) ans^=x; return ans;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>依赖其他元素恰好出现两次；出现三次或有两个唯一值时需换算法。
:::

:::followup
<strong>高频追问：</strong>负数可以吗？可以，按补码位模式异或，同样满足自反抵消。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    96, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch17$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q097$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 169 多数元素（简单）$bagu_q$,
    $bagu_q$["摩尔投票维护候选candidate与净票数count", "同候选加票，不同则抵消，票归零换候选", "多数元素比其余总数还多，任意异类抵消后仍最终胜出"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>摩尔投票维护候选candidate与净票数count。

1. <strong>关键步骤：</strong> 同候选加票，不同则抵消，票归零换候选。
2. <strong>正确性依据：</strong> 多数元素比其余总数还多，任意异类抵消后仍最终胜出。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

返回出现次数严格超过n/2的元素，题目保证它存在。

原题：https://leetcode.cn/problems/majority-element/

#### 2. 解题步骤与正确性

步骤1：摩尔投票维护候选candidate与净票数count。

步骤2：同候选加票，不同则抵消，票归零换候选。

步骤3：多数元素比其余总数还多，任意异类抵消后仍最终胜出。

#### 3. 示例演算

[2,2,1,1,1,2,2]：不同值互相抵消后，候选最终保留2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int majorityElement(int[] nums) {
        int candidate=0,count=0;
        for(int x:nums) {
            if(count==0) candidate=x;
            count += x==candidate ? 1 : -1;
        }
        return candidate;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>只在保证多数元素存在时可直接返回；否则还需第二遍统计候选是否真的过半。
:::

:::followup
<strong>高频追问：</strong>为什么不需真正删除元素？count就是当前抵消后剩余同类元素数量的压缩表示。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    97, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch17$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q098$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$LC 75 颜色分类（中等）$bagu_q$,
    $bagu_q$["维护[0,lo)全0、[lo,i)全1、(hi,n)全2", "遇0与lo交换后同时推进，遇1直接推进", "遇2换到hi并缩右界，但i不推进，因为换来的值尚未检查"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>维护[0,lo)全0、[lo,i)全1、(hi,n)全2。

1. <strong>关键步骤：</strong> 遇0与lo交换后同时推进，遇1直接推进。
2. <strong>正确性依据：</strong> 遇2换到hi并缩右界，但i不推进，因为换来的值尚未检查。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

仅含0、1、2的数组原地排序，要求一趟扫描且常数空间。

原题：https://leetcode.cn/problems/sort-colors/

#### 2. 解题步骤与正确性

步骤1：维护[0,lo)全0、[lo,i)全1、(hi,n)全2。

步骤2：遇0与lo交换后同时推进，遇1直接推进。

步骤3：遇2换到hi并缩右界，但i不推进，因为换来的值尚未检查。

#### 3. 示例演算

[2,0,2,1,1,0]逐步把0归左、2归右，最终[0,0,1,1,2,2]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void sortColors(int[] nums) {
        int lo=0,i=0,hi=nums.length-1;
        while(i<=hi) {
            if(nums[i]==0) { swap(nums,i,lo); i++; lo++; }
            else if(nums[i]==2) { swap(nums,i,hi); hi--; }
            else i++;
        }
    }
    private void swap(int[] a,int i,int j) { int t=a[i]; a[i]=a[j]; a[j]=t; }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>遇2交换后不能立刻i++，否则可能跳过从尾部换来的0。
:::

:::followup
<strong>高频追问：</strong>为什么换0后可同时推进？lo到i之间已经全是1，换回当前位置的值已知应属中段。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    98, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch17$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q099$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 31 下一个排列（中等）$bagu_q$,
    $bagu_q$["从右向左找第一个上升点i，使a[i]<a[i+1]", "在非递增后缀中从右找首个大于a[i]的值并交换", "将后缀反转为升序，使增幅最小；无上升点则整体反转"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>从右向左找第一个上升点i，使a[i]<a[i+1]。

1. <strong>关键步骤：</strong> 在非递增后缀中从右找首个大于a[i]的值并交换。
2. <strong>正确性依据：</strong> 将后缀反转为升序，使增幅最小；无上升点则整体反转。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

原地改成字典序紧邻的下一个排列；若已最大则改成升序最小排列。

原题：https://leetcode.cn/problems/next-permutation/

#### 2. 解题步骤与正确性

步骤1：从右向左找第一个上升点i，使a[i]<a[i+1]。

步骤2：在非递增后缀中从右找首个大于a[i]的值并交换。

步骤3：将后缀反转为升序，使增幅最小；无上升点则整体反转。

#### 3. 示例演算

[1,3,2]：上升点1，后缀从右找2交换成[2,3,1]，反转后缀得[2,1,3]。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public void nextPermutation(int[] a) {
        int i=a.length-2;
        while(i>=0 && a[i]>=a[i+1]) i--;
        if(i>=0) {
            int j=a.length-1; while(a[j]<=a[i]) j--;
            swap(a,i,j);
        }
        for(int l=i+1,r=a.length-1;l<r;l++,r--) swap(a,l,r);
    }
    private void swap(int[] a,int i,int j) { int t=a[i]; a[i]=a[j]; a[j]=t; }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>不能随便与后缀最大值交换；应选刚好更大的值，再让后缀最小。
:::

:::followup
<strong>高频追问：</strong>为什么后缀一定非递增？i是最靠右的上升点，其右边已不存在相邻上升。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    99, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch17$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();
INSERT INTO kb_question (
    module_id, chapter_id, code, priority, title,
    hints_json, answer_md, images_json, has_table, has_code,
    sort_order, is_deleted, updated_at
)
SELECT
    m.id, c.id,
    $bagu_q$Q100$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$LC 287 寻找重复数（中等）$bagu_q$,
    $bagu_q$["把下标到nums[下标]视为函数图的下一条边", "从0出发使用Floyd快慢指针找环内相遇", "重置一指针到0，同速前进到环入口，其值就是重复数"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>把下标到nums[下标]视为函数图的下一条边。

1. <strong>关键步骤：</strong> 从0出发使用Floyd快慢指针找环内相遇。
2. <strong>正确性依据：</strong> 重置一指针到0，同速前进到环入口，其值就是重复数。

<strong>加分收尾：</strong>O(n)；额外 O(1)。
:::

:::explain-divider

#### 1. 题意与建模

n+1个整数均在[1,n]，恰有一个值重复，可重复多次；不改数组且常数空间找该值。

原题：https://leetcode.cn/problems/find-the-duplicate-number/

#### 2. 解题步骤与正确性

步骤1：把下标到nums[下标]视为函数图的下一条边。

步骤2：从0出发使用Floyd快慢指针找环内相遇。

步骤3：重置一指针到0，同速前进到环入口，其值就是重复数。

#### 3. 示例演算

[1,3,4,2,2]形成0→1→3→2→4→2，入口为2，因此重复值2。

#### 4. Java 完整实现

```java
import java.util.*;

class Solution {
    public int findDuplicate(int[] nums) {
        int slow=0,fast=0;
        do { slow=nums[slow]; fast=nums[nums[fast]]; } while(slow!=fast);
        int p=0;
        while(p!=slow) { p=nums[p]; slow=nums[slow]; }
        return p;
    }
}
```

#### 5. 复杂度与边界

时间与空间：O(n)；额外 O(1)。

:::pitfall
<strong>避坑提醒：</strong>值域[1,n]保证可作下标且0不在环中；不能原地标记或排序，因为不允许修改数组。
:::

:::followup
<strong>高频追问：</strong>环入口为何代表重复值？入口有来自环外和环内的不同前驱下标，两者都指向同一数值。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    100, FALSE, NOW()
FROM kb_module m
JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$11-leetcode-ch17$bagu_q$
WHERE m.slug = $bagu_q$11-leetcode$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    chapter_id = EXCLUDED.chapter_id,
    priority = EXCLUDED.priority,
    title = EXCLUDED.title,
    hints_json = EXCLUDED.hints_json,
    answer_md = EXCLUDED.answer_md,
    images_json = EXCLUDED.images_json,
    has_table = EXCLUDED.has_table,
    has_code = EXCLUDED.has_code,
    sort_order = EXCLUDED.sort_order,
    is_deleted = FALSE,
    updated_at = NOW();

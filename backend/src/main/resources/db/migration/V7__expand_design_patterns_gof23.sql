-- ============================================================================
-- V7: 扩充《设计模式》至 GoF 23 种设计模式全量口径（4 篇 · 27 道双区题目）
-- 自动由 scripts/generate_v7_design_patterns_migration.py 生成，全脚本幂等
-- ============================================================================

-- 1. 两阶段安全原地改名旧 Q03~Q15 -> 新题号，保留 kb_question.id、进度、收藏与动画绑定
DO $$
DECLARE
    v_mod_id BIGINT;
BEGIN
    SELECT id INTO v_mod_id FROM kb_module WHERE slug = '07-design-patterns';
    IF v_mod_id IS NOT NULL
       AND EXISTS (SELECT 1 FROM kb_question WHERE module_id = v_mod_id AND code = 'Q15')
       AND NOT EXISTS (SELECT 1 FROM kb_question WHERE module_id = v_mod_id AND code = 'Q27') THEN
        UPDATE kb_question
        SET code = CASE code WHEN 'Q03' THEN 'TMP_Q03' WHEN 'Q04' THEN 'TMP_Q04' WHEN 'Q05' THEN 'TMP_Q05' WHEN 'Q06' THEN 'TMP_Q06' WHEN 'Q07' THEN 'TMP_Q07' WHEN 'Q08' THEN 'TMP_Q08' WHEN 'Q09' THEN 'TMP_Q09' WHEN 'Q10' THEN 'TMP_Q10' WHEN 'Q11' THEN 'TMP_Q11' WHEN 'Q12' THEN 'TMP_Q12' WHEN 'Q13' THEN 'TMP_Q13' WHEN 'Q14' THEN 'TMP_Q14' WHEN 'Q15' THEN 'TMP_Q15' ELSE code END,
            updated_at = NOW()
        WHERE module_id = v_mod_id
          AND code IN ('Q03', 'Q04', 'Q05', 'Q06', 'Q07', 'Q08', 'Q09', 'Q10', 'Q11', 'Q12', 'Q13', 'Q14', 'Q15');

        UPDATE kb_question
        SET code = CASE code WHEN 'TMP_Q03' THEN 'Q04' WHEN 'TMP_Q04' THEN 'Q06' WHEN 'TMP_Q05' THEN 'Q09' WHEN 'TMP_Q06' THEN 'Q12' WHEN 'TMP_Q07' THEN 'Q13' WHEN 'TMP_Q08' THEN 'Q14' WHEN 'TMP_Q09' THEN 'Q15' WHEN 'TMP_Q10' THEN 'Q16' WHEN 'TMP_Q11' THEN 'Q17' WHEN 'TMP_Q12' THEN 'Q24' WHEN 'TMP_Q13' THEN 'Q25' WHEN 'TMP_Q14' THEN 'Q26' WHEN 'TMP_Q15' THEN 'Q27' ELSE code END,
            updated_at = NOW()
        WHERE module_id = v_mod_id
          AND code IN ('TMP_Q03', 'TMP_Q04', 'TMP_Q05', 'TMP_Q06', 'TMP_Q07', 'TMP_Q08', 'TMP_Q09', 'TMP_Q10', 'TMP_Q11', 'TMP_Q12', 'TMP_Q13', 'TMP_Q14', 'TMP_Q15');
    END IF;
END $$;

-- ---------------- 模块 07: 设计模式 ----------------
INSERT INTO kb_module (slug, title, full_title, icon, description, sprint_guide, sort_order, updated_at)
VALUES (
    $bagu_q$07-design-patterns$bagu_q$, $bagu_q$设计模式$bagu_q$, $bagu_q$07 设计模式面试复习笔记$bagu_q$,
    $bagu_q$shapes$bagu_q$, $bagu_q$严格按 GoF 23 种设计模式口径全量梳理：5 种创建型 + 7 种结构型 + 11 种行为型，并附 4 篇面试高频易混淆模式对比专章。每题均按“面试标准回答（30~90 秒口述）→ 原理详细讲解（核心机制 / 精简代码 / 框架应用 / 避坑追问）”双区结构编写。$bagu_q$,
    $bagu_q$全卷共 27 题：P0 必背 5 题  |  P1 高频 15 题  |  P2 了解 7 题。考前冲刺请优先通刷红标【P0 必背】题目的青绿口述卡片。$bagu_q$, 7, NOW()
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
SELECT id, $bagu_q$07-design-patterns-ch1$bagu_q$, $bagu_q$第一篇：创建型模式（5 种）—— 解决“对象怎么造”$bagu_q$, 1
FROM kb_module WHERE slug = $bagu_q$07-design-patterns$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$07-design-patterns-ch2$bagu_q$, $bagu_q$第二篇：结构型模式（7 种）—— 解决“类与对象怎么组合”$bagu_q$, 2
FROM kb_module WHERE slug = $bagu_q$07-design-patterns$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$07-design-patterns-ch3$bagu_q$, $bagu_q$第三篇：行为型模式（11 种）—— 解决“对象间怎么协作与职责分配”$bagu_q$, 3
FROM kb_module WHERE slug = $bagu_q$07-design-patterns$bagu_q$
ON CONFLICT (module_id, code) DO UPDATE SET
    title = EXCLUDED.title,
    sort_order = EXCLUDED.sort_order;
INSERT INTO kb_chapter (module_id, code, title, sort_order)
SELECT id, $bagu_q$07-design-patterns-ch4$bagu_q$, $bagu_q$第四篇：面试高频易混淆模式对比专章$bagu_q$, 4
FROM kb_module WHERE slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q01$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$单例模式（Singleton）：核心思想、4 种经典写法与线程安全？$bagu_q$,
    $bagu_q$["实现与饿汉式", "DCL 双重检查锁", "静态内部类", "枚举单例"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>单例模式确保一个类在约定范围（同一定义类加载器）内仅提供一个实例，并暴露全局访问点。

1. <strong>实现与饿汉式：</strong> 私有化构造；饿汉式在类初始化时创建实例，由 JVM 保障并发安全，但并非按需延迟创建。
2. <strong>DCL 双重检查锁：</strong> 加锁前后两次判空兼顾性能与懒加载，引用须加 `volatile` 防止重排并安全发布。
3. <strong>静态内部类：</strong> 首次访问才触发内部类初始化，依托 JVM 初始化锁实现按需创建，避免每次调用显式加锁。
4. <strong>枚举单例：</strong> 由语言与序列化机制维护常量唯一，原生免疫反射和反序列化破坏。

<strong>加分收尾：</strong>普通单例需注意反射（构造器判空）、反序列化（`readResolve()`）及不同定义类加载器边界；GoF 单例是同一类加载器内唯一，Spring 单例是同一 IoC 容器内同 Bean 名称唯一。
:::

:::explain-divider

#### 1. 核心思想与三要素

单例模式保证一个类在约定范围（通常是同一个定义类加载器）内仅有一个实例，并提供全局访问点。对于全局配置中心、线程池管理器、数据库连接池等重资源组件，可避免重复创建带来的资源浪费与状态不一致。

- <strong>私有构造：</strong>将构造方法设为 `private`，禁止外部直接 `new`。
- <strong>内部持有：</strong>在类内部持有自身的静态唯一实例。
- <strong>全局入口：</strong>对外暴露 `public static` 获取方法返回该实例。

#### 2. 四种经典手写实现

<strong>饿汉式</strong>在类初始化阶段即完成实例化，由 JVM 保证初始化过程线程安全，写法简单，但不属于按需延迟创建，未使用时也会提前占用内存。

```java
public class HungrySingleton {
    private static final HungrySingleton INSTANCE = new HungrySingleton();
    private HungrySingleton() {}
    public static HungrySingleton getInstance() {
        return INSTANCE;
    }
}
```

<strong>双重检查锁（DCL）</strong>兼顾懒加载、线程安全与高并发性能，是面试手写频率最高的写法，其中 `volatile` 关键字不可或缺。

```java
public class DclSingleton {
    // 必须加 volatile，防止指令重排拿到半初始化对象
    private static volatile DclSingleton instance;
 
    private DclSingleton() {}
 
    public static DclSingleton getInstance() {
        if (instance == null) {                  // 第一次检查：避免已创建后每次抢锁
            synchronized (DclSingleton.class) {
                if (instance == null) {          // 第二次检查：防止多线程并发重复创建
                    instance = new DclSingleton();
                }
            }
        }
        return instance;
    }
}
```

<strong>静态内部类</strong>是工程中推荐的懒加载写法：外部类加载时不会触发内部类初始化，首次调用 `getInstance()` 时才初始化 `Holder`，依托 JVM 类初始化锁保证并发安全，避免每次访问显式加锁。

```java
public class InnerClassSingleton {
    private InnerClassSingleton() {}
 
    private static class Holder {
        private static final InnerClassSingleton INSTANCE = new InnerClassSingleton();
    }
 
    public static InnerClassSingleton getInstance() {
        return Holder.INSTANCE;
    }
}
```

<strong>枚举单例</strong>是《Effective Java》最推崇的写法，代码极简、天然线程安全，且 JDK 底层禁止反射实例化枚举并天然免疫反序列化破坏。

```java
public enum EnumSingleton {
    INSTANCE;
    public void doSomething() {
        // 执行业务
    }
}
```

:::pitfall
<strong>避坑提醒：</strong>若遗漏 DCL 中的 `volatile`，`new DclSingleton()` 会被拆分为“分配内存 -> 初始化对象 -> 赋值引用”三步；一旦重排为“分配内存 -> 赋值引用 -> 初始化”，另一线程在首次判空时发现引用非空，就会直接返回尚未初始化的半成品对象。
:::

:::followup
<strong>高频追问：</strong>如何防止单例被破坏？反射攻击可在私有构造器中判断实例是否已存在并抛异常拦截；反序列化可在类中定义 `readResolve()` 方法直接返回已有实例；或者直接使用枚举单例，由语言规范和序列化机制保障常量唯一。此外，Spring 单例 Bean 与 GoF 单例的区别在于作用域：GoF 是同一定义类加载器内唯一，Spring 是同一个 IoC 容器内同 Bean 名称唯一；若存在多个类加载器、反射强行调用或未处理 `readResolve()` 的反序列化，普通单例仍可能产生多实例。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    1, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch1$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q02$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$工厂方法模式（Factory Method）：如何实现创建解耦？与简单工厂的区别？$bagu_q$,
    $bagu_q$["核心角色", "对比简单工厂", "代价与适用场景"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>工厂方法模式定义一个用于创建对象的抽象工厂接口，将具体产品的实例化延迟到子类工厂完成，从而在不修改旧代码的前提下扩展新产品。

1. <strong>核心角色：</strong> 包含抽象产品、具体产品、抽象工厂与具体子工厂四类角色，每种产品对应一个专属子工厂。
2. <strong>对比简单工厂：</strong> 简单工厂通过静态方法内 `if-else` 创建产品，新增产品须改工厂源码；工厂方法新增产品只需新增产品类和子工厂类，严格符合开闭原则。
3. <strong>代价与适用场景：</strong> 每增加一种产品就会成对增加一个工厂类，适合产品种类持续扩展、初始化逻辑较重或需要屏蔽具体实现类的场景。

<strong>加分收尾：</strong>JDK 中 `Collection.iterator()`、`URLStreamHandlerFactory`、SLF4J `ILoggerFactory` 以及 Spring `FactoryBean<T>` 和 MyBatis `SqlSessionFactory` 都是典型应用。
:::

:::explain-divider

#### 1. 简单工厂 vs 工厂方法：演进与代码实战

简单工厂虽然能把 `new` 操作收拢到统一入口，但新增渠道时必须修改静态工厂方法内的分支判断，违背开闭原则。工厂方法将“创建什么”下沉给各个具体子工厂，使扩展变为纯粹的增量开发。

```java
interface Pay { void pay(); }
class AliPay implements Pay { public void pay() {} }
class WechatPay implements Pay { public void pay() {} }
 
// 简单工厂：扩展新支付方式需改写分支
class SimplePayFactory {
    public static Pay create(String type) {
        if ("ali".equals(type)) return new AliPay();
        if ("wechat".equals(type)) return new WechatPay();
        throw new IllegalArgumentException("未知渠道");
    }
}
 
// 工厂方法：每种产品对应一个专属子工厂，扩展零侵入
interface PayFactory { Pay createPay(); }
class AliPayFactory implements PayFactory {
    public Pay createPay() { return new AliPay(); }
}
class WechatPayFactory implements PayFactory {
    public Pay createPay() { return new WechatPay(); }
}
```

#### 2. JDK 与主流框架源码应用

- <strong>Spring FactoryBean<T>：</strong>通过 `getObject()` 将复杂 Bean（如代理对象、`SqlSessionFactoryBean`）的构建逻辑封装在工厂类中，容器按工厂方法按需产出目标 Bean。
- <strong>JDK Collection.iterator()：</strong>`List`、`Set` 等不同集合子容器各自实现 `iterator()` 工厂方法，返回对应的迭代器实现而不暴露内部数据结构。
- <strong>MyBatis SqlSessionFactory：</strong>屏蔽数据源、事务工厂与连接池装配细节，对外统一提供 `openSession()` 获取会话实例。

:::pitfall
<strong>避坑提醒：</strong>工程中不要为了“凑设计模式”把只有两三种固定产品的简单逻辑强行拆成大量子工厂；如果产品几乎不扩展，简单工厂或 Spring 容器按 Bean 名称注入往往更简洁。
:::

:::followup
<strong>高频追问：</strong>Spring 中 `BeanFactory` 和 `FactoryBean` 有什么区别？`BeanFactory` 是 IoC 容器顶层超级工厂，负责管理所有 Bean 的生命周期与依赖注入；`FactoryBean<T>` 本身是一个受容器管理的特殊工厂 Bean，调用 `getBean("name")` 返回的是它 `getObject()` 生产的产品实例，加上 `&` 前缀（`&name`）才拿到工厂本身。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    2, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch1$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q03$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$抽象工厂模式（Abstract Factory）：如何管理“产品族”？与工厂方法有什么区别？$bagu_q$,
    $bagu_q$["核心概念", "与工厂方法的区别", "优缺点权衡"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>抽象工厂模式提供一个创建一系列相关或相互依赖对象（产品族）的接口，而无需指定它们的具体类，保证同一套产品组件配套兼容。

1. <strong>核心概念：</strong> 区分“产品等级结构”（如按钮、输入框各自的实现体系）和“产品族”（同一品牌或平台下的一整套组件，如 Windows 风格按钮 + 输入框）。
2. <strong>与工厂方法的区别：</strong> 工厂方法聚焦单一产品线的扩展；抽象工厂在一个工厂接口内声明多个创建方法，成套生产同一产品族下的多类产品。
3. <strong>优缺点权衡：</strong> 新增一套产品族（如新增鸿蒙 UI 风格）非常容易，但在产品族内新增一种全新产品（如新增下拉框）需要修改抽象工厂及所有实现类。

<strong>加分收尾：</strong>常见于跨平台 UI 组件库、多数据库方言适配器（Connection + Statement + ResultSet）以及 Spring `AbstractFactoryBean` / 主题皮肤体系。
:::

:::explain-divider

#### 1. 产品族模型与代码实战

当业务需要成套切换整组配套对象、且严禁跨系列混搭时（如 Windows 按钮不能和 Mac 文本框混用，或 MySQL 连接配套 MySQL 方言分页器），抽象工厂通过在顶层工厂接口绑定整套产品创建契约，在编译期杜绝混搭错误。

```java
interface Button { void render(); }
interface Input { void focus(); }
class WinButton implements Button { public void render() {} }
class WinInput implements Input { public void focus() {} }
class MacButton implements Button { public void render() {} }
class MacInput implements Input { public void focus() {} }
 
interface UIFactory {
    Button createButton();
    Input createInput();
}
class WinUIFactory implements UIFactory {
    public Button createButton() { return new WinButton(); }
    public Input createInput() { return new WinInput(); }
}
class MacUIFactory implements UIFactory {
    public Button createButton() { return new MacButton(); }
    public Input createInput() { return new MacInput(); }
}
```

#### 2. 工厂方法 vs 抽象工厂对比

| <strong>对比维度</strong> | <strong>工厂方法模式</strong> | <strong>抽象工厂模式</strong> |
|---|---|---|
| 核心抽象维度 | 单一抽象产品等级结构 | 多个相关产品组成的整个产品族 |
| 工厂方法数量 | 通常只有 1 个核心 `create()` 方法 | 包含多个方法（每个产品对应一个） |
| 扩展产品族（横向） | 不适用 | 极易扩展，只需新增一套具体工厂 |
| 新增产品种类（纵向） | 极易扩展，新增产品和子工厂即可 | 较困难，需修改抽象工厂及全部子类 |

:::pitfall
<strong>避坑提醒：</strong>抽象工厂在“增加新产品种类”时违背开闭原则，因此只有在产品族内组件种类相对稳定、而需要频繁整套切换平台/厂商/环境时才值得引入。
:::

:::followup
<strong>高频追问：</strong>如果既要切换产品族又希望偶尔扩展新组件怎么缓解？可在抽象工厂底层结合配置文件或反射注册表，或将非核心扩展组件拆出由独立工厂管理，避免所有产品强绑定在同一大接口上。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, TRUE, TRUE,
    3, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch1$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q04$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$建造者模式（Builder）：解决什么痛点？与工厂模式如何选型？$bagu_q$,
    $bagu_q$["解决的痛点", "构建与不可变性", "对比工厂与链式"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>建造者模式将复杂对象的构建拆分为清晰步骤，常见 Java 实现会在 `build()` 时统一校验参数并组装产品。

1. <strong>解决的痛点：</strong> 可选参数多时，全参构造器易传错且难读，逐个 `setter` 则可能暴露状态不完整的半成品。
2. <strong>构建与不可变性：</strong> 常用静态内部类收集参数再组装，如 `Request.Builder`、Lombok `@Builder`；产品是否不可变取决于字段 `final`、封装与防御性复制，而非模式自动保证。
3. <strong>对比工厂与链式：</strong> 创建不同类型产品常用工厂，复杂配置与分步组装常用建造者；链式调用是 Java 实现习惯，并非模式必要定义。
:::

:::explain-divider

#### 1. 痛点分析与核心思想

当一个配置或实体对象拥有十几个属性、其中大部分为可选参数且参数之间存在约束校验时，传统写法存在两个明显痛点：如果全部塞进构造方法，一长串同类型参数极易传错位置；如果全部暴露 `setter` 方法，对象在装配中途处于不完整的半成品状态，也无法将字段设为 `final` 做成线程安全的不可变对象。

建造者模式将复杂对象的构建拆分为清晰可理解的步骤；Java 工程中常将构建步骤封装进静态内部类 `Builder`，收集参数后在 `build()` 时统一执行校验并组装产品。需注意：<strong>链式调用是常见的实现习惯，并非模式必要定义</strong>；同时，<strong>产品是否不可变取决于字段</strong> `final`<strong>、封装与防御性复制</strong>（例如避免外部直接修改传入的可变集合），而不是使用了建造者模式就自动不可变。

#### 2. 链式静态内部类实战代码

```java
public class HttpClientConfig {
    private final String host;        // 必填
    private final int port;           // 必填
    private final int timeoutMs;      // 可选（有默认值）
    private final int maxRetries;     // 可选
 
    // 1. 构造方法私有，只能通过 Builder 创建
    private HttpClientConfig(Builder builder) {
        this.host = builder.host;
        this.port = builder.port;
        this.timeoutMs = builder.timeoutMs;
        this.maxRetries = builder.maxRetries;
    }
 
    public static Builder builder(String host, int port) {
        return new Builder(host, port);
    }
 
    // 2. 静态内部类 Builder 负责收集参数与校验
    public static class Builder {
        private final String host;
        private final int port;
        private int timeoutMs = 3000;  // 默认 3 秒
        private int maxRetries = 2;    // 默认重试 2 次
 
        public Builder(String host, int port) {
            this.host = host;
            this.port = port;
        }
 
        public Builder timeoutMs(int timeoutMs) {
            this.timeoutMs = timeoutMs;
            return this; // 返回 this 实现链式调用
        }
 
        public Builder maxRetries(int maxRetries) {
            this.maxRetries = maxRetries;
            return this;
        }
 
        // 3. 统一校验并组装不可变对象（本例字段均为 final 且为不可变类型）
        public HttpClientConfig build() {
            if (host == null || host.isEmpty()) throw new IllegalArgumentException("host 不能为空");
            if (timeoutMs <= 0) throw new IllegalArgumentException("超时时间必须大于 0");
            return new HttpClientConfig(this);
        }
    }
}
 
// 调用方链式使用
HttpClientConfig config = HttpClientConfig.builder("api.example.com", 443)
        .timeoutMs(5000)
        .maxRetries(3)
        .build();
```

#### 3. 源码应用与选型对照

- <strong>JDK 与主流框架：</strong>`StringBuilder.append()`、OkHttp 的 `Request.Builder`、MyBatis 的 `SqlSessionFactoryBuilder`、Guava `CacheBuilder` 以及 Lombok 的 `@Builder` 注解。
- <strong>对比工厂模式：</strong>工厂模式关注“造出哪种类型的产品”（如支付宝或微信），通常一步直接返回对象；建造者模式关注“同一个复杂对象如何分步配出不同属性组合”，重点在于参数选配与 `build()` 时的统一校验。

:::pitfall
<strong>避坑提醒：</strong>使用 Lombok `@Builder` 时，默认不会执行自定义交叉校验，且若目标类字段未设为 `final` 或包含可变集合而未做防御性复制，仍不具备不可变性；若有强校验或不可变需求，建议显式在自定义 `Builder.build()` 中完成校验与防御性复制。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    4, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch1$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q05$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$原型模式（Prototype）：深拷贝与浅拷贝如何实现？为什么有时比 new 更高效？$bagu_q$,
    $bagu_q$["核心机制", "浅拷贝局限", "深拷贝常见做法"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>原型模式通过复制已有原型实例而非重新走构造与初始化流程来创建新对象，适合对象创建成本高或初始状态高度相似的场景。

1. <strong>核心机制：</strong> 以现有对象为蓝本执行克隆，避开耗时的构造器计算、数据库查询或重资源配置加载。
2. <strong>浅拷贝局限：</strong> Java 默认 `Object.clone()` 为浅拷贝，基本类型复制值，但引用类型成员仅复制内存地址，原对象与副本会共享可变子对象。
3. <strong>深拷贝常见做法：</strong> 递归重写引用字段的 `clone()`、基于字节流序列化/反序列化（`Serializable`）或使用 JSON / MapStruct 等对象拷贝工具。

<strong>加分收尾：</strong>Spring Bean 的 `scope="prototype"` 虽名为原型作用域，但默认每次是从 BeanDefinition 重新实例化而非内存 `clone()`；JDK `ArrayList.clone()`、`Object.clone()` 是原型模式原型体现。
:::

:::explain-divider

#### 1. 浅拷贝 vs 深拷贝代码对比

在 Java 中实现原型模式通常需要实现标记接口 `Cloneable` 并重写 `Object.clone()`。若对象内部持有集合或自定义引用对象，必须显式做深拷贝以防副本修改污染原对象。

```java
class Address implements Cloneable {
    String city;
    Address(String city) { this.city = city; }
    @Override protected Address clone() throws CloneNotSupportedException {
        return (Address) super.clone();
    }
}
 
class UserProfile implements Cloneable {
    String name;
    Address address;
    @Override public UserProfile clone() throws CloneNotSupportedException {
        UserProfile copy = (UserProfile) super.clone(); // 浅拷贝基本字段与不可变 String
        if (this.address != null) {
            copy.address = this.address.clone();          // 深拷贝可变引用字段
        }
        return copy;
    }
}
```

#### 2. 工程深拷贝方案选型

- <strong>重写 clone()：</strong>纯内存操作性能最高，但对象嵌套层数深时每层都须实现 `Cloneable`，维护成本高。
- <strong>序列化深拷贝：</strong>利用 `ObjectOutputStream` 或 Kryo/Hessian 序列化反序列化，代码简洁且彻底隔离引用，但对象图须可序列化且存在序列化开销。
- <strong>构造器拷贝 / MapStruct：</strong>工程中常通过拷贝构造方法或编译期代码生成器显式复制字段，比反射类库（如 `BeanUtils.copyProperties`）更安全且易排查类型错误。

:::pitfall
<strong>避坑提醒：</strong>实现 `Cloneable` 却未重写 `clone()` 或仅直接返回 `super.clone()`，会导致 `List`、数组等可变引用字段在原对象和克隆体之间互相串改；另外 `Object.clone()` 会绕过构造方法，破坏单例或构造校验逻辑。
:::

:::followup
<strong>高频追问：</strong>为什么《Effective Java》不推荐轻易依赖 `Cloneable`？因为 `Cloneable` 是一个没有方法的标记接口，真正决定克隆行为的是受保护的 `Object.clone()`，机制比较反直觉；工程中通常优先使用拷贝构造器或静态工厂方法 `newInstance(Other o)`。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    5, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch1$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q06$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$适配器模式（Adapter）：核心角色与 JDK/框架应用？$bagu_q$,
    $bagu_q$["角色与实现", "JDK 源码适配", "框架高频应用"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>适配器模式通过中间转换层解决已有接口不兼容问题，无需修改原代码即可协同工作。

1. <strong>角色与实现：</strong> 包含 `Target`、`Adaptee` 和 `Adapter` 三个角色；对象适配器通过组合持有原对象，不受单继承限制，工程最常用。
2. <strong>JDK 源码适配：</strong> `RunnableAdapter` 和 `FutureTask` 打通了 `Runnable` 与 `Callable`；`InputStreamReader` 把字节流适配成字符流。
3. <strong>框架高频应用：</strong> Spring MVC 的 `HandlerAdapter` 将不同形态的控制器统一适配为 `handle()` 调用。
:::

:::explain-divider

#### 1. 核心角色与实现方式

适配器模式类似电源转接头，用于弥补既有接口之间的不兼容，让原本无法直接对接的类协同运行，同时完全遵循开闭原则而不修改原有类。

- <strong>三个角色：</strong>`Target`（目标接口，调用方期望的接口）、`Adaptee`（被适配者，现有但接口不兼容的类）、`Adapter`（适配器，负责把 `Adaptee` 转换成 `Target`）。
- <strong>类适配器与对象适配器：</strong>类适配器通过继承 `Adaptee` 并实现 `Target` 完成转换，受限于 Java 单继承机制极少使用；对象适配器实现 `Target` 接口并在内部组合持有 `Adaptee` 实例，更加灵活且最常用。

#### 2. JDK FutureTask 与 RunnableAdapter 源码适配

线程池底层 `execute(Runnable)` 只接收 `Runnable`，而有返回值的任务是 `Callable`。JDK 通过 `RunnableAdapter` 和 `FutureTask` 两层适配器将二者打通：

```java
// 1. RunnableAdapter：把无返回值的 Runnable 适配成 Callable（Executors 源码核心）
static final class RunnableAdapter<T> implements Callable<T> {
    final Runnable task;
    final T result;
    RunnableAdapter(Runnable task, T result) {
        this.task = task;
        this.result = result;
    }
    public T call() {
        task.run();     // 调用原本的 Runnable
        return result;  // 返回预设结果
    }
}
 
// 2. FutureTask：把 Callable 适配成线程池可执行的 Runnable（同时实现 Future）
RunnableFuture<T> ftask = new FutureTask<>(callable);
execute(ftask); // 底层依然交给只认 Runnable 的 execute()
```

#### 3. 框架高频应用

- <strong>Spring MVC HandlerAdapter：</strong>后端控制器存在 `@RequestMapping`、`Controller` 接口、`HttpRequestHandler` 等多种形态，`DispatcherServlet` 通过不同的 `HandlerAdapter` 将它们统一适配为 `handle()` 调用，避免了大量 `if-else` 判断。
- <strong>JDK I/O 转换流：</strong>`InputStreamReader` 内部组合字节流 `InputStream` 并暴露 `Reader` 接口，将字节流适配为字符流。

:::followup
<strong>高频追问：</strong>为什么 `InputStreamReader` 属于适配器而不是装饰器？因为它的输入是 `InputStream`、输出变成了 `Reader`，接口类型发生了转换，而装饰器要求包装前后接口保持一致。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    6, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q07$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$桥接模式（Bridge）：如何解耦两个独立变化的维度？与适配器模式有何区别？$bagu_q$,
    $bagu_q$["解决的核心痛点", "结构方式", "对比适配器"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>桥接模式将“抽象部分”与“实现部分”分离，使它们可以独立地沿各自维度扩展，并用组合替代多层继承避免类爆炸。

1. <strong>解决的核心痛点：</strong> 当一个业务存在两个正交变化维度（如消息紧急程度 × 发送渠道、形状 × 颜色）时，单纯用继承会产生 `M × N` 个子类；桥接模式只需 `M + N` 个类。
2. <strong>结构方式：</strong> 在抽象父类中持有一个实现层接口的引用（即“桥”），运行时注入不同实现，实现两端独立演化。
3. <strong>对比适配器：</strong> 桥接模式是在设计初期主动规划，让两个维度并行扩展；适配器模式主要是事后补救，把不兼容的已有接口转成统一目标接口。

<strong>加分收尾：</strong>JDBC 规范是桥接模式最经典的例子：`DriverManager` 与统一接口维度和各厂商数据库 `Driver` 实现维度通过 `Driver` 接口桥接；SLF4J 日志门面与底层日志实现（Logback/Log4j2）也体现类似解耦思想。
:::

:::explain-divider

#### 1. 双维度解耦示例（消息级别 × 发送渠道）

如果告警消息有“普通 / 加急”两种形态，发送渠道有“短信 / 邮件 / 企微”三种方式，继承写法需要 6 个子类；采用桥接模式只需将渠道抽象为独立实现接口并注入消息体即可。

```java
// 实现维度：发送渠道
interface MsgSender {
    void send(String content);
}
class SmsSender implements MsgSender { public void send(String c) {} }
class EmailSender implements MsgSender { public void send(String c) {} }
 
// 抽象维度：消息告警级别，内部持有实现维度“桥接引用”
abstract class Notification {
    protected final MsgSender sender;
    protected Notification(MsgSender sender) { this.sender = sender; }
    public abstract void notify(String msg);
}
class UrgentNotification extends Notification {
    public UrgentNotification(MsgSender sender) { super(sender); }
    @Override public void notify(String msg) {
        sender.send("[加急] " + msg);
    }
}
```

#### 2. 桥接模式 vs 适配器模式

- <strong>使用时机不同：</strong>桥接在系统设计初期用于拆分多维度变化；适配器通常在系统集成或引入第三方遗留库时用于接口兼容。
- <strong>结构目的不同：</strong>桥接两边都是面向抽象独立演化；适配器面向一个已有但接口不匹配的既成实现类做封装转接。

:::pitfall
<strong>避坑提醒：</strong>如果系统实际只有一个维度会发生变化（例如渠道固定只有一种，只有消息模板变化），强行引入桥接层只会增加无谓的抽象类与跳转成本。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    7, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q08$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$组合模式（Composite）：如何统一处理树形结构中的“单个节点”与“容器节点”？$bagu_q$,
    $bagu_q$["核心角色", "透明方式 vs 安全方式", "典型场景"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>组合模式将对象组合成树形结构以表示“部分-整体”的层次关系，让调用方可以用一致的方式处理单个叶子对象和组合容器对象。

1. <strong>核心角色：</strong> 抽象构件（Component）定义公共操作，叶子节点（Leaf）代表终端节点，容器节点（Composite）持有子节点列表并递归委派操作。
2. <strong>透明方式 vs 安全方式：</strong> 透明方式把 `add/remove` 放在抽象父类，叶子节点空实现或抛异常；安全方式只在容器类定义子节点管理方法，牺牲部分接口一致性换取编译期类型安全。
3. <strong>典型场景：</strong> 文件系统目录与文件、菜单权限树、公司组织架构统计薪资、表达式语法树等天然树状模型。

<strong>加分收尾：</strong>MyBatis 动态 SQL 中的 `SqlNode`（`MixedSqlNode` 组合多个 `IfSqlNode` / `TextSqlNode`）、JDK `java.awt.Container` 以及 `HashMap.putAll` 均体现了组合思想。
:::

:::explain-divider

#### 1. 树形结构递归模型示例

组合模式的最大价值是消除调用方大量的 `if (node instanceof Folder) ... else ...` 类型判断，统计目录大小或渲染权限树时只需对根节点调用同一方法即可自动递归向下汇总。

```java
interface FileNode {
    long size();
}
 
class FileLeaf implements FileNode {
    private final long bytes;
    FileLeaf(long bytes) { this.bytes = bytes; }
    public long size() { return bytes; }
}
 
class DirectoryComposite implements FileNode {
    private final java.util.List<FileNode> children = new java.util.ArrayList<>();
    public void add(FileNode node) { children.add(node); }
    public long size() {
        long total = 0;
        for (FileNode child : children) total += child.size();
        return total;
    }
}
```

#### 2. 透明模式与安全模式选型

- <strong>透明方式：</strong>所有节点接口完全一致，客户端无需强转即可调用 `add/remove`；缺点是叶子节点调 `add` 会在运行期抛出 `UnsupportedOperationException`。
- <strong>安全方式（推荐）：</strong>公共接口只保留真正共有的业务方法（如 `size()` / `apply()`），仅容器节点暴露 `add/remove`，避免编译期误操作叶子节点。

:::pitfall
<strong>避坑提醒：</strong>构建父子双向引用或从数据库加载树结构时，如果不小心形成节点环路（A 包含 B、B 又包含 A），递归遍历会直接触发 `StackOverflowError`；实际工程需在构建阶段检测环路或限制最大深度。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    8, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q09$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$装饰器模式（Decorator）：核心思想与 Java I/O 等源码应用？$bagu_q$,
    $bagu_q$["结构与组合", "顺序与类爆炸", "源码应用"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>装饰器模式通过包装同一抽象（接口或父类）的对象，在运行时动态叠加额外能力，避免靠子类穷举所有功能组合。

1. <strong>结构与组合：</strong> 装饰器持有被包装组件并对外提供兼容接口，可在调用前后增强行为；模式本身仍可用继承维持类型兼容，但不靠业务子类排列组合。
2. <strong>顺序与类爆炸：</strong> 3 种基础组件配 4 种增强，穷举继承需 48 个子类而装饰器仅需 7 个类；多层叠加时包装顺序可能影响语义，需明确职责。
3. <strong>源码应用：</strong> 如 `BufferedReader` 增加缓冲，`Collections.synchronizedList` 增强线程安全，`HttpServletRequestWrapper` 包装请求。
:::

:::explain-divider

#### 1. 核心思想与解决痛点

装饰器模式允许在不改动原类源码、也不靠业务子类静态穷举功能组合的前提下，通过包装同一抽象（接口或父类）的对象动态地叠加额外职责。

相比为每种功能组合编写子类，装饰器能有效缓解“类爆炸”：假设有 3 种基础组件和 4 种可选增强功能，使用子类做排列组合需要 `3 × 2^4 = 48` 个子类；而使用装饰器只需 `3 + 4 = 7` 个核心类并在运行时按需套用。需要注意，<strong>装饰器模式本身仍可能使用继承</strong>（例如 `FilterInputStream` 继承 `InputStream` 以保持类型兼容），只是不依赖业务子类穷举组合；此外多层包装可以叠加，但<strong>顺序可能改变语义</strong>（如先过滤后记录日志与先记录日志后过滤），需明确职责和调用顺序。

#### 2. 实战代码：动态叠加过滤与日志

```java
interface MessageSender {
    void send(String msg);
}
 
// 核心原始类（保持职责单一，不修改源码）
class SmsSender implements MessageSender {
    public void send(String msg) {
        System.out.println("发送短信：" + msg);
    }
}
 
// 装饰器 1：敏感词过滤（实现同一接口 + 持有内部被包装对象）
class FilterDecorator implements MessageSender {
    private final MessageSender inner;
    public FilterDecorator(MessageSender inner) { this.inner = inner; }
    public void send(String msg) {
        inner.send(msg.replace("垃圾", "**"));
    }
}
 
// 装饰器 2：日志增强
class LogDecorator implements MessageSender {
    private final MessageSender inner;
    public LogDecorator(MessageSender inner) { this.inner = inner; }
    public void send(String msg) {
        System.out.println("[日志] 准备发送");
        inner.send(msg);
        System.out.println("[日志] 发送结束");
    }
}
 
// 运行时按需嵌套组装（由外向内依次增强）
MessageSender sender = new LogDecorator(new FilterDecorator(new SmsSender()));
sender.send("测试垃圾消息");
```

#### 3. JDK 与开源框架应用

- <strong>JDK I/O 流体系：</strong>`new BufferedReader(new InputStreamReader(new FileInputStream("a.txt")))` 中，`InputStreamReader` 将字节流转为字符流属于适配器，而 `BufferedReader` 为字符流叠加缓冲与按行读取能力属于典型装饰器。
- <strong>JDK 集合与 Web 容器：</strong>`Collections.synchronizedList(list)`、`Collections.unmodifiableList(list)` 通过包装增强线程安全或只读控制；Servlet 规范中的 `HttpServletRequestWrapper` 用于扩展请求包装逻辑。$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    9, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q10$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$外观模式（Facade）：如何简化复杂子系统调用？遵循了什么面向对象原则？$bagu_q$,
    $bagu_q$["核心思想", "遵循的设计原则", "注意边界"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>外观模式为复杂子系统中的一组分散接口提供一个统一的高层入口，降低外部调用方的学习与耦合成本。

1. <strong>核心思想：</strong> 由一个门面类（Facade）在内部编排多个子系统模块的调用顺序，外部客户端只需和这一个门面交互。
2. <strong>遵循的设计原则：</strong> 高度契合迪米特法则（最少知识原则），减少客户端与内部子系统之间的网状耦合；内部子系统仍可独立演进。
3. <strong>注意边界：</strong> 门面类只做“聚合转发与流程编排”，不应当塞入大量本属于子系统的底层业务逻辑，否则会沦为臃肿的上帝类。

<strong>加分收尾：</strong>Tomcat `RequestFacade`（屏蔽内部 `Request` 敏感方法）、SLF4J 日志门面、`JdbcUtils` 工具封装以及微服务架构中的 API 网关 / BFF 聚合层都是外观模式的典型实践。
:::

:::explain-divider

#### 1. 门面聚合子系统示例

以下单流程为例，外部控制器如果直接分别调用库存、积分、风控、支付四个服务会耦合过重；引入 `OrderSubmitFacade` 门面后，调用端只需调用一次 `placeOrder()`，同时各子模块仍保持独立可复用。

```java
class InventoryService { boolean lock(Long skuId) { return true; } }
class RiskService { boolean check(Long userId) { return true; } }
class PointsService { void add(Long userId) {} }
 
// 外观门面：聚合多子系统细节，向上游提供单一干净入口
class OrderSubmitFacade {
    private final InventoryService inventory = new InventoryService();
    private final RiskService risk = new RiskService();
    private final PointsService points = new PointsService();
 
    public boolean placeOrder(Long userId, Long skuId) {
        if (!risk.check(userId) || !inventory.lock(skuId)) {
            return false;
        }
        points.add(userId);
        return true;
    }
}
```

#### 2. 外观模式 vs 中介者模式 vs 适配器模式

- <strong>外观模式：</strong>单向封装，对外屏蔽复杂性，内部子系统彼此通常并不知道外观类的存在。
- <strong>中介者模式：</strong>双向协调，各同事对象不再直接互调，而是都依赖中介者进行多对多通信收敛。
- <strong>适配器模式：</strong>侧重接口格式转换以适配既有契约；外观侧重在多个接口之上重新定义一个更简洁的新高层接口。

:::pitfall
<strong>避坑提醒：</strong>切忌把外观类写成“大杂烩上帝对象”——当不同业务场景对同一组子系统有截然不同的编排方式时，应按场景拆分为多个职责清晰的专门门面，而不是把所有方法都堆在一个 `SystemFacade` 里。
:::

:::followup
<strong>高频追问：</strong>Tomcat 的 `RequestFacade` 除了简化接口外还有什么额外目的？主要是安全隔离：Tomcat 内部的 `org.apache.catalina.connector.Request` 包含很多容器内部状态和敏感方法，通过传给 Servlet 的 `RequestFacade` 门面包装一层，防止业务代码强转拿到内部核心对象篡改状态。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    10, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q11$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$享元模式（Flyweight）：如何分离内部状态与外部状态以节省内存？与对象池的区别？$bagu_q$,
    $bagu_q$["两种状态划分", "享元工厂", "对比对象池（Pool）"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>享元模式通过共享大量细粒度不可变对象来大幅降低内存开销和 GC 压力，核心在于剥离共享的内部状态与随场景变化的外部状态。

1. <strong>两种状态划分：</strong> 内部状态存储在享元对象内部、不随环境改变、可安全多线程共享；外部状态随具体调用场景变化，由客户端在调用时作为参数传入。
2. <strong>享元工厂：</strong> 通常配合 `Map` 缓存容器做享元工厂，相同内部状态的对象只创建一次并复用实例。
3. <strong>对比对象池（Pool）：</strong> 享元对象可被多方同时并发共享（重点在省内存与不可变）；对象池（如数据库连接池/线程池）强调资源独占借还与线程安全复用，同一时刻连接通常只归一个调用者使用。

<strong>加分收尾：</strong>JDK `Integer.valueOf()` 缓存（`-128 ~ 127`）、JVM 字符串常量池、`Boolean.TRUE/FALSE` 以及文本编辑器字符样式共享均是享元模式经典应用。
:::

:::explain-divider

#### 1. 内部状态与外部状态分离示例

假设游戏地图或文档渲染器需要渲染数百万个棋子/字符，若每个实体都携带颜色/字体模板就会耗尽内存。把共享的样式和纹理作为“内部状态”放进享元对象，把坐标 `(x, y)` 作为“外部状态”在绘制时传入，即可将百万对象收敛为极少数实例。

```java
final class ChessPieceFlyweight {
    private final String color; // 内部状态：不可变，可多线程安全共享
    ChessPieceFlyweight(String color) { this.color = color; }
 
    // 外部状态 (x, y) 随落子位置变化，由调用方传入
    public void draw(int x, int y) {
        System.out.println(color + " 棋子落子于 (" + x + "," + y + ")");
    }
}
 
class ChessFactory {
    private static final java.util.Map<String, ChessPieceFlyweight> CACHE = new java.util.concurrent.ConcurrentHashMap<>();
    public static ChessPieceFlyweight getPiece(String color) {
        return CACHE.computeIfAbsent(color, ChessPieceFlyweight::new);
    }
}
```

#### 2. 享元模式 vs 单例模式 vs 池化技术

| <strong>对比维度</strong> | <strong>享元模式（Flyweight）</strong> | <strong>单例模式（Singleton）</strong> | <strong>对象池 / 连接池（Pool）</strong> |
|---|---|---|---|
| 实例数量 | 按内部状态分组，存在有限多个共享实例 | 同一范围仅 1 个实例 | 按池容量上限维护多个可复用实例 |
| 核心目的 | 减少大量相似细粒度对象的内存与 GC 压力 | 保证全局状态或唯一资源访问点一致 | 避免昂贵资源（TCP/线程）频繁创建销毁 |
| 并发使用方式 | 同一享元实例可被多方同时只读并发共享 | 全局共享，内部需自行保证线程安全 | 借出独占使用，用完归还池中（如 HikariCP） |

:::pitfall
<strong>避坑提醒：</strong>享元对象必须是不可变对象或保证内部状态只读；如果允许调用方直接修改享元对象内部属性，会导致所有共享该实例的业务同时出现诡异的数据串改。
:::

:::followup
<strong>高频追问：</strong>JDK 中 `Integer.valueOf(127) == Integer.valueOf(127)` 为 `true` 而 `128` 为 `false` 的原因是什么？正是 `IntegerCache` 享元缓存默认只缓存 `-128 ~ 127` 之间的高频整数对象（上限可通过 `-XX:AutoBoxCacheMax` 调大），超出范围则会 `new Integer(i)`。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, TRUE, TRUE,
    11, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q12$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$代理模式（Proxy）：静态代理与 JDK/CGLIB 动态代理原理及应用？$bagu_q$,
    $bagu_q$["静态与动态代理", "JDK 与 CGLIB 原理", "框架核心落地"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>代理模式为目标对象提供替身以控制访问，在方法调用前后织入鉴权、日志、事务或远程通信逻辑。

1. <strong>静态与动态代理：</strong> 静态代理手写代理类，接口一多极度臃肿；动态代理在运行时生成字节码统一拦截所有方法。
2. <strong>JDK 与 CGLIB 原理：</strong> JDK 动态代理基于接口和 `InvocationHandler`，要求目标类实现接口；CGLIB 基于 ASM 生成子类，无需接口但不能代理 `final` 类或方法。
3. <strong>框架核心落地：</strong> Spring AOP 事务切面、MyBatis `MapperProxy` 拦截接口查库，以及 Dubbo 和 OpenFeign 的远程代理。

<strong>加分收尾：</strong>Spring AOP 下同类方法通过 `this` 自调用会绕过代理导致 `@Transactional` 失效；Spring Boot 2.x 起默认使用 CGLIB。
:::

:::explain-divider

#### 1. 核心概念与实现方式对比

代理模式通过引入代理对象（替身）控制对真实目标对象的访问，将鉴权、日志、事务管理、网络通信等与核心业务无关的横切逻辑收口在代理层。

- <strong>静态代理：</strong>编译前手写代理类实现与目标类相同的接口并持有目标引用，结构类似装饰器，但业务接口增多时代码会极度臃肿。
- <strong>JDK 动态代理：</strong>基于接口实现，调用 `Proxy.newProxyInstance` 配合 `InvocationHandler` 在运行时动态生成代理类字节码，要求目标类必须实现至少一个接口。
- <strong>CGLIB 动态代理：</strong>基于继承实现，底层借助 ASM 字节码技术动态生成目标类的子类并重写方法，目标类无需实现接口，但 `final` 类及 `final`、`static`、`private` 方法无法被代理。

#### 2. JDK 动态代理手写示例

```java
interface UserService { void save(); }
class UserServiceImpl implements UserService {
    public void save() {
        System.out.println("保存用户数据");
    }
}
 
UserService target = new UserServiceImpl();
UserService proxy = (UserService) Proxy.newProxyInstance(
    target.getClass().getClassLoader(),
    target.getClass().getInterfaces(),
    (proxyObj, method, args) -> {
        System.out.println("[前置控制] 开启事务 / 鉴权");
        Object res = method.invoke(target, args);
        System.out.println("[后置控制] 提交事务 / 记录日志");
        return res;
    }
);
proxy.save();
```

#### 3. 框架经典应用

- <strong>Spring AOP：</strong>`@Transactional` 声明式事务与切面日志均基于动态代理实现（Spring Boot 2.x 及以上版本默认开启 CGLIB 代理）。
- <strong>MyBatis MapperProxy：</strong>业务层只需定义 `UserMapper` 接口即可注入使用，底层由 JDK 动态代理生成的 `MapperProxy` 拦截接口方法调用并映射执行 SQL。
- <strong>RPC 远程调用：</strong>Dubbo 和 OpenFeign 为远程服务接口生成本地代理，调用方像调本地方法一样发起请求，代理底层负责序列化与网络传输。

:::pitfall
<strong>避坑提醒：</strong>在 CGLIB 代理下，目标方法若被声明为 `final` 则无法被子类重写，切面拦截会静默失效而不报错。
:::

:::followup
<strong>高频追问：</strong>为什么 Spring Boot 2.x+ 默认改用 CGLIB？主要因为当业务类未抽取接口或按具体实现类注入 Bean 时，基于子类的 CGLIB 能避免接口缺失导致的代理类型转换异常。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    12, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch2$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q13$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$模板方法模式（Template Method）：核心思想与 AQS/Spring 源码应用？$bagu_q$,
    $bagu_q$["关键设计技巧", "体现好莱坞原则", "高频源码应用"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>模板方法模式在父类中定义固定不变的算法骨架，并将易变的具体步骤延迟到子类实现。

1. <strong>关键设计技巧：</strong> 模板方法加 `final` 防子类篡改顺序，通过抽象方法强制定制差异，配合钩子方法（Hook）控制可选步骤。
2. <strong>体现好莱坞原则：</strong> 由父类模板反向调度子类重写的方法，复用公共流程并避免子类重复拼接。
3. <strong>高频源码应用：</strong> JUC `AQS` 的 `acquire()`/`release()` 固定排队骨架并留出 `tryAcquire()`；`HttpServlet.service()` 分发 `doGet()`；Spring `refresh()` 固定容器刷新流程。

<strong>加分收尾：</strong>`JdbcTemplate` 和 `RedisTemplate` 采用模板方法加回调的变体，统一封装连接获取与资源释放，无需继承即可复用骨架。
:::

:::explain-divider

#### 1. 核心思想与设计技巧

模板方法模式由抽象父类定义一个操作中<strong>固定不变的算法骨架（执行顺序）</strong>，同时把其中<strong>会发生变化的具体步骤延迟到子类去实现</strong>。它相当于一套标准作业 SOP，既复用了公共流程，又保留了局部扩展能力。

- <strong>final 锁死骨架：</strong>模板方法通常声明为 `final`，防止子类重写并打乱既定步骤顺序。
- <strong>钩子方法（Hook）：</strong>父类提供带默认实现的空方法或布尔判断方法，子类可按需覆盖以决定某些可选步骤是否触发。
- <strong>好莱坞原则：</strong>高层父类负责流程编排并主动回调底层子类的实现，而不是让子类反向控制主流程。

#### 2. 实战代码：统一支付处理模板

```java
abstract class AbstractPayTemplate {
    // 1. 模板方法用 final 锁死流程骨架
    public final void pay(String orderId, int amount) {
        checkParam(orderId, amount);     // 固定步骤 1：通用校验
        doPay(orderId, amount);          // 变化步骤 2：交给子类实现具体扣款
        if (needSendNotify()) {          // 钩子步骤 3：子类可选择性覆盖
            sendNotify(orderId);
        }
        saveLog(orderId);                // 固定步骤 4：统一记录流水
    }
 
    private void checkParam(String orderId, int amount) {
        if (amount <= 0) throw new IllegalArgumentException("金额非法");
    }
 
    // 抽象方法：强制子类实现
    protected abstract void doPay(String orderId, int amount);
 
    // 钩子方法（Hook）：默认返回 true，子类可按需重写
    protected boolean needSendNotify() { return true; }
 
    private void sendNotify(String orderId) { /* 发送支付成功通知 */ }
    private void saveLog(String orderId) { /* 记录支付流水日志 */ }
}
 
class AliPayHandler extends AbstractPayTemplate {
    @Override
    protected void doPay(String orderId, int amount) {
        // 调用支付宝 SDK 扣款
    }
}
 
class InternalTestPayHandler extends AbstractPayTemplate {
    @Override
    protected void doPay(String orderId, int amount) {
        // 内部测试账号模拟扣款
    }
    @Override
    protected boolean needSendNotify() { return false; } // 测试单不发通知
}
```

#### 3. 源码与框架应用

- <strong>JUC AQS（AbstractQueuedSynchronizer）：</strong>`acquire()` / `release()` 写死了 CLH 队列排队、`park` 挂起与 `unpark` 唤醒的同步骨架；`tryAcquire()` / `tryRelease()` 等核心语义方法留给 `ReentrantLock`、`Semaphore` 等子类自定义实现。
- <strong>Servlet HttpServlet：</strong>`service()` 方法固定了 HTTP 请求方法路由分发骨架，将 `doGet()`、`doPost()` 等具体处理交给子类重写。
- <strong>Spring 容器与 Template 工具：</strong>`AbstractApplicationContext.refresh()` 定义了 IoC 容器刷新的固定骨架，将 `onRefresh()`、`postProcessBeanFactory()` 留给子类扩展；`JdbcTemplate` 和 `RedisTemplate` 则采用“模板方法 + 回调”变体封装连接管理与资源释放。

:::pitfall
<strong>避坑提醒：</strong>若模板类的钩子或抽象方法过多，会导致子类继承负担加重；此时可将模板的固定步骤与策略接口或 Lambda 回调结合，用组合替代过度继承。
:::

:::followup
<strong>高频追问：</strong>为什么 `JdbcTemplate` 不用传统继承而改用回调接口？因为如果每次查询都要继承 `JdbcTemplate` 重写抽象方法，代码会极度繁琐；引入 `RowMapper`/`StatementCallback` 回调后，既复用了连接与异常处理骨架，又让调用方保持单行简洁。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    13, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q14$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$观察者模式（Observer）：核心机制与 Spring 事件驱动应用？$bagu_q$,
    $bagu_q$["触发机制", "Spring 落地", "对比与边界"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>观察者模式维护对象间的一对多订阅关系，主题状态变化后通知各订阅者处理，既可同步执行也可异步派发。

1. <strong>触发机制：</strong> 主题提供注册、取消与通知入口，回调可同步执行，也可交由线程池执行器异步触发，从而将主流程与扩展动作解耦。
2. <strong>Spring 落地：</strong> Java 9 已废弃 `Observable`，单机常用 `ApplicationEvent` 与 `@EventListener`；普通监听默认同步，事务事件需关注绑定阶段。
3. <strong>对比与边界：</strong> 跨服务常结合 MQ 广播，但观察者不等同于必然异步，MQ 也不自动保证恰好一次处理，失败、顺序、重试与幂等均需单独设计。
:::

:::explain-divider

#### 1. 核心机制与手写示例

观察者模式维护对象间的一对多订阅依赖关系：主题（被观察者）维护观察者列表，当自身状态发生变化时通知所有已注册的观察者，从而将主业务与后续联动动作解耦。它可以同步回调，也可以通过执行器（线程池）异步通知；它与基于消息代理（Broker）的发布-订阅模式有关联，但不能直接当作完全相同的交付模型。

```java
interface OrderObserver {
    void onOrderCreated(String orderId);
}
 
class SmsObserver implements OrderObserver {
    public void onOrderCreated(String orderId) { /* 发短信通知 */ }
}
 
class PointsObserver implements OrderObserver {
    public void onOrderCreated(String orderId) { /* 增加积分 */ }
}
 
class OrderService {
    private final List<OrderObserver> observers = new ArrayList<>();
    public void addObserver(OrderObserver o) { observers.add(o); }
 
    public void createOrder(String orderId) {
        System.out.println("创建订单成功：" + orderId);
        for (OrderObserver o : observers) {
            o.onOrderCreated(orderId); // 广播通知所有观察者
        }
    }
}
```

#### 2. 工程实践与易混淆区分

- <strong>观察者 vs 生产者-消费者与 MQ：</strong>观察者模式侧重一对多广播通知（一条通知触发每个订阅者各自响应）；单机生产者-消费者模型常借助 `BlockingQueue` 实现任务分发与削峰，通常单个任务由一个消费者线程取出处理；而跨服务的分布式 MQ 一般默认提供至少一次投递，<strong>不自动保证每条消息只处理一次</strong>，业务仍需保证幂等。
- <strong>单机 vs 分布式实践：</strong>同进程内使用 Spring 的 `ApplicationEvent` 配合 `@EventListener`：普通监听器默认在发布线程内<strong>同步执行</strong>，结合 `@Async` 可异步化；涉及数据库事务时应使用 `@TransactionalEventListener` 并明确事务阶段（如 `AFTER_COMMIT`）。跨微服务事件通知则借助 RabbitMQ Fanout 或 Kafka 多消费组等 MQ 广播，且通知失败、顺序、重试与幂等均须单独设计。
- <strong>JDK API 演进：</strong>JDK 早期的 `java.util.Observable` 与 `Observer` 因设计缺陷且不支持泛型，已在 Java 9 被标记为 `@Deprecated`，生产中应使用自定义接口或 Spring 事件机制。

:::pitfall
<strong>避坑提醒：</strong>Spring `@EventListener` 默认在发布事件的同一线程内同步执行；若未配合 `@Async` 或 `@TransactionalEventListener`，某个监听器抛异常会直接导致主事务回滚；同时，观察者模式并不自动提供失败重试、顺序保证与幂等控制，工程落地时需显式补齐。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    14, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q15$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$责任链模式（Chain of Responsibility）：核心思想与 Filter/Interceptor 应用？$bagu_q$,
    $bagu_q$["核心工程价值", "典型框架源码", "Spring 装配技巧"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>责任链模式将多个处理节点串成一条链，请求依次流经各节点并由其决定拦截或放行。

1. <strong>核心工程价值：</strong> 将冗长的校验 `if-else` 拆分为单一职责的节点，支持随时增删节点或调整顺序。
2. <strong>典型框架源码：</strong> 常见于 Servlet `FilterChain`、Spring MVC `HandlerInterceptor`、Netty `ChannelPipeline` 和 Spring Security。
3. <strong>Spring 装配技巧：</strong> 用 `@Order` 排序并 `@Autowired List<Handler>` 自动注入遍历执行，无需手动串联 `next` 指针。
:::

:::explain-divider

#### 1. 核心思想与链表式手写实现

责任链模式把多个校验或处理节点连接成一条链，请求像过安检一样依次经过每个节点，由各节点决定拦截打回或放行给下一节点。其核心价值在于消除冗长的过程式校验分支，使各节点符合单一职责原则并支持灵活插拔。

```java
abstract class Handler {
    protected Handler next;
    public Handler setNext(Handler next) {
        this.next = next;
        return next;
    }
    public abstract void handle(String req);
    protected void pass(String req) {
        if (next != null) next.handle(req);
    }
}
 
class ParamHandler extends Handler {
    public void handle(String req) {
        if (req == null || req.isEmpty()) {
            System.out.println("[拦截] 参数为空");
            return;
        }
        System.out.println("[通过] 参数校验通过");
        pass(req);
    }
}
 
class AuthHandler extends Handler {
    public void handle(String req) {
        if (!req.contains("token")) {
            System.out.println("[拦截] 未登录");
            return;
        }
        System.out.println("[通过] 鉴权通过，继续放行");
        pass(req);
    }
}
 
// 组装并执行
Handler chain = new ParamHandler();
chain.setNext(new AuthHandler());
chain.handle("token=abc");
```

#### 2. 框架应用与 Spring 实战技巧

- <strong>经典框架链路：</strong>Servlet `FilterChain`、Spring MVC `HandlerInterceptor` 拦截器链、Netty `ChannelPipeline`（双向链表承载入站/出站处理器）以及 Spring Security 过滤器链。
- <strong>Spring 集合式装配：</strong>在 Spring 项目中可为各 `Handler` 实现类标注 `@Order` 指定优先级，再通过 `@Autowired List<Handler>` 自动注入有序集合遍历执行，连手动 `setNext()` 都可省去。$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    15, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q16$bagu_q$, $bagu_q$P0$bagu_q$, $bagu_q$策略模式（Strategy）：如何配合 Spring + Map 消除多重 if-else？$bagu_q$,
    $bagu_q$["职责分工", "Spring 路由", "工程边界与应用"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>策略模式将可替换算法封装为同接口的独立实现，配合 Spring 注入 `Map` 可将业务类型映射至对应策略，大幅减少条件分支。

1. <strong>职责分工：</strong> 策略类专注具体算法，上下文负责选择与调用；新增规则通常只需扩展实现类，无需改动已有策略代码。
2. <strong>Spring 路由：</strong> 可注入 `Map<String, Strategy>` 按 Bean 名查找，或注入 `List` 按业务枚举建表，避免外部入参直绑内部 Bean 命名。
3. <strong>工程边界与应用：</strong> JDK 中如 `RejectedExecutionHandler` 与 `Comparator`；`Map` 查找仅平均 `O(1)`，仍需处理未知类型、重复注册与默认策略。

<strong>加分收尾：</strong>生产中推荐在策略接口定义 `supportType()` 枚举标识，通过构造器注入 `List<Strategy>` 校验冲突后转为 `EnumMap`，比硬编码 Bean 名更安全且防空指针。
:::

:::explain-divider

#### 1. 核心思想与 Spring + Map 实战

策略模式将同一件事的不同实现算法或业务规则，分别封装进实现同一个顶层接口的独立策略类中，使算法可以独立演进并在运行时按需切换，从而彻底消除庞大的 `if-else` 或 `switch-case` 分支。

在 Spring 项目中，利用容器按接口类型自动收集 Bean 注入 `Map<String, Strategy>`（或注入 `List<Strategy>` 再按业务键归集）的特性，可将类型直接映射到策略对象，显著减少主流程中的条件分支，且新增策略实现通常无需修改已有算法：

```java
interface PayStrategy {
    void pay(int amount);
}
 
@Component("alipay")
class AliPayStrategy implements PayStrategy {
    public void pay(int amount) { /* 支付宝支付 */ }
}
 
@Component("wechat")
class WechatPayStrategy implements PayStrategy {
    public void pay(int amount) { /* 微信支付 */ }
}
 
@Service
public class PayService {
    // Spring 自动将所有 PayStrategy Bean 注入 Map，key 为 Bean 名称
    @Autowired
    private Map<String, PayStrategy> strategyMap;
 
    public void pay(String payType, int amount) {
        PayStrategy strategy = strategyMap.get(payType);
        if (strategy == null) {
            throw new IllegalArgumentException("不支持的方式: " + payType);
        }
        strategy.pay(amount); // 平均 O(1) 定位执行，前面仍需校验未知类型或走默认策略
    }
}
```

#### 2. JDK 源码典型应用

- <strong>线程池拒绝策略：</strong>`ThreadPoolExecutor` 的 4 种 `RejectedExecutionHandler`（`AbortPolicy`、`CallerRunsPolicy`、`DiscardPolicy`、`DiscardOldestPolicy`）允许在构造线程池时按需替换。
- <strong>比较器策略：</strong>`Arrays.sort(arr, comparator)` 与 `Collections.sort()` 通过外部传入不同的 `Comparator` 实现排序规则的动态替换。

:::pitfall
<strong>避坑提醒：</strong>通过 `@Component("alipay")` 绑定 Bean 名称会把外部业务参数直接耦合到内部 Bean 命名上，重构时易出错；生产级更推荐在策略接口中定义枚举标识方法，通过构造器注入 `List<PayStrategy>` 校验重复注册后映射为 `EnumMap`。此外，使用 `Map` 查找（通常平均 `O(1)`）后仍需显式处理未知类型和默认兜底策略，不能认为所有分支判断和维护成本都会自动消失。
:::

:::followup
<strong>高频追问：</strong>如果单个策略本身需要读取外部状态或有复杂前置条件（如组合优惠规则），单纯 `Map.get()` 不够用怎么办？可以引入“策略模式 + 责任链/规则过滤”，先遍历策略的 `matches(context)` 方法筛选命中策略再执行。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    16, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q17$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$状态模式（State）：核心思想与订单状态机实战？$bagu_q$,
    $bagu_q$["消除状态分支", "状态内部推进流转", "工程落地注意"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>状态模式将对象不同状态下的分支逻辑拆分为独立状态类，使对象在内部状态改变时自动改变行为。

1. <strong>消除状态分支：</strong> 把分散在业务方法中的大量状态条件判断拆到各自独立的状态类里，每个状态类只负责当前状态能做什么及拒绝非法操作。
2. <strong>状态内部推进流转：</strong> 各状态类持有上下文引用，在动作执行成功后主动调用 `ctx.setState(...)` 完成向下一状态的自动跃迁，常用于订单状态机和审批流。
3. <strong>工程落地注意：</strong> 对于无状态的纯状态类可做成单例复用；状态和事件极多时也可结合 Spring StateMachine 或状态表驱动来减少类数量。
:::

:::explain-divider

#### 1. 核心思想与解决痛点

当一个业务对象的行为严重依赖其当前状态，且状态流转复杂时，如果把 `if (state == ...)` 散落在每个业务方法里，代码会极难维护。状态模式把每一种状态封装成一个独立的状态类，每个状态类自己定义“当前允许哪些操作、禁止哪些操作”以及“执行后流转到哪个新状态”，非常适合订单状态机与审批流场景。

#### 2. 实战代码：订单状态自动流转

```java
interface OrderState {
    void pay(OrderContext ctx);
    void ship(OrderContext ctx);
}
 
class UnpaidState implements OrderState {
    public void pay(OrderContext ctx) {
        System.out.println("[成功] 支付成功 -> 切换为已支付");
        ctx.setState(new PaidState()); // 关键：状态内部推进流转
    }
    public void ship(OrderContext ctx) {
        System.out.println("[失败] 未支付不能发货");
    }
}
 
class PaidState implements OrderState {
    public void pay(OrderContext ctx) {
        System.out.println("[失败] 请勿重复支付");
    }
    public void ship(OrderContext ctx) {
        System.out.println("[成功] 发货成功 -> 切换为已发货");
        ctx.setState(new ShippedState());
    }
}
 
class ShippedState implements OrderState {
    public void pay(OrderContext ctx) { System.out.println("[失败] 已发货无需支付"); }
    public void ship(OrderContext ctx) { System.out.println("[失败] 已经发过货了"); }
}
 
class OrderContext {
    private OrderState state = new UnpaidState();
    public void setState(OrderState state) { this.state = state; }
    public void pay() { state.pay(this); }
    public void ship() { state.ship(this); }
}
```

:::pitfall
<strong>避坑提醒：</strong>示例中每次流转都 `new PaidState()` 会在高并发下产生较多短命对象；若状态类本身不保存字段，应将其定义为静态单例或交由 Spring 容器统一复用。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    17, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q18$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$迭代器模式（Iterator）：如何解耦集合遍历与底层结构？什么是 fail-fast 与 fail-safe？$bagu_q$,
    $bagu_q$["职责分离", "fail-fast 快速失败", "fail-safe 安全失败"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>迭代器模式提供一种统一方法顺序访问聚合对象中的各个元素，而无需暴露该聚合对象的内部表示（数组、链表或红黑树）。

1. <strong>职责分离：</strong> 将“元素存储管理”（集合类）与“遍历状态指针”（迭代器类）剥离，允许同一集合同时挂起多个互不干扰的遍历游标。
2. <strong>fail-fast 快速失败：</strong> `ArrayList`、`HashMap` 等非线程安全集合内部维护 `modCount`，迭代期间若检测到结构被并发修改（`modCount != expectedModCount`），立即抛出 `ConcurrentModificationException`。
3. <strong>fail-safe 安全失败：</strong> `CopyOnWriteArrayList`、`ConcurrentHashMap` 等并发集合迭代时基于快照或弱一致性视图遍历，不会抛异常，但可能读不到最新修改。

<strong>加分收尾：</strong>Java 增强 `for-each` 循环在编译期会自动脱糖为 `Iterator` 遍历；自定义分页游标或流式分批拉取数据库数据也常借用 `Iterator` 封装。
:::

:::explain-divider

#### 1. 集合与迭代器协作及并发遍历机制

任何实现 `Iterable<T>` 接口的容器都可以被 `for (T item : container)` 统一消费，调用方完全不需要关心底层究竟是连续数组、链表还是树结构。

```java
class PageCursor implements java.util.Iterator<String> {
    private final String[] data;
    private int cursor = 0;
    PageCursor(String[] data) { this.data = data; }
 
    @Override public boolean hasNext() { return cursor < data.length; }
    @Override public String next() { return data[cursor++]; }
}
```

- <strong>安全删除元素：</strong>在单线程遍历中需要移除当前元素时，不要直接调用 `list.remove(x)`，而应调用 `iterator.remove()`，它会同步更新 `expectedModCount`。
- <strong>fail-fast 不是并发安全保障：</strong>`modCount` 并非 `volatile` 或原子保证，在多线程竞争下只做“尽最大努力发现 bug”的快速告警，不能依赖它保证线程安全。

:::pitfall
<strong>避坑提醒：</strong>在 `for-each` 循环体内部直接调用集合的 `add()` 或 `remove()` 修改结构，几乎必定触发 `ConcurrentModificationException`（仅倒数第二个元素等少数边界偶然逃逸），正确做法是使用 `iterator.remove()` 或 `removeIf()`。
:::

:::followup
<strong>高频追问：</strong>为什么 `CopyOnWriteArrayList` 的迭代器不支持 `remove()`？因为 `CopyOnWriteArrayList` 的迭代器持有的是创建迭代器那一刻的底层数组不可变快照引用，不允许通过该快照直接反写原集合。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    18, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q19$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$命令模式（Command）：如何把请求封装成对象？它能解决哪些工程问题？$bagu_q$,
    $bagu_q$["核心角色", "四大核心工程能力", "常见演进"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>命令模式将“请求/操作”封装为独立的命令对象，使请求的发送者（调用者）与具体执行者（接收者）彻底解耦。

1. <strong>核心角色：</strong> 命令接口（Command）、具体命令（持有接收者及参数）、调用者（Invoker）和接收者（Receiver）。
2. <strong>四大核心工程能力：</strong> 因为请求变成了对象，天然支持将命令排队异步执行、落盘记录操作日志、组合宏命令以及通过逆操作实现撤销（Undo）与重做（Redo）。
3. <strong>常见演进：</strong> 在支持 Lambda 的 Java 8+ 中，简单无撤销需求的命令接口常直接简化为 `Runnable`、`Callable` 等函数式接口。

<strong>加分收尾：</strong>线程池中的 `Runnable` 任务、AOF/Redo 事务日志回放、富文本编辑器 Undo 栈以及开源分布式事务框架（如 Seata 补偿回滚指令）均蕴含命令模式。
:::

:::explain-divider

#### 1. 支持撤销（Undo）的命令模式示例

当业务不仅要执行动作，还要求把动作入队、记录审计轨迹或支持回退时，把动作参数与执行方法打包成独立 `Command` 对象是最优雅的建模方式。

```java
interface Command {
    void execute();
    void undo();
}
 
class TextEditor { StringBuilder buf = new StringBuilder(); }
 
class AppendCommand implements Command {
    private final TextEditor editor;
    private final String text;
    AppendCommand(TextEditor editor, String text) {
        this.editor = editor; this.text = text;
    }
    public void execute() { editor.buf.append(text); }
    public void undo() {
        int len = editor.buf.length();
        editor.buf.delete(len - text.length(), len);
    }
}
```

#### 2. 常见应用与模式对比

- <strong>命令模式 vs 策略模式：</strong>策略模式封装的是“做同一件事的不同算法”（如微信/支付宝算费），彼此等价可互换；命令模式封装的是“一个个不同动作请求”（如开灯、关灯、回滚），侧重请求调度、排队与撤销。
- <strong>命令模式 + 备忘录模式：</strong>实现复杂 Undo/Redo 时，轻操作可用命令模式写逆向动作（如加减互逆），不可逆复杂状态则常配合备忘录保存历史快照。

:::pitfall
<strong>避坑提醒：</strong>如果系统只是普通同步接口调用，没有任何排队、延迟执行、审计落盘或撤销需求，为每个方法都新建一个 `XxxCommand` 类会造成严重的类膨胀与样板代码冗余。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    19, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q20$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$备忘录模式（Memento）：如何在不破坏封装的前提下保存与恢复对象历史状态？$bagu_q$,
    $bagu_q$["三类核心角色", "封装性保护", "内存与性能权衡"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>备忘录模式在不暴露对象内部私有实现细节的前提下，捕获并保存对象某个时刻的内部状态快照，以便后续随时恢复到该状态。

1. <strong>三类核心角色：</strong> 发起人（Originator，创建和恢复快照）、备忘录（Memento，只读存储快照数据）与管理者（Caretaker，只保管历史栈而不直接读写内部字段）。
2. <strong>封装性保护：</strong> Caretaker 只负责存档与弹出快照，只有 Originator 自己能读取 Memento 内部状态完成回滚，避免外部随意篡改历史状态。
3. <strong>内存与性能权衡：</strong> 若全量对象体积很大，频繁存档易引发 OOM；工程中常通过限制快照栈最大容量、定期清理或只存增量差异（Delta）优化。

<strong>加分收尾：</strong>典型场景包括游戏存档读档、表单草稿箱回退、数据库事务 Savepoint 快照以及事务回滚状态保存。
:::

:::explain-divider

#### 1. 发起人、备忘录与管理者协作示例

在 Java 中，可将 Memento 设计为不可变值对象，或作为 Originator 的内部类限制外部修改，Caretaker 仅用 `Deque` 维护版本历史。

```java
// 备忘录：不可变快照对象
final class EditorMemento {
    private final String content;
    EditorMemento(String content) { this.content = content; }
    String getContent() { return content; }
}
 
// 发起人：负责生成和恢复快照
class DocOriginator {
    private String content = "";
    public void type(String text) { content += text; }
    public EditorMemento save() { return new EditorMemento(content); }
    public void restore(EditorMemento m) { this.content = m.getContent(); }
}
 
// 管理者：仅管理历史记录栈
class HistoryCaretaker {
    private final java.util.Deque<EditorMemento> stack = new java.util.ArrayDeque<>();
    public void push(EditorMemento m) { stack.push(m); }
    public EditorMemento pop() { return stack.pop(); }
}
```

:::pitfall
<strong>避坑提醒：</strong>如果原对象持有大型集合或二进制缓冲区，直接保存全量深拷贝快照会导致内存暴涨；大状态回滚场景应限制历史记录上限（如最多保留最近 20 步）或改用“命令模式逆操作 + 增量快照”。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    20, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q21$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$中介者模式（Mediator）：如何将“网状多对多耦合”收敛为“星型结构”？$bagu_q$,
    $bagu_q$["解决的核心问题", "与观察者模式区别", "架构风险"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>中介者模式用一个统一的中介对象封装一系列同事对象之间的交互，使各个对象不需要显式相互引用，从而将复杂的网状依赖解耦为星型协调关系。

1. <strong>解决的核心问题：</strong> N 个模块两两互调会形成 `N*(N-1)/2` 条网状依赖边；引入中介者后，所有模块只与中介者通信，依赖边降为 `N` 条。
2. <strong>与观察者模式区别：</strong> 观察者模式侧重单向的“事件发布-广播通知”，发布者不管订阅者如何协调；中介者模式往往由中心协调者主动编排多个组件之间的交互流转。
3. <strong>架构风险：</strong> 把过多交互逻辑全部收拢到中介者后，中介者自身容易演变为庞大难维护的中心上帝类，需要按业务域适当拆分。

<strong>加分收尾：</strong>现实中航空塔台、分布式微服务注册中心/消息队列（MQ）的解耦思想，以及 JDK `java.util.Timer` 统一调度多个 `TimerTask` 均体现了中介者模式。
:::

:::explain-divider

#### 1. 聊天室 / 组件协调示例

以多人聊天室或表单多控件联动（勾选“开具发票”后联动启用税号输入框、禁用个人免税选项）为例，各控件只向中介者报告自身事件，由中介者统一调度其余控件状态。

```java
interface ChatMediator {
    void send(String msg, User sender);
}
 
class User {
    final String name;
    private final ChatMediator mediator;
    User(String name, ChatMediator m) { this.name = name; this.mediator = m; }
    public void send(String msg) { mediator.send(msg, this); }
    public void receive(String msg, String from) {
        System.out.println(name + " 收到来自 " + from + ": " + msg);
    }
}
 
class ChatRoom implements ChatMediator {
    private final java.util.List<User> users = new java.util.ArrayList<>();
    public void join(User u) { users.add(u); }
    public void send(String msg, User sender) {
        for (User u : users) if (u != sender) u.receive(msg, sender.name);
    }
}
```

:::pitfall
<strong>避坑提醒：</strong>中介者把“对象间的耦合复杂性”转移到了“中介者内部的逻辑复杂性”；如果协调规则极多，切忌把所有业务写成一个几千行的 `if-else` 大方法，可结合事件总线或规则引擎拆解。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    21, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q22$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$访问者模式（Visitor）：什么是双分派？为什么说它适合“数据结构稳定但操作多变”？$bagu_q$,
    $bagu_q$["适用前提", "双分派（Double Dispatch）", "缺点与局限"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>访问者模式将作用在某组稳定数据结构上的“操作”抽离到独立访问者类中，使新增操作无需修改元素类，核心借助“双分派”解决 Java 静态重载绑定限制。

1. <strong>适用前提：</strong> 元素类型集合相对固定（如 AST 语法树节点或固定文件类型），但需要频繁增加新操作（如代码检查、字节码生成、格式化输出）。
2. <strong>双分派（Double Dispatch）：</strong> Java 重载在编译期按参数静态类型绑定；通过 `element.accept(visitor)` 先按元素运行时类型动态分派，再在内部调 `visitor.visit(this)` 完成第二次分派。
3. <strong>缺点与局限：</strong> 每新增一种元素类，所有已有的 `Visitor` 接口及实现类都必须同步增加 `visit()` 方法，违背对元素扩展的开闭原则。

<strong>加分收尾：</strong>Java NIO `Files.walkFileTree` + `FileVisitor`、ASM 字节码框架中的 `ClassVisitor`/`MethodVisitor` 以及编译器 AST 遍历均是访问者模式的经典运用。
:::

:::explain-divider

#### 1. 双分派机制与代码骨架

如果直接写 `visitor.visit(element)`，由于 Java 方法重载只在编译期决定参数类型，多态集合里的元素都会被当成抽象父类而调用失败。通过 `accept` + `visit(this)` 两步跳转，同时确定了访问者和被访问元素的真实运行时类型。

```java
interface ResourceVisitor {
    void visit(PdfFile pdf);
    void visit(PptFile ppt);
}
 
interface ResourceFile {
    void accept(ResourceVisitor visitor);
}
 
class PdfFile implements ResourceFile {
    // 第一步分派确定是 PdfFile，第二步传 this 精准匹配 visit(PdfFile)
    public void accept(ResourceVisitor visitor) { visitor.visit(this); }
}
class PptFile implements ResourceFile {
    public void accept(ResourceVisitor visitor) { visitor.visit(this); }
}
 
class TextExtractor implements ResourceVisitor {
    public void visit(PdfFile pdf) { /* 抽取 PDF 文本 */ }
    public void visit(PptFile ppt) { /* 抽取 PPT 文本 */ }
}
```

:::pitfall
<strong>避坑提醒：</strong>访问者模式只适合“元素种类几乎不新增”的场景（如编程语言固定语法树、固定几种文件格式）；如果业务实体每周都在加新子类，引入访问者会导致极高的修改扩散成本。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    22, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q23$bagu_q$, $bagu_q$P2$bagu_q$, $bagu_q$解释器模式（Interpreter）：核心结构是什么？适合哪些业务场景？$bagu_q$,
    $bagu_q$["核心角色", "适用场景", "工程替代建议"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>解释器模式为某种特定领域语言（DSL）定义一套文法规则，并构建一个解释器来逐级解析和执行该语言中的表达式（通常对应抽象语法树）。

1. <strong>核心角色：</strong> 抽象表达式（Expression）、终结符表达式（如变量/字面量，不再向下递归）、非终结符表达式（如与/或/加减组合规则）以及上下文（Context）。
2. <strong>适用场景：</strong> 规则表达式、告警筛选条件（`cpu > 80 && mem > 70`）、风控规则引擎、简单四则运算或自定义查询 DSL。
3. <strong>工程替代建议：</strong> 文法简单时可手写解释器树；文法复杂时手写易出现递归过深与性能问题，生产常直接使用 Spring SpEL、Aviator、Drools 或 ANTLR。

<strong>加分收尾：</strong>JDK `java.util.regex.Pattern` 正则引擎、`MessageFormat` 格式化以及 Spring `ExpressionParser`（SpEL）是解释器思想在基础库中的典型体现。
:::

:::explain-divider

#### 1. 布尔规则 DSL 解释器示例

以风控或告警中的简单布尔条件解释为例，将变量判断作为终结符节点，将 `AND`/`OR` 组合作为非终结符节点，组合构成一棵可复用的求值表达式树。

```java
interface Expr {
    boolean interpret(java.util.Map<String, Integer> ctx);
}
 
// 终结符表达式：如 metric > threshold
class GreaterExpr implements Expr {
    private final String key;
    private final int threshold;
    GreaterExpr(String key, int threshold) { this.key = key; this.threshold = threshold; }
    public boolean interpret(java.util.Map<String, Integer> ctx) {
        return ctx.getOrDefault(key, 0) > threshold;
    }
}
 
// 非终结符表达式：组合左右子表达式
class AndExpr implements Expr {
    private final Expr left, right;
    AndExpr(Expr left, Expr right) { this.left = left; this.right = right; }
    public boolean interpret(java.util.Map<String, Integer> ctx) {
        return left.interpret(ctx) && right.interpret(ctx);
    }
}
```

:::pitfall
<strong>避坑提醒：</strong>如果文法包含几十条以上语法规则或复杂运算符优先级，手写解释器会产生海量小类并因深层递归导致性能下降甚至栈溢出；工程中应优先采用成熟表达式引擎（如 Aviator / SpEL）或语法生成器（ANTLR）。
:::$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, FALSE, TRUE,
    23, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch3$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q24$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$适配器模式 vs 装饰器模式 vs 代理模式有什么区别？$bagu_q$,
    $bagu_q$["适配器模式", "装饰器模式", "代理模式"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>适配器、装饰器与代理均通过包装目标对象转发调用，但区分三者的核心是设计意图与接口变化，而非对象由谁创建。

1. <strong>适配器模式：</strong> 改变对外接口或调用约定以消除不兼容，例如 `InputStreamReader` 与 Spring `HandlerAdapter`。
2. <strong>装饰器模式：</strong> 保留兼容接口，在原有行为外侧动态叠加缓冲、计数等额外能力，如 `BufferedReader`。
3. <strong>代理模式：</strong> 保持接口兼容但代表目标控制访问，如权限校验、延迟获取或远程调用（`MapperProxy`）；手写注入或框架生成仅是实现选择。
:::

:::explain-divider

#### 1. 三种结构型模式核心对比

适配器、装饰器和代理都属于结构型模式，代码形态上都是在一个类内部组合或引用另一个目标对象并转发调用，因此面试极易混淆。区分三者的本质在于<strong>设计意图</strong>以及<strong>对外接口是否发生变化</strong>；至于目标对象由外部注入、内部创建还是框架自动生成，只是具体实现选择，并非模式定义的分界线。

- <strong>看接口变不变：</strong>对外接口或调用约定发生转换的是<strong>适配器</strong>；接口保持兼容再看设计意图：在原有能力外侧叠加新功能的是<strong>装饰器</strong>，代表目标对象控制访问（如权限、事务、延迟加载或远程调用）的是<strong>代理</strong>。

| <strong>维度</strong> | <strong>适配器模式</strong> | <strong>装饰器模式</strong> | <strong>代理模式</strong> |
|---|---|---|---|
| 核心意图 | 转换接口（消除不兼容） | 叠加业务功能（增强职责） | 控制访问（鉴权/延迟/事务/RPC） |
| 接口是否变化 | 改变（把 A 接口或约定转为 B） | 兼容（保持同一抽象接口） | 通常兼容（或暴露受控代理接口） |
| 常见实现形态 | 多包装外部传入的不兼容对象（实现方式可选） | 多从外部传入组件并支持多层嵌套叠加 | 可手写注入目标（静态代理），也可内部创建或框架生成（动态代理） |
| 典型例子 | InputStreamReader、HandlerAdapter | BufferedReader、计数/日志包装 | Spring AOP、MyBatis MapperProxy |$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, TRUE, FALSE,
    24, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch4$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q25$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$策略模式 vs 状态模式有什么区别？$bagu_q$,
    $bagu_q$["切换控制权不同", "关系与目的不同", "结构相似但语义迥异的两种行为型模式"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>策略模式和状态模式类图高度相似，核心区别在于切换控制权归外部调用方还是状态内部流转。

1. <strong>切换控制权不同：</strong> 策略模式中各策略互不认识，由外部调用方主动决定选用哪一个；状态模式中各状态彼此知晓，由状态内部或上下文按生命周期自动向前流转。
2. <strong>关系与目的不同：</strong> 策略模式用于同一件事的多种平等算法之间的平行替换，如支付渠道选择；状态模式用于同一对象在不同生命周期阶段的差异化行为，如订单状态机。
:::

:::explain-divider

#### 1. 结构相似但语义迥异的两种行为型模式

从代码结构看，策略模式和状态模式都是“上下文（Context）持有接口引用并委托执行”，但它们解决的业务问题与控制权归属截然不同：

- <strong>核心判别标准：</strong>如果实现类之间完全独立、由客户端显式指定“这次用哪个”，就是<strong>策略模式</strong>；如果当前行为执行完会自动把对象推进到“下一个状态”，则是<strong>状态模式</strong>。

| <strong>维度</strong> | <strong>策略模式</strong> | <strong>状态模式</strong> |
|---|---|---|
| 切换控制权（核心） | 策略互不认识，由外部调用方主动选择用哪个 | 状态互相认识，由状态内部或 Context 自动向前流转 |
| 关系与目的 | 平行替换：同一件事的多种平等算法 | 生命周期流转：同一对象在不同阶段的差异化行为 |$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, TRUE, FALSE,
    25, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch4$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q26$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$模板方法模式 vs 策略模式有什么区别？$bagu_q$,
    $bagu_q$["变化位置", "切换与灵活性", "选型权衡"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>模板方法通过继承复用固定流程骨架，策略通过组合替换可变行为或算法，两者在工程中也常配合使用。

1. <strong>变化位置：</strong> 模板方法在抽象父类固定主流程，将部分步骤延迟给子类实现；策略模式将可变行为封装为独立策略对象，遵循组合优于继承。
2. <strong>切换与灵活性：</strong> 策略可在运行时动态替换上下文中的策略对象；模板由具体子类提供步骤实现，但同样可在运行时按需选择不同子类实例。
3. <strong>选型权衡：</strong> 主流程严格固定、仅局部步骤差异时用模板方法；独立可替换规则或需运行期热切换时用策略模式。
:::

:::explain-divider

#### 1. 继承骨架与组合替换的核心差异

模板方法模式和策略模式都用于封装变化、提升复用性，但二者分别代表了面向对象设计中<strong>继承</strong>与<strong>组合</strong>两种不同的复用思路：

- <strong>选型建议：</strong>当主流程步骤严格固定、仅有少数几个环节存在差异时用<strong>模板方法</strong>；当整段核心规则需要平等替换且希望运行时动态切换时用<strong>策略模式</strong>，大型业务中也常将二者结合（模板骨架中嵌入策略回调）。

| <strong>维度</strong> | <strong>模板方法模式</strong> | <strong>策略模式</strong> |
|---|---|---|
| 实现机制 | 基于继承（父类定骨架，子类重写部分步骤） | 基于组合（持有策略接口，整体替换算法） |
| 粒度与灵活性 | 保留流程骨架并由具体子类实现步骤，可在运行时选择不同子类实例 | 整套算法全部替换，可在运行时动态切换 |$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, TRUE, FALSE,
    26, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch4$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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
    $bagu_q$Q27$bagu_q$, $bagu_q$P1$bagu_q$, $bagu_q$工厂模式 vs 建造者模式有什么区别？$bagu_q$,
    $bagu_q$["核心关注点不同", "适用场景区分", "两种创建型模式的选型对比"]$bagu_q$::jsonb, $bagu_q$:::interview
<strong>核心结论：</strong>工厂模式关注多态地创建哪一类产品，通常一步到位；建造者模式关注同一个复杂对象如何分步配参并统一校验。

1. <strong>核心关注点不同：</strong> 工厂模式屏蔽不同子类的实例化差异，调用方拿到接口即可；建造者模式聚焦单一复杂对象内部众多可选属性、默认值和依赖校验的分步装配。
2. <strong>适用场景区分：</strong> 当产品存在支付宝、微信、银联等多种实现类时选用工厂模式；当单个类构造参数极多且需保证不可变性时选用建造者模式。
:::

:::explain-divider

#### 1. 两种创建型模式的选型对比

工厂模式和建造者模式同属创建型模式，均用于将对象创建与使用解耦，但在面对“选产品种类”还是“配复杂属性”时职责划分非常明确：

- <strong>组合使用场景：</strong>在复杂系统中二者并不互斥，可以先由工厂选定要创建的具体组件类型，再通过建造者一步步组装其复杂配置参数。

| <strong>维度</strong> | <strong>工厂模式</strong> | <strong>建造者模式</strong> |
|---|---|---|
| 关注点 | 关注“造哪一类对象”（多态选择），通常一步到位 | 关注“同一个复杂对象怎么一步步配参数、做校验” |
| 适用场景 | 产品有多种实现类（支付宝/微信/银联） | 单个类属性极多、有默认参数和复杂组装顺序 |$bagu_q$,
    $bagu_q$[]$bagu_q$::jsonb, TRUE, FALSE,
    27, FALSE, NOW()
FROM kb_module m
LEFT JOIN kb_chapter c ON c.module_id = m.id AND c.code = $bagu_q$07-design-patterns-ch4$bagu_q$
WHERE m.slug = $bagu_q$07-design-patterns$bagu_q$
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

-- 3. 兜底按新题号绑定 07-design-patterns 7 组交互动画（适配空库从零迁移）
UPDATE kb_question q
SET animation_key = v.anim_key,
    updated_at = NOW()
FROM kb_module m
JOIN (VALUES
    ('Q09', 'dp-decorator'),
    ('Q12', 'dp-proxy'),
    ('Q13', 'dp-template-method'),
    ('Q14', 'dp-observer'),
    ('Q15', 'dp-chain'),
    ('Q16', 'dp-strategy-state'),
    ('Q17', 'dp-strategy-state')
) AS v(code, anim_key) ON TRUE
WHERE q.module_id = m.id
  AND m.slug = '07-design-patterns'
  AND q.code = v.code
  AND (q.animation_key IS NULL OR q.animation_key = '');

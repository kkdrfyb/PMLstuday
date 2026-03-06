# Day 14：回调、事件与生命周期

## 学习目标

- 理解 callback 在表单智能中的核心地位
- 掌握表达式回调、表单方法回调、Open Callback 的区别
- 初步认识常见事件与表单生命周期
- 完成第二阶段考试，检验前 14 天基础

## 先修提醒

- 默认你已经完成 Day 13。
- 今天内容是 GUI 定制的分水岭。表单是否“活起来”，完全取决于 callback。

## 核心讲解

### 1. callback 决定表单有没有“智能”

手册原话的核心意思很明确：callback 是用户定义的动作，在用户和表单交互时被执行。

也就是说，按钮、输入框、菜单本身都只是壳，真正的行为由 callback 决定。

### 2. 最简单的 callback 可以是表达式

手册给出的最直观例子就是直接写表达式字符串，例如：

- `!this.gadget.val = !MyObject.count`
- `!MyObject.count = !this.gadget.val`
- 甚至直接写 PDMS 命令，如 `new box xlen 10 ylen 20 zlen 50`

这类 callback 适合非常短的小动作，但不适合复杂逻辑。

### 3. 更复杂的 callback 应优先写成表单方法

手册明确建议：复杂 callback 最好写成表单方法。

原因很实际：

- 回调逻辑集中在同一个 `.pmlfrm`
- 更容易调试
- 更容易引用表单成员
- 更不容易把界面代码拆散

### 4. Open Callback 比普通表达式回调更强

Open Callback 的优势在于：它能收到事件对象和事件类型。

典型形式是：

```pml
define method .someMethod( !gad is GADGET, !event is STRING )
```

这意味着你可以根据不同事件分支处理，而不是为每个动作硬写一条独立表达式。

### 5. 先记住一组常见事件

手册列出的事件很多，今天先抓最常见的：

- `SELECT`
- `UNSELECT`
- `INIT`
- `MODIFIED`
- `VALIDATE`
- `FIRSTSHOWN`
- `KILLING`

你不用一次性全背，但至少要知道：

- gadget 有自己的事件
- form 也有自己的生命周期事件

### 6. 表单生命周期不只是在“显示时”

第 15 章中和 callback 紧密相关的还有：

- 初始化回调
- `OKCALL`
- `CANCELCALL`
- `FIRSTSHOWN`
- `KILLING`

这代表一个表单真正的生命周期包括：

1. 被加载
2. 被显示
3. 第一次显示
4. 用户确认或取消
5. 被关闭或销毁

设计 callback 时，一定要分清：逻辑应该在“显示时”做，还是“确认时”做，还是“销毁前”做。

### 7. 回调设计的基本原则

建议你从现在开始遵守三条规则：

1. 简单动作可用表达式，复杂动作写方法
2. 不要把大量业务逻辑塞进单行 callback 字符串
3. 把事件类型当成显式输入来处理，而不是依赖运气

## 最小可运行示例

先看手册中的简单 gadget callback：

```pml
setup form !!hello
  paragraph .Message text 'Hello world'
  button .change `Change message' callback |!this.message.val = `Modified'|
  button .bye 'Goodbye' OK
exit
```

这个例子说明了两件事：

- callback 本身就是文本字符串
- `!this` 让你在当前表单上下文中直接访问成员

## 当日练习

### 练习 1：概念题

回答：

1. 为什么复杂 callback 更适合写成表单方法？
2. Open Callback 相比普通表达式回调，多了什么能力？
3. `FIRSTSHOWN` 和 `KILLING` 为什么属于生命周期事件？

### 练习 2：代码阅读 / 改错题

指出下面设计的问题：

1. 一个按钮 callback 写成 15 行拼接字符串。
2. 文本框既要校验又要联动其他控件，却没有区分 `VALIDATE` 和 `MODIFIED`。
3. 表单第一次显示需要初始化数据，但开发者把逻辑写在关闭时才执行。

### 练习 3：PDMS 实操题

扩展昨天的 `!!hello` 表单：

1. 添加一个按钮，用 callback 改写段落文本。
2. 再设计一个更复杂的动作，先写成表单方法名草案。
3. 写下你认为这个动作更适合挂在 `SELECT`、`VALIDATE` 还是 `FIRSTSHOWN`。

## 当日测验

1. callback 是否决定表单交互时执行什么动作？
2. callback 是否可以只是一个合法的 PML 表达式？
3. 复杂回调是否通常更适合写成表单方法？
4. Open Callback 是否能接收事件相关参数？
5. `SELECT` 是否是常见 gadget 事件？
6. `VALIDATE` 是否常见于输入类控件？
7. `FIRSTSHOWN` 是否属于表单生命周期事件？
8. `KILLING` 是否通常表示表单即将被销毁？

### 阶段考试 2

#### A. 判断题

1. `show !!formname` 的前提是表单必须已经手动 `loadform`。
2. 表单里的复杂 callback 最好拆到方法中，而不是全部堆在一行字符串里。
3. `handle ANY` 适合作为错误处理的兜底。
4. `ReadFile()` 返回的结果可以直接作为字符串数组遍历。

#### B. 简答题

1. 说明 `CE`、`!!CE` 和 `DBREF` 的关系。
2. 说明为什么修改数据库属性前应先读取旧值。
3. 说明 `show`、`loadform`、`hide` 三者的区别。

#### C. 设计题

你要做一个“小型查询表单”，要求：

1. 表单上有一个文本输入框和一个按钮。
2. 点击按钮后，把输入框内容显示到段落 gadget 中。
3. 如果输入为空，不执行更新。

请写出：

1. 这个表单至少需要哪些 gadget
2. 哪个动作适合写成简单 callback，哪个动作更适合写成方法
3. 你会如何安排初始化、确认和关闭阶段的逻辑

## 本日总结

前 14 天到这里，你已经完成了从语言基础到 GUI 回调基础的过渡。现在你应该已经具备：

- 写基本 PML 语法
- 读写数据库属性
- 处理文件
- 查错调试
- 定义并显示表单
- 给表单挂 callback

接下来进入第三周，你会把这些能力进一步组织成可用的界面和集成方案。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 14, Chapter 15
- `Software Customisation Guide`：关于 `OKCALL`、`CANCELCALL`、`FIRSTSHOWN`、`KILLING` 的说明

# Day 02：变量、类型与命名

## 学习目标

- 掌握局部变量、全局变量、内建类型的基本写法
- 理解 `STRING`、`REAL`、`BOOLEAN`、`ARRAY` 的差异
- 认识 `UNSET` 与 `UNDEFINED` 的区别
- 建立不会污染全局命名空间的命名习惯

## 先修提醒

- 默认你已经完成 Day 01，知道 PML 在 PDMS 里的定位。
- 今天先不追求复杂逻辑，只关注“变量是什么、怎么创建、怎么命名”。

## 核心讲解

### 1. PML 变量分两种作用域

手册中最直接的规则是：

- `!Name`：局部变量
- `!!Name`：全局变量

局部变量通常只在当前宏、函数、方法中使用。全局变量会在整个会话中持续存在，直到你主动删除它或退出会话。

初学者常犯的错误是“图省事全用 `!!`”。这会导致：

- 同名冲突
- 调试时值被别的逻辑污染
- 难以判断谁在改这个变量

结论很简单：**默认先用局部变量，只有确实要跨文件、跨回调共享时才用全局变量。**

### 2. 四个最常用内建类型

`Software Customisation Guide` 给出的四个基础内建类型是：

- `STRING`：文本
- `REAL`：数值
- `BOOLEAN`：真假
- `ARRAY`：数组

几个关键提醒：

- PML 没有单独的整数类型，循环计数也是 `REAL`
- `'TRUE'` 是字符串，不是布尔值
- 数组可以异构，元素类型不必完全一致

### 3. 变量可以“带初值创建”也可以“空创建”

最常见写法：

```pml
!MyNumber = 99
!MyString = 'Hello World'
!Grid = TRUE
```

也可以先指定类型，暂时不给值：

```pml
!!Answer = REAL()
!Name = STRING()
!Flag = BOOLEAN()
!Lengths = ARRAY()
```

这时变量已经存在，但值通常是 `UNSET`。

### 4. `UNSET` 和 `UNDEFINED` 不一样

这是初学者必须尽早分清的概念：

- **UNSET**：变量存在，但当前没有有效值
- **UNDEFINED**：变量或数组元素压根还不存在

例如：

- `!A = STRING()` 之后，`!A` 已存在，但可能是 `UNSET`
- `!Arr[99]` 如果从没创建过，则可能是 `UNDEFINED`

这两种状态在判断、调试、错误处理时很关键。

### 5. 命名习惯比语法更重要

手册建议：

- 变量名尽量表达用途
- 尽量少用全局变量
- 不推荐在变量名里继续使用 `.`，因为 PML2 中点号有对象成员和表单成员含义

推荐风格：

```pml
!PipeCount
!CurrentZone
!!MyCompanyConfig
```

不推荐风格：

```pml
!!A
!!TEMP1
!!MY.VALUE
```

### 6. 命名还要考虑和标准系统隔离

手册提到一些全局前缀已被系统保留，例如 `CD`。所以公司级或项目级自定义内容最好统一前缀，例如：

- `!!XYZOptions`
- `!!ABCReportMode`

这不是美观问题，而是长期维护问题。

## 最小可运行示例

```pml
!Title = 'Pump Report'
!Length = 12.5
!Enabled = TRUE
!Rows = ARRAY()

!!SessionName = STRING()
!!Counter = REAL()
```

练习观察点：

- 哪些变量已经有值
- 哪些变量只是已定义但未赋有效值
- 哪些是局部，哪些是全局

## 当日练习

### 练习 1：概念题

回答下面 4 个问题：

1. 为什么默认应优先使用局部变量？
2. 为什么 `'TRUE'` 不能当作 `BOOLEAN TRUE` 使用？
3. 为什么 `REAL` 既承担实数也承担循环计数？
4. `UNSET` 和 `UNDEFINED` 在调试时会导致什么不同后果？

### 练习 2：代码阅读 / 改错题

指出下列写法的问题：

```pml
!!Mode = 'TRUE'
!Count = INTEGER()
!!My.Value = 10
!A = ARRAY
```

### 练习 3：PDMS 实操题

在命令行中手工输入：

```pml
!LocalUser = 'TRAINING'
!!RunMode = 'TEST'
!Ok = TRUE
!Buffer = ARRAY()
```

然后自己写出一组更符合你公司命名习惯的变量名，替换上面的示例。

## 当日测验

1. 局部变量用什么前缀？
2. 全局变量用什么前缀？
3. PML 是否有独立的整数类型？
4. `STRING()` 创建出的变量是否已经存在？
5. 数组元素是否必须同类型？
6. 变量名中为什么不推荐继续使用点号？
7. `'FALSE'` 和 `FALSE` 的类型是否相同？
8. 在没有必要跨会话共享时，应该优先用局部变量还是全局变量？

## 本日总结

今天你应该形成三个反射：

- 看到 `!` 和 `!!` 能立刻想到作用域
- 看到值能区分它是 `STRING`、`REAL` 还是 `BOOLEAN`
- 写变量时会先考虑“这个名字以后还能不能维护”

变量不是小事。PML 后面所有对象、函数、表单、回调，本质上都建立在变量与类型判断之上。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Section 2.1-2.5
- `Software Customisation Reference Manual`：Introduction

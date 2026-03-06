# Day 16：常用 Gadget

## 学习目标

- 认识最常用的输入和显示类 gadget
- 理解不同 gadget 适合承载什么数据
- 学会给列表、下拉、文本输入建立基本直觉
- 知道 `NUMERICINPUT`、`TEXTPANE` 等控件的使用边界

## 先修提醒

- 默认你已经完成 Day 15。
- 今天重点不是把所有控件都记成手册目录，而是知道“什么场景该选什么控件”。

## 核心讲解

### 1. 先按用途而不是按名字记 gadget

最常用 gadget 可以先按用途分类：

- 显示：`PARAGRAPH`
- 单行输入：`TEXT`
- 开关：`TOGGLE`
- 单选列表：`OPTION`、`COMBOBOX`
- 多项或长列表：`LIST`
- 多行文本：`TEXTPANE`
- 受限数字输入：`NUMERICINPUT`

这样记，比死背控件名称更容易在项目里落地。

### 2. `TEXT` 是最常见输入控件

手册中的经典定义包括：

```pml
text .capture `Enter message' width 15 is STRING
text .name 'Name' width 10 is STRING
```

它适合：

- 名称
- 编码
- 简单说明
- 短文本参数

如果输入内容有明确类型边界，应尽量在定义和校验逻辑里体现出来。

### 3. `TOGGLE` 适合双状态

例如：

```pml
toggle .toggle 'Toggle'
```

这种控件适合“开/关”“是/否”“启用/禁用”这类二值状态。不要把它当作复杂枚举选择器。

### 4. `OPTION` 和 `COMBOBOX` 都是单选，但体验不同

手册明确说明：

- `OPTION` 的显示文本不可编辑
- `COMBOBOX` 的显示文本可编辑

定义示例：

```pml
combo .Colour tagwid 5 'Colour' scroll 20 width 5
```

经验上：

- 候选项固定且不想让用户乱输，用 `OPTION`
- 候选项很多，且希望用户可输入过滤，用 `COMBOBOX`

### 5. `LIST` 用于展示一组项目

手册给出的例子：

```pml
list .List |Cars| Anchor all single zerosel width 25 length 10
```

它非常适合：

- 查询结果列表
- 批处理对象列表
- 让用户从一组元素中选择目标

### 6. `NUMERICINPUT` 不只是“数字版文本框”

手册强调：

- `NUMERICINPUT` 允许在指定范围内输入
- 范围由一个 `REAL` 数组定义，包含开始值、结束值和步长
- 可通过 `setRange(!range, !ndp)` 控制范围和小数位

因此它更适合：

- 距离
- 比例
- 数量
- 必须受上下界约束的数值

### 7. `TEXTPANE` 适合多行文本和结果展示

手册说明：

- `TEXTPANE` 的值是字符串数组，每个元素对应一行
- 可 `clear()`
- 可 `seteditable(FALSE)`
- 可 `setline()`、`setcurpos()`

这让它很适合：

- 显示多行结果
- 编辑长说明
- 承接查询输出
- 做轻量日志窗口

## 最小可运行示例

下面是一组常见 gadget 定义：

```pml
setup form !!gadtest dialog
  text .name 'Name' width 10 is STRING
  toggle .toggle 'Toggle'
  combo .Colour tagwid 5 'Colour' scroll 20 width 5
  list .List |Cars| Anchor all single zerosel width 25 length 10
exit
```

你今天的重点不是把它做成完整业务表单，而是分清每个 gadget 的职责。

## 当日练习

### 练习 1：概念题

回答：

1. 为什么 `COMBOBOX` 和 `OPTION` 不应混为一个控件？
2. 为什么 `NUMERICINPUT` 比普通 `TEXT` 更适合受限数值？
3. 为什么 `TEXTPANE` 特别适合承载多行结果？

### 练习 2：代码阅读 / 改错题

指出下面控件选择的问题：

1. 用 `TEXT` 让用户输入 0 到 100 的步长值，却没有任何范围约束。
2. 候选项固定且不允许自由输入，却用了可编辑 `COMBOBOX`。
3. 需要展示 50 行结果，却用了单行 `PARAGRAPH`。

### 练习 3：PDMS 实操题

设计一个“小型参数面板”，至少包含：

1. 一个名称输入框
2. 一个启用开关
3. 一个颜色或类型下拉
4. 一个列表区域

写下你为什么给每个字段选这个 gadget。

## 当日测验

1. `TEXT` 是否适合短文本输入？
2. `TOGGLE` 是否更适合双状态值？
3. `OPTION` 和 `COMBOBOX` 是否都提供单选能力？
4. `COMBOBOX` 的显示字段是否可编辑？
5. `LIST` 是否适合显示一组待选对象？
6. `NUMERICINPUT` 是否支持范围和步长概念？
7. `TEXTPANE` 的值是否可以表示为字符串数组？
8. 选择 gadget 时是否应优先考虑数据约束和交互方式？

## 本日总结

今天你开始真正拥有“组装界面”的能力。比记控件清单更重要的是，你已经在建立这套判断：

- 数据是什么
- 用户怎么输入
- 是否需要约束
- 是否是一行还是多行

有了这套判断，后面做菜单、视图、Add-in 和综合项目就会自然很多。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 19, Chapter 20
- `Software Customisation Reference Manual`：常用 gadget 对象与方法

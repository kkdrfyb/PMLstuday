# Day 15：表单布局

## 学习目标

- 理解表单大小、类型、可缩放与停靠的基本概念
- 掌握 `PATH` 驱动的自动布局思路
- 认识 `DOCK` 与 `ANCHOR` 的作用和边界
- 学会用更稳定的布局思路设计可维护表单

## 先修提醒

- 默认你已经完成 Day 13 和 Day 14。
- 从今天开始，表单不只是“能显示”，还要“布局合理、调整尺寸后不乱”。

## 核心讲解

### 1. 表单类型和尺寸在 `setup form` 行就决定了大半

手册给出的典型定义包括：

- `setup form !!myform dialog dock left`
- `setup form !!myform dialog resizable`
- `setup form !!myform document`
- `setup form !!New1 size 25.5 10`

这说明表单的很多重要属性，都是在定义开头阶段确定的。

你至少要先认识：

- 类型：`dialog`、`blockingdialog`、`document`
- 大小：`size 宽 高`
- 可缩放：`resizable`
- 停靠：`dock left/right/top/bottom`

### 2. `PATH` 是自动布局的第一工具

手册把 `PATH` 作为布局章节的重要基础。

最常见的是：

- `path right`
- `path down`

它决定新 gadget 依次往哪个方向排布。对初学者来说，这比一开始就大量使用绝对位置更稳。

推荐思路是：

- 默认先用 `PATH`
- 只有自动布局解决不了的问题，才再用更细的位置控制

### 3. `NOALIGN` 和对齐控制要有意识使用

手册建议在某些场景下把 `NOALIGN` 和 `PATH RIGHT` 搭配使用，以减少意外布局结果。

这说明一件事：**PML 表单布局不是“写一行就绝对固定”，而是带规则的自动排版。**

因此表单一复杂，就要有意识地管理：

- 当前 `PATH`
- 对齐方向
- gadget 的相对尺寸关系

### 4. `DOCK` 与 `ANCHOR` 解决缩放问题

布局章节里非常重要的一条规则是：

- 大多数 gadget 支持 `DOCK` 和 `ANCHOR`
- 两者互斥

手册解释得很清楚：

- `ANCHOR`：保持某一边到容器边缘的固定距离
- `DOCK`：把边贴在容器边缘，并在容器变化时跟着拉伸

例如：

- `ANCHOR RIGHT`
- `ANCHOR ALL`
- `DOCK TOP`
- `DOCK FILL`

### 5. `DOCK` 和 `ANCHOR` 不是所有 gadget 都支持

手册明确指出：

- `ALPHA` 和 `VIEW` gadget 不支持 `DOCK`、`ANCHOR`
- 但它们会填满自己的容器

所以正确做法通常是：

1. 先放一个 `FRAME`
2. 给 `FRAME` 设 `DOCK` 或 `ANCHOR`
3. 再把 `ALPHA` / `VIEW` 放进这个 `FRAME`

### 6. `FRAME` 是组织复杂布局的关键容器

一旦表单内容变多，`FRAME` 就不只是“边框”，而是布局容器。

它常用于：

- 分区
- 包住一组相关 gadget
- 给一块区域统一设置 `DOCK` 或 `ANCHOR`

这比把所有控件都直接挂在表单根上更稳。

### 7. 好布局的标准不是“刚好摆下”

从维护角度看，一个好布局至少满足：

- 增加一个字段时不需要重做全表单
- 改大窗口后关键控件不重叠
- 控件关系能从代码结构中看出来

这也是为什么从今天开始，你应该优先写“结构化布局”，而不是靠碰运气调整位置。

## 最小可运行示例

先用最基本的自动布局形式练习：

```pml
setup form !!New2 size 25 10 RESIZABLE
  path down
  paragraph .P1 text 'Line 1'
  paragraph .P2 text 'Line 2'
exit
```

如果你要练习停靠表单，也可以识别这类定义：

```pml
setup form !!myform dialog dock left
```

## 当日练习

### 练习 1：概念题

回答：

1. 为什么初学表单布局时建议优先用 `PATH`？
2. `DOCK` 和 `ANCHOR` 的核心区别是什么？
3. 为什么 `ALPHA` 和 `VIEW` 常常要先放进 `FRAME`？

### 练习 2：代码阅读 / 改错题

指出下面设计的问题：

1. 表单里所有 gadget 都靠手调位置，没有任何布局结构。
2. 同一个 gadget 同时想用 `DOCK` 和 `ANCHOR`。
3. 想让一个 `VIEW` 跟着窗口缩放，却直接给 `VIEW` 本身写 `ANCHOR`。

### 练习 3：PDMS 实操题

设计一个两段式小表单：

1. 上半部分放说明文字。
2. 下半部分放输入或按钮。
3. 用 `path down` 组织整体结构。
4. 想一想哪些区域未来可能需要 `FRAME` 包裹。

## 当日测验

1. `size` 是否用于定义表单初始大小？
2. `resizable` 是否表示表单可调整大小？
3. `path down` 是否会影响后续 gadget 的自动摆放方向？
4. `DOCK` 和 `ANCHOR` 是否可以同时作用在同一 gadget 上？
5. `ANCHOR RIGHT` 是否表示右边缘保持固定距离？
6. `DOCK TOP` 是否表示控件贴住容器顶部？
7. `ALPHA` 与 `VIEW` 是否原生支持 `DOCK/ANCHOR`？
8. `FRAME` 是否适合拿来组织复杂区域布局？

## 本日总结

今天你开始从“会做表单”转向“会布表单”。真正长期可维护的 GUI，关键不在于一时摆得多整齐，而在于：

- 结构清晰
- 缩放可控
- 新增控件时不崩

这正是第三周要建立的界面工程习惯。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 17, Chapter 18
- `Software Customisation Guide`：`PATH`、`DOCK`、`ANCHOR`、`FRAME`

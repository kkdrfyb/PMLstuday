# Day 17：菜单、Alert、`FMSYS`

## 学习目标

- 理解主菜单和弹出菜单的区别
- 学会最常见的菜单创建与挂接方式
- 掌握 `Alert` 和 `FMSYS` 的典型用法
- 初步认识 `ALPHA` / `VIEW` 类界面能力

## 先修提醒

- 默认你已经完成 Day 13 到 Day 16。
- 今天内容开始涉及“界面系统级能力”，不再只是单个表单里的按钮和输入框。

## 核心讲解

### 1. 菜单分主菜单和弹出菜单

手册明确区分：

- 主菜单系统
- `POPUP` 菜单系统

这不是外观差异，而是用途差异：

- 主菜单用于全局功能入口
- 弹出菜单用于局部上下文动作

### 2. 主菜单常从 bar 开始

手册给出 bar 的典型写法：

```pml
bar
!this.bar.add( 'Choose', 'Menu1')
!this.bar.add( 'Window', ' ' )
!this.bar.add( 'Help', ' ' )
```

这说明主菜单栏的核心动作就是把菜单挂到 bar 上。

### 3. 菜单对象可动态创建和编辑

常见方式包括：

- `!menu = !this.newmenu( 'file', 'main' )`
- `!menu.add(...)`
- `InsertAfter(...)`
- `InsertBefore(...)`

这意味着菜单不是死的文本，而是可编程结构。

### 4. `POPUP` 菜单用于上下文动作

手册给出的关键动作是：

- `menu .pop1 popup`
- `!this.b1.setpopup( !this.pop1 )`

这类菜单特别适合：

- 列表右键动作
- 视图右键动作
- 表单局部对象操作

### 5. `Alert` 适合做轻量交互

手册给了两个非常实用的示例：

```pml
!Answer = !!Alert.Question( `OK to format entire disc?' )
!Answer = !!Alert.Input( `Type Item code: ', 'P10101' )
```

你可以把它们理解为：

- `Question`：确认框
- `Input`：临时输入框

适用场景：

- 确认删除
- 收集一个简单参数
- 临时提醒，而不必专门做新表单

### 6. `FMSYS` 是 Forms and Menus System 的系统入口

`FMSYS` 不是某个单独控件，而是一组界面系统级方法集合。

手册中的常见方法包括：

- `!!FMSYS.FMinfo()`
- `!!FMSYS.currentDocument()`
- `!!FMSYS.loadForm( !formname )`
- `!!FMSYS.setProgress(0)`
- `!!FMSYS.setInterrupt(...)`
- `!!FMSYS.Refresh()`

经验上，你会在这些场景用到它：

- 查当前界面上下文
- 延迟加载表单
- 长操作进度条
- 当前文档定位

### 7. `ALPHA` / `VIEW` 是更高级的界面承载能力

手册说明了多类 view：

- `ALPHA`
- `PLOT`
- `AREA`
- `VOLUME`

其中最容易入门的是 `ALPHA` view，例如：

```pml
view .Input AT . . . ALPHA
  height 20 width 40
  channel COMMANDS
exit
```

它适合：

- 命令输入
- 文本输出
- 把一块界面做成带命令通道的窗口

## 最小可运行示例

下面这组语句足够体现 `Alert` 与 `FMSYS` 的基础能力：

```pml
!Answer = !!Alert.Question( `OK to format entire disc?' )
!Info = !!FMSYS.FMinfo()
!Doc = !!FMSYS.currentDocument()
!Form = !!FMSYS.loadForm( 'hello' )
```

如果你只是想快速验证界面系统是否工作，这类示例最直接。

## 当日练习

### 练习 1：概念题

回答：

1. 主菜单和 `POPUP` 菜单的典型用途有什么区别？
2. 为什么 `Alert` 适合做轻量交互，而不是复杂业务表单？
3. `FMSYS.currentDocument()` 为什么对菜单和工具栏回调很重要？

### 练习 2：代码阅读 / 改错题

指出下面设计的问题：

1. 所有局部操作都塞到主菜单，没有上下文菜单。
2. 为了问用户一个“是/否”，单独做了一个大表单。
3. 长时间运行的 callback 完全没有进度或可中断设计。

### 练习 3：PDMS 实操题

在测试环境尝试：

1. 用 `Alert.Question` 做一个确认提示。
2. 用 `Alert.Input` 收集一个临时字符串。
3. 再查询一次 `!!FMSYS.currentDocument()`，记录在不同上下文下返回是否有变化。

## 当日测验

1. 菜单是否分主菜单系统和 `POPUP` 菜单系统？
2. bar 是否是主菜单栏的核心入口？
3. 菜单字段是否可以动态插入？
4. `setpopup()` 是否用于把弹出菜单挂到表单或 gadget 上？
5. `Alert.Question` 是否适合做确认框？
6. `Alert.Input` 是否可以临时收集一个文本值？
7. `!!FMSYS.loadForm()` 是否可以强制加载表单定义？
8. `ALPHA` view 是否适合承接命令/文本通道？

## 本日总结

今天你已经从“做一个表单”扩展到了“使用整个界面系统”。

这意味着你后面可以开始做这些更像真实项目的事情：

- 把动作放进菜单
- 给对象加右键菜单
- 用 Alert 做轻交互
- 用 `FMSYS` 做上下文控制和长任务反馈

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 16, Chapter 21, Chapter 22
- `Software Customisation Guide`：`ALPHA` / `VIEW` 相关小节

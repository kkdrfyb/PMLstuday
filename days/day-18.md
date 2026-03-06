# Day 18：Add-in 与应用集成

## 学习目标

- 理解 Add-in 在 PDMS 应用级扩展中的作用
- 认识 `APPMENU`、`appMenuCntrl`、`appFormCntrl` 的基本职责
- 学会在不改标准文件的前提下扩展菜单
- 建立升级兼容与命名隔离意识

## 先修提醒

- 默认你已经完成 Day 17。
- 今天开始接触真正的“应用集成”，不是单个表单孤立运行。

## 核心讲解

### 1. Add-in 的目的不是炫技，而是隔离定制

`Software Customisation Guide` 第 23 章的核心价值，在于教你如何：

- 增加菜单
- 增加工具栏
- 注册表单
- 修改应用进入/切换时的行为

同时又不直接改 AVEVA 标准文件。

这对升级兼容极其重要。

### 2. Add-in 有不同阶段的 callback

手册列出应用层常见 callback 类型，例如：

- module startup calls
- startup calls
- switch calls

你可以把它理解为：

- 模块启动时做什么
- 应用首次加载时做什么
- 切换到该应用时做什么

这比把所有初始化都塞进一个宏更清晰。

### 3. `APPMENU` 是菜单扩展的标准对象

手册中最关键的模式是：

```pml
!menu = object APPMENU('menuName')
```

然后用和普通菜单相似的方法：

- `add(...)`
- `insertAfter(...)`
- `remove(...)`

最后再注册给控制器。

### 4. 注册菜单时不要忘了应用范围

手册中的标准做法是：

```pml
!!appMenuCntrl.addMenu(!menu, 'PIPE')
```

或者对所有应用可见：

```pml
!!appMenuCntrl.addMenu(!menu, 'ALL')
```

这件事非常关键。否则你写出来的菜单要么到处乱出现，要么根本不显示。

### 5. 主菜单栏也可以被改造

除了菜单字段，bar 菜单也可以通过类似机制调整，例如使用 `APPBARMENU` 与 `addBarMenu(...)`。

这说明 Add-in 不只是“新增一个表单”，而是能真正进入应用主界面结构。

### 6. 表单也可以注册到应用控制器

从章节示例可以看到，表单状态和数据可通过 `appFormCntrl` 统一管理。

这对以下场景尤其有价值：

- 应用切换后是否重新显示表单
- 跨会话保存表单数据
- 表单显示范围与依赖应用控制

### 7. Add-in 开发的硬性纪律

从维护角度，你应始终遵守：

1. 不直接改标准菜单文件
2. 自定义对象、表单、菜单字段统一命名前缀
3. 每次升级先验证挂接点是否还存在
4. 能通过 Add-in 做的，不回退到覆盖标准文件

## 最小可运行示例

下面是手册中最典型的菜单扩展示例：

```pml
!menu = object APPMENU('sysQry')
!menu.add('CALLBACK', 'Query Owner', 'q owner', 'QueryOwner')
!!appMenuCntrl.addMenu(!menu, 'PIPE')
```

这段代码的意义非常大：

- 不改标准 Query 菜单定义
- 直接把新动作挂到指定应用
- 适合做你自己的小型集成功能

## 当日练习

### 练习 1：概念题

回答：

1. 为什么 Add-in 比直接改标准文件更适合项目长期维护？
2. `APPMENU` 和普通表单内菜单的关注点有什么不同？
3. 为什么注册菜单时必须明确应用范围？

### 练习 2：代码阅读 / 改错题

指出下面设计的问题：

1. 自定义菜单功能直接改在标准 DBAR 文件里。
2. 菜单字段命名完全通用，没有任何项目或公司前缀。
3. 新菜单没有经过 `appMenuCntrl` 注册，却希望它在 Pipework 应用中出现。

### 练习 3：PDMS 实操题

为自己设计一个 Add-in 扩展草案：

1. 指定目标应用，例如 `PIPE` 或 `DESIGN`。
2. 设计一个菜单项名称，例如“Query Owner”或“Quick Check”。
3. 写下它应该触发的 callback。
4. 说明为什么这个功能更适合做成 Add-in。

## 当日测验

1. Add-in 是否适合做应用级扩展？
2. `APPMENU` 是否是应用菜单扩展的重要对象？
3. `!!appMenuCntrl.addMenu(!menu, 'PIPE')` 是否表示把菜单注册到 Pipework 应用？
4. `'ALL'` 是否可用于让菜单在所有应用中可见？
5. Add-in 是否可以参与应用启动和切换回调？
6. 项目级定制是否应该尽量避免覆盖标准文件？
7. 自定义菜单字段是否应该做命名隔离？
8. 升级后是否需要复查 Add-in 挂接点是否仍兼容？

## 本日总结

今天你接触到的不是单个语法点，而是项目定制真正可交付的入口。会做 Add-in，意味着你开始具备：

- 把功能挂进应用
- 控制显示范围
- 隔离自定义和标准系统
- 为后续升级保留空间

这一步是从“会写 PML”走向“能做项目级定制”的关键节点。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 23
- `Software Customisation Guide`：`APPMENU`、`APPBARMENU`、`appMenuCntrl`、`appFormCntrl`

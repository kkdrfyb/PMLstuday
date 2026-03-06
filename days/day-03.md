# Day 03：对象、成员与自定义对象

## 学习目标

- 理解“PML2 变量本身就是对象”这件事
- 学会定义用户自定义对象类型
- 掌握成员赋值与成员读取的基本方式
- 理解 `.pmlobj` 与 `PMLLIB` 的关系

## 先修提醒

- 今天是在 Day 02 的变量基础上继续前进。
- 如果你对局部/全局变量和基础类型还不熟，先回顾上一天。

## 核心讲解

### 1. PML2 为什么说“变量就是对象”

手册的核心表述是：

- 每个变量都有对象类型
- 对象有成员
- 对象有方法

这意味着 PML2 不只是“把命令写进文件”，而是已经接近对象化编程。虽然它没有完整继承机制，但对初学者来说已经足够构建清晰结构。

### 2. 成员是什么

对象里的数据项叫成员。比如一个工厂对象，可能有：

- 名称
- 工人数
- 产量

定义后就可以通过点号访问。

### 3. 自定义对象类型的最小写法

手册给出过非常适合入门的例子：

```pml
define object FACTORY
member .Name is STRING
member .Workers is REAL
member .Output is REAL
endobject
```

这里的重点不是记关键字，而是建立三个概念：

1. 先定义类型，再创建对象
2. 类型决定有哪些成员
3. 成员类型也被约束

### 4. 创建对象实例

自定义对象不是靠 `= 123` 自动推断出来的，而是要显式创建：

```pml
!NewPlant = object FACTORY()
```

然后再设置成员：

```pml
!NewPlant.Name = 'ProcessA'
!NewPlant.Workers = 451
!NewPlant.Output = 2001
```

读取成员也一样：

```pml
!People = !NewPlant.Workers
```

### 5. 对象可以嵌套

手册还给过对象成员里再放对象的例子：

```pml
define object PRODUCT
member .Code is STRING
member .Total is REAL
member .Site is FACTORY
endobject
```

这说明对象不仅能装基本类型，还能装另一个对象。你后面做表单状态、配置对象、报表上下文时都会用到这种结构。

### 6. `.pmlobj` 文件如何组织

手册建议：

- 对象定义通常放在与对象名对应的小写文件中
- 后缀为 `.pmlobj`
- 文件放在 `PMLLIB` 搜索路径中

例如：

- 类型名：`FACTORY`
- 文件名：`factory.pmlobj`

这样 PML 在需要时可以自动加载。

### 7. 为什么对象比一堆散变量更适合长期维护

如果你把一个“设备统计上下文”写成 12 个全局变量，后面基本一定会混乱。

而对象的好处是：

- 数据归一处
- 命名更清晰
- 以后可以继续给它加方法

所以从今天起，你可以逐步把“相关变量打包成对象”当作默认思路。

## 最小可运行示例

```pml
define object FACTORY
member .Name is STRING
member .Workers is REAL
member .Output is REAL
endobject

!Plant = object FACTORY()
!Plant.Name = 'ProcessA'
!Plant.Workers = 451
!Plant.Output = 2001
!People = !Plant.Workers
```

观察点：

- `!Plant` 的类型不是 `STRING`、`REAL`，而是 `FACTORY`
- `.Name`、`.Workers`、`.Output` 都有类型约束

## 当日练习

### 练习 1：概念题

回答：

1. 为什么说 PML2 变量是对象？
2. 为什么要先 `define object` 再 `object FACTORY()`？
3. 对象成员里放另一个对象，有什么实际价值？

### 练习 2：代码阅读 / 改错题

指出问题并改正：

```pml
define object PRODUCT
member Code is STRING
member .Total is NUMBER
endobject

!P = PRODUCT()
!P.Code = 'A100'
```

### 练习 3：PDMS 实操题

尝试设计一个你自己的对象类型，任选一个场景：

- 设备摘要 `EQUIPINFO`
- 报表参数 `REPORTCFG`
- 登录上下文 `SESSIONINFO`

要求至少有 3 个成员，并写出创建对象和赋值的示例。

## 当日测验

1. 自定义对象类型使用什么关键字开始定义？
2. 成员名前为什么要带点号？
3. `object FACTORY()` 的作用是什么？
4. 一个对象的成员类型是否可以再是另一个对象？
5. `.pmlobj` 文件通常应放在哪个搜索路径下？
6. 类型名和变量名在命名风格上是否建议完全一样？
7. 若对象成员类型不匹配，PML 是否应报错？
8. “对象只是变量换个名字”这句话对不对？为什么？

## 本日总结

今天你已经从“变量”进到“结构化变量”。

之后你写表单、菜单、报表和上下文状态时，最稳妥的方式不是继续堆散变量，而是：

- 定义对象类型
- 把相关数据装进成员
- 再逐步给对象加方法

这一步会直接决定你以后写出来的 PML 是“能跑一次”，还是“能维护一年”。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Section 2.1-2.5
- `Software Customisation Reference Manual`：Introduction, Section 2

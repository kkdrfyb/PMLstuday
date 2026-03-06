# Day 06：控制流与数组

## 学习目标

- 学会使用 `if`、`elseif`、`else`、`endif`
- 学会使用 `do`、`break`、`skip`
- 掌握数组创建、追加、删除、排序、拆分文本
- 理解为什么 PML 内置数组方法通常优于手写循环

## 先修提醒

- 默认你已经能写基本表达式。
- 今天开始，你写出来的代码会第一次真正“有流程、有数据集合”。

## 核心讲解

### 1. `if` 是最基础的分支结构

手册给出的典型结构：

```pml
if (!Word EQ 'Peanuts' OR !Word EQ 'Crisps') then
!Snacks = !Snacks + 1
elseif (!Word EQ 'Soup') then
!Starters = !Starters + 1
else
!MainCourse = !MainCourse + 1
endif
```

使用规则：

- 每个块单独换行
- `endif` 必须存在
- 不要把整段硬挤成一行

### 2. `if` 可以直接判断布尔结果

比如：

```pml
!Success = !NewValue GT 0
if (!Success) then
endif
```

也可以直接写：

```pml
if (!!MyFunction()) then
endif
```

前提是结果真的是 `BOOLEAN`。

### 3. `do` 循环的基本形态

手册中的标准写法：

```pml
do !x from 10 to 100 by 10
!Total = !Total + !X
enddo
```

你要记住：

- `from`、`to`、`by` 可以省略
- `enddo` 不能省
- 省略 `to` 时可能变成无限循环

### 4. `break` 和 `skip`

停止循环：

```pml
break if (!Number GT 100)
```

跳过本轮剩余语句：

```pml
skip if (INT(!Number/2) NE (!Number/2))
```

初学者可以这么理解：

- `break`：彻底离开循环
- `skip`：继续下一轮

### 5. 标签跳转要慎用

PML 支持：

```pml
label /finished
golabel /finished
```

它对维护老代码很重要，但你在新代码里不应把它当主流结构。只有在非常清楚控制流的情况下才考虑使用。

### 6. 数组的基本心法

数组在 PML 里非常重要，因为：

- 查询结果常放进数组
- 列表控件常吃数组
- 文本拆分和批量处理都依赖数组

最常见创建方式：

```pml
!X = ARRAY()
!X[1] = 'One'
!X[10] = 'Ten'
```

PML 数组有三个很重要的特征：

- 可以稀疏
- 可以异构
- 可以嵌套

### 7. 常用数组方法

手册里最值得优先掌握的是：

- `Size()`
- `Append()`
- `Clear()`
- `Delete()`
- `Split()`
- `Sort()`

例如：

```pml
!Line = '123 456 789'
!Fields = !Line.Split()
!Fields.Append('999')
!Fields.Sort()
```

### 8. 为什么优先用方法而不是自己写循环

手册直接提醒：若有现成数组方法，优先用方法，不要自己搭 `do` 循环，原因是更高效、更清晰、更少出错。

这条建议你后面也可以推广到很多场景：

- 有对象方法先看方法
- 没有时再写自己的遍历逻辑

## 最小可运行示例

```pml
!Numbers = ARRAY()
do !i from 1 to 5
!Numbers.Append(!i)
enddo

!Line = 'A,B,C'
!Parts = !Line.Split(',')

do !n from 1 to !Parts.Size()
skip if (!Parts[!n] EQ '')
enddo
```

## 当日练习

### 练习 1：概念题

回答：

1. `break` 和 `skip` 的本质区别是什么？
2. 为什么无限 `do` 循环必须配合退出条件？
3. 为什么数组方法通常优于手写循环？

### 练习 2：代码阅读 / 改错题

修正下面代码：

```pml
if (!A GT 0) then !Ok = TRUE endif

do !i from 1 to 10
!Sum = !Sum + !i
```

### 练习 3：PDMS 实操题

完成一个小任务：

1. 创建数组 `!Names`
2. 追加 5 个字符串元素
3. 对数组排序
4. 把 `'PUMP,VALVE,TEE'` 用 `Split(',')` 拆成数组

## 当日测验

1. `endif` 是否可以省略？
2. `enddo` 是否可以省略？
3. `break` 是结束当前轮还是结束整个循环？
4. `skip` 是结束当前轮还是结束整个循环？
5. PML 数组是否允许稀疏？
6. `Split()` 是否可以按分隔符拆文本？
7. `Append()` 是否会把元素追加到数组末尾？
8. 新代码里是否应该大量依赖 `golabel`？为什么？

## 本日总结

今天你第一次拥有了“控制执行路径”和“批量处理数据”的能力。

从现在开始，PML 就不再只是单句命令，而是可以：

- 根据条件做不同动作
- 循环处理一批对象
- 用数组承接批量结果

这正是你后面做报表、表单列表、QUERY 结果集和批处理的基础。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 5, Chapter 6

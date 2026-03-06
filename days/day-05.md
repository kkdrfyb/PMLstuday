# Day 05：表达式系统

## 学习目标

- 掌握 PML2 常见表达式的基本写法
- 理解运算优先级、布尔运算、字符串拼接
- 区分 PML2 表达式与 PML1 表达式的使用场景
- 知道数据库表达式和普通 PML 表达式的边界

## 先修提醒

- 默认你已经会变量、对象、函数。
- 今天不要急着记所有运算符，先抓住“什么场景下能写哪种表达式”。

## 核心讲解

### 1. 表达式不是只有算术

在 PML 里，表达式可以是：

- 数值计算
- 布尔判断
- 字符串拼接
- 函数调用
- 对象成员和方法组合

例如：

```pml
!NewValue = !OldValue + 1
!Label = !Code & !Index
!Ok = !Length GT 0
```

### 2. 运算优先级先记最实用部分

手册给出的顺序中，最重要的是：

- 括号优先
- 乘除先于加减
- 比较运算在算术之后
- `NOT`、`AND`、`OR` 用于布尔组合

如果表达式稍复杂，直接加括号，不要和自己赌优先级记忆。

### 3. 布尔运算

常见比较与逻辑运算：

- `EQ`：等于
- `NE`：不等于
- `LT` / `GT`：小于 / 大于
- `LE` / `GE`：小于等于 / 大于等于
- `NOT`
- `AND`
- `OR`

例如：

```pml
!IsOk = (!Bore GE 50) AND (!Bore LE 100)
```

### 4. 字符串拼接用 `&`

手册给出的例子：

```pml
!X = 64
!Y = 32
!Z = !X & !Y
```

结果是字符串 `6432`。这说明 `&` 会先把值转成字符串再拼接。

### 5. PML2 表达式与 PML1 表达式

这是今天最容易混淆的地方。

手册说明：

- **PML2 表达式**：主要用于 `if`、`do` 和 `=` 赋值右侧
- **PML1 表达式**：很多命令参数上下文仍然需要

例如：

```pml
!SavedValue = !Number
!NewValue = !OldValue + 1
```

这里不需要像旧式写法那样在变量名前加 `$`。

但在数据库表达式、规则、部分命令行上下文和老宏中，仍会碰到 PML1 风格或数据库表达式风格。

### 6. 数据库表达式与普通 PML 表达式不是一回事

`Database Management Reference Manual` 明确提到：数据库表达式和 PML 表达式很像，但数据库表达式不能引用普通 PML 变量和函数。

例如：

```text
(XLEN * YLEN * ZLEN * 2)
(PURP EQ 'HS' AND AREA OF OWNER EQ 1)
```

这些表达式依赖的是当前元素属性和 `OF` 语法，不是普通 `!MyVar`。

### 7. 什么时候优先用括号

一条简单规则：

- 只要表达式里同时出现算术、比较、布尔组合，就主动加括号

例如：

```pml
!Allowed = ((!Bore GT 50) AND (!Bore LT 100)) OR !ForceFlag
```

这样后面调试也更轻松。

## 最小可运行示例

```pml
!OldValue = 10
!NewValue = !OldValue + 1
!Code = 'PUMP'
!Index = 12
!Tag = !Code & !Index
!Allowed = (!NewValue GT 5) AND (!NewValue LT 20)
```

如果你在 PDMS 数据表达式环境里演练，再额外识别这一类写法：

```text
(PURP EQ 'HS' AND AREA OF OWNER EQ 1)
```

## 当日练习

### 练习 1：概念题

回答：

1. 为什么在复杂表达式里建议主动加括号？
2. 为什么 `!Code & !Index` 的结果是字符串？
3. 为什么数据库表达式不能随意引用 `!MyVar`？

### 练习 2：代码阅读 / 改错题

判断并修正：

```pml
!Ok = !Bore GT 50 AND !Bore LT 100 OR !Force
!Name = 'PUMP' + 1
```

### 练习 3：PDMS 实操题

手工写出并运行以下 3 条表达式：

1. 计算矩形面积
2. 拼接一个设备标签，例如 `P-101`
3. 判断某数值是否处于 50 到 100 之间

## 当日测验

1. PML 中字符串拼接使用哪个运算符？
2. `EQ` 表示什么？
3. `AND` 和 `OR` 是否用于布尔组合？
4. PML2 表达式主要在哪三类场景使用？
5. 数据库表达式能否直接引用普通 PML 变量？
6. 复杂条件判断是否推荐加括号？
7. `!X & !Y` 得到的结果通常是什么类型？
8. `OF OWNER` 这种写法更偏普通 PML 还是数据库表达式语境？

## 本日总结

今天的关键不是死记所有运算符，而是把三层边界分开：

- 普通 PML2 赋值/判断表达式
- 老式或命令上下文中的 PML1 风格
- 面向属性和层级的数据库表达式

一旦这个边界不混，你后面写条件、规则、报表筛选时就不会总是“看起来像、实际跑不通”。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 4
- `Software Customisation Reference Manual`：Appendix B
- `Database Management Reference Manual`：Section 1.6

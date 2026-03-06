# Day 04：函数、过程与方法

## 学习目标

- 学会定义带参数、带返回值的 PML 函数
- 理解“过程”和“函数”的区别
- 理解方法与普通函数的差别
- 掌握 PML 参数按引用传递带来的副作用

## 先修提醒

- 默认你已经会定义对象和成员。
- 今天的重点是“怎么封装逻辑”，不是 GUI。

## 核心讲解

### 1. 为什么要从宏走向函数

宏适合顺序执行命令，但一旦你需要：

- 返回计算结果
- 复用逻辑
- 给不同输入计算不同输出

就应该优先考虑函数。

### 2. 带返回值的函数

手册中的经典例子：

```pml
define function !!Area(!Length is REAL, !Width is REAL) is REAL
!Area = !Length * !Width
return !Area
endfunction
```

这段代码你要记住四件事：

1. 函数名通常是全局名
2. 参数带类型
3. 返回值也带类型
4. `return` 返回的是变量值

调用方式：

```pml
!PartLength = 7
!PartWidth = 6
!PartArea = !!Area(!PartLength, !PartWidth)
```

### 3. 过程：没有返回值的函数

手册把“不返回值的函数”称作 **PML Procedure**。它更像执行动作而不是计算表达式。

理解上可以这样区分：

- **函数**：关注“算出一个结果”
- **过程**：关注“做一件事”

### 4. 输出参数与按引用传递

PML 的重要特性是：参数按引用传递。手册明确提醒，函数内部改参数值，会影响调用方。

例如：

```pml
define function !!LengthAndTrim(!Name is STRING, !Length is REAL)
!Name = !Name.Trim()
!Length = !Name.Length()
endfunction
```

这意味着：

- `!Name` 被传进去后，函数里改它，外面也会变
- `!Length` 可以作为输出参数

所以这种调用是合理的：

```pml
!Name = ' FRED '
!Length = REAL()
!!LengthAndTrim(!Name, !Length)
```

而这种就不对：

```pml
!!LengthAndTrim(' FRED ', 4)
```

原因不是语法花哨，而是函数没法改一个常量。

### 5. 方法与函数的区别

普通函数是“全局可调用逻辑”。方法是“对象自己的逻辑”。

例如：

- `!!Area(...)` 是普通函数
- `!MyArray.Size()` 是数组对象的方法
- `!this.calcArea()` 是表单对象的方法

判断思路很简单：

- 前面是对象名再点出来的，通常是方法
- 直接用全局名调用的，通常是函数

### 6. 什么时候写函数，什么时候写方法

推荐规则：

- 逻辑和某个对象强绑定，就写方法
- 逻辑与任何具体对象无关，且需要多处复用，就写函数

例如：

- 计算表单某两个文本框的面积：更适合写表单方法
- 通用面积公式：更适合写全局函数

### 7. ANY 参数要谨慎

手册提到参数可以定义成 `ANY`。这给了更高灵活性，但也意味着你自己要承担类型控制责任。对初学者来说，不建议一上来就大量使用 `ANY`。

## 最小可运行示例

```pml
define function !!Area(!Length is REAL, !Width is REAL) is REAL
!Area = !Length * !Width
return !Area
endfunction

!PartLength = 7
!PartWidth = 6
!PartArea = !!Area(!PartLength, !PartWidth)
```

可继续尝试输出参数版本：

```pml
define function !!LengthAndTrim(!Name is STRING, !Length is REAL)
!Name = !Name.Trim()
!Length = !Name.Length()
endfunction
```

## 当日练习

### 练习 1：概念题

回答：

1. 为什么说“宏不是函数的替代品”？
2. PML 参数按引用传递会带来什么便利？又会带来什么风险？
3. 为什么对象相关逻辑更适合写成方法？

### 练习 2：代码阅读 / 改错题

改正下面的函数：

```pml
define function !!Area(!Length is REAL, !Width is REAL)
!Area = !Length * !Width
endfunction
```

要求：

- 让它显式返回 `REAL`
- 补上正确的 `return`

### 练习 3：PDMS 实操题

写一个你自己的小函数，任选其一：

- `!!Perimeter(!Length is REAL, !Width is REAL) is REAL`
- `!!MakeTag(!Code is STRING, !Index is REAL) is STRING`

并手工调用它 2 次，确认不同输入能得到不同结果。

## 当日测验

1. 函数的参数是否可以声明类型？
2. 函数返回值是否也能声明类型？
3. 不返回值的函数在手册中通常叫什么？
4. PML 参数默认是按值还是按引用传递？
5. 为什么不能把常量当作输出参数去修改？
6. `!MyArray.Size()` 更接近函数还是方法？
7. 与对象无关的通用逻辑更适合写成什么？
8. 初学者是否应该大量使用 `ANY` 参数？为什么？

## 本日总结

今天的核心不是“会写一个面积函数”，而是明白：

- 逻辑可以封装
- 封装以后可以复用
- 参数和返回值都有类型边界
- 按引用传递会让函数既强大也危险

后面你学回调、表单方法、报表上下文时，这些概念都会反复出现。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Section 2.6
- `Software Customisation Reference Manual`：Introduction

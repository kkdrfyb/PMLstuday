# Day 12：错误处理与诊断

## 学习目标

- 理解 PML 错误传播的基本机制
- 掌握 `handle` 与 `onerror` 的常用模式
- 会使用 `PML TRACE`、Alpha Log、`q var` 等诊断工具
- 建立“先定位、再猜原因”的调试方法

## 先修提醒

- 默认你已经完成 Day 01 到 Day 11。
- 今天的目标不是背错误号，而是学会用工具把问题缩小。

## 核心讲解

### 1. PML 错误不是“崩了就结束”

`Software Customisation Guide` 第 10 章说明，PML 宏或函数中的错误可以被后续的 `handle` 块接住。

这意味着你有三种选择：

- 让错误自然返回给上层
- 在本层直接处理
- 暂停或跳转到指定位置进行诊断

### 2. `handle` 是第一层错误处理

手册给出的结构包括：

- `handle (46,27)`
- `elsehandle (46,28)`
- `elsehandle ANY`
- `elsehandle NONE`
- `endhandle`

对初学者来说，最重要的是先把下面两种场景吃透：

- 明确知道要处理某类错误
- 不明确时，用 `handle ANY` 做保护性兜底

### 3. `onerror` 决定未处理错误的走向

默认行为是：

```pml
onerror RETURN
```

手册还给出几种非常常用的模式：

- `onerror GOLABEL /LabelName`
- `onerror CONTINUE`
- `onerror PAUSE`

其中：

- `RETURN` 最稳妥，适合正式代码
- `PAUSE` 很适合调试
- `CONTINUE` 风险较高，只适合短时测试

### 4. `PML TRACE` 是第一调试工具

手册建议直接用：

```pml
PML TRACE ON
PML TRACE OFF
```

开启后，每条执行过的 PML 行和行号都会输出。这对排查下面问题特别有效：

- 到底有没有执行到某一段
- 执行顺序和你想的是否一致
- 出错前最后一条有效语句是什么

### 5. Alpha Log 用来留痕

Alpha Log 会把命令、文本输出和错误消息写入文件。手册给出常见启动方式：

- `alpha log /filename`
- `alpha log /filename OVERWRITE`
- `alpha log /filename APPEND`

这类日志很适合：

- 复现间歇性问题
- 给同事或管理员留现场
- 对比一次成功和一次失败的差异

### 6. `q var` 是最直接的变量检查方式

第 12 章给出了很多实用查询：

- `q var !LocalName`
- `q var LOCAL`
- `q var !!GlobalName`
- `q var GLOBAL`
- `q var !MyArray`
- `q var !!formname`

这说明一件事：**调试时不要凭想象判断变量值。**

### 7. 调试的推荐顺序

建议你以后固定按这个顺序排查：

1. 开 `PML TRACE`
2. 查变量值
3. 必要时开 Alpha Log
4. 用 `onerror PAUSE` 或 `$M-` 挂起观察
5. 把问题缩成最小例子

真正高效的调试，从来不是“多猜”，而是“多验证”。

## 最小可运行示例

下面是一组最小诊断命令：

```pml
PML TRACE ON
q var LOCAL
q var GLOBAL
PML TRACE OFF
```

如果你在调试期间希望错误后停下来，也可以临时使用：

```pml
onerror PAUSE
```

注意：这类设置适合调试，不要长期保留在正式代码中。

## 当日练习

### 练习 1：概念题

回答：

1. `handle` 和 `onerror` 的职责有什么不同？
2. 为什么 `onerror CONTINUE` 不适合留在正式代码里？
3. 为什么说 `q var` 比“我觉得变量应该是这个值”更可靠？

### 练习 2：代码阅读 / 改错题

指出下面调试习惯的问题：

1. 不开 trace，也不查变量，直接修改大量代码。
2. 明知脚本会报预期错误，却没有任何 `handle`。
3. 长期把 `onerror PAUSE` 留在生产脚本中。

### 练习 3：PDMS 实操题

选择你前几天写过的一个小函数或表单片段：

1. 临时开启 `PML TRACE`。
2. 在关键位置查询 1 到 2 个变量。
3. 记录你看到的执行顺序。
4. 写下“问题究竟出在没执行到，还是变量值不对”。

## 当日测验

1. `handle` 是否可以用于处理某类已知错误？
2. 默认 `onerror` 行为是否是 `RETURN`？
3. `onerror PAUSE` 是否适合调试阶段？
4. `onerror CONTINUE` 是否可能带来不可预测后果？
5. `PML TRACE ON` 是否会输出执行行信息？
6. Alpha Log 是否适合记录命令和错误消息？
7. `q var LOCAL` 是否可用于查看局部变量？
8. 调试时是否应该优先验证现场而不是凭感觉猜测？

## 本日总结

调试能力是你能否持续写 PML 的关键分水岭。今天你应该已经建立了这套基本方法：

- 用 `handle` 兜底
- 用 `onerror` 控制行为
- 用 `PML TRACE` 看执行
- 用 `q var` 看数据
- 用日志留现场

到这里，你已经具备进入 GUI 开发阶段的技术准备。

## 延伸阅读与来源章节

- `Software Customisation Guide`：Chapter 10, Chapter 12
- `Design Reference Manual - General Commands`：查询、调试、命令行验证相关内容

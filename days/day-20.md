# Day 20：`QUERY` 与 Publisher

## 学习目标

- 理解 `QUERY` 访问外部数据库的基本流程
- 学会最小的 `EXTERNAL OPEN / SEND / GET / CLOSE` 模式
- 认识 `PML Publisher` 的用途、限制和风险
- 建立“集成前先保留源码，发布前先验证兼容”的习惯

## 先修提醒

- 默认你已经完成前 19 天内容。
- 今天的主题不是“把 PML 变成别的语言”，而是让它和外部系统及发布流程接轨。

## 核心讲解

### 1. `QUERY` 的本质是外部数据通道

`Query Reference Manual` 说明，`QUERY` 可以通过 `EXTERNAL` 命令连接外部数据源。

最核心的流程只有四步：

1. `EXTERNAL OPEN`
2. `EXTERNAL SEND`
3. `EXTERNAL GET`
4. `EXTERNAL CLOSE`

你可以把它理解为：打开连接、发请求、取结果、关闭连接。

### 2. 打开连接时要拿到 token

典型例子：

```pml
EXTERNAL OPEN 'ODBC' !!MAINT AS 'DSN=MAINTDAT;'
```

这里的 `!!MAINT` 不是数据库内容，而是连接 token 所保存的位置。之后发送和读取都要依赖它。

### 3. 发送请求和取下一条记录

最典型的模式是：

```pml
EXTERNAL SEND $!!MAINT 'select * from maintdata'
VAR !datarow EXTERNAL GET $!!MAINT NEXT
```

手册特别说明：

- `EXTERNAL GET ... NEXT` 会把一行结果拆成数组元素
- 不需要再自己 `SPLIT`

### 4. 无限循环 + `(79,10)` 是常见读取模式

手册给出的标准模式之一是：

```pml
EXTERNAL SEND $!!MAINT 'select * from maintdata'
DO
  VAR !datarow EXTERNAL GET $!!MAINT NEXT
  HANDLE (79, 10)
    BREAK
  ENDHANDLE
ENDDO
```

这里的关键点是：

- `(79,10)` 常用来表示“没有更多数据”
- 所以非常适合配合无限循环读完结果集

### 5. ODBC 不只是语法问题，还涉及环境

附录部分说明：

- Windows 下常见通过 ODBC 访问
- 连接依赖 DSN
- `daemon_file`、环境变量和驱动配置都可能影响结果

所以外部集成如果跑不通，不要只盯着 SQL 语句，也要检查环境。

### 6. Publisher 用来发布，而不是替你保管源码

`PML Publisher User Guide` 的重点非常明确：

- PML 文件可以加密发布
- 一旦加密后，不应指望再编辑它
- 没有 decryptor
- 必须保留完整源码备份

这几条不是“建议”，而是发布前的硬约束。

### 7. Publisher 的安全边界要讲清楚

手册还特别提醒：

- 加密强度有限
- 推荐类型 4（RC4）作为默认方案
- 不同软件版本之间要检查兼容性
- 旧的 type 3 需要重新从源码加密到 type 4

也就是说，Publisher 更像“分发保护”和“发布流程工具”，不是绝对安全方案。

## 最小可运行示例

### QUERY 最小流程

```pml
EXTERNAL OPEN 'ODBC' !!MAINT AS 'DSN=MAINTDAT;'
EXTERNAL SEND $!!MAINT 'select * from maintdata'
VAR !datarow EXTERNAL GET $!!MAINT NEXT
EXTERNAL CLOSE $!!MAINT
```

### Publisher 常见命令

```text
pmlencrypt -pmllib pmllib_original pmllib
```

这个命令表达的是：按 `PMLLIB` 目录结构，把源码目录中的 PML 文件发布到目标目录。

## 当日练习

### 练习 1：概念题

回答：

1. 为什么说 `QUERY` 的核心流程就是 open、send、get、close？
2. 为什么 Publisher 不能替代源码管理？
3. 为什么发布后的兼容性必须按目标版本逐一验证？

### 练习 2：代码阅读 / 改错题

指出下面问题：

1. 打开了外部连接，却从不 `EXTERNAL CLOSE`。
2. 读取结果集时没有处理“没有更多数据”的结束条件。
3. 直接拿唯一一份源码去加密覆盖，没有保留原始副本。

### 练习 3：PDMS 实操题

即使当前没有外部数据库环境，也请完成设计题：

1. 写出你计划访问的 DSN 名称。
2. 写出一条最简单的 `SELECT` 查询。
3. 写出你准备用什么条件结束读取循环。
4. 再写出你发布 `PMLLIB` 时的源码备份和验证步骤。

## 当日测验

1. `EXTERNAL OPEN` 是否用于建立外部连接？
2. `EXTERNAL SEND` 是否用于发送请求到数据服务器？
3. `EXTERNAL GET ... NEXT` 是否用于逐行取结果？
4. `(79,10)` 是否常用于表示没有更多数据？
5. `EXTERNAL CLOSE` 是否应该成为标准收尾动作？
6. Publisher 是否自带解密器？
7. 加密后的 PML 是否还能被轻松编辑？
8. 发布前是否必须保留完整源码备份？

## 本日总结

今天你接触到的是 PML 走向外部系统和交付过程的两扇门：

- `QUERY` 让你能连到外部数据
- Publisher 让你能把成果打包分发

但这两件事都附带工程纪律：环境要清楚，错误要处理，源码要保留，版本要验证。

## 延伸阅读与来源章节

- `Query Reference Manual`：Chapter 1 到 Chapter 3，Appendix B
- `PML Publisher User Guide 1.0`：Chapter 1 到 Chapter 3

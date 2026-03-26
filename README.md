# PDMS PML 21天中文教程

这是一套面向 PDMS 用户的 PML 入门到实战教程。目标读者默认已经会登录 PDMS、理解基本模块和数据库层级，但还没有系统写过 PML。教程将语言基础、PDMS 数据操作、表单菜单定制、报表、QUERY 与发布串成 21 天的学习路径。

## 适用人群

- 会使用 PDMS，但 PML 基础薄弱的设计、管理员或二次开发人员
- 需要把零散英文手册转成可执行学习路线的人
- 想在 3 周内建立 PML 基础，并能读懂、修改、编写简单定制代码的人

## 你会得到什么

- 21 个按天拆分的学习文件，避免单个超长文档难以导航
- 每天固定包含：学习目标、先修提醒、核心讲解、最小可运行示例、练习、测验、总结、来源章节
- 独立答案册，便于先做题再核对
- 术语表、速查表、来源映射、进阶路线附录

## 建议学习方式

1. 每天先读“学习目标”和“先修提醒”，确认当天重点。
2. 把“最小可运行示例”手敲一遍，不要直接复制。
3. 先独立完成“当日练习”和“当日测验”，再看答案册。
4. 遇到 GUI、报表、QUERY 等偏环境相关内容时，先理解流程，再在有权限的测试环境演练。
5. 把你自己的试验代码统一放到一套独立的 `PMLLIB` 用户目录，不要直接改标准 AppWare。

## 建议环境

- PDMS 12.0 系列或相近版本
- 可见命令行窗口
- 有权限访问用户级 `PMLLIB` 目录
- 最好有一个测试项目或培训项目，不在生产项目上直接试验

## 课程索引

### Week 1：语言基础

- [Day 01](days/day-01.md) PDMS 与 PML 全景
- [Day 02](days/day-02.md) 变量、类型与命名
- [Day 03](days/day-03.md) 对象、成员与自定义对象
- [Day 04](days/day-04.md) 函数、过程与方法
- [Day 05](days/day-05.md) 表达式系统
- [Day 06](days/day-06.md) 控制流与数组
- [Day 07](days/day-07.md) 宏、加载与基础调试

### Week 2：PDMS 数据与界面

- [Day 08](days/day-08.md) PDMS 数据模型入门
- [Day 09](days/day-09.md) 导航、`!!CE` 与 DBRef
- [Day 10](days/day-10.md) 属性读取、修改与会话
- [Day 11](days/day-11.md) 文件、目录与日志
- [Day 12](days/day-12.md) 错误处理与诊断
- [Day 13](days/day-13.md) 表单入门
- [Day 14](days/day-14.md) 回调、事件与生命周期

### Week 3：布局、控件、集成与综合

- [Day 15](days/day-15.md) 表单布局
- [Day 16](days/day-16.md) 常用 Gadget
- [Day 17](days/day-17.md) 菜单、Alert、`FMSYS`
- [Day 18](days/day-18.md) Add-in 与应用集成
- [Day 19](days/day-19.md) Reports 实战
- [Day 20](days/day-20.md) QUERY 与 Publisher
- [Day 21](days/day-21.md) 综合项目与结课考试

### Week 4：管理员命令与维护（扩展）

- [Day 22](days/day-22.md) 管理员命令与项目维护

## 依赖关系

| 阶段 | 必备前置 |
| --- | --- |
| Day 01-07 | 无 |
| Day 08-12 | 建议先完成 Day 01-07 |
| Day 13-18 | 建议先完成 Day 01-12 |
| Day 19-21 | 建议完整跑完前 18 天 |
| Day 22 | 建议先完成 Day 01-21 |

## 练习与考试结构

- 每天至少 3 类练习：概念题、代码阅读/改错题、PDMS 实操题
- 每天附 1 组“考试模式”小测
- Day 07 含阶段考试 1
- Day 14 含阶段考试 2
- Day 21 含阶段考试 3 和结课综合题
- 参考答案统一放在 [答案册](exams/answer-book.md)

## 配套练习文件

- [练习文件总览](exercises/README.md)

## 配套附录

- [术语表](appendices/glossary.md)
- [速查表](appendices/quick-reference.md)
- [来源映射](appendices/source-map.md)
- [进阶路线](appendices/advanced-paths.md)

## 配套示例源码

- [示例源码总览](samples/README.md)
- 建议先跑变量、对象、函数三个最小示例，再进入表单和 `FMSYS` 示例
- 现在已补入 Day 18 的 Add-in 菜单挂接样例，以及 Day 20 的 `QUERY` / Publisher 模板
- 示例目录默认只提供教学最小骨架，真正用于项目时请补足错误处理、命名规范和测试流程

## 使用到的手册

主线资料：

- `Software Customisation Guide.pdf`
- `Software Customisation Reference Manual.pdf`
- `Design Reference Manual - General Commands.pdf`
- `Getting Started with PDMS.pdf`
- `Data Model Reference Manual.pdf`
- `Database Management Reference Manual.pdf`
- `Reporting Reference Manual.pdf`

后段专题：

- `Query Reference Manual.pdf`
- `PML Publisher User Guide 1.0.pdf`

进阶扩展：

- `.NET Customisation User Guide.pdf`
- `Data Access Routines User Guide.pdf`
- `Administrator Command Reference Manual.pdf`

## 使用提醒

- 本教程是中文重组讲解，不是英文手册直译。
- 示例尽量使用手册中可以直接核对的 PML/PDMS 语法。
- 不同公司项目的命名规范、权限策略、目录结构可能不同，请优先遵守你所在项目的标准。

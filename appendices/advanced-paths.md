# 附录 D：学完 21 天后的进阶路线

这部分不进入 21 天主线。原因不是它们不重要，而是它们更偏平台扩展、底层集成、管理员级操作，过早纳入主线会稀释 PML 学习重点。

## 路线 1：PML 深化与大项目 AppWare

适合人群：

- 已经能写简单表单、菜单、报表
- 需要维护公司现有 PML AppWare

建议继续补强：

- `Software Customisation Reference Manual`
- `Database Management Reference Manual`
- `Design Reference Manual - General Commands`

重点方向：

- 更系统地掌握对象、控件方法与事件
- 强化 `DBREF`、伪属性、属性元数据查询
- 建立统一命名、错误处理、日志与升级兼容规范

## 路线 2：.NET Add-in 与 UI 平台扩展

主要来源：

- `.NET Customisation User Guide.pdf`

适合人群：

- 需要把 PDMS 与 .NET 窗口、命令栏、资源文件、数据库接口集成
- 团队已具备 C# 能力

你会接触到的内容：

- Add-in 架构
- `IAddin`、`WindowManager`、命令类
- 菜单与命令栏定制
- 通过 .NET 数据接口访问 `DbElement`、`DbAttribute`
- 与 PMLNet 控件协作

不建议在 PML 入门阶段就重心转到这里，原因是：

- 调试链更长
- 涉及 UI 装载、程序集、资源与部署
- 需要对 PDMS 数据模型和 PML 回调模型先有扎实理解

## 路线 3：Data Access Routines（DAR）

主要来源：

- `Data Access Routines User Guide.pdf`

适合人群：

- 需要在 PML 之外，用 `C/C++` 或旧式外部程序直接访问 PDMS 数据
- 维护历史系统接口

特点：

- 更底层
- 偏接口调用与外部程序编译链接
- 对现代 PML 初学者不是第一优先级

建议定位：

- 当作历史系统对接或高性能数据访问的专项路线
- 不要替代正常的 PML/报表/QUERY 学习主线

## 路线 4：管理员级数据库维护与迁移

主要来源：

- `Administrator Command Reference Manual.pdf`
- `Database Management Reference Manual.pdf`

适合人群：

- 项目管理员
- 负责项目升级、重构、压缩、跨项目转移的人

典型主题：

- Reconfigurer
- Session 压缩与 `MERGE CHANGES`
- 全局项目与 Extract 家族
- 数据转移、重建、事务数据库

风险提醒：

- 这类操作往往直接影响项目数据库完整性
- 不应在没有备份、没有演练的情况下用于生产环境

## 路线 5：以报表和外部数据库为中心的业务自动化

主要来源：

- `Reporting Reference Manual.pdf`
- `Query Reference Manual.pdf`

适合人群：

- 想尽快做出“有业务价值”的自动化成果
- 需要生成物料清单、统计、台账、跨系统查询

建议组合：

- 用 PML 做界面和流程控制
- 用 Reports 做结构化输出
- 用 QUERY 访问外部 SQL/ODBC 数据源

这是 PML 学习之后非常值得优先投入的方向，因为：

- 容易出成果
- 最贴近设计与项目管理现场
- 对现有项目干扰相对小

## 进阶顺序建议

1. 先把 21 天主线完整做完。
2. 优先走“PML 深化与大项目 AppWare”。
3. 如果你的工作重点是报表和台账，再走“报表 + QUERY”。
4. 如果团队明确要做平台级二开，再进入 “.NET Add-in”。
5. DAR 和管理员级迁移只在职责明确时再深挖。

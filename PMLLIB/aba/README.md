# PMLLIB/aba 文件夹说明

## 概览

`PMLLIB/aba` 目录包含一套以 **Assembly Drawing Add-in** 为核心的 PML 资源。根据 `appdraaba.pmlobj` 的文件头注释，它定义了装配图相关的 Add-in 对象，并通过表单、任务、函数和图标完成绘图流程、标注处理、图纸模板与批处理控制。

## 目录结构与作用

- `Forms/`（`.pmlfrm`）
  - UI 表单定义，覆盖“绘图流程控制、模板与图纸列表、标签与区域、任务管理”等场景。
  - 例：`abaprocess.pmlfrm` 为主流程控制表单（Process Drawings Control）。
  - 例：`abatemplatesht.pmlfrm`、`abadrawlist.pmlfrm`、`abatasks.pmlfrm` 分别用于模板、图纸列表和任务列表。

- `Functions/`（`.pmlfnc`）
  - 表单和任务的业务函数集合。
  - 例：`abaarrange.pmlfnc` 用于视图边界内的标签排列。
  - 例：`abatemplate.pmlfnc`、`abapapersizes.pmlfnc`、`abaloadtasks.pmlfnc` 用于模板、纸张、任务加载等基础逻辑。

- `Objects/`（`.pmlobj`）
  - 核心对象与 Add-in 入口。
  - 例：`appdraaba.pmlobj` 定义 Assembly Drawing Add-in 及菜单/工具栏挂接逻辑。
  - 例：`abadrawing.pmlobj`、`abaview.pmlobj`、`abatasklist.pmlobj` 为图纸、视图和任务数据对象。

- `Tasks/`（`.pmlfnc` / `.pmlfrm`）
  - 任务级功能入口，通常与流程按钮或批处理步骤绑定。
  - 例：`abaarrange.pmlfnc`（标签排列）、`abaplot.pmlfnc`（出图）、`abareport.pmlfnc`（报表）。

- `UserTasks/`（`.pmlfnc` / `.pmlfrm`）
  - 面向不同专业或配置的用户任务集（如 grids、keyplan、scale、dimensioning）。
  - 例：`aaagrids.pmlfnc`、`apsgrids.pmlfnc`、`samgrids.pmlfnc`。

- `Icons/`（`.png`）
  - 表单按钮与状态提示图标，如视图方向、提示/警告等。

## 文件类型统计（当前目录）

- `.pmlfnc`：58 个  
- `.pmlfrm`：52 个  
- `.pmlobj`：14 个  
- `.png`：15 个  

## 典型调用关系（简化）

1. `appdraaba.pmlobj` 作为 Add-in 入口挂接菜单/工具栏与表单。
2. 表单（`Forms/`）提供交互界面，驱动任务与函数调用。
3. 任务（`Tasks/` / `UserTasks/`）作为流程执行单元。
4. 函数（`Functions/`）提供通用处理逻辑与计算能力。
5. 图标（`Icons/`）用于界面按钮和状态显示。

## 维护建议

- 标准库文件不建议直接修改；可按公司规范复制到自定义 `PMLLIB` 目录后再调整。
- 若需要追踪入口与菜单挂接，从 `Objects/appdraaba.pmlobj` 开始梳理。

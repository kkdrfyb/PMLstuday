# 附录 A：PML / PDMS 术语表

## 基础术语

- **PML（Programmable Macro Language）**：AVEVA/PDMS 的可编程宏语言。
- **PML1**：较早期的表达式和宏体系，很多老代码、规则和报表模板仍会用到。
- **PML2**：更适合 GUI、对象、方法、表单和菜单定制的较新体系。
- **Macro（宏）**：按顺序执行命令文件，常用于批处理和快速自动化。
- **Function（函数）**：可带参数、可返回值的 PML 代码单元。
- **Procedure（过程）**：不返回值的函数形态。
- **Method（方法）**：绑定在对象上的函数。
- **Object（对象）**：PML2 中的变量实例，本质带类型、成员和方法。
- **Member（成员）**：对象内部数据项，如 `.Name`、`.Val`。
- **Attribute（属性）**：PDMS 元素的数据字段，也用于描述对象/控件属性。

## 变量与类型

- **Local Variable（局部变量）**：以 `!` 开头，只在当前宏或函数中有效。
- **Global Variable（全局变量）**：以 `!!` 开头，生命周期通常覆盖整个会话。
- **STRING**：文本类型。
- **REAL**：数值类型，PML 没有独立整数类型。
- **BOOLEAN**：布尔类型，值为 `TRUE` 或 `FALSE`。
- **ARRAY**：数组类型，可稀疏、可异构、可嵌套。
- **UNSET**：已定义但当前无有效值。
- **UNDEFINED**：变量或数组元素尚不存在。

## PDMS 数据

- **CE（Current Element）**：当前元素。
- **!!CE**：跟踪当前元素的全局 DBREF 变量。
- **DBREF**：指向 PDMS 数据库元素的引用对象。
- **WORLD / SITE / ZONE**：PDMS 设计数据库的上层层级。
- **EQUI / SUBE**：设备与子设备元素类型。
- **PIPE / BRAN**：管道与支管元素类型。
- **UDET（User Defined Element Type）**：用户定义元素类型。
- **UDA（User Defined Attribute）**：用户定义属性。
- **Pseudo Attribute（伪属性）**：查询时动态计算的属性，通常不能直接设值。

## 数据库与协同

- **MDB（Multiple Database）**：一个会话中挂接的一组数据库。
- **SAVEWORK**：把当前修改写入数据库，形成新 session。
- **GETWORK**：拉取其他用户已经保存的最新修改。
- **Session**：一次保存形成的数据库变更记录。
- **Claim（申领）**：在多写环境中取得某元素修改权。
- **DAC（Data Access Control）**：数据访问控制机制。
- **Extract**：基于多写数据库的长期工作区/分支。
- **Variant**：更自由的 Extract 变体，冲突通常在 flush 时才暴露。

## 表单与菜单

- **Form**：PML 定义的窗口或界面容器。
- **Gadget**：表单上的控件总称。
- **Callback**：事件触发时执行的表达式、函数或方法。
- **Open Callback**：能接收事件上下文的回调方式。
- **Dialog Form**：独立对话框式表单。
- **MDI Form / Document**：嵌入主界面的文档式表单。
- **Frame**：分组容器，可用于布局和单选组管理。
- **Anchor**：控件相对边界的锚定方式。
- **Dock**：控件贴靠容器边缘并随容器伸缩的方式。
- **Bar Menu**：主菜单栏菜单。
- **Popup Menu**：右键弹出菜单。

## 调试与输出

- **Alpha Log**：文本日志输出窗口或日志机制。
- **PML TRACE**：PML 跟踪命令，用于调试执行流程。
- **Report Template**：报表模板。
- **Runtime Prompt**：运行报表时允许用户填写的参数。
- **QUERY**：PDMS/REVIEW 中访问外部数据库的工具。
- **Publisher**：加密/发布 PML 文件的工具。
- **PMLLIB**：PML 搜索路径，用于自动定位函数、对象、表单等文件。

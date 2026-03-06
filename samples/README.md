# PDMS PML 示例源码

## 说明

这组文件是给 [21天教程主文档](/F:/迅雷下载/PDMS帮助u文档/README.md) 配套的最小示例源码。目标不是做成完整项目，而是让你能把手册里的关键语法真正敲一遍、跑一遍。

所有示例都尽量只使用本目录手册中已经能直接核对的语法：

- `Software Customisation Guide`
- `Software Customisation Reference Manual`
- `Database Management Reference Manual`
- `Query Reference Manual`

## 使用前准备

1. 把需要的 `.pmlobj`、`.pmlfnc`、`.pmlfrm`、`.pmlmac` 放到你的用户 `PMLLIB` 目录，或把本目录加入你的 `PMLLIB` 搜索路径。
2. 在 PDMS 命令行中执行一次重扫或重载，例如按你的环境使用 `pml scan`、`pml rehash` 或 `loadform`。
3. 所有数据库修改和表单测试都只在测试项目中进行。

## 文件对应关系

- Day 01-02
  - [vars-demo.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/01-basics/vars-demo.pmlmac)
- Day 03
  - [factory.pmlobj](/F:/迅雷下载/PDMS帮助u文档/samples/03-objects/factory.pmlobj)
  - [factory-demo.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/03-objects/factory-demo.pmlmac)
- Day 04
  - [geometry.pmlfnc](/F:/迅雷下载/PDMS帮助u文档/samples/04-functions/geometry.pmlfnc)
  - [geometry-demo.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/04-functions/geometry-demo.pmlmac)
- Day 08-10
  - [ce-inspect.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/08-db/ce-inspect.pmlmac)
- Day 11
  - [file-tools.pmlfnc](/F:/迅雷下载/PDMS帮助u文档/samples/11-files/file-tools.pmlfnc)
  - [demo-input.txt](/F:/迅雷下载/PDMS帮助u文档/samples/11-files/demo-input.txt)
- Day 13-14
  - [hello.pmlfrm](/F:/迅雷下载/PDMS帮助u文档/samples/13-forms/hello.pmlfrm)
  - [cequery.pmlfrm](/F:/迅雷下载/PDMS帮助u文档/samples/13-forms/cequery.pmlfrm)
- Day 17
  - [fmdemo.pmlfrm](/F:/迅雷下载/PDMS帮助u文档/samples/17-fmsys/fmdemo.pmlfrm)
- Day 18
  - [18-addins 说明](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/README.md)
  - [appaddquerymenufield.pmlobj](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/appaddquerymenufield.pmlobj)
  - [ADDQUERYMENUFIELD](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/DES/ADDINS/ADDQUERYMENUFIELD)
- Day 20
  - [20-query-publisher 说明](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/README.md)
  - [query-adminspecial-demo.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/query-adminspecial-demo.pmlmac)
  - [publish-pmllib-template.cmd](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/publish-pmllib-template.cmd)

## 建议演练顺序

1. 先跑 `vars-demo.pmlmac`、`factory-demo.pmlmac`、`geometry-demo.pmlmac`。
2. 再打开一个安全的当前元素，运行 `ce-inspect.pmlmac`。
3. 把 [hello.pmlfrm](/F:/迅雷下载/PDMS帮助u文档/samples/13-forms/hello.pmlfrm) 放进 `PMLLIB` 后，直接执行 `show !!hello`。
4. 再试 [cequery.pmlfrm](/F:/迅雷下载/PDMS帮助u文档/samples/13-forms/cequery.pmlfrm) 和 [fmdemo.pmlfrm](/F:/迅雷下载/PDMS帮助u文档/samples/17-fmsys/fmdemo.pmlfrm)。
5. 最后按 Day 18 和 Day 20 的说明，分别试 Add-in 挂接和 QUERY / Publisher 模板。

## 运行提示

- 宏文件通常用命令行执行，例如按你的环境方式运行相应 `.pmlmac`。
- 表单文件在可被搜索到后，可直接 `show !!hello`、`show !!cequery`、`show !!fmdemo`。
- [file-tools.pmlfnc](/F:/迅雷下载/PDMS帮助u文档/samples/11-files/file-tools.pmlfnc) 里的函数需要你根据自己的测试目录提供输入和输出路径。
- Add-in 示例除了 `PMLLIB` 外，还需要把定义文件放到对应模块的 `ADDINS` 目录。
- QUERY 示例依赖外部 ODBC 环境；Publisher 模板只适合在备份完源码后于测试环境演练。

## 注意

- 示例刻意保持最小化，很多地方没有加入完整项目级错误处理。
- 涉及 `!!CE`、属性读取和文件输出时，请先确认当前环境、当前元素和路径都正确。
- 这些示例适合教学，不应直接复制到生产项目后不加审查就投入使用。

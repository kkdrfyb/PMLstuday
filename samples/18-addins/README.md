# Day 18 Add-in 示例

## 文件说明

- [appaddquerymenufield.pmlobj](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/appaddquerymenufield.pmlobj)
  - 最小 `APPMENU` 挂接对象
  - 对应 `Software Customisation Guide` Chapter 23 的菜单扩展示例
- [ADDQUERYMENUFIELD](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/DES/ADDINS/ADDQUERYMENUFIELD)
  - Add-in 定义文件示例
  - 放在 `%PDMSUI%\\DES\\ADDINS` 这一类模块目录下

## 使用方式

1. 把 [appaddquerymenufield.pmlobj](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/appaddquerymenufield.pmlobj) 放到用户 `PMLLIB` 可搜索目录。
2. 把 [ADDQUERYMENUFIELD](/F:/迅雷下载/PDMS帮助u文档/samples/18-addins/DES/ADDINS/ADDQUERYMENUFIELD) 放到目标模块的 `ADDINS` 目录。
3. 重载 `PMLLIB` 和 UI 配置后，进入 `PIPE` 应用检查是否出现 `Query Owner` 菜单项。

## 说明

- 这里保留了手册中的 `q owner` callback，便于对照手册理解菜单参数的含义。
- 这个示例只演示“如何挂进应用菜单”，没有扩展成完整项目级功能。
- 真正项目中应统一自定义对象前缀、菜单命名和版本兼容检查。

# Day 20 QUERY / Publisher 示例

## 文件说明

- [query-adminspecial-demo.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/query-adminspecial-demo.pmlmac)
  - 按 `EXTERNAL OPEN / SEND / GET / CLOSE` 最小流程演示 ODBC 查询
  - 使用手册示例里的 `AdminSpecial` DSN 和 `select * from DSN`
- [publish-pmllib-template.cmd](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/publish-pmllib-template.cmd)
  - `pmlencrypt -pmllib` 的批处理模板
  - 用来演示“先保留源码，再发布目标目录”的基本流程

## 使用方式

1. 先确认 Windows ODBC 中存在 `AdminSpecial` 这一测试 DSN，或按你的环境改成其他 DSN。
2. 把 [query-adminspecial-demo.pmlmac](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/query-adminspecial-demo.pmlmac) 放进用户 `PMLLIB` 后，在命令行执行。
3. 使用 [publish-pmllib-template.cmd](/F:/迅雷下载/PDMS帮助u文档/samples/20-query-publisher/publish-pmllib-template.cmd) 前，先准备一份独立的源码备份目录。

## 说明

- QUERY 是否能跑通，取决于 DSN、驱动、权限和外部环境，不只是 SQL 语句本身。
- Publisher 模板只示范发布流程，不替代源码管理、版本控制或测试验证。

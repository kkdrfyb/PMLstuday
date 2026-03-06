# 附录 B：PML 与 PDMS 速查表

## 1. 常见变量写法

```pml
!LocalName = 'Pump-A'
!!GlobalCount = 10
!Flag = TRUE
!Items = ARRAY()
```

## 2. 常见对象与函数模式

```pml
define object FACTORY
member .Name is STRING
member .Workers is REAL
endobject

!Plant = object FACTORY()
!Plant.Name = 'ProcessA'
!Plant.Workers = 451

define function !!Area(!Length is REAL, !Width is REAL) is REAL
!Area = !Length * !Width
return !Area
endfunction
```

## 3. 常见表达式与控制流

```pml
!NewValue = !OldValue + 1
!Label = !Code & '-' & !Number

if (!Word EQ 'Soup') then
!Starter = TRUE
endif

do !i from 1 to 10
break if (!i GT 8)
enddo
```

## 4. 常见数组操作

```pml
!A = ARRAY()
!A[1] = 'One'
!A.Append('Two')
!Count = !A.Size()
!Parts = 'A,B,C'.Split(',')
!A.Sort()
!A.Delete()
```

## 5. 常见 PDMS 导航命令

```text
/PUMP99
OWNER
END
SITE
NEXT
NEXT CYL
FIRST MEMBER
LAST 2 CYL
GOTO CREF
SAME
Q (NEXT BOX)
```

## 6. 常见属性查询与赋值

```text
Q XLEN
Q OLD XLEN
Q PPOS(1)
Q XLEN OF /MYBOX
```

```pml
!Len = XLEN
!Desc = DESC OF /MYBOX
!Old = !!CE.Attribute('XLEN')
!!CE.XLEN = 99
XLEN 99
```

## 7. `!!CE` 与 DBREF

```pml
!Ele = !!CE
!NextBox = (NEXT BOX)
!Owner = !!CE.Owner()
!Name = !!CE.Name()
!Type = !!CE.Type()
```

说明：

- 赋值 ID 表达式给 PML 变量时不会改变当前 CE。
- `!!CE` 只是“当前元素引用”，不是普通字符串名。

## 8. 文件与日志

```pml
!F = object FILE('/tmp/out.txt')
```

常用思路：

- 把日志写入文件对象
- 用数组承接多行内容
- 用 Alpha Log 打印调试信息

## 9. 表单骨架

```pml
setup form !!MyForm dialog
title 'My Form'
path down
paragraph .msg text 'Hello PML'
button .ok OK
exit

define method .MyForm()
-- Constructor
endmethod
```

## 10. 常见控件定义

```pml
toggle .Bold 'Bold'
text .Width 'Width' width 5 is REAL
option .Colour 'Colour' width 5
list .Items 'Select some' width 20 height 10
paragraph .Message text 'Text string'
frame .frame1 'Frame 1'
```

## 11. 常见表单属性与方法

```pml
!!MyForm.keyboardfocus = !!MyForm.Textfield
!!MyForm.Textfield.Setfocus()
!!MyForm.List.Active = FALSE
!!MyForm.List.Visible = FALSE
!Gadget.Refresh()
```

## 12. Alert 与 FMSYS

```pml
!Answer = !!Alert.Question('OK to continue?')
!Code = !!Alert.Input('Type Item code:', 'P10101')
!!FMSYS.setProgress(0)
!Doc = !!FMSYS.currentDocument()
!Loaded = !!FMSYS.loadForm('!!MyForm')
```

## 13. QUERY 最小套路

```text
EXTERNAL OPEN 'ODBC' !!MAINT AS 'DSN=MAINTDAT;'
EXTERNAL SEND $!!MAINT 'select * from maintdata'
VAR !datarow EXTERNAL GET $!!MAINT NEXT
EXTERNAL CLOSE $!!MAINT
```

## 14. 调试时优先检查

- 当前 CE 是否正确
- 变量类型是否匹配
- 数组元素是否 `DEFINED()`
- 回调是在什么事件下触发
- 表单文件是否已重新扫描/重载
- 是否需要 `SAVEWORK` 或 `GETWORK`
- 多写环境下是否已 claim

## 15. 初学者高频坑

- 把字符串 `'TRUE'` 当成 BOOLEAN `TRUE`
- 忘记参数按引用传递，函数里改了实参
- 把 PML2 表达式规则误用到所有命令上下文
- 在标准 AppWare 上直接修改源码
- 忘记把自定义文件放到 `PMLLIB`
- 在生产项目直接试错

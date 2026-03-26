# Day 04锛氬嚱鏁般€佽繃绋嬩笌鏂规硶

## 瀛︿範鐩爣

- 瀛︿細瀹氫箟甯﹀弬鏁般€佸甫杩斿洖鍊肩殑 PML 鍑芥暟
- 鐞嗚В鈥滆繃绋嬧€濆拰鈥滃嚱鏁扳€濈殑鍖哄埆
- 鐞嗚В鏂规硶涓庢櫘閫氬嚱鏁扮殑宸埆
- 鎺屾彙 PML 鍙傛暟鎸夊紩鐢ㄤ紶閫掑甫鏉ョ殑鍓綔鐢?
## 鍏堜慨鎻愰啋

- 榛樿浣犲凡缁忎細瀹氫箟瀵硅薄鍜屾垚鍛樸€?- 浠婂ぉ鐨勯噸鐐规槸鈥滄€庝箞灏佽閫昏緫鈥濓紝涓嶆槸 GUI銆?
## 鏍稿績璁茶В

### 1. 涓轰粈涔堣浠庡畯璧板悜鍑芥暟

瀹忛€傚悎椤哄簭鎵ц鍛戒护锛屼絾涓€鏃︿綘闇€瑕侊細

- 杩斿洖璁＄畻缁撴灉
- 澶嶇敤閫昏緫
- 缁欎笉鍚岃緭鍏ヨ绠椾笉鍚岃緭鍑?
灏卞簲璇ヤ紭鍏堣€冭檻鍑芥暟銆?
### 2. 甯﹁繑鍥炲€肩殑鍑芥暟

鎵嬪唽涓殑缁忓吀渚嬪瓙锛?
```pml
define function !!Area(!Length is REAL, !Width is REAL) is REAL
!Area = !Length * !Width
return !Area
endfunction
```

杩欐浠ｇ爜浣犺璁颁綇鍥涗欢浜嬶細

1. 鍑芥暟鍚嶉€氬父鏄叏灞€鍚?2. 鍙傛暟甯︾被鍨?3. 杩斿洖鍊间篃甯︾被鍨?4. `return` 杩斿洖鐨勬槸鍙橀噺鍊?
璋冪敤鏂瑰紡锛?
```pml
!PartLength = 7
!PartWidth = 6
!PartArea = !!Area(!PartLength, !PartWidth)
```

### 3. 杩囩▼锛氭病鏈夎繑鍥炲€肩殑鍑芥暟

鎵嬪唽鎶娾€滀笉杩斿洖鍊肩殑鍑芥暟鈥濈О浣?**PML Procedure**銆傚畠鏇村儚鎵ц鍔ㄤ綔鑰屼笉鏄绠楄〃杈惧紡銆?
鐞嗚В涓婂彲浠ヨ繖鏍峰尯鍒嗭細

- **鍑芥暟**锛氬叧娉ㄢ€滅畻鍑轰竴涓粨鏋溾€?- **杩囩▼**锛氬叧娉ㄢ€滃仛涓€浠朵簨鈥?
### 4. 杈撳嚭鍙傛暟涓庢寜寮曠敤浼犻€?
PML 鐨勯噸瑕佺壒鎬ф槸锛氬弬鏁版寜寮曠敤浼犻€掋€傛墜鍐屾槑纭彁閱掞紝鍑芥暟鍐呴儴鏀瑰弬鏁板€硷紝浼氬奖鍝嶈皟鐢ㄦ柟銆?
渚嬪锛?
```pml
define function !!LengthAndTrim(!Name is STRING, !Length is REAL)
!Name = !Name.Trim()
!Length = !Name.Length()
endfunction
```

杩欐剰鍛崇潃锛?
- `!Name` 琚紶杩涘幓鍚庯紝鍑芥暟閲屾敼瀹冿紝澶栭潰涔熶細鍙?- `!Length` 鍙互浣滀负杈撳嚭鍙傛暟

鎵€浠ヨ繖绉嶈皟鐢ㄦ槸鍚堢悊鐨勶細

```pml
!Name = ' FRED '
!Length = REAL()
!!LengthAndTrim(!Name, !Length)
```

鑰岃繖绉嶅氨涓嶅锛?
```pml
!!LengthAndTrim(' FRED ', 4)
```

鍘熷洜涓嶆槸璇硶鑺卞摠锛岃€屾槸鍑芥暟娌℃硶鏀逛竴涓父閲忋€?
### 5. 鏂规硶涓庡嚱鏁扮殑鍖哄埆

鏅€氬嚱鏁版槸鈥滃叏灞€鍙皟鐢ㄩ€昏緫鈥濄€傛柟娉曟槸鈥滃璞¤嚜宸辩殑閫昏緫鈥濄€?
渚嬪锛?
- `!!Area(...)` 鏄櫘閫氬嚱鏁?- `!MyArray.Size()` 鏄暟缁勫璞＄殑鏂规硶
- `!this.calcArea()` 鏄〃鍗曞璞＄殑鏂规硶

鍒ゆ柇鎬濊矾寰堢畝鍗曪細

- 鍓嶉潰鏄璞″悕鍐嶇偣鍑烘潵鐨勶紝閫氬父鏄柟娉?- 鐩存帴鐢ㄥ叏灞€鍚嶈皟鐢ㄧ殑锛岄€氬父鏄嚱鏁?
### 6. 浠€涔堟椂鍊欏啓鍑芥暟锛屼粈涔堟椂鍊欏啓鏂规硶

鎺ㄨ崘瑙勫垯锛?
- 閫昏緫鍜屾煇涓璞″己缁戝畾锛屽氨鍐欐柟娉?- 閫昏緫涓庝换浣曞叿浣撳璞℃棤鍏筹紝涓旈渶瑕佸澶勫鐢紝灏卞啓鍑芥暟

渚嬪锛?
- 璁＄畻琛ㄥ崟鏌愪袱涓枃鏈鐨勯潰绉細鏇撮€傚悎鍐欒〃鍗曟柟娉?- 閫氱敤闈㈢Н鍏紡锛氭洿閫傚悎鍐欏叏灞€鍑芥暟

### 7. ANY 鍙傛暟瑕佽皑鎱?
鎵嬪唽鎻愬埌鍙傛暟鍙互瀹氫箟鎴?`ANY`銆傝繖缁欎簡鏇撮珮鐏垫椿鎬э紝浣嗕篃鎰忓懗鐫€浣犺嚜宸辫鎵挎媴绫诲瀷鎺у埗璐ｄ换銆傚鍒濆鑰呮潵璇达紝涓嶅缓璁竴涓婃潵灏卞ぇ閲忎娇鐢?`ANY`銆?
## 鏈€灏忓彲杩愯绀轰緥

```pml
define function !!Area(!Length is REAL, !Width is REAL) is REAL
!Area = !Length * !Width
return !Area
endfunction

!PartLength = 7
!PartWidth = 6
!PartArea = !!Area(!PartLength, !PartWidth)
```

鍙户缁皾璇曡緭鍑哄弬鏁扮増鏈細

```pml
define function !!LengthAndTrim(!Name is STRING, !Length is REAL)
!Name = !Name.Trim()
!Length = !Name.Length()
endfunction
```

## 褰撴棩缁冧範

### 缁冧範 1锛氭蹇甸

鍥炵瓟锛?
1. 涓轰粈涔堣鈥滃畯涓嶆槸鍑芥暟鐨勬浛浠ｅ搧鈥濓紵
2. PML 鍙傛暟鎸夊紩鐢ㄤ紶閫掍細甯︽潵浠€涔堜究鍒╋紵鍙堜細甯︽潵浠€涔堥闄╋紵
3. 涓轰粈涔堝璞＄浉鍏抽€昏緫鏇撮€傚悎鍐欐垚鏂规硶锛?
### 缁冧範 2锛氫唬鐮侀槄璇?/ 鏀归敊棰?
鏀规涓嬮潰鐨勫嚱鏁帮細

```pml
define function !!Area(!Length is REAL, !Width is REAL)
!Area = !Length * !Width
endfunction
```

瑕佹眰锛?
- 璁╁畠鏄惧紡杩斿洖 `REAL`
- 琛ヤ笂姝ｇ‘鐨?`return`

### 缁冧範 3锛歅DMS 瀹炴搷棰?
鍐欎竴涓綘鑷繁鐨勫皬鍑芥暟锛屼换閫夊叾涓€锛?
- `!!Perimeter(!Length is REAL, !Width is REAL) is REAL`
- `!!MakeTag(!Code is STRING, !Index is REAL) is STRING`

骞舵墜宸ヨ皟鐢ㄥ畠 2 娆★紝纭涓嶅悓杈撳叆鑳藉緱鍒颁笉鍚岀粨鏋溿€?
### 练习 4：PMLLIB 阅读

阅读练习文件并完成任务：

- [exercises/day-04-pmllib-functions.md](../exercises/day-04-pmllib-functions.md)

## 褰撴棩娴嬮獙

1. 鍑芥暟鐨勫弬鏁版槸鍚﹀彲浠ュ０鏄庣被鍨嬶紵
2. 鍑芥暟杩斿洖鍊兼槸鍚︿篃鑳藉０鏄庣被鍨嬶紵
3. 涓嶈繑鍥炲€肩殑鍑芥暟鍦ㄦ墜鍐屼腑閫氬父鍙粈涔堬紵
4. PML 鍙傛暟榛樿鏄寜鍊艰繕鏄寜寮曠敤浼犻€掞紵
5. 涓轰粈涔堜笉鑳芥妸甯搁噺褰撲綔杈撳嚭鍙傛暟鍘讳慨鏀癸紵
6. `!MyArray.Size()` 鏇存帴杩戝嚱鏁拌繕鏄柟娉曪紵
7. 涓庡璞℃棤鍏崇殑閫氱敤閫昏緫鏇撮€傚悎鍐欐垚浠€涔堬紵
8. 鍒濆鑰呮槸鍚﹀簲璇ュぇ閲忎娇鐢?`ANY` 鍙傛暟锛熶负浠€涔堬紵

## 鏈棩鎬荤粨

浠婂ぉ鐨勬牳蹇冧笉鏄€滀細鍐欎竴涓潰绉嚱鏁扳€濓紝鑰屾槸鏄庣櫧锛?
- 閫昏緫鍙互灏佽
- 灏佽浠ュ悗鍙互澶嶇敤
- 鍙傛暟鍜岃繑鍥炲€奸兘鏈夌被鍨嬭竟鐣?- 鎸夊紩鐢ㄤ紶閫掍細璁╁嚱鏁版棦寮哄ぇ涔熷嵄闄?
鍚庨潰浣犲鍥炶皟銆佽〃鍗曟柟娉曘€佹姤琛ㄤ笂涓嬫枃鏃讹紝杩欎簺姒傚康閮戒細鍙嶅鍑虹幇銆?
## 寤朵几闃呰涓庢潵婧愮珷鑺?
- `Software Customisation Guide`锛歋ection 2.6
- `Software Customisation Reference Manual`锛欼ntroduction
- 本地 PMLLIB 示例：PMLLIB/design/functions/aidplinedraw.pmlfnc，PMLLIB/aba/Functions/abaarrange.pmlfnc

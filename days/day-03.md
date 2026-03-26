# Day 03锛氬璞°€佹垚鍛樹笌鑷畾涔夊璞?
## 瀛︿範鐩爣

- 鐞嗚В鈥淧ML2 鍙橀噺鏈韩灏辨槸瀵硅薄鈥濊繖浠朵簨
- 瀛︿細瀹氫箟鐢ㄦ埛鑷畾涔夊璞＄被鍨?- 鎺屾彙鎴愬憳璧嬪€间笌鎴愬憳璇诲彇鐨勫熀鏈柟寮?- 鐞嗚В `.pmlobj` 涓?`PMLLIB` 鐨勫叧绯?
## 鍏堜慨鎻愰啋

- 浠婂ぉ鏄湪 Day 02 鐨勫彉閲忓熀纭€涓婄户缁墠杩涖€?- 濡傛灉浣犲灞€閮?鍏ㄥ眬鍙橀噺鍜屽熀纭€绫诲瀷杩樹笉鐔燂紝鍏堝洖椤句笂涓€澶┿€?
## 鏍稿績璁茶В

### 1. PML2 涓轰粈涔堣鈥滃彉閲忓氨鏄璞♀€?
鎵嬪唽鐨勬牳蹇冭〃杩版槸锛?
- 姣忎釜鍙橀噺閮芥湁瀵硅薄绫诲瀷
- 瀵硅薄鏈夋垚鍛?- 瀵硅薄鏈夋柟娉?
杩欐剰鍛崇潃 PML2 涓嶅彧鏄€滄妸鍛戒护鍐欒繘鏂囦欢鈥濓紝鑰屾槸宸茬粡鎺ヨ繎瀵硅薄鍖栫紪绋嬨€傝櫧鐒跺畠娌℃湁瀹屾暣缁ф壙鏈哄埗锛屼絾瀵瑰垵瀛﹁€呮潵璇村凡缁忚冻澶熸瀯寤烘竻鏅扮粨鏋勩€?
### 2. 鎴愬憳鏄粈涔?
瀵硅薄閲岀殑鏁版嵁椤瑰彨鎴愬憳銆傛瘮濡備竴涓伐鍘傚璞★紝鍙兘鏈夛細

- 鍚嶇О
- 宸ヤ汉鏁?- 浜ч噺

瀹氫箟鍚庡氨鍙互閫氳繃鐐瑰彿璁块棶銆?
### 3. 鑷畾涔夊璞＄被鍨嬬殑鏈€灏忓啓娉?
鎵嬪唽缁欏嚭杩囬潪甯搁€傚悎鍏ラ棬鐨勪緥瀛愶細

```pml
define object FACTORY
member .Name is STRING
member .Workers is REAL
member .Output is REAL
endobject
```

杩欓噷鐨勯噸鐐逛笉鏄鍏抽敭瀛楋紝鑰屾槸寤虹珛涓変釜姒傚康锛?
1. 鍏堝畾涔夌被鍨嬶紝鍐嶅垱寤哄璞?2. 绫诲瀷鍐冲畾鏈夊摢浜涙垚鍛?3. 鎴愬憳绫诲瀷涔熻绾︽潫

### 4. 鍒涘缓瀵硅薄瀹炰緥

鑷畾涔夊璞′笉鏄潬 `= 123` 鑷姩鎺ㄦ柇鍑烘潵鐨勶紝鑰屾槸瑕佹樉寮忓垱寤猴細

```pml
!NewPlant = object FACTORY()
```

鐒跺悗鍐嶈缃垚鍛橈細

```pml
!NewPlant.Name = 'ProcessA'
!NewPlant.Workers = 451
!NewPlant.Output = 2001
```

璇诲彇鎴愬憳涔熶竴鏍凤細

```pml
!People = !NewPlant.Workers
```

### 5. 瀵硅薄鍙互宓屽

鎵嬪唽杩樼粰杩囧璞℃垚鍛橀噷鍐嶆斁瀵硅薄鐨勪緥瀛愶細

```pml
define object PRODUCT
member .Code is STRING
member .Total is REAL
member .Site is FACTORY
endobject
```

杩欒鏄庡璞′笉浠呰兘瑁呭熀鏈被鍨嬶紝杩樿兘瑁呭彟涓€涓璞°€備綘鍚庨潰鍋氳〃鍗曠姸鎬併€侀厤缃璞°€佹姤琛ㄤ笂涓嬫枃鏃堕兘浼氱敤鍒拌繖绉嶇粨鏋勩€?
### 6. `.pmlobj` 鏂囦欢濡備綍缁勭粐

鎵嬪唽寤鸿锛?
- 瀵硅薄瀹氫箟閫氬父鏀惧湪涓庡璞″悕瀵瑰簲鐨勫皬鍐欐枃浠朵腑
- 鍚庣紑涓?`.pmlobj`
- 鏂囦欢鏀惧湪 `PMLLIB` 鎼滅储璺緞涓?
渚嬪锛?
- 绫诲瀷鍚嶏細`FACTORY`
- 鏂囦欢鍚嶏細`factory.pmlobj`

杩欐牱 PML 鍦ㄩ渶瑕佹椂鍙互鑷姩鍔犺浇銆?
### 7. 涓轰粈涔堝璞℃瘮涓€鍫嗘暎鍙橀噺鏇撮€傚悎闀挎湡缁存姢

濡傛灉浣犳妸涓€涓€滆澶囩粺璁′笂涓嬫枃鈥濆啓鎴?12 涓叏灞€鍙橀噺锛屽悗闈㈠熀鏈竴瀹氫細娣蜂贡銆?
鑰屽璞＄殑濂藉鏄細

- 鏁版嵁褰掍竴澶?- 鍛藉悕鏇存竻鏅?- 浠ュ悗鍙互缁х画缁欏畠鍔犳柟娉?
鎵€浠ヤ粠浠婂ぉ璧凤紝浣犲彲浠ラ€愭鎶娾€滅浉鍏冲彉閲忔墦鍖呮垚瀵硅薄鈥濆綋浣滈粯璁ゆ€濊矾銆?
## 鏈€灏忓彲杩愯绀轰緥

```pml
define object FACTORY
member .Name is STRING
member .Workers is REAL
member .Output is REAL
endobject

!Plant = object FACTORY()
!Plant.Name = 'ProcessA'
!Plant.Workers = 451
!Plant.Output = 2001
!People = !Plant.Workers
```

瑙傚療鐐癸細

- `!Plant` 鐨勭被鍨嬩笉鏄?`STRING`銆乣REAL`锛岃€屾槸 `FACTORY`
- `.Name`銆乣.Workers`銆乣.Output` 閮芥湁绫诲瀷绾︽潫

## 褰撴棩缁冧範

### 缁冧範 1锛氭蹇甸

鍥炵瓟锛?
1. 涓轰粈涔堣 PML2 鍙橀噺鏄璞★紵
2. 涓轰粈涔堣鍏?`define object` 鍐?`object FACTORY()`锛?3. 瀵硅薄鎴愬憳閲屾斁鍙︿竴涓璞★紝鏈変粈涔堝疄闄呬环鍊硷紵

### 缁冧範 2锛氫唬鐮侀槄璇?/ 鏀归敊棰?
鎸囧嚭闂骞舵敼姝ｏ細

```pml
define object PRODUCT
member Code is STRING
member .Total is NUMBER
endobject

!P = PRODUCT()
!P.Code = 'A100'
```

### 缁冧範 3锛歅DMS 瀹炴搷棰?
灏濊瘯璁捐涓€涓綘鑷繁鐨勫璞＄被鍨嬶紝浠婚€変竴涓満鏅細

- 璁惧鎽樿 `EQUIPINFO`
- 鎶ヨ〃鍙傛暟 `REPORTCFG`
- 鐧诲綍涓婁笅鏂?`SESSIONINFO`

瑕佹眰鑷冲皯鏈?3 涓垚鍛橈紝骞跺啓鍑哄垱寤哄璞″拰璧嬪€肩殑绀轰緥銆?
### 缁冧範 4锛歅MLLIB 闃呰

闃呰缁冧範鏂囦欢骞跺畬鎴愪换鍔★細

- [exercises/day-03-pmllib-objects.md](../exercises/day-03-pmllib-objects.md)

## 褰撴棩娴嬮獙

1. 鑷畾涔夊璞＄被鍨嬩娇鐢ㄤ粈涔堝叧閿瓧寮€濮嬪畾涔夛紵
2. 鎴愬憳鍚嶅墠涓轰粈涔堣甯︾偣鍙凤紵
3. `object FACTORY()` 鐨勪綔鐢ㄦ槸浠€涔堬紵
4. 涓€涓璞＄殑鎴愬憳绫诲瀷鏄惁鍙互鍐嶆槸鍙︿竴涓璞★紵
5. `.pmlobj` 鏂囦欢閫氬父搴旀斁鍦ㄥ摢涓悳绱㈣矾寰勪笅锛?6. 绫诲瀷鍚嶅拰鍙橀噺鍚嶅湪鍛藉悕椋庢牸涓婃槸鍚﹀缓璁畬鍏ㄤ竴鏍凤紵
7. 鑻ュ璞℃垚鍛樼被鍨嬩笉鍖归厤锛孭ML 鏄惁搴旀姤閿欙紵
8. 鈥滃璞″彧鏄彉閲忔崲涓悕瀛椻€濊繖鍙ヨ瘽瀵逛笉瀵癸紵涓轰粈涔堬紵

## 鏈棩鎬荤粨

浠婂ぉ浣犲凡缁忎粠鈥滃彉閲忊€濊繘鍒扳€滅粨鏋勫寲鍙橀噺鈥濄€?
涔嬪悗浣犲啓琛ㄥ崟銆佽彍鍗曘€佹姤琛ㄥ拰涓婁笅鏂囩姸鎬佹椂锛屾渶绋冲Ε鐨勬柟寮忎笉鏄户缁爢鏁ｅ彉閲忥紝鑰屾槸锛?
- 瀹氫箟瀵硅薄绫诲瀷
- 鎶婄浉鍏虫暟鎹杩涙垚鍛?- 鍐嶉€愭缁欏璞″姞鏂规硶

杩欎竴姝ヤ細鐩存帴鍐冲畾浣犱互鍚庡啓鍑烘潵鐨?PML 鏄€滆兘璺戜竴娆♀€濓紝杩樻槸鈥滆兘缁存姢涓€骞粹€濄€?
## 寤朵几闃呰涓庢潵婧愮珷鑺?
- `Software Customisation Guide`锛歋ection 2.1-2.5
- `Software Customisation Reference Manual`锛欼ntroduction, Section 2
- 鏈湴 PMLLIB 绀轰緥锛歚PMLLIB/common/objects/admcontrol.pmlobj`锛宍PMLLIB/aba/Objects/abadrawing.pmlobj`
- 本地 PMLLIB 示例：PMLLIB/common/objects/admcontrol.pmlobj，PMLLIB/aba/Objects/abadrawing.pmlobj


[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| 標準化 |-------------------------------------------------------
[Defaults]
; timeを記述しなかった場合、以下の値が参照されます。最小値は1です。
command.time = 15

; buffer.timeの値です。1～30まで設定できます。
; 普通は1です。
command.buffer.time = 1

;-| CPUアルゴリズム用コマンド |------------------------------
;CPUアルゴリズムを使う際に便利な記述です。
;AIを使わないなら必要ありません。
;これらのコマンドは人間には入力できないものにする必要があります。

[Command]
name    = "AI"
command = U,U,a,F,D
time = 1
[Command]
name    = "AI1"
command = F,F,a,a,U,F
time = 1
[Command]
name    = "AI2"
command = U,D,U,F,F
time = 1
[Command]
name    = "AI3"
command = D,D,U,U,U,B
time = 1
[Command]
name    = "AI4"
command = D,F,U,B,a
time = 1
[Command]
name    = "AI5"
command = D,U,F,F,F,F
time = 1
[Command]
name    = "AI6"
command = U,D,F,U,U,U,D
time = 1
[Command]
name    = "AI7"
command = F,D,B,D,D,F
time = 1
[Command]
name    = "AI8"
command = F,c,U,F,U,D,F
time = 1
[Command]
name    = "AI9"
command = F,B,U,F,U,D,F
time = 1
[Command]
name    = "AI10"
command = F,F,U,F,F,D,F
time = 1
[Command]
name    = "AI11"
command = F,U,U,F,U,D,U
time = 1
[Command]
name    = "AI12"
command = F,c,U,F,U,D,F
time = 1
[Command]
name    = "AI13"
command = F,F,F,F,F,F,F
time = 1
[Command]
name    = "AI14"
command = D,D,D,D,D,D,D
time = 1
[Command]
name    = "AI15"
command = B,B,B,B,B,B,B
time = 1
[Command]
name    = "AI16"
command = U,U,U,U,U,U,U
time = 1
[Command]
name    = "AI17"
command = U,D,F,F,B,B
time = 1
[Command]
name    = "AI18"
command = U,D,F,B,B,D,F,D,B
time = 1
[Command]
name    = "AI19"
command = D,D,U,U,U,B
time = 1
[Command]
name    = "AI20"
command = F,F,a,a,U,F
time = 1
[Command]
name    = "AI21"
command = D,D,F,F,F
time = 1
[Command]
name    = "AI22"
command = D,D,U,F
time = 1
[Command]
name    = "AI23"
command = D,D,F,F,a,a,D
time = 1
[Command]
name    = "AI24"
command = F,D,U,F,U,D,F
time = 1
[Command]
name    = "AI25"
command = F,B,D,F,U,D,F
time = 1
[Command]
name    = "AI26"
command = F,B,D,B,U,D,F
time = 1
[Command]
name    = "AI27"
command = F,c,D,F,U,B,D
time = 1
[Command]
name    = "AI28"
command = a+x+s;F,F,D,F,U,B,F
time    = 1
ignorehitpause = 1
[Command]
name    = "AI29"
command = D,D,U,F
time = 1
[Command]
name    = "AI30"
command = D,D,F,F,a,a,D
time = 1
[Command]
name    = "AI31"
command = F,D,U,F,U,D,F
time = 1
[Command]
name    = "AI32"
command = F,B,D,F,U,D,F
time = 1
[Command]
name    = "AI33"
command = F,B,D,B,U,D,F
time = 1
[Command]
name    = "AI34"
command = F,c,D,F,U,B,D
time = 1
[Command]
name    = "AI35"
command = D,D,F,F,a,a,D
time = 1
[Command]
name    = "AI36"
command = F,D,U,F,U,D,F
time = 1
[Command]
name    = "AI37"
command = F,B,D,F,U,D,F
time = 1
[Command]
name    = "AI38"
command = F,B,D,B,U,D,F
time = 1
[Command]
name    = "AI39"
command = F,c,D,F,U,B,D
time = 1
;------------------------------------------------------------------------------
;-| 超必殺技 |-----------------------------------------------------------------
;コマンドの一部が重なる場合、先に書かれたものが優先されるので
;気を付けてください

[Command]
name = "HIGH-XY"
command = ~D, D, DB, B, F, x+y
time = 50

[Command]
name = "HIGH-A"
command = ~x, x, F, a, z
time = 40

[Command]
name = "2363214b"
command = ~D, D, DB, B, F, a+b
time = 60

[Command]
name = "HAD"
command = ~D, DB, B, D, DB, B, a+b
time = 40

[Command]
name = "B,BD,D,DF,F,xy"
command = ~B,DB,D,DF,F,x+y
time = 44

[Command]
name = "B,BD,D,DF,F,y"
command = ~B,DB,D,DF,F,y
time = 44

[Command]
name = "B,BD,D,DF,F,x"
command = ~B,DB,D,DF,F,x
time = 44

[Command]
name = "B,BD,D,DF,F,ab"
command = ~B,DB,D,DF,F,a+b
time = 44

[Command]
name = "B,BD,D,DF,F,b"
command = ~B,DB,D,DF,F,b
time = 44

[Command]
name = "B,BD,D,DF,F,a"
command = ~B,DB,D,DF,F,a
time = 44

[Command]
name = "愚者ＥＸ2"
command = ~F,DF,D,DB,B,a+b

[Command]
name = "愚者中"
command = ~F,DF,D,DB,B,a

[Command]
name = "愚者遠"
command = ~F,DF,D,DB,B,b

[Command]
name = "63214ab"
command = ~F,DF,D,DB,B,a+b

[Command]
name = "63214a"
command = ~F,DF,D,DB,B,a

[Command]
name = "63214b"
command = ~F,DF,D,DB,B,b

[Command]
name = "愚者ＥＸ1"
command = ~F,DF,D,DB,B,x+y

[Command]
name = "愚者近"
command = ~F,DF,D,DB,B,x

[Command]
name = "愚者中"
command = ~F,DF,D,DB,B,y

[Command]
name = "63214xy"
command = ~F,DF,D,DB,B,x+y

[Command]
name = "63214x"
command = ~F,DF,D,DB,B,x

[Command]
name = "63214y"
command = ~F,DF,D,DB,B,y

[Command]
name = "236236xy"
command = ~D, DF, F, D, DF, F, x+y
time = 30

;[Command]
;name = "236236x"
;command = ~D, DF, F, D, DF, F, x
;time = 30

;[Command]
;name = "236236y"
;command = ~D, DF, F, D, DF, F, y
;time = 30

[Command]
name = "214214ab"
command = ~D, DB, B, D, DB, B, a+b
time = 30

[Command]
name = "214214xy"
command = ~D, DB, B, D, DB, B, x+y
time = 30

[Command]
name = "236236ab"
command = ~D, DF, F, D, DF, F, a+b
time = 30

;[Command]
;name = "236236a"
;command = ~D, DF, F, D, DF, F, a
;time = 30

;[Command]
;name = "236236b"
;command = ~D, DF, F, D, DF, F, b
;time = 30

[Command]
name = "214326xy"
command = ~D, DB, B, DF, D, F, x+y
time = 44
;------------------------------------------------------------------------------
;-| 必殺技 |-------------------------------------------------------------------
;コマンドの一部が重なる場合、先に書かれたものが優先されるので
;623 → 236の順に登録されています。
;（注:236等はテンキーでコマンドを表しています）

[Command]
name = "紋様弱"
command = ~B,D,DB,x

[Command]
name = "紋様中"
command = ~B,D,DB,y

[Command]
name = "紋様中"
command = ~B,D,DB,a

[Command]
name = "紋様強"
command = ~B,D,DB,b

[Command]
name = "前下前弱"
command = ~F,D,DF,a

[Command]
name = "前下前強"
command = ~F,D,DF,b

[Command]
name = "円盤"
command = ~F,D,DF,F,c

[Command]
name = "下後弱"
command = ~D,DB,B,a

[Command]
name = "下後中"
command = ~D,DB,B,b

[Command]
name = "下後強"
command = ~D,DB,B,c

[Command]
name = "623ab"
command = ~F, D, DF, a+b

[Command]
name = "623a"
command = ~F, D, DF, a

[Command]
name = "623b"
command = ~F, D, DF, b

[Command]
name = "623xy"
command = ~F, D, DF, x+y

[Command]
name = "623x"
command = ~F, D, DF, x

[Command]
name = "623y"
command = ~F, D, DF, y

[Command]
name = "236xy"
command = ~D, DF, F, x+y

[Command]
name = "236x"
command = ~D, DF, F, x

[Command]
name = "236y"
command = ~D, DF, F, y

[Command]
name = "214xy"
command = ~D, DB, B, x+y

[Command]
name = "214a"
command = ~D, DB, B, a

[Command]
name = "214b"
command = ~D, DB, B, b

[Command]
name = "214ab"
command = ~D, DB, B, a+b

[Command]
name = "ハイジャンプ前"
command = ~$D, $UF

[Command]
name = "ハイジャンプ後"
command = ~$D, $UB

;------------------------------------------------------------------------------
;-| キー２回連続入力 |---------------------------------------------------------
[Command]
name = "FF"     ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = F, F
time = 10

[Command]
name = "BB"     ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = B, B
time = 10

[Command]
name = "UU"     ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = U, U
time = 10

[Command]
name = "DD"     ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = D, D
time = 10

;------------------------------------------------------------------------------
;-| 同時押し |-----------------------------------------------------------------
[Command]
name = "recovery"
command = z
time = 1

[Command]
name = "ab"
command = a+b
time = 1

[Command]
name = "xy"
command = x+y
time = 1

[Command]
name = "zc"
command = z+c
time = 1

;------------------------------------------------------------------------------
;-| 方向キー＋ボタン |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;------------------------------------------------------------------------------
;-| ボタン単発 |---------------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1

[Command]
name = "start"
command = s
time = 1

;------------------------------------------------------------------------------
;-| キー押しっぱなし |-----------------------------------------------------

[Command]
name = "U"
command = /$U
time = 10
[Command]
name = "D"
command = /$D
time = 10
[Command]
name = "F"
command = /$F
time = 10
[Command]
name = "B"
command = /$B
time = 10

[Command]
name = "holdfwd2"   ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = /$F
time = 5

[Command]
name = "holdfwd"   ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = /$F
time = 1

[Command]
name = "holdback"  ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = /$B
time = 1

[Command]
name = "holdup"    ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = /$U
time = 1

[Command]
name = "holddown"  ;要求済み (キーの変更は可能ですが名前を変えたり無効にしてはいけません)
command = /$D
time = 1

;[Command]
;name = "hold_c"
;command = /c
[Command]
name = "holda"
command = /a
[Command]
name = "holdb"
command = /b
[Command]
name = "holdc"
command = /c
[Command]
name = "holdx"
command = /x
[Command]
name = "holdy"
command = /y
[Command]
name = "holdz"
command = /z

;==============================================================================
;------------------------------------------------------------------------------
[Statedef -1];←この行は絶対に消さないでください。必須の項目です。
;------------------------------------------------------------------------------
;==============================================================================
;パワー溜め
[State -1, power]
type = ChangeState
value = 750
triggerall = power < 4000
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = Var(53) > 0
triggerall = p2stateno != 833
trigger1 = statetype != A
trigger1 = command = "c"
trigger1 = stateno != 100
trigger1 = ctrl
;------------------------------------------------------------------------------
;ダウン回避
[State -1, Taunt]
type = ChangeState
value = 700
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "recovery"|| command = "a"|| command = "b"|| command = "x"|| command = "y"
trigger1 = stateno = 5050
trigger1 = pos y >= -28
trigger1 = alive = 1
trigger1 = canrecover = 1
;------------------------------------------------------------------------------
;空中受け身
[State -1, Taunt]
type = ChangeState
value = 5210
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "xy"|| command = "ab"|| command = "recovery"
trigger1 = pos y < -28
trigger1 = stateno = 5050
trigger1 = alive = 1
trigger1 = canrecover = 1
;------------------------------------------------------------------------------
;挑発
[State -1]
type = null;ChangeState
value = 196
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl
;------------------------------------------------------------------------------
;ハイジャンプ
[State -1, Jump]
type = ChangeState
value = 871
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "ハイジャンプ前"|| command = "ハイジャンプ後"
trigger1 = statetype != A
trigger1 = ctrl
;---------------------------------------------------------------------------
;空ジャン
[State -1]
type = ChangeState
value = 45
triggerall = statetype = A
triggerall = Var(7) = 0 && Var(44) = 0
trigger1 = command = "U"
trigger1 = var(18) = 0
trigger1 = stateno = [600,650]
trigger1 = movecontact
trigger2 = command = "U"
trigger2 = var(18) = 0
trigger2 = stateno = 921
trigger2 = time > 2
trigger3 = command = "U"
trigger3 = time > 45
trigger3 = var(18) = 10
trigger3 = stateno = 50
trigger3 = prevstateno = 40
trigger4 = command = "U"
trigger4 = var(18) = 0
trigger4 = stateno = [600,660]
trigger4 = movecontact
trigger5 = command = "U"
trigger5 = var(18) = 0
trigger5 = stateno = 120
;---------------------------------------------------------------------------
;キャンジャン
[State -1]
type = ChangeState
value = 40
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
trigger1 = p2statetype = A
trigger1 = command = "holdup"
trigger1 = stateno = [230,409]
trigger1 = stateno != 235
trigger1 = movecontact
;---------------------------------------------------------------------------
;バックステップz
[State -1, Back Step]
type = ChangeState
value = 105
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "holdback"||command = "B"
triggerall = command = "z"
triggerall = stateno != 100
triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;空中バックダッシュz
[State -1]
type = ChangeState
value = 108
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = var(17) = 0
triggerall = command = "holdback"||command = "B"
triggerall = command = "z"
trigger1 = var(18) != 0
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
trigger2 = var(17) = 0
trigger3 = stateno = [600,650]
trigger3 = movecontact
trigger3 = var(39) = 1
;---------------------------------------------------------------------------
;バックステップ
[State -1, Back Step]
type = ChangeState
value = 105
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = stateno != 100
triggerall = command = "FF"
triggerall = statetype = S
trigger1 = p2dist x <= -10
trigger1 = ctrl
;------------------------------------------------------------------------------
;ダッシュ
[State -1, Dash]
type = ChangeState
value = 1381
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command != "holdback"
triggerall = command != "holdup"
triggerall = command = "FF" || command = "z" || command = "holdz"
trigger1 = p2bodydist x < 60
trigger1 = p2dist x > -10
trigger1 = statetype = S
trigger1 = stateno != 100
trigger1 = ctrl
;------------------------------------------------------------------------------
;ダッシュ
[State -1, Dash]
type = ChangeState
value = 100
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command != "holdback"
triggerall = command != "holdup"
triggerall = command = "FF" || command = "z" || command = "holdz"
trigger1 = statetype = S
trigger1 = stateno != 100
trigger1 = ctrl
trigger2 = var(39) = 1
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;バックステップ
[State -1, Back Step]
type = ChangeState
value = 105
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "BB"
triggerall = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------
;空中ダッシュ
[State -1, Run Fwd]
type = ChangeState
value = 101
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command != "holdback"
triggerall = command = "FF" || command = "z"
trigger1 = statetype = A
trigger1 = ctrl
trigger1 = var(17) = 0
trigger1 = var(18) != 0
trigger2 = stateno = [600,650]
trigger2 = movecontact
trigger2 = var(17) = 0
trigger3 = stateno = [600,650]
trigger3 = movecontact
trigger3 = var(39) = 1
;---------------------------------------------------------------------------
;空中バックダッシュ
[State -1]
type = ChangeState
value = 108
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = var(17) = 0
triggerall = command = "BB"
trigger1 = var(18) != 0
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
trigger2 = var(17) = 0
trigger3 = stateno = [600,650]
trigger3 = movecontact
trigger3 = var(39) = 1
;---------------------------------------------------------------------------
;降下
[State -1]
type = null;ChangeState
value = 116
triggerall = var(17) = 0
trigger1 = var(18) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "DD"
trigger1 = statetype = A
trigger1 = ctrl
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;頭
[State -1]
type = null;ChangeState
value = 3400
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = palno >=12
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = power >= 3000
triggerall = statetype != A
triggerall = command = "HIGH-A"
trigger1 = stateno = [210,409]
trigger2 = stateno = [900,919]
trigger3 = ctrl
;---------------------------------------------------------------------------
;虚無
[State -1]
type = ChangeState
value = 7777
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = Var(53) >= 11
triggerall = command = "HIGH-XY"
trigger1 = stateno = [210,409]
trigger1 = movecontact
trigger2 = stateno = [900,919]
trigger3 = ctrl
trigger4 = stateno = [210,409]
;---------------------------------------------------------------------------
;招聘
[State -1]
type = ChangeState
value = 3800
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = Var(53) >= 11
triggerall = statetype != A
triggerall = power >= 4000
triggerall = command = "2363214b"
triggerall = p2movetype != H
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;招聘
[State -1]
type = ChangeState
value = 1820
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = Var(53) >= 11
triggerall = statetype != A
triggerall = power >= 4000
triggerall = command = "2363214b"
triggerall = p2movetype = H
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;招聘
[State -1]
type = ChangeState
value = 1820
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = Var(53) <= 10
triggerall = statetype != A
triggerall = power >= 4000
triggerall = command = "2363214b"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;連続攻撃
[State -1]
type = null;ChangeState
value = 2800
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = Var(39) = 0
triggerall = power >= 4000
triggerall = statetype != A
triggerall = command = "zc"
trigger1 = stateno = [210,409]
trigger2 = stateno = [900,919]
trigger3 = ctrl
;---------------------------------------------------------------------------
;永劫回帰
[State -1]
type = ChangeState
value = 2000
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "214214xy"
triggerall = power >= 2000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = stateno = [900,919]
trigger3 = time >= 1
trigger4 = Var(45) >= 1
trigger4 = stateno = [1100,1899]
trigger4 = stateno != [1500,1560]
ignorehitpause = 1
;---------------------------------------------------------------------------
;滅びよ無に帰せよ
[State -1]
type = ChangeState
value = 2700
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "214214ab"
triggerall = power >= 2000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = stateno = [900,919]
trigger3 = time >= 1
trigger4 = Var(45) >= 1
trigger4 = stateno = [1100,1899]
trigger4 = stateno != [1500,1560]
ignorehitpause = 1
;---------------------------------------------------------------------------
;嘆きの大地
[State -1]
type = ChangeState
value = 1950
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "236236ab"
triggerall = power >= 2000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = stateno = [900,919]
trigger3 = time >= 1
trigger4 = Var(45) >= 1
trigger4 = stateno = [1100,1899]
trigger4 = stateno != [1500,1560]
ignorehitpause = 1
;---------------------------------------------------------------------------
;残酷なる救済
[State -1]
type = ChangeState
value = 2250
triggerall = numhelper(1950) = 0
triggerall = numhelper(1955) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "236236xy"
triggerall = power >= 2000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;死をもたらす風
[State -1]
type = ChangeState
value = 1900
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "B,BD,D,DF,F,ab"
triggerall = power >= 2000
trigger1 = ctrl
;---------------------------------------------------------------------------
;星の行方
[State -1]
type = null;ChangeState
value = 1535
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
;triggerall = command = "236236y"
trigger1 = ctrl
trigger2 = stateno = [600,690]
trigger2 = movecontact
;---------------------------------------------------------------------------
;星の行方
[State -1]
type = null;ChangeState
value = 1530
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
;triggerall = command = "236236y"
trigger1 = ctrl
trigger2 = stateno = [600,690]
trigger2 = movecontact
;---------------------------------------------------------------------------
;３７
[State -1]
type = ChangeState
value = 1362
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "B,BD,D,DF,F,xy"
triggerall = power >= 2000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;視線
[State -1]
type = null;ChangeState
value = 1610
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
;triggerall = command = "214326xy"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != [1600,1699]
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;昇龍C
[State -1]
type = ChangeState
value = 1340
triggerall = palno != 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623xy"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,420]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1302
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;昇龍C
[State -1]
type = ChangeState
value = 1340
triggerall = palno != 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623xy"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,420]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1302
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;昇龍C
[State -1]
type = ChangeState
value = 1302
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623xy"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,420]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1302
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;昇龍B
[State -1]
type = ChangeState
value = 1455
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623y"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;昇龍A
[State -1]
type = ChangeState
value = 1450
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623x"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;竜殺し
[State -1]
type = null;ChangeState
value = 1655
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623y"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;竜殺し
[State -1]
type = null;ChangeState
value = 1650
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623x"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;鏡壁の間強
[State -1]
type = null;ChangeState
value = 257
triggerall = palno != 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623y"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;鏡壁の間弱
[State -1]
type = null;changeState
value = 250
triggerall = palno != 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "623x"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;デミ脚C
[State -1]
type = ChangeState
value = 1782
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = power >= 1000
triggerall = command = "623ab"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1782
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;デミ脚A
[State -1]
type = ChangeState
value = 1780
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = command = "623a"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
;---------------------------------------------------------------------------
;デミ脚B
[State -1]
type = ChangeState
value = 1781
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = command = "623b"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
;---------------------------------------------------------------------------
;意志C
[State -1]
type = null;ChangeState
value = 1577
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = power >= 1000
triggerall = command = "214xy"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1577
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;螺旋C
[State -1]
type = null;ChangeState
value = 1577;1720
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
;triggerall = numhelper(1700) = 0
triggerall = command = "63214ab"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1720
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;螺旋A
[State -1]
type = null;ChangeState
value = 1700
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
;triggerall = numhelper(1700) = 0
triggerall = command = "63214a"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
;---------------------------------------------------------------------------
;螺旋B
[State -1]
type = null;ChangeState
value = 1705
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
;triggerall = numhelper(1700) = 0
triggerall = command = "63214b"
trigger1 = ctrl
trigger2 = stateno = [600,699]
trigger2 = movecontact
;---------------------------------------------------------------------------
;翼EX
[State -1]
type = ChangeState
value = 687
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = command = "xy"
triggerall = command = "holdup"
trigger1 = ctrl
trigger2 = stateno = [640,646]
trigger2 = movecontact
;---------------------------------------------------------------------------
;愚者の左手C1
[State -1]
type = ChangeState
value = 1106
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "愚者ＥＸ1"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1105
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;愚者の左手C2
[State -1]
type = ChangeState
value = 1106
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "愚者ＥＸ2"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1105
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;愚者の左手AB
[State -1]
type = ChangeState
value = 1100
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "愚者近"|| command = "愚者中"|| command = "愚者遠"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;投げ
[State -1]
type = ChangeState
value = 800
triggerall = Var(7) = 0 && Var(44) = 0
trigger1 = command = "b"
trigger1 = statetype = S
trigger1 = ctrl
trigger1 = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X <= 20
trigger1 = p2movetype != H
trigger1 = p2stateno != [5000,5300]
;---------------------------------------------------------------------------
;旋風Ex1
[State -1]
type = ChangeState
value = 1796
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = power >= 1000
triggerall = command = "214ab"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1796
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;旋風Ex2
[State -1]
type = ChangeState
value = 1797
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = power >= 1000
triggerall = command = "214ab"
trigger1 = ctrl
trigger2 = stateno = [600,679]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1797
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;旋風A
[State -1]
type = ChangeState
value = 1790
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "214a"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;旋風B
[State -1]
type = ChangeState
value = 1791
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "214b"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;旋風C
[State -1]
type = ChangeState
value = 1793
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = command = "214a"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
;---------------------------------------------------------------------------
;旋風D
[State -1]
type = ChangeState
value = 1794
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype = A
triggerall = command = "214b"
trigger1 = ctrl
trigger2 = stateno = [600,650]
trigger2 = movecontact
;---------------------------------------------------------------------------
;移動
[State -1]
type = ChangeState
value = 2487
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "B,BD,D,DF,F,a"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;移動
[State -1]
type = ChangeState
value = 2488
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "B,BD,D,DF,F,b"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;波動C
[State -1]
type = ChangeState
value = 1320
triggerall = palno != 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = power >= 1000
triggerall = command = "236xy"
trigger1 = ctrl
trigger2 = stateno = [210,420]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1301
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;波動C
[State -1]
type = ChangeState
value = 1301
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = power >= 1000
triggerall = command = "236xy"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
trigger3 = Var(45) >= 1
trigger3 = stateno = [1100,1899]
trigger3 = stateno != 1301
trigger3 = stateno != [1500,1560]
;---------------------------------------------------------------------------
;波動AB
[State -1]
type = ChangeState
value = 1300
triggerall = palno = 10
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = numhelper(1300) = 0
triggerall = command = "236x"|| command = "236y"
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;右手C
[State -1]
type = null;ChangeState
value = 1385
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
triggerall = command = "214xy"
triggerall = power >= 1000
trigger1 = ctrl
trigger2 = stateno = [210,420]
trigger2 = movecontact
;---------------------------------------------------------------------------
;漆黒2
[State -1]
type = ChangeState
value = 1600
triggerall = command = "214b"
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;漆黒1
[State -1]
type = ChangeState
value = 1601
triggerall = command = "214a"
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [210,409]
trigger2 = movecontact
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;特殊1
[State -1]
type = ChangeState
value = 230
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "xy"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [200,229]
trigger2 = movecontact
;trigger3 = stateno = [400,429]
;trigger3 = movecontact
trigger4 = stateno = 901
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;特殊2
[State -1]
type = ChangeState
value = 240
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "ab"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [200,229]
trigger2 = movecontact
;trigger3 = stateno = [400,429]
;trigger3 = movecontact
trigger4 = stateno = 901
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;特殊3
[State -1]
type = ChangeState
value = 480
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "xy"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [210,229]
trigger2 = movecontact
;trigger3 = stateno = [400,429]
;trigger3 = movecontact
trigger4 = stateno = 901
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;特殊4
[State -1]
type = ChangeState
value = 1004
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "ab"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 901
trigger2 = time > 2
trigger3 = Var(39) = 1
trigger3 = stateno = [210,409]
trigger3 = movecontact
trigger4 = stateno = [212,229]
trigger4 = stateno != 219
trigger4 = movecontact
;---------------------------------------------------------------------------
;特殊5
[State -1]
type = ChangeState
value = 650
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "xy"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,649]
trigger2 = movecontact
trigger3 = Var(39) = 1
trigger3 = stateno = [600,699]
trigger3 = movecontact
;---------------------------------------------------------------------------
;特殊6
[State -1]
type = ChangeState
value = 661
;triggerall = numhelper(1820) = 0
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = pos y < -15
triggerall = command = "ab"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,649]
trigger2 = movecontact
trigger3 = stateno = 661
trigger3 = time > 44
trigger4 = Var(39) = 1
trigger4 = stateno = [600,699]
trigger4 = movecontact
;---------------------------------------------------------------------------
;立ち弱1
[State -1]
type = ChangeState
value = 200
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = var(25) = 0
trigger1 = ctrl
trigger2 = stateno = [400,409]
trigger2 = movecontact
trigger3 = stateno = 901
trigger3 = time > 2
trigger4 = Var(39) = 1
trigger4 = stateno = [210,409]
trigger4 = movecontact
;---------------------------------------------------------------------------
;立ち弱2
[State -1]
type = ChangeState
value = 205
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "a"
triggerall = command != "holddown"
triggerall = statetype != A
triggerall = var(26) = 0
trigger1 = ctrl
trigger2 = stateno = [400,409]
trigger2 = movecontact
trigger3 = stateno = 901
trigger3 = time > 2
trigger4 = Var(39) = 1
trigger4 = stateno = [210,409]
trigger4 = movecontact
;---------------------------------------------------------------------------
;立ち強1
[State -1]
type = ChangeState
value = 210
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [200,209]
trigger2 = movecontact
trigger3 = stateno = [400,409]
trigger3 = movecontact
trigger4 = stateno = 901
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;立ち強2
[State -1]
type = ChangeState
value = 220
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = stateno != 206
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = [200,210]
trigger2 = movecontact = 1
trigger3 = stateno = [400,409]
trigger3 = movecontact = 1
trigger4 = stateno = 901
trigger4 = time > 3
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;しゃがみ弱1
[State -1]
type = ChangeState
value = 405
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "x"
triggerall = command = "holddown"
triggerall = command != "holdback"
triggerall = statetype != A
triggerall = var(27) = 0
trigger1 = ctrl
trigger2 = stateno = [200,209]
trigger2 = movecontact
trigger3 = stateno = 911
trigger3 = time > 2
trigger4 = Var(39) = 1
trigger4 = stateno = [210,409]
trigger4 = movecontact
;---------------------------------------------------------------------------
;しゃがみ弱2
[State -1]
type = ChangeState
value = 400
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "x"
triggerall = command = "holddown"
triggerall = command = "holdback"
triggerall = statetype != A
triggerall = var(27) = 0
trigger1 = ctrl
trigger2 = stateno = [200,209]
trigger2 = movecontact
trigger3 = stateno = [400,409]
trigger3 = movecontact
trigger4 = stateno = 911
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;しゃがみ弱3
[State -1]
type = ChangeState
value = 406
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "a"
triggerall = command = "holddown"
triggerall = statetype != A
triggerall = var(28) = 0
trigger1 = ctrl
trigger2 = stateno = [200,209]
trigger2 = movecontact
trigger3 = stateno = [400,409]
trigger3 = movecontact
trigger4 = stateno = 911
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;しゃがみ強1
[State -1]
type = ChangeState
value = 410
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger2 = movecontact
trigger3 = stateno = [400,409]
trigger3 = movecontact
trigger4 = stateno = 911
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;しゃがみ強2
[State -1]
type = ChangeState
value = 420
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "y"
triggerall = command = "holddown"
triggerall = Numhelper(420) = 0
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger2 = movecontact
trigger3 = stateno = [400,409]
trigger3 = movecontact
trigger4 = stateno = 911
trigger4 = time > 2
trigger5 = Var(39) = 1
trigger5 = stateno = [210,409]
trigger5 = movecontact
;---------------------------------------------------------------------------
;空中弱1
[State -1]
type = ChangeState
value = 603
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = var(29) = 0
triggerall = command = "x"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 921
trigger2 = time > 2
trigger3 = Var(39) = 1
trigger3 = stateno = [600,699]
trigger3 = movecontact
;---------------------------------------------------------------------------
;空中弱2
[State -1]
type = ChangeState
value = 602
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = var(30) = 0
triggerall = command = "a"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,601]
trigger2 = movecontact
trigger3 = stateno = 921
trigger3 = time > 2
trigger4 = Var(39) = 1
trigger4 = stateno = [600,699]
trigger4 = movecontact
;---------------------------------------------------------------------------
;空中強1
[State -1]
type = ChangeState
value = 610
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "y"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,605]
trigger2 = movecontact
trigger3 = stateno = 921
trigger3 = time > 2
trigger4 = Var(39) = 1
trigger4 = stateno = [600,699]
trigger4 = movecontact
;---------------------------------------------------------------------------
;空中強2
[State -1]
type = ChangeState
value = 640
triggerall = Var(7) = 0 && Var(44) = 0
triggerall = command = "b"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = [600,605]
trigger2 = movecontact
trigger3 = stateno = 921
trigger3 = time > 2
trigger4 = Var(39) = 1
trigger4 = stateno = [600,699]
trigger4 = movecontact



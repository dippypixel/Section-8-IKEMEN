; コマンド設定ファイル
;
;===========================================================================
; コマンド設定ファイルは、2つのパートから成り立っています。
; コマンドに使用する入力キーを指定する部分と、コマンドが実行される条件を指定する
; パートに別れます。
; 先に書かれた物ほど、優先順位が高くなるので注意してください。
;===========================================================================
;---------------------------------------------------------------------------
; 1. 入力キーの指定
;---------------------------------------------------------------------------
;
; 注意：　入力キーの指定や、コマンドの名前には大文字と小文字の区別が必要です。
;
; 方向キーの指定:
;   B, DB, D, DF, F, UF, U, UB     (全て大文字で)
;   それぞれ、 back, down-back, down, downforward, のようになっています。
; 6ボタン:
;   a, b, c, x, y, z               (全て小文字で)
;
; - コマンドの指定方法
;   方向キーとボタンはカンマ（ , ）で区切ります。
;   特殊文字を先に置くことにより、コマンドの指示ができます。
;
;   スラッシュ (/) - ボタンを押しっぱなしにする
;          例. command = /D       ;下方向に入力されたままの状態
;               command = /F, a    ;前方向を入力した状態でaボタンを押す
;
;   チルダ (~) - ボタンが放される
;          例. command = ~a       ;aボタンが離される
;               command = ~D, F, a ;下方向が離された後、前方向が入力されて、aボタン
;
;          数字を指定することで、入力時間を指定できます
;          例. command = ~30a     ;30フレームaボタンを押しっぱなしにした後で放す
;               command = ~30
;
;   ドル ($) - 複数方向指示
;          例. command = $D       ;D, DB または DF を含みます
;               command = $B       ; B, DB または UB を含みます
;
;   プラス (+) - ボタンの同時押し
;          例. command = a+b      ;ab同時押し
;               command = x+y+z    ;xyz同時押し
;
;   これらは、組み合わせて使用することも可能です
;     例. command = ~30$D, a+b     ;下方向（ D,DB,DFいずれか ）に30フレーム入力して
;                                  　　　　　　　放した後に、ab同時押し
;
; - time (オプション)
;   時間以内にコマンドを入力する必要のある時に使用します。
;


;-| 超必殺技 |--------------------------------------------------------
[Command]
name = "tirei_tou"
command = ~B, D ,F, a+b
time = 20

[Command]
name = "tirei_tou"
command = ~B, D ,F, a+c
time = 20

[Command]
name = "tirei_tou"
command = ~B, D ,F, b+c
time = 20

[Command]
name = "Fatalclaw"
command = ~F, D ,DF, a+b

[Command]
name = "Fatalclaw"
command = ~F, D ,DF, a+c

[Command]
name = "Fatalclaw"
command = ~F, D ,DF, b+c

[Command]
name = "tenraiha"
command = ~a, c, y, y, U
time = 30


;-| ＥＳ必殺技 |--------------------------------------------------------
[Command]
name = "sennpu_bu_es"
command = ~F, D, DF, x+y

[Command]
name = "sennpu_bu_es"
command = ~F, D, DF, y+z

[Command]
name = "sennpu_bu_es"
command = ~F, D, DF, x+z

[Command]
name = "anki_hou_es"
command = ~D, DF, F, x+y

[Command]
name = "anki_hou_es"
command = ~D, DF, F, x+z

[Command]
name = "anki_hou_es"
command = ~D, DF, F, y+z

[Command]
name = "reverse_es"
command = ~D, B, x+y

[Command]
name = "reverse_es"
command = ~D, B, x+z

[Command]
name = "reverse_es"
command = ~D, B, y+z


;-| 必殺技 |------------------------------------------------------
[Command]
name = "sennpu_bu_x"
command = ~F, D, DF, x

[Command]
name = "sennpu_bu_y"
command = ~F, D, DF, y

[Command]
name = "sennpu_bu_z"
command = ~F, D, DF, z

[Command]
name = "houtengeki"
command = ~F, D, B, x

[Command]
name = "houtengeki"
command = ~F, D, B, y

[Command]
name = "houtengeki"
command = ~F, D, B, z

[Command]
name = "anki_hou_x"
command = ~D, DF, F, x

[Command]
name = "anki_hou_y"
command = ~D, DF, F, y

[Command]
name = "anki_hou_z"
command = ~D, DF, F, z

[Command]
name = "tenhou_geki_x"
command = ~F, D ,DF, x

[Command]
name = "tenhou_geki_y"
command = ~F, D ,DF, y

[Command]
name = "tenhou_geki_z"
command = ~F, D ,DF, z

[Command]
name = "reverse_x"
command = ~D, B, x

[Command]
name = "reverse_y"
command = ~D, B, y

[Command]
name = "reverse_z"
command = ~D, B, z

;-| 2度押し |-----------------------------------------------------------
[Command]
name = "FF";Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB";Required (do not remove)
command = B, B
time = 10

[Command]
name = "yy";Required (do not remove)
command = y, y
time = 14

[Command]
name = "bb";Required (do not remove)
command = b, b
time = 15

;-| ボタン同時押し |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = a+b
time = 1

[Command]
name = "recovery";Required (do not remove)
command = b+c
time = 1

[Command]
name = "recovery";Required (do not remove)
command = x+y
time = 1

[Command]
name = "recovery";Required (do not remove)
command = y+z
time = 1

[Command]
name = "ab"
command = a+b
time = 1

[Command]
name = "bc"
command = b+c
time = 1

[Command]
name = "ac"
command = a+c
time = 1

[Command]
name = "xy"
command = x+y
time = 1

[Command]
name = "yz"
command = y+z
time = 1

[Command]
name = "xz"
command = x+z
time = 1

[Command]
name = "adv_g"
command = x+y
time = 1

[Command]
name = "adv_g"
command = y+z
time = 1

[Command]
name = "adv_g"
command = a+b
time = 1

[Command]
name = "adv_g"
command = b+c
time = 1

;-| 方向キー＋ボタン |---------------------------------------------------------
[Command]
name = "fwd_x"
command = /F,x
time = 1

[Command]
name = "fwd_y"
command = /F,y
time = 1

[Command]
name = "fwd_z"
command = /F,z
time = 1

[Command]
name = "fwd_a"
command = /F,a
time = 1

[Command]
name = "fwd_b"
command = /F,b
time = 1

[Command]
name = "fwd_c"
command = /F,c
time = 1

[Command]
name = "downfwd_z"
command = /DF,z
time = 1

[Command]
name = "back_x"
command = /B,x
time = 1

[Command]
name = "back_y"
command = /B,y
time = 1

[Command]
name = "back_z"
command = /B,z
time = 1

[Command]
name = "back_a"
command = /B,a
time = 1

[Command]
name = "back_b"
command = /B,b
time = 1

[Command]
name = "back_c"
command = /B,c
time = 1

[Command]
name = "down_x"
command = /$D,x
time = 1

[Command]
name = "down_y"
command = /$D,y
time = 1

[Command]
name = "down_z"
command = /$D,z
time = 1

[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

[Command]
name = "down_c"
command = /$D,c
time = 1

;-| 方向キー |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup";Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1

;-| 押しっ放し |--------------------------------------------------------------
[Command]
name = "hold_s"
command = /$s
time = 1

;-| ボタン |---------------------------------------------------------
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

;---------------------------------------------------------------------------
; 2. コマンド実行条件
;---------------------------------------------------------------------------
;
; 基本的な書き方:
;
;   [State -1]                  ;変えないでください
;   type = ChangeState          ;変えないでください
;   value = new_state_number  ;コマンドが入力された時に実行されるステイト番号
;   trigger1 = command = "command_name";入力キーの指定で設定したコマンドの名前
;   . . .  (追加で条件を指定できます)
;
; - 以下のトリガーを知っておくと便利でしょう。
;
;   - statetype
;       S, C or A : プレイヤーがどの状態か (立ち状態, しゃがみ, 空中)
;   - ctrl
;       0 or 1 : 1 なら、プレイヤーにコントロールがある時だけ実行されます
;   - stateno
;      プレイヤーのステイト番号
;   - movecontact
;       0 or 1 : 1 なら、相手に攻撃が当たっている時にだけ実行されます
;
; トリガーのリファレンスはCNSの公式ドキュメントを参照してください。

; ※次の一行は消さないでください。（CMDの必須です）
[Statedef -1]

;===========================================================================
;---------------------------------------------------------------------------
; 地霊刀
[State -1]
type = ChangeState
value = 3000
triggerall = command = "tirei_tou"
triggerall = power >= 1000
triggerall = stateno != 956
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = statetype != A
trigger2 = hitdefattr = SC, NA, SA
trigger2 = movecontact = 1

;---------------------------------------------------------------------------
; 天雷破
[State -1]
type = ChangeState
value = 3100
triggerall = command = "tenraiha"
triggerall = power >= 1000
triggerall = stateno != 956
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = statetype != A
trigger2 = hitdefattr = SC, NA, SA
trigger2 = movecontact = 1
trigger3 = statetype != A
trigger3 = stateno = 210 || stateno = 250


;---------------------------------------------------------------------------
; 空中＿返響器＿ＥＳ
[State -1]
type = ChangeState
value = 1053
triggerall = command = "reverse_es"
triggerall = power >= 1000
triggerall = statetype = A
trigger1 = ctrl = 1
trigger1 = stateno != [107,110]
;trigger2 = stateno >= 600
;trigger2 = stateno <= 650
;trigger2 = movecontact = 1
trigger2 = stateno = 154

;---------------------------------------------------------------------------
; 返響器＿ＥＳ
[State -1]
type = ChangeState
value = 1003
triggerall = var(5) != 1
triggerall = command = "reverse_es"
triggerall = power >= 1000
triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno = [150,153]

;---------------------------------------------------------------------------
; 旋風舞＿ＥＳ
[State -1]
type = ChangeState
value = 1303
triggerall = var(5) != 1
triggerall = command = "sennpu_bu_es"
triggerall = power >= 1000
;triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno >= 600
trigger3 = stateno <= 650
trigger3 = movecontact = 1

;---------------------------------------------------------------------------
; 暗器砲＿ＥＳ
[State -1]
type = ChangeState
value = 1150
triggerall = var(5) != 1
triggerall = command = "anki_hou_es"
triggerall = power >= 1000
triggerall = statetype != A
;triggerall = NumHelper(1100) = 0 && NumHelper(1101) = 0 && NumHelper(1102) = 0
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1

;===========================================================================
;---------------------------------------------------------------------------
; 旋風舞＿弱
[State -1]
type = ChangeState
value = 1300
triggerall = var(5) != 1
triggerall = command = "sennpu_bu_x"
;triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno >= 600
trigger3 = stateno <= 650
trigger3 = movecontact = 1

;---------------------------------------------------------------------------
; 旋風舞＿中
[State -1]
type = ChangeState
value = 1301
triggerall = var(5) != 1
triggerall = command = "sennpu_bu_y"
;triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno >= 600
trigger3 = stateno <= 650
trigger3 = movecontact = 1

;---------------------------------------------------------------------------
; 旋風舞＿強
[State -1]
type = ChangeState
value = 1302
triggerall = var(5) != 1
triggerall = command = "sennpu_bu_z"
;triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno >= 600
trigger3 = stateno <= 650
trigger3 = movecontact = 1


;---------------------------------------------------------------------------
; 空中＿返響器＿弱
[State -1]
type = ChangeState
value = 1050
triggerall = command = "reverse_x"
triggerall = statetype = A
trigger1 = ctrl = 1
trigger1 = stateno != [107,110]
;;trigger2 = stateno >= 600
;trigger2 = stateno <= 650
;trigger2 = movecontact = 1
trigger2 = stateno = 154

; 空中＿返響器＿中
[State -1]
type = ChangeState
value = 1051
triggerall = command = "reverse_y"
triggerall = statetype = A
trigger1 = ctrl = 1
trigger1 = stateno != [107,110]
;trigger2 = stateno >= 600
;trigger2 = stateno <= 650
;trigger2 = movecontact = 1
trigger2 = stateno = 154

; 空中＿返響器＿強
[State -1]
type = ChangeState
value = 1052
triggerall = command = "reverse_z"
triggerall = statetype = A
trigger1 = ctrl = 1
trigger1 = stateno != [107,110]
;trigger2 = stateno >= 600
;trigger2 = stateno <= 650
;trigger2 = movecontact = 1
trigger2 = stateno = 154

;---------------------------------------------------------------------------
; 放天撃
[State -1]
type = ChangeState
value = 950
triggerall = var(5) != 1
triggerall = command = "houtengeki"
triggerall = statetype != A
triggerall = p2bodydist X < 8
triggerall = p2statetype != A
triggerall = p2movetype != H
trigger1 = ctrl = 1
trigger2 = stateno = 100

;---------------------------------------------------------------------------
; 返響器＿弱
[State -1]
type = ChangeState
value = 1000
triggerall = var(5) != 1
triggerall = command = "reverse_x"
triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno = [150,153]

; 返響器＿中
[State -1]
type = ChangeState
value = 1001
triggerall = var(5) != 1
triggerall = command = "reverse_y"
triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno = [150,153]

; 返響器＿強
[State -1]
type = ChangeState
value = 1002
triggerall = var(5) != 1
triggerall = command = "reverse_z"
triggerall = statetype != A
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1
trigger3 = stateno = [150,153]

;---------------------------------------------------------------------------
; 暗器砲＿弱
[State -1]
type = ChangeState
value = 1100
triggerall = var(5) != 1
triggerall = command = "anki_hou_x"
triggerall = statetype != A
triggerall = NumHelper(1100) = 0 && NumHelper(1101) = 0 && NumHelper(1102) = 0
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1

; 暗器砲＿中
[State -1]
type = ChangeState
value = 1101
triggerall = var(5) != 1
triggerall = command = "anki_hou_y"
triggerall = statetype != A
triggerall = NumHelper(1100) = 0 && NumHelper(1101) = 0 && NumHelper(1102) = 0
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1

; 暗器砲＿強
[State -1]
type = ChangeState
value = 1102
triggerall = var(5) != 1
triggerall = command = "anki_hou_z"
triggerall = statetype != A
triggerall = NumHelper(1100) = 0 && NumHelper(1101) = 0 && NumHelper(1102) = 0
trigger1 = ctrl = 1
trigger2 = stateno >= 200
trigger2 = stateno <= 450
trigger2 = movecontact = 1


;===========================================================================
;---------------------------------------------------------------------------
;ダッシュ
[State -1]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl = 1

;---------------------------------------------------------------------------
;バックダッシュ
[State -1]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl = 1

;---------------------------------------------------------------------------
; アドバンシングガード
[State -1]
type = ChangeState
value = 9950
triggerall = command = "adv_g"
;trigger1 = ctrl = 1
trigger1 = stateno = [150,154]

;---------------------------------------------------------------------------
;投げ
[State -1]
type = ChangeState
value = 900
triggerall = statetype != A
triggerall = ctrl = 1
triggerall = command = "fwd_z" || command = "fwd_y"
trigger1 = stateno != 100
trigger1 = p2bodydist X < 8
trigger1 = p2statetype != A
trigger1 = p2movetype != H

[State -1]
type = ChangeState
value = 901
triggerall = statetype != A
triggerall = ctrl = 1
triggerall = command = "back_z" || command = "back_y"
trigger1 = stateno != 100
trigger1 = p2bodydist X < 8
trigger1 = p2statetype != A
trigger1 = p2movetype != H

;---------------------------------------------------------------------------
;空中投げ
[State -1]
type = ChangeState
value = 920
triggerall = statetype = A
triggerall = ctrl = 1
triggerall = command = "fwd_z" || command = "fwd_y"
trigger1 = p2bodydist X < 12
;trigger1 = p2bodydist Y = [128,-128]
trigger1 = p2statetype = A
trigger1 = p2movetype != H

;---------------------------------------------------------------------------
; ＥＳ追い討ち
[State -1, Apend Attack]
type = ChangeState
value = 855
triggerall = (command = "ab") || (command = "bc") || (command = "ac") || (command = "xy") || (command = "yz") || (command = "xz")
triggerall = command = "holdup"
triggerall = (p2statetype = L)||(p2stateno = [5100,5120])
triggerall = p2stateno != 5120
triggerall = Win = 0
triggerall = Power >= 1000
trigger1 = (statetype = S) || (statetype = C)
trigger1 = ctrl
trigger2 = stateno = 40

;---------------------------------------------------------------------------
; 追い討ち
[State -1, Apend Attack]
type = ChangeState
value = 850
triggerall = (command = "a") || (command = "b") || (command = "c") || (command = "x") || (command = "y") || (command = "z")
triggerall = command = "holdup"
triggerall = (p2statetype = L)||(p2stateno = [5100,5120])
triggerall = p2stateno != 5120
triggerall = Win = 0
trigger1 = (statetype = S) || (statetype = C)
trigger1 = ctrl
trigger2 = stateno = 40


;===========================================================================
;---------------------------------------------------------------------------
;弱パンチ
[State -1]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = Time > 6
trigger2 = movecontact = 1
trigger3 = stateno = 400 ;しゃがみ弱パンチ
trigger3 = Time > 6
trigger3 = movecontact = 1
trigger4 = stateno = 100

;---------------------------------------------------------------------------
; 立ち＿中パンチ＿前入れ
[State -1]
type = ChangeState
value = 215
triggerall = command = "fwd_y"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 100


;---------------------------------------------------------------------------
;中パンチ
[State -1]
type = ChangeState
value = 210
triggerall = command = "y"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 100


;---------------------------------------------------------------------------
; 立ち＿強パンチ＿前入れ
[State -1]
type = ChangeState
value = 225
triggerall = command = "fwd_z"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 210 ;中パンチ
trigger3 = movecontact = 1
trigger4 = stateno = 215 ;前入れ中パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 230 ;弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 240 ;中キック
trigger6 = movecontact = 1
trigger7 = stateno = 400 ;しゃがみ弱パンチ
trigger7 = movecontact = 1
trigger8 = stateno = 410 ;しゃがみ中パンチ
trigger8 = movecontact = 1
trigger9 = stateno = 430 ;しゃがみ弱キック
trigger9 = movecontact = 1
trigger10 = stateno = 440 ;しゃがみ中キック
trigger10 = movecontact = 1
trigger11 = stateno = 100

;---------------------------------------------------------------------------
; 立ち＿強パンチ＿遠距離
[State -1]
type = ChangeState
value = 220
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = p2BodyDist x > 35
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 210 ;中パンチ
trigger3 = movecontact = 1
trigger4 = stateno = 215 ;前入れ中パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 230 ;弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 240 ;中キック
trigger6 = movecontact = 1
trigger7 = stateno = 400 ;しゃがみ弱パンチ
trigger7 = movecontact = 1
trigger8 = stateno = 410 ;しゃがみ中パンチ
trigger8 = movecontact = 1
trigger9 = stateno = 430 ;しゃがみ弱キック
trigger9 = movecontact = 1
trigger10 = stateno = 440 ;しゃがみ中キック
trigger10 = movecontact = 1
trigger11 = stateno = 100

;---------------------------------------------------------------------------
; 立ち＿強パンチ＿近距離
[State -1]
type = ChangeState
value = 221
triggerall = command = "z"
triggerall = command != "holddown"
triggerall = p2BodyDist x <= 35
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 210 ;中パンチ
trigger3 = movecontact = 1
trigger4 = stateno = 215 ;前入れ中パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 230 ;弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 240 ;中キック
trigger6 = movecontact = 1
trigger7 = stateno = 400 ;しゃがみ弱パンチ
trigger7 = movecontact = 1
trigger8 = stateno = 410 ;しゃがみ中パンチ
trigger8 = movecontact = 1
trigger9 = stateno = 430 ;しゃがみ弱キック
trigger9 = movecontact = 1
trigger10 = stateno = 440 ;しゃがみ中キック
trigger10 = movecontact = 1
trigger11 = stateno = 100

;===========================================================================
;---------------------------------------------------------------------------
;弱キック
[State -1]
type = ChangeState
value = 230
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 100

;---------------------------------------------------------------------------
;中キック
[State -1]
type = ChangeState
value = 240
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 210 ;中パンチ
trigger3 = movecontact = 1
trigger4 = stateno = 215 ;前入れ中パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 230 ;弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 400 ;しゃがみ弱パンチ
trigger6 = movecontact = 1
trigger7 = stateno = 410 ;しゃがみ中パンチ
trigger7 = movecontact = 1
trigger8 = stateno = 430 ;しゃがみ弱キック
trigger8 = movecontact = 1
trigger9 = stateno = 100

;---------------------------------------------------------------------------
;強キック
[State -1]
type = ChangeState
value = 250
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl = 1
trigger2 = stateno = [200,225] ;パンチ
trigger2 = movecontact = 1
trigger3 = stateno = [230,240] ;弱／中キック
trigger3 = movecontact = 1
trigger4 = stateno = [400,420] ;しゃがみパンチ
trigger4 = movecontact = 1
trigger5 = stateno = [430,440] ;しゃがみ弱／中キック
trigger5 = movecontact = 1
trigger6 = stateno = 100

;===========================================================================
;---------------------------------------------------------------------------
;しゃがみ弱パンチ
[State -1]
type = ChangeState
value = 400
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 400 ;しゃがみ弱パンチ
trigger3 = movecontact = 1
trigger4 = stateno = 100

;---------------------------------------------------------------------------
;しゃがみ中パンチ
[State -1]
type = ChangeState
value = 410
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4= movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 100

;---------------------------------------------------------------------------
;しゃがみ強パンチ
[State -1]
type = ChangeState
value = 420
triggerall = command = "z"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = [210,215] ;中パンチ
trigger6 = movecontact = 1
trigger7 = stateno = 240 ;中キック
trigger7 = movecontact = 1
trigger8 = stateno = 410 ;しゃがみ中パンチ
trigger8 = movecontact = 1
trigger9 = stateno = 440 ;しゃがみ中キック
trigger9 = movecontact = 1
trigger10 = stateno = 100

;===========================================================================
;---------------------------------------------------------------------------
;しゃがみ弱キック
[State -1]
type = ChangeState
value = 430
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = 100

;---------------------------------------------------------------------------
;しゃがみ中キック
[State -1]
type = ChangeState
value = 440
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = [210,215] ;中パンチ
trigger6 = movecontact = 1
trigger7 = stateno = 410 ;しゃがみ中パンチ
trigger7 = movecontact = 1
trigger8 = stateno = 100

;---------------------------------------------------------------------------
;しゃがみ強キック
[State -1]
type = ChangeState
value = 450
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl = 1
trigger2 = stateno = 200 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 230 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 400 ;しゃがみ弱パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 430 ;しゃがみ弱キック
trigger5 = movecontact = 1
trigger6 = stateno = [210,215] ;中パンチ
trigger6 = movecontact = 1
trigger7 = stateno = 240 ;中キック
trigger7 = movecontact = 1
trigger8 = stateno = 410 ;しゃがみ中パンチ
trigger8 = movecontact = 1
trigger9 = stateno = 440 ;しゃがみ中キック
trigger9 = movecontact = 1
trigger10 = stateno = [220,225] ;強パンチ
trigger10 = movecontact = 1
trigger11 = stateno = 420 ;しゃがみ強パンチ
trigger11 = movecontact = 1
trigger12 = stateno = 100

;===========================================================================
;---------------------------------------------------------------------------
;空中ダッシュ＿前
[State -1]
type = ChangeState
value = 110
triggerall = statetype = A
triggerall = stateno >= 50
triggerall = stateno <= 51
triggerall = stateno != 690
trigger1 = command = "FF"
trigger1 = ctrl = 1

;---------------------------------------------------------------------------
;空中ダッシュ＿後ろ
[State -1]
type = ChangeState
value = 107
triggerall = statetype = A
triggerall = command = "BB"
triggerall = stateno != 690
triggerall = ctrl = 1
trigger1 = stateno >= 50
trigger1 = stateno <= 51

;===========================================================================
;---------------------------------------------------------------------------
;ジャンプ弱パンチ
[State -1]
type = ChangeState
value = 600
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl = 1


;---------------------------------------------------------------------------
;ジャンプ中パンチ
[State -1]
type = ChangeState
value = 610
triggerall = command = "y"
trigger1 = statetype = A
trigger1 = ctrl = 1
trigger2 = stateno = 600 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 630 ;弱キック
trigger3 = movecontact = 1


;---------------------------------------------------------------------------
;ジャンプ強パンチ
[State -1]
type = ChangeState
value = 620
triggerall = command = "z"
trigger1 = statetype = A
trigger1 = ctrl = 1
trigger2 = stateno = 600 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 630 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 610 ;中パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 640 ;中キック
trigger5 = movecontact = 1

;===========================================================================
;---------------------------------------------------------------------------
;ジャンプ弱キック
[State -1]
type = ChangeState
value = 630
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl = 1
trigger2 = stateno = 600 ;弱パンチ
trigger2 = movecontact = 1

;---------------------------------------------------------------------------
;ジャンプ中キック
[State -1]
type = ChangeState
value = 640
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl = 1
trigger2 = stateno = 600 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 630 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 610 ;中パンチ
trigger4 = movecontact = 1

;---------------------------------------------------------------------------
;ジャンプ強キック
[State -1]
type = ChangeState
value = 650
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl = 1
trigger2 = stateno = 600 ;弱パンチ
trigger2 = movecontact = 1
trigger3 = stateno = 630 ;弱キック
trigger3 = movecontact = 1
trigger4 = stateno = 610 ;中パンチ
trigger4 = movecontact = 1
trigger5 = stateno = 640 ;中キック
trigger5 = movecontact = 1
trigger6 = stateno = 620 ;強パンチ
trigger6 = movecontact = 1

;===========================================================================
;---------------------------------------------------------------------------
;挑発
[State -1]
type = ChangeState
value = 10000
trigger1 = command = "s"
trigger1 = statetype = S
trigger1 = ctrl = 1

;---------------------------------------------------------------------------
;Getting Up Recovery Roll Forward
;(from Mauru by Inverse)
[State -1]
type = ChangeState
value = 800
trigger1 = command = "holdfwd"
trigger1 = stateno = 5120
trigger1 = Time = 1

;---------------------------------------------------------------------------
;Getting Up Recovery Roll Backwards
;(from Mauru by Inverse)
[State -1]
type = ChangeState
value = 810
trigger1 = command = "holdback"
trigger1 = stateno = 5120
trigger1 = Time = 1


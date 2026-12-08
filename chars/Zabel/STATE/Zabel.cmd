;-| ボタンリマップ（ボタンコンフィグ）|----------------------------------------

[Remap]
x = x      ;Ｘボタンの入力判定を実際に押すボタンに割り当てる。
y = y      ;Ｙボタン　　　　　　　　　〃
z = z      ;Ｚボタン　　　　　　　　　〃
a = a      ;Ａボタン　　　　　　　　　〃
b = b      ;Ｂボタン　　　　　　　　　〃
c = c      ;Ｃボタン　　　　　　　　　〃
s = s      ;スタートボタン　　　　　　〃

;-| デフォルト設定 |-----------------------------------------------------------

[Defaults]
command.time = 18  ;標準のコマンド入力受付時間。
                   ;各コマンドで省略している場合に有効。
                   ;このパラメータを消した場合、デフォルトは１フレームになる。
                   ;（　M.U.G.E.Nでの１フレーム　＝　１／６０秒　）

command.buffer.time = 1  ;標準のコマンド入力記憶時間。
                         ;入力した直後にコマンドを記憶し、
                         ;指を離してもコマンドが成功している状態を
                         ;ここで設定した時間の分維持する。
                         ;１～３０フレームまでの間で設定可能。
                         ;デフォルトは１フレーム。

;-| AI |-------------------------------------------------------------------
[Command]
name = "AI1"
command = a,b,a,b,a,b,a
time = 1

[Command]
name = "AI2"
command = a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI3"
command = a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI4"
command = a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI5"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI6"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI7"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI8"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI9"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI10"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI11"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI12"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI13"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI14"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI15"
command = a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a,b,a
time = 1

[Command]
name = "AI16"
command = a,B,a,B,a,B,a
time = 1

[Command]
name = "AI17"
command = a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI18"
command = a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI19"
command = a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI20"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI21"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI22"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI23"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI24"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI25"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI26"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI27"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI28"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI29"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI30"
command = a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI31"
command = a,b,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI32"
command = a,b,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI33"
command = a,b,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI34"
command = a,b,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI35"
command = a,b,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

[Command]
name = "AI36"
command = a,b,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a,B,a
time = 1

;-| EX必殺技 |-------------------------------------------------------------

[Command]
name = "ヘルダンク"
command = ~F, D, DF, x+y

[Command]
name = "ヘルダンク"
command = ~F, D, DF, x+z

[Command]
name = "ヘルダンク"
command = ~F, D, DF, y+z

;--------------------------------------------------------------------------

[Command]
name = "デスボルテージ"
command = ~F, DF, D, DB, a+b

[Command]
name = "デスボルテージ"
command = ~F, DF, D, DB, a+c

[Command]
name = "デスボルテージ"
command = ~F, DF, D, DB, b+c

;--------------------------------------------------------------------------

[Command]
name = "イービルスクリーム"
command = ~F, B, x+y

[Command]
name = "イービルスクリーム"
command = ~F, B, x+z

[Command]
name = "イービルスクリーム"
command = ~F, B, y+z

;-|必殺技 |----------------------------------------------------------------

[Command]
name = "弱デスハリケーン"
command = ~D, DB, B, a

[Command]
name = "中デスハリケーン"
command = ~D, DB, B, b

[Command]
name = "強デスハリケーン"
command = ~D, DB, B, c

[Command]
name = "ESデスハリケーン"
command = ~D, DB, B, a+b

[Command]
name = "ESデスハリケーン"
command = ~D, DB, B, a+c

[Command]
name = "ESデスハリケーン"
command = ~D, DB, B, b+c

;----------------------------------------------------------------------------

[Command]
name = "弱スカルスティング"
command = ~$D, U, a

[Command]
name = "中スカルスティング"
command = ~$D, U, b

[Command]
name = "強スカルスティング"
command = ~$D, U, c

[Command]
name = "ESスカルスティング"
command = ~$D, U, a+b

[Command]
name = "ESスカルスティング"
command = ~$D, U, a+c

[Command]
name = "ESスカルスティング"
command = ~$D, U, b+c

;----------------------------------------------------------------------------

[Command]
name = "弱ヘルズゲート"
command = ~B, DB, D, DF, a

[Command]
name = "中ヘルズゲート"
command = ~B, DB, D, DF, b

[Command]
name = "強ヘルズゲート"
command = ~B, DB, D, DF, c

;----------------------------------------------------------------------------

[Command]
name = "デスフレーズ"
command = ~F, D, DF, a
buffer.time = 4

[Command]
name = "デスフレーズ"
command = ~F, D, DF, b
buffer.time = 4

[Command]
name = "デスフレーズ"
command = ~F, D, DF, c
buffer.time = 4

[Command]
name = "ESデスフレーズ"
command = ~F, D, DF, a+b
buffer.time = 4

[Command]
name = "ESデスフレーズ"
command = ~F, D, DF, a+c
buffer.time = 4

[Command]
name = "ESデスフレーズ"
command = ~F, D, DF, b+c
buffer.time = 4

;----------------------------------------------------------------------------

[Command]
name = "スカルパニッシュ"
command = ~F, DF, D, DB, y 
time = 24

[Command]
name = "スカルパニッシュ"
command = ~F, DF, D, DB, z
time = 24

[Command]
name = "ESスカルパニッシュ"
command = ~F, DF, D, DB, y+z
time = 24

;----------------------------------------------------------------------------

[Command]
name = "追い討ち攻撃"
command = /$U, x

[Command]
name = "追い討ち攻撃"
command = /$U, y

[Command]
name = "追い討ち攻撃"
command = /$U, z

[Command]
name = "追い討ち攻撃"
command = /$U, a

[Command]
name = "追い討ち攻撃"
command = /$U, b

[Command]
name = "追い討ち攻撃"
command = /$U, c

[Command]
name = "ES追い討ち攻撃"
command = /$U, x+y

[Command]
name = "ES追い討ち攻撃"
command = /$U, x+z

[Command]
name = "ES追い討ち攻撃"
command = /$U, y+z

[Command]
name = "ES追い討ち攻撃"
command = /$U, a+b

[Command]
name = "ES追い討ち攻撃"
command = /$U, a+c

[Command]
name = "ES追い討ち攻撃"
command = /$U, b+c

;-| キー２回連続入力 |---------------------------------------------------------

[Command]
name = "FF"       ;必須コマンド名
command = F, F
time = 10

[Command]
name = "BB"       ;必須コマンド名
command = B, B
time = 10

[Command]
name = "空中ダッシュ前"
command = $F, $F
time = 10

[Command]
name = "空中ダッシュ後"
command = $B, $B
time = 10

;-| 同時押し |-----------------------------------------------------------------

[Command]
name = "アルティミットアンデッド"
command = a+x
time = 1

[Command]
name = "アルティミットアンデッド"
command = b+y
time = 1

[Command]
name = "アルティミットアンデッド"
command = c+z
time = 1

;-| 用途限定 |=---------------------------------------------------------------

[Command];ADG
name = "溜めx"
command = ~x

[Command];ADG
name = "溜めy"
command = ~y

[Command];ADG
name = "溜めz"
command = ~z

[Command];ADG
name = "溜めa"
command = ~a

[Command];ADG
name = "溜めb"
command = ~b

[Command];ADG
name = "溜めc"
command = ~c

[Command];通常投げ
name = "fwd"
command = /F

[Command];通常投げ
name = "back"
command = /B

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
name = "start"
command = s
time = 1

[Command]
name = "fwd"
command = F
time = 1

[Command]
name = "back"
command = B
time = 1

[Command]
name = "up"
command = U
time = 1

[Command]
name= "down"
command = D
time = 1

[Command]
name = "recovery" ;必須コマンド名
command = a+b+c
time = 1

;-| 方向キー |-----------------------------------------------------------------

[Command]
name = "holdfwd"   ;必須コマンド名
command = /$F
time = 1

[Command]
name = "holdback"  ;必須コマンド名
command = /$B
time = 1

[Command]
name = "holdup"    ;必須コマンド名
command = /$U
time = 1

[Command]
name = "holddown"  ;必須コマンド名
command = /$D
time = 1

;============================================================================== 

[Statedef -1] ;必須項目

;==============================================================================
;==============================================================================
; ダークフォース
;==============================================================================
[State -1, アルティミットアンデッド解除]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = (StateType != A)
triggerall = (command = "アルティミットアンデッド")
trigger1 = Ctrl
trigger2 = StateNo = 52
value = 1680

[State -1, アルティミットアンデッド]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = power >= 1000
triggerall = (StateType != A)
triggerall = (command = "アルティミットアンデッド")
trigger1 = Ctrl
trigger2 = StateNo = 52
value = 1660

;------------------------------------------------------------------------------
;DF中専用必殺技
;------------------------------------------------------------------------------
[State -1,ESアルティミットリベンジ]
type = ChangeState
value = 1651
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = power >= 1000
triggerall = command = "ESデスフレーズ"
trigger1 = (stateno = 150 || stateno = 152)

[State -1,アルティミットリベンジ]
type = ChangeState
value = 1650
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "デスフレーズ"
trigger1 = (stateno = 150 || stateno = 152)

;------------------------------------------------------------------------------
;DF通常攻撃
;------------------------------------------------------------------------------
[State -1, DF立弱Ｐ]
type = ChangeState
value = 1200
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "x"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = StateNo = 52

[State -1, DF立弱Ｋ]
type = ChangeState
value = 1201
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1400) && (MoveContact = [1,3])
trigger4 = StateNo = 52

[State -1, DF立中Ｐ]
type = ChangeState
value = 1205
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "y"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1201) && (MoveContact = [1,3])
trigger4 = (StateNo = 1400) && (MoveContact = [1,3])
trigger5 = (StateNo = 1401) && (MoveContact = [1,3])
trigger6 = StateNo = 52

[State -1, DF立中Ｋ]
type = ChangeState
value = 1206
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1201) && (MoveContact = [1,3])
trigger4 = (StateNo = 1205) && (MoveContact = [1,3])
trigger5 = (StateNo = 1400) && (MoveContact = [1,3])
trigger6 = (StateNo = 1401) && (MoveContact = [1,3])
trigger7 = (StateNo = 1405) && (MoveContact = [1,3])
trigger8 = StateNo = 52

[State -1, DF立座強Ｐ]
type = ChangeState
value = 1210
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "z"
trigger1 = (statetype != A) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1201) && (MoveContact = [1,3])
trigger4 = (StateNo = 1205) && (MoveContact = [1,3])
trigger5 = (StateNo = 1206) && (MoveContact = [1,3])
trigger6 = (StateNo = 1400) && (MoveContact = [1,3])
trigger7 = (StateNo = 1401) && (MoveContact = [1,3])
trigger8 = (StateNo = 1405) && (MoveContact = [1,3])
trigger9 = (StateNo = 1406) && (MoveContact = [1,3])
trigger10= StateNo = 52

[State -1, DF立座強Ｋ]
type = ChangeState
value = 1211
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "c"
trigger1 = (statetype != A) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1201) && (MoveContact = [1,3])
trigger4 = (StateNo = 1205) && (MoveContact = [1,3])
trigger5 = (StateNo = 1206) && (MoveContact = [1,3])
trigger6 = (StateNo = 1210) && (MoveContact = [1,3])
trigger7 = (StateNo = 1400) && (MoveContact = [1,3])
trigger8 = (StateNo = 1401) && (MoveContact = [1,3])
trigger9 = (StateNo = 1405) && (MoveContact = [1,3])
trigger10= (StateNo = 1406) && (MoveContact = [1,3])
trigger11= StateNo = 52

[State -1, DF座弱Ｐ]
type = ChangeState
value = 1400
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = StateNo = 52

[State -1, DF座弱Ｋ]
type = ChangeState
value = 1401
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1400) && (MoveContact = [1,3])
trigger4 = StateNo = 52

[State -1, DF座中Ｐ]
type = ChangeState
value = 1405
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1201) && (MoveContact = [1,3])
trigger4 = (StateNo = 1400) && (MoveContact = [1,3])
trigger5 = (StateNo = 1401) && (MoveContact = [1,3])
trigger6 = StateNo = 52

[State -1, DF座中Ｋ]
type = ChangeState
value = 1406
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 1200) && (MoveContact = [1,3])
trigger3 = (StateNo = 1201) && (MoveContact = [1,3])
trigger4 = (StateNo = 1205) && (MoveContact = [1,3])
trigger5 = (StateNo = 1400) && (MoveContact = [1,3])
trigger6 = (StateNo = 1401) && (MoveContact = [1,3])
trigger7 = (StateNo = 1405) && (MoveContact = [1,3])
trigger8 = StateNo = 52

[State -1, DF跳弱Ｐ]
type = ChangeState
value = 1600
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "x"
trigger1 = (statetype = A) && (ctrl)
trigger2 = (stateno = [80, 85])
trigger3 = (stateno = 101) && (time >= 2)
trigger4 = (stateno = 107) && (time >= 2)

[State -1, DF跳弱Ｋ]
type = ChangeState
value = 1601
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "a"
trigger1 = (statetype = A) && (ctrl)
trigger2 = (stateno = [80, 85])
trigger3 = (stateno = 101) && (time >= 2)
trigger4 = (stateno = 107) && (time >= 2)
trigger5 = (StateNo = 1600) && (MoveContact = [1,3]); && (var(11) = 1)

[State -1, DF跳中Ｐ]
type = ChangeState
value = 1605
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "y"
trigger1 = (statetype = A) && (ctrl)
trigger2 = (stateno = [80, 85])
trigger3 = (stateno = 101) && (time >= 2)
trigger4 = (stateno = 107) && (time >= 2)
trigger5 = (StateNo = 1600) && (MoveContact = [1,3]); && (var(11) = 1)
trigger6 = (StateNo = 1601) && (MoveContact = [1,3]); && (var(11) = 1)

[State -1, DF跳中Ｋ]
type = ChangeState
value = 1606
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "b"
trigger1 = (statetype = A) && (ctrl)
trigger2 = (stateno = [80, 85])
trigger3 = (stateno = 101) && (time >= 2)
trigger4 = (stateno = 107) && (time >= 2)
trigger5 = (StateNo = 1600) && (MoveContact = [1,3]); && (var(11) = 1)
trigger6 = (StateNo = 1601) && (MoveContact = [1,3]); && (var(11) = 1)
trigger7 = (StateNo = 1605) && (MoveContact = [1,3]); && (var(11) = 1)

[State -1, DF跳強Ｐ]
type = ChangeState
value = 1610
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "z"
trigger1 = (statetype = A) && (ctrl)
trigger2 = (stateno = [80, 85])
trigger3 = (stateno = 101) && (time >= 2)
trigger4 = (stateno = 107) && (time >= 2)
trigger5 = (StateNo = 1600) && (MoveContact = [1,3]); && (var(11) = 1)
trigger6 = (StateNo = 1601) && (MoveContact = [1,3]); && (var(11) = 1)
trigger7 = (StateNo = 1605) && (MoveContact = [1,3]); && (var(11) = 1)
trigger8 = (StateNo = 1606) && (MoveContact = [1,3]); && (var(11) = 1)

[State -1, DF跳強Ｋ]
type = ChangeState
value = 1611
triggerall = var(59) = 0
triggerall = var(6) = 1
triggerall = command = "c"
trigger1 = (statetype = A) && (ctrl)
trigger2 = (stateno = [80, 85])
trigger3 = (stateno = 101) && (time >= 2)
trigger4 = (stateno = 107) && (time >= 2)
trigger5 = (StateNo = 1600) && (MoveContact = [1,3]); && (var(11) = 1)
trigger6 = (StateNo = 1601) && (MoveContact = [1,3]); && (var(11) = 1)
trigger7 = (StateNo = 1605) && (MoveContact = [1,3]); && (var(11) = 1)
trigger8 = (StateNo = 1606) && (MoveContact = [1,3]); && (var(11) = 1)
trigger9 = (StateNo = 1610) && (MoveContact = [1,3]); && (var(11) = 1)

;==============================================================================
; 必殺技
;==============================================================================
[State -1,ヘルダンク]
type = ChangeState
value = 920
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = power >= 1000
triggerall = command = "ヘルダンク"
triggerall = StateType != A
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = StateNo = 52

;==============================================================================
[State -1,デスボルテージ]
type = ChangeState
value = 900
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = power >= 1000
triggerall = command = "デスボルテージ"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52

;==============================================================================
[State -1,ESデスフレーズ]
type = ChangeState
value = 837
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = power >= 1000
triggerall = command = "ESデスフレーズ"
trigger1 = (stateno = 150 || stateno = 152)

[State -1,デスフレーズ]
type = ChangeState
value = 830
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "デスフレーズ"
trigger1 = (stateno = 150 || stateno = 152)

;==============================================================================
[State -1,弱ヘルズゲート]
type = ChangeState
value = 820
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "弱ヘルズゲート"
triggerall = (Statetype != A) 
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = StateNo = 52

[State -1,中ヘルズゲート]
type = ChangeState
value = 821
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "中ヘルズゲート"
triggerall = (Statetype != A) 
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = StateNo = 52

[State -1,強ヘルズゲート]
type = ChangeState
value = 822
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "強ヘルズゲート"
triggerall = (Statetype != A) 
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = StateNo = 52

;==============================================================================
[State -1, ESスカルパニッシュ]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = power >= 1000
triggerall = (command = "ESスカルパニッシュ")
triggerall = (P2BodyDist X < 15)
triggerall = (P2StateType != A)
triggerall = (P2MoveType != H)
triggerall = (Statetype != A) 
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = StateNo = 52
value = 845

[State -1, スカルパニッシュ]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = (command = "スカルパニッシュ")
triggerall = (P2BodyDist X < 15)
triggerall = (P2StateType != A)
triggerall = (P2MoveType != H)
triggerall = (Statetype != A) 
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = StateNo = 52
value = 840

;==============================================================================
[State -1,ESデスハリケーン]
type = ChangeState
value = 803
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = power >= 1000
triggerall = command = "ESデスハリケーン"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52

[State -1,弱デスハリケーン]
type = ChangeState
value = 800
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = command = "弱デスハリケーン"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52

[State -1,中デスハリケーン]
type = ChangeState
value = 801
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = command = "中デスハリケーン"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52

[State -1,強デスハリケーン]
type = ChangeState
value = 802
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = command = "強デスハリケーン"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52

;==============================================================================
[State -1,イービルスクリーム]
type = ChangeState
value = 910
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = power >= 1000
triggerall = command = "イービルスクリーム"
triggerall = StateType != A
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
trigger2 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger2 = (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger3 = (prevstateno != 100) && (prevstateno != 105)
trigger4 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger4 = (prevstateno != 100) && (prevstateno != 105)
trigger5 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = StateNo = 52

;==============================================================================
[State -1,ESスカルスティング]
type = ChangeState
value = 813
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = power >= 1000
triggerall = command = "ESスカルスティング"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52
trigger10= StateNo = 40

[State -1,弱スカルスティング]
type = ChangeState
value = 810
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = command = "弱スカルスティング"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52
trigger10= StateNo = 40

[State -1,中スカルスティング]
type = ChangeState
value = 811
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = command = "中スカルスティング"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52
trigger10= StateNo = 40

[State -1,強スカルスティング]
type = ChangeState
value = 812
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = var(8) = 0
triggerall = command = "強スカルスティング"
trigger1 = ctrl || GetHitVar(hittime) = 0 || (StateNo = [780, 781]) && (AnimTime = 0) || StateNo = 5120 && AnimTime = 0
;空中
trigger2 = (stateno = [600,603]) && (MoveContact = [1,6]) || (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [630,631]) && (MoveContact = [1,6]) 
trigger3 = (stateno = [605,608]) && (MoveContact = [1,6]) || (stateno = [635,636]) && (MoveContact = [1,6]) || (stateno = 641) && (MoveContact = [1,6]) 
trigger4 = (stateno = 50) || (stateno = [80,85])
;地上
trigger5 = (StateNo = 200) && (MoveContact = [1,6]) || (StateNo = 201) && (MoveContact = [1,6]) || (StateNo = 205) && (MoveContact = [1,6])
trigger5 = (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,6]) || (StateNo = 235) && (MoveContact = [1,6])
trigger6 = (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 400) && (MoveContact = [1,6]) || (stateno = 405) && (MoveContact = [1,6])
trigger7 = (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 430) && (MoveContact = [1,6]) || (stateno = 435) && (MoveContact = [1,6])
trigger8 = (prevstateno != 100) && (prevstateno != 105)
trigger9 = StateNo = 52
trigger10= StateNo = 40

;==============================================================================
; 特殊技
;==============================================================================
[State -1, ES追い討ち攻撃]
type = ChangeState
value = 751
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = P2StateType = L || P2StateNo = [5100, 5110]
triggerall = power >= 1000
triggerall = command = "ES追い討ち攻撃"
trigger1 = (StateType = S) && (Ctrl)
trigger2 = StateNo = 40
trigger3 = StateNo = 52

[State -1, 追い討ち攻撃]
type = ChangeState
value = 750
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = P2StateType = L || P2StateNo = [5100, 5110]
triggerall = command = "追い討ち攻撃"
trigger1 = (StateType = S) && (Ctrl)
trigger2 = StateNo = 40
trigger3 = StateNo = 52

[State -1, 地上投げ前P]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "y") || (command = "z")
triggerall = var(3) = 0
triggerall = (command = "fwd")
triggerall = (P2BodyDist X < 10)
triggerall = (P2StateType != A)
triggerall = (P2MoveType != H)
trigger1 = (StateType != A) && (Ctrl)
trigger2 = StateNo = 52
value = 700

[State -1, 地上投げ後P]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "y") || (command = "z")
triggerall = var(3) = 0
triggerall = (command = "back")
triggerall = (P2BodyDist X < 11)
triggerall = (P2StateType != A)
triggerall = (P2MoveType != H)
trigger1 = (StateType != A) && (Ctrl)
trigger2 = StateNo = 52
value = 701

[State -1, 地上投げ前K]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "b") || (command = "c")
triggerall = var(3) = 0
triggerall = (command = "fwd")
triggerall = (P2BodyDist X < 10)
triggerall = (P2StateType != A)
triggerall = (P2MoveType != H)
trigger1 = (StateType != A) && (Ctrl)
trigger2 = StateNo = 52
value = 710

[State -1, 地上投げ後P]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "b") || (command = "c")
triggerall = var(3) = 0
triggerall = (command = "back")
triggerall = (P2BodyDist X < 11)
triggerall = (P2StateType != A)
triggerall = (P2MoveType != H)
trigger1 = (StateType != A) && (Ctrl)
trigger2 = StateNo = 52
value = 711

[State -1, 空中投げ前]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "y") || (command = "z")
trigger1 = (command = "fwd")
trigger1 = (StateType = A)
trigger1 = (Ctrl)
trigger1 = (P2BodyDist X < 14)
trigger1 = (P2Dist Y = [-80,20])
trigger1 = (P2StateType = A)
trigger1 = (P2MoveType != H)
value = 720

[State -1, 空中投げ後]
type = ChangeState
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "y") || (command = "z")
trigger1 = (command = "back")
trigger1 = (StateType = A)
trigger1 = (Ctrl)
trigger1 = (P2BodyDist X < 15)
trigger1 = (P2Dist Y = [-80,20])
trigger1 = (P2StateType = A)
trigger1 = (P2MoveType != H)
value = 721

;==============================================================================
; 移動関連
;==============================================================================
[State -1, 移動起き上がり前]
type = ChangeState
triggerall = var(59) = 0
triggerall = (Alive)
triggerall = (RoundState = 2) && (StateNo = 5110) && (MoveType = H)
triggerall = (command = "holdfwd")
trigger1 = (command = "x")
trigger2 = (command = "y")
trigger3 = (command = "z")
trigger4 = (command = "a")
trigger5 = (command = "b")
trigger6 = (command = "c")
value = 780

[State -1, 移動起き上がり後]
type = ChangeState
triggerall = var(59) = 0
triggerall = (Alive)
triggerall = (RoundState = 2) && (StateNo = 5110) && (MoveType = H)
triggerall = (command = "holdback")
trigger1 = (command = "x")
trigger2 = (command = "y")
trigger3 = (command = "z")
trigger4 = (command = "a")
trigger5 = (command = "b")
trigger6 = (command = "c")
value = 781

[State -1, ｶｻｶｻｶｻ]
type = ChangeState
value = ifelse(var(6)=1,101,100)
triggerall = var(59) = 0
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, ｶｻｶｻｶｻ]
type = ChangeState
value = ifelse(var(6)=1,107,105)
triggerall = var(59) = 0
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, ﾋｭﾝﾋｭﾝﾋｭﾝ]
type = ChangeState
value = 80
triggerall = var(59) = 0
;triggerall = stateno = 50
triggerall = Pos Y < -40
triggerall = prevstateno != [600, 650]
trigger1 = command = "空中ダッシュ前"
trigger1 = statetype = A
trigger1 = ctrl

[State -1, ﾋｭﾝﾋｭﾝﾋｭﾝ]
type = ChangeState
value = 85
triggerall = var(59) = 0
;triggerall = stateno = 50
triggerall = Pos Y < -30
triggerall = prevstateno != [600, 650]
trigger1 = command = "空中ダッシュ後"
trigger1 = statetype = A
trigger1 = ctrl

;==============================================================================
; 通常攻撃技
;==============================================================================
[State -1, レバ立弱Ｐ]
type = ChangeState
value = 201
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (StateNo != 151)
triggerall = command = "x"
triggerall = command != "holddown"
triggerall = command = "holdfwd"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (stateno = 400) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = StateNo = 52

[State -1, 立弱Ｐ]
type = ChangeState
value = 200
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "x"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (stateno = 400) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = StateNo = 52

[State -1, レバ立中Ｐ]
type = ChangeState
value = 206
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = command = "holdfwd"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = StateNo = 52

[State -1, 立中Ｐ]
type = ChangeState
value = 205
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "y"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = StateNo = 52

[State -1, レバ立強Ｐ]
type = ChangeState
value = 211
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "z") && (command != "holddown")
triggerall = command = "holdfwd"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (StateNo = 235) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger12= (stateno = 435) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger13= StateNo = 52

[State -1, 立強Ｐ]
type = ChangeState
value = 210
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = (command = "z") && (command != "holddown")
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (StateNo = 235) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger12= (stateno = 435) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger13= StateNo = 52

[State -1, レバ立弱Ｋ]
type = ChangeState
value = 231
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "a"
triggerall = command != "holddown"
triggerall = command = "holdfwd"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = StateNo = 52

[State -1, 立弱Ｋ]
type = ChangeState
value = 230
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 230) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (stateno = 430) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = StateNo = 52

[State -1, レバ立中Ｋ]
type = ChangeState
value = 236
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "b"
triggerall = command != "holddown"
triggerall = command = "holdfwd"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= StateNo = 52

[State -1, 立中Ｋ]
type = ChangeState
value = 235
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "b"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= StateNo = 52

[State -1, レバ立強Ｋ]
type = ChangeState
value = 241
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "c"
triggerall = command != "holddown"
triggerall = command = "holdfwd"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 210) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 211) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (StateNo = 235) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger12= (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger13= (stateno = 410) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger14= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger15= (stateno = 435) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger16= StateNo = 52

[State -1, 立強Ｋ]
type = ChangeState
value = 240
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = (statetype = S) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 210) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 211) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (StateNo = 235) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger12= (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger13= (stateno = 410) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger14= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger15= (stateno = 435) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger16= StateNo = 52

;------------------------------------------------------------------------------
[State -1, 屈弱Ｐ]
type = ChangeState
value = 400
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 200) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (stateno = 400) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = StateNo = 52

[State -1, 屈弱Ｐ]
type = ChangeState
value = 400
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "x"
trigger1 = (StateNo = 100) || (StateNo = 105)

[State -1, 屈中Ｐ]
type = ChangeState
value = 405
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = StateNo = 52

[State -1, 屈中Ｐ]
type = ChangeState
value = 405
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "y"
trigger1 = (StateNo = 100) || (StateNo = 105)

[State -1, 屈強Ｐ]
type = ChangeState
value = 410
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "z"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (StateNo = 235) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger12= (stateno = 435) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger13= StateNo = 52

[State -1, 屈強Ｐ]
type = ChangeState
value = 410
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "z"
trigger1 = (StateNo = 100) || (StateNo = 105)

[State -1, 屈弱Ｋ]
type = ChangeState
value = 430
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [2,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [2,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 230) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (stateno = 400) && (MoveContact = [2,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (stateno = 430) && (time >= 7) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = StateNo = 52

[State -1, 屈弱Ｋ]
type = ChangeState
value = 430
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "a"
trigger1 = (StateNo = 100) || (StateNo = 105)

[State -1, 屈中Ｋ]
type = ChangeState
value = 435
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= StateNo = 52

[State -1, 屈中Ｋ]
type = ChangeState
value = 435
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "b"
trigger1 = (StateNo = 100) || (StateNo = 105)

[State -1, 屈強Ｋ]
type = ChangeState
value = 440
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = (statetype = C) && (ctrl)
trigger2 = (StateNo = 200) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger3 = (StateNo = 201) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger4 = (StateNo = 205) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger5 = (StateNo = 206) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger6 = (StateNo = 210) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger7 = (StateNo = 211) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger8 = (StateNo = 230) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger9 = (StateNo = 231) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger10= (StateNo = 235) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger11= (stateno = 400) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger12= (stateno = 405) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger13= (stateno = 410) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger14= (stateno = 430) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger15= (stateno = 435) && (MoveContact = [1,3]) && (prevstateno != 100) && (prevstateno != 105)
trigger16= StateNo = 52

[State -1, 屈強Ｋ]
type = ChangeState
value = 440
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "c"
trigger1 = (StateNo = 100) || (StateNo = 105)

;------------------------------------------------------------------------------
[State -1, レバ跳弱Ｐ]
type = ChangeState
value = ifelse((var(9)=1),603,602)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = (StateNo = 110) && (time >= 8)
;再攻撃
trigger3 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger4 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger5 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger6 = (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, 跳弱Ｐ]
type = ChangeState
value = ifelse((var(9)=1),601,600)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "x"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = (StateNo = 110) && (time >= 8)
;再攻撃
trigger3 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger4 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger5 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger6 = (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, レバ跳中Ｐ]
type = ChangeState
value = ifelse((var(9)=1),608,607)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 630) && (MoveContact = [1,3])
trigger4 = (StateNo = 110) && (time >= 8)
;再攻撃
trigger5 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger6 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, 跳中Ｐ]
type = ChangeState
value = ifelse((var(9)=1),606,605)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "y"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 630) && (MoveContact = [1,3])
trigger4 = (StateNo = 110) && (time >= 8)
;再攻撃
trigger5 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger6 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, レバ跳強Ｐ]
type = ChangeState
value = ifelse((var(9)=1),613,612)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "z"
triggerall = command = "holddown"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 630) && (MoveContact = [1,3])
trigger4 = ((StateNo = 605) || (StateNo = 607)) && (MoveContact = [1,3])
trigger5 = (StateNo = 635) && (MoveContact = [1,3])
trigger6 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger7 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger10= (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger11= (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, 跳強Ｐ]
type = ChangeState
value = ifelse((var(9)=1),611,610)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "z"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 630) && (MoveContact = [1,3])
trigger4 = ((StateNo = 605) || (StateNo = 607)) && (MoveContact = [1,3])
trigger5 = (StateNo = 635) && (MoveContact = [1,3])
trigger6 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger7 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger10= (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger11= (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, レバ跳弱Ｋ]
type = ChangeState
value = ifelse((var(9)=1),633,632)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "a"
triggerall = command = "holddown"
triggerall = Pos Y < -60
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger4 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger5 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger6 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, 跳弱Ｋ]
type = ChangeState
value = ifelse((var(9)=1),631,630)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "a"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger4 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger5 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger6 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, レバ跳中Ｋ]
type = ChangeState
value = ifelse((var(9)=1),638,637)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "b"
triggerall = command = "holddown"
triggerall = Pos Y < -60
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = ((StateNo = 605) || (StateNo = 607)) && (MoveContact = [1,3])
trigger4 = (StateNo = 630) && (MoveContact = [1,3])
trigger5 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger6 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger10= (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, 跳中Ｋ]
type = ChangeState
value = ifelse((var(9)=1),636,635)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "b"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = ((StateNo = 605) || (StateNo = 607)) && (MoveContact = [1,3])
trigger4 = (StateNo = 630) && (MoveContact = [1,3])
trigger5 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger6 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger7 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger8 = (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger10= (StateNo = [640, 645]) && (anim = 39) && (movecontact = 0)

[State -1, レバ跳強Ｋ]
type = ChangeState
value = ifelse((var(9)=1),643,642)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "c"
triggerall = command = "holddown"
triggerall = Pos Y < -60
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 630) && (MoveContact = [1,3])
trigger4 = ((StateNo = 605) || (StateNo = 607)) && (MoveContact = [1,3])
trigger5 = (StateNo = 635) && (MoveContact = [1,3])
trigger6 = ((StateNo = 610) || (StateNo = 612)) && (MoveContact = [1,3])
trigger7 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger8 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger10= (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger11= (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger12= (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)

[State -1, 跳強Ｋ]
type = ChangeState
value = ifelse((var(9)=1),641,640)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "c"
trigger1 = (statetype = A) && (ctrl) || (stateno = [80, 85])
trigger2 = ((StateNo = 600) || (StateNo = 602)) && (MoveContact = [1,3])
trigger3 = (StateNo = 630) && (MoveContact = [1,3])
trigger4 = ((StateNo = 605) || (StateNo = 607)) && (MoveContact = [1,3])
trigger5 = (StateNo = 635) && (MoveContact = [1,3])
trigger6 = ((StateNo = 610) || (StateNo = 612)) && (MoveContact = [1,3])
trigger7 = (StateNo = 110) && (time >= 8) && (time <= 14)
;再攻撃
trigger8 = (StateNo = [600, 604]) && (anim = 39) && (movecontact = 0)
trigger9 = (StateNo = [605, 609]) && (anim = 39) && (movecontact = 0)
trigger10= (StateNo = [610, 614]) && (anim = 39) && (movecontact = 0)
trigger11= (StateNo = [630, 634]) && (anim = 39) && (movecontact = 0)
trigger12= (StateNo = [635, 639]) && (anim = 39) && (movecontact = 0)

;------------------------------------------------------------------------------
[State -1, 挑発(レイレイ)]
type = ChangeState
value = 196
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "start"
triggerall = statetype != A
triggerall = ctrl
trigger1 = (P2Name = "Lei-Lei") || (P2Name = "HsienKo") || (P2Name = "Hsien-ko")
trigger2 = (P4Name = "Lei-Lei") || (P4Name = "HsienKo") || (P4Name = "Hsien-ko")

[State -1, 挑発(バレッタ)]
type = ChangeState
value = 197
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "start"
triggerall = statetype != A
triggerall = ctrl
trigger1 = (P4Name = "Bulleta") || (P4Name = "Bulleta SXP") || (P4Name = "BBH") || (P4Name = "Baby Bonnie Hood")
trigger2 = (P2Name = "Bulleta") || (P2Name = "Bulleta SXP") || (P2Name = "BBH") || (P2Name = "Baby Bonnie Hood")

[State -1, 挑発]
type = ChangeState
value = ifelse(Random<=500,198,199)
triggerall = var(59) = 0
triggerall = var(6) = 0
triggerall = command = "start"
triggerall = statetype != A
trigger1 = ctrl

;------------------------------------------------------------------------------
;------------------------------------------------------------------------------

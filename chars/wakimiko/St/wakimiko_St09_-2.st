;---------------------------------------------------------------------------
; ここは-2のステートを書いてください、ヘルパー関係です
;---------------------------------------------------------------------------
[Statedef -2]

[state -2, パレットによるモード判別_1]
type = varset
trigger1 = palno = [1,6]
v = 50
value = 0

[state -2, パレットによるモード判別_2]
type = varset
trigger1 = palno = [7,12]
v = 50
value = 1

[State -2, お祓い棒]
Type = Helper
TriggerAll = NumHelper(6047) = 0
Trigger1 = Anim = 5050 || Anim = 5070
Trigger1 = AnimElem = 2,=0
Trigger2 = Anim = 5100 || Anim = 5160 || Anim = 5110 || Anim = 1501
Trigger3 = (Anim = 5120) && (AnimElem = 4,=0)
StateNo = 6047
ID = 6047
Name = "Oharaibou"
Pos = 0,-40
PosType = P1
Ownpal = 1

[state -2, 右向き設定]
type = varset
triggerall = var(50) = 0
trigger1 = var(10) = 0
trigger1 = facing = 1
v = 10
value = 1

[state -2, 左向き設定]
type = varset
triggerall = var(50) = 0
trigger1 = var(10) = 0
trigger1 = facing = -1
v = 10
value = 2

;[State -2, ダッシュの音止め]
;type = stopSnd
;trigger1 = stateno != 100
;channel = 1


;[State -2, 音]
;type = stopSnd
;trigger1 = MoveType = H
;channel = 2


[State -2, ハイジャンプ判定]
type = varadd
triggerall = Var(50) = 0
trigger1 = 1
v = 15
value = -1

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;::::::::変数設定(多分ダメージ関係が殆ど)
[state 変数設定(多分ダメージ関係)]
type = varset
trigger1 = movetype = H
v = 13
value = 0

;::::::::ボイス変更の乱数
[State ボイス変更の乱数]
type = VarRandom
trigger1 = 1
v = 6
range = 0,2



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;::::::::スロー処理

[state -2, スロー処理をする時間のカウント]
type = varadd
trigger1 = 1
persistent = 0
ignorehitpause = 1
v = 4
value = -1

[state -2, スロー処理]
type = pause
trigger1 = var(4) >= 1
trigger1 = gametime % 2
persistent = 0
ignorehitpause = 1
time = 1



;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■黄昏モード■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	常時監視ステート
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	オプション関係
;--------------------------------------------------
[State -2, VarSet];霊力ゲージ表示位置 X
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = 1
V = 36
Value = 109

[State -2, VarSet];霊力ゲージ表示位置 Y
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = 1
V = 37
Value = 234

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	システム関係
;--------------------------------------------------
[State -2, Helper];霊力表示用ヘルパー呼び出し
Type = Helper
triggerall = Var(50) = 1
Trigger1 = NumHelper(16900) = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16900
StateNo = 16900
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State -2, VarSet];空中ダッシュ制御　初期化
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Time = 0
Trigger1 = StateType != A
V = 10
Value = 2

[State -2, VarSet];高速ジャンプ　入力時間設定
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Command = "2"
V = 11
Value = 10

[State -2, VarAdd];高速ジャンプ　入力時間減少
Type = VarAdd
triggerall = Var(50) = 1
Trigger1 = Var(11) > 0
V = 11
Value = -1

[State -2, AfterImage];ダメージ時残像消去
Type = AfterImage
triggerall = Var(50) = 1
Trigger1 = MoveType = H
Trigger2 = StateNo = [0,40]
Trigger3 = StateNo = 52
Time = 0
IgnoreHitPause = 1

[State -2, AfterImageTime];ダッシュ後残像打ち切り
Type = AfterImageTime
triggerall = Var(50) = 1
TriggerAll = Time = 0
Trigger1 = PrevStateNo = 100
Trigger2 = PrevStateNo = 105
Time = 0

[State -2, AssertSpecial];空中防御不可能（霊力無しの時）
Type = AssertSpecial
triggerall = Var(50) = 1
Trigger1 = Var(41) = 1
Flag = NoAirGuard

[State -2, VarSet];ガードクラッシュ判定　初期化
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = MoveType = H
Trigger2 = Ctrl
V = 33
Value = 0

[State -2, VarSet];カウンターヒット判定　初期化
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = MoveType = H
Trigger2 = Ctrl
V = 35
Value = 0

[State -2, VarSet];起き上がり遅延時間の設定
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = MoveType != H
V = 9
Value = 60

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	グレイズ処理（対 東方キャラ用）
;--------------------------------------------------
[State -2, VarSet];グレイズON
Type = VarSet
triggerall = Var(50) = 1
TriggerAll = NumEnemy > 0
TriggerAll = Var(16) = 0
TriggerAll = StateNo = [10100,10119]
Trigger1   = (EnemyNear,Name="Marisa Kirisame")		&&(EnemyNear,AuthorName="Toma")
Trigger2   = (EnemyNear,Name="Patchouli")		&&(EnemyNear,AuthorName="Toma")
Trigger3   = (EnemyNear,Name="remilia")			&&(EnemyNear,AuthorName="kuri")
Trigger4   = (EnemyNear,Name="youmu_konpaku")		&&(EnemyNear,AuthorName="rouge noir")
Trigger5   = (EnemyNear,Name="Yakumo Yukari")		&&(EnemyNear,AuthorName="Daiya (Diamond)")
Trigger6   = (EnemyNear,Name="Hong Meirin")		&&(EnemyNear,AuthorName="Daiya(Diamond)")
Trigger7   = (EnemyNear,Name="Alice_Margatroid")	&&(EnemyNear,AuthorName="SUI")
Trigger8   = (EnemyNear,Name="Alice Margatroid")	&&(EnemyNear,AuthorName="Souki")
Trigger9   = (EnemyNear,Name="Sakuya Izayoi")		&&(EnemyNear,AuthorName="nukenashi")
Trigger10  = (EnemyNear,Name="Yukari Yakumo")		&&(EnemyNear,AuthorName="Shiroto")
Trigger11  = (EnemyNear,Name="Izayoi Sakuya Brando")	&&(EnemyNear,AuthorName="GATT")
Trigger12  = (EnemyNear,Name="Reimu_Hakurei")		&&(EnemyNear,AuthorName="Kurogane")
Trigger13  = (EnemyNear,Name="Yukari_Yakumo")		&&(EnemyNear,AuthorName="Kurogane")
Trigger14  = (EnemyNear,Name="Yuyuko_Saigyouji")	&&(EnemyNear,AuthorName="Kurogane")
Trigger15  = (EnemyNear,Name="Youmu_Konpaku")		&&(EnemyNear,AuthorName="Kurogane")
Trigger16  = (EnemyNear,Name="Patchouli_Knowledge")	&&(EnemyNear,AuthorName="Kurogane")
Trigger17  = (EnemyNear,Name="Sakuya_Izayoi")		&&(EnemyNear,AuthorName="Aotsuki")
Trigger18  = (EnemyNear,Name="Suika_Ibuki")		&&(EnemyNear,AuthorName="Aotsuki")
Trigger19  = (EnemyNear,Name="Aya_Syameimaru")		&&(EnemyNear,AuthorName="Aotsuki")
Trigger20  = (EnemyNear,Name="Hong_Meirin")		&&(EnemyNear,AuthorName="Aotsuki")
V = 16
Value = 1

[State -2, VarSet];グレイズOFF
Type = VarSet
triggerall = Var(50) = 1
TriggerAll = NumEnemy > 0
TriggerAll = Var(16) = 1
Trigger1   = StateNo != [100,119]
V = 16
Value = 0

[State -2, NotHitBy]
Type = NotHitBy
triggerall = Var(50) = 1
Trigger1 = Var(16) = 1
Value2 = , AP
Time = 1

[State -2, Helper]
Type = Helper
triggerall = Var(50) = 1
Trigger1 = NumHelper(16960) = 0
Trigger1 = Var(16) = 1
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16960
StateNo = 16960
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	霊力管理
;--------------------------------------------------
[State -2, VarSet];霊力最低値は 0
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(40) < 0
IgnoreHitPause = 1
V = 40
Value = 0

[State -2, VarSet];霊力最大値は 1000
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(40) > 1000
IgnoreHitPause = 1
V = 40
Value = 1000

[State -2, PlaySnd];霊力回復通知
Type = PlaySnd
triggerall = Var(50) = 1
Trigger1 = Var(40) = 1000
Trigger1 = Var(41) = 1
IgnoreHitPause = 1
Value = S10100, 34

[State -2, VarSet];1000になったら霊力使用可能（制御 0）
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(40) >= 1000
Trigger1 = Var(41) = 1
IgnoreHitPause = 1
V = 41
Value = 0

[State -2, PlaySnd];霊力切れ通知
Type = PlaySnd
triggerall = Var(50) = 1
Trigger1 = RoundState = 2
Trigger1 = Var(40) = 0
Trigger1 = Var(41) = 0
IgnoreHitPause = 1
Value = S10100, 30

[State -2, VarSet];0まで減ったら霊力使用不可（制御 1）
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(40) = 0
Trigger1 = Var(41) = 0
IgnoreHitPause = 1
V = 41
Value = 1

[State -2, VarAdd];0まで減ったら上昇
Type = VarAdd
triggerall = Var(50) = 1
Trigger1 = Var(41) = 1
IgnoreHitPause = 1
V = 40
Value = 2

[State -2, VarAdd];自動回復
Type = VarAdd
triggerall = Var(50) = 1
Trigger1 = Var(42) = 0
Trigger1 = Var(40) < 1000
Trigger1 = Var(41) = 0
IgnoreHitPause = 1
V = 40
Value = 3

[State -2, VarAdd];霊力回復無効時間
Type = VarAdd
triggerall = Var(50) = 1
Trigger1 = Var(42) > 0
IgnoreHitPause = 1
V = 42
Value = -1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ボム管理
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(43) > 2
IgnoreHitPause = 1
V = 43
Value = 2

[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(43) < 0
IgnoreHitPause = 1
V = 43
Value = 0

[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(44) < 0
IgnoreHitPause = 1
V = 44
Value = 0

[State -2, VarAdd]
Type = VarAdd
triggerall = Var(50) = 1
Trigger1 = RoundState = 2
Trigger1 = Var(43) < 2
Trigger1 = Var(44) = 1
IgnoreHitPause = 1
V = 43
Value = 1

[State -2, VarAdd]
Type = VarAdd
triggerall = Var(50) = 1
Trigger1 = RoundState = 2
Trigger1 = Var(44) > 0
IgnoreHitPause = 1
V = 44
Value = -1

[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = RoundState = 2
Trigger1 = Var(44) = 0
Trigger1 = Var(43) < 2
IgnoreHitPause = 1
V = 44
Value = 1800

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ダメージ補正
;--------------------------------------------------
[State -2, VarSet];最大値は100％
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = FVar(10) != 1.00
Trigger1 = !(P2MoveType = H && (P2StateNo != [150,159]))
IgnoreHitPause = 1
FV = 10
Value = 1.00

[State -2, VarSet];最小値は１％
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = FVar(10) < 0.01
IgnoreHitPause = 1
FV = 10
Value = 0.01

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	攻撃力上昇
;--------------------------------------------------
;体力最大時 1.00倍　体力最小時 1.20倍

[State -2, AttackMulSet]
Type = AttackMulSet
triggerall = Var(50) = 1
Trigger1 = Life < LifeMax
IgnoreHitPause = 1
Value = 1.00+(0.20*(LifeMax-Life)/LifeMax)

[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = 1
IgnoreHitPause = 1
FV = 11
Value = 1.00+(0.20*(LifeMax-Life)/LifeMax)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	防御力上昇（被ダメージ量減少）
;--------------------------------------------------
;体力最大時 1.00倍　体力最小時 0.75倍

[State -2, DefenceMulSet]
Type = DefenceMulSet
triggerall = Var(50) = 1
Trigger1 = Life < LifeMax
IgnoreHitPause = 1
Value = 0.75+(0.25*Life/LifeMax)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	固め投げ等の防止
;　※GATT氏のSakuyaOSを参考にさせていただきました
;--------------------------------------------------
[State -2, NotHitBy]
Type = NotHitBy
triggerall = Var(50) = 1
Trigger1 = StateNo = [150, 159]
Value2 = , AT
Time = 8
IgnoreHitPause = 1

[State -2, NotHitBy]
Type = NotHitBy
triggerall = Var(50) = 1
Trigger1 = StateNo = [5000, 5030]
Trigger1 = StateType != A
Value2 = , NT
Time = 8
IgnoreHitPause = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	壁端跳び越し防止措置
;　※天地氏のＨＰを参考にさせていただきました
;--------------------------------------------------
[State -2, Width]
Type = Width
triggerall = Var(50) = 1
TriggerAll = FrontEdgeDist < 8
TriggerAll = MoveType != H
Trigger1 = StateNo != [13580,13581]
Edge = 3,

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ガードエフェクト表示
;--------------------------------------------------
[State -2, Helper]
Type = Helper
triggerall = Var(50) = 1
Trigger1 = Var(41) = 0
Trigger1 = StateNo = [120,159]
Trigger1 = NumHelper(16950) = 0
OwnPal = 1
PosType = P1
Pos = 30,-45
ID = 16950
StateNo = 16950
Name = "GuardEffect"

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	攻撃エフェクト消去
;--------------------------------------------------
[State -2, RemoveExplod];昇天蹴
Type = RemoveExplod
triggerall = Var(50) = 1
TriggerAll = NumExplod(16220) > 0
Trigger1 = !(StateNo=[11020,11039])
Trigger1 = !((StateNo=10119)&&(Var(12)=11030))
Trigger2 = MoveType = H
ID = 16220

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	追撃可否判定
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = 1
V = 34
Value = 1

[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = NumEnemy > 0
Trigger1 = EnemyNear,StateType = A
Trigger1 = EnemyNear,MoveType = H
Trigger1 = EnemyNear,StateNo != [120,159]
Trigger1 = EnemyNear,CanRecover
V = 34
Value = 0

[State -2, NotHitBy]
Type = NotHitBy
triggerall = Var(50) = 1
Trigger1 = StateNo = 5050
Trigger1 = CanRecover
Value = SCA
Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	敗北判定
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = StateNo = 5150
Trigger1 = Lose
V = 51
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ダメージ中継
;--------------------------------------------------
[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(29) > 300
V = 29
Value = 300

[State -2, LifeAdd]
Type = LifeAdd
triggerall = Var(50) = 1
Trigger1 = NumHelper(6965) > 0
Trigger1 = Var(29) > 0
Value = -Var(29)

[State -2, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Var(29) != 0
V = 29
Value = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	ゲージオフ
;--------------------------------------------------
[State -2, VarAdd]
Type = VarAdd
triggerall = Var(50) = 1
TriggerAll = Var(30)%10 = 0
Trigger1 = Var(46) = 1
Trigger1 = Var(52) = 9
V = 30
Value = 1

[State -2, AssertSpecial]
Type = AssertSpecial
triggerall = Var(50) = 1
Trigger1 = Var(30)%10 = 1
Flag = NoBarDisplay
IgnoreHitPause = 1

[State -2, VarAdd]
Type = VarAdd
triggerall = Var(50) = 1
TriggerAll = (Var(30)/10)%10 = 0
TriggerAll = NumEnemy > 0
Trigger1 = Enemy,Name = "Reimu_Hakurei"
Trigger1 = Enemy,AuthorName = "Nachel"
Trigger1 = Enemy,Var(30)%10 = 1
Trigger2 = Var(46) = 1
Trigger2 = Var(52) = 9
V = 30
Value = 10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	デバック関係
;--------------------------------------------------
[State -2, DisplayToClipboard]
Type = DisplayToClipboard
Trigger1 = Time >= 0
Text = "AI:%1d, DMG:%6.2f, P2-X:%3.0f, P2B-X:%3.0f, P2-Y:%3.0f"
Params = Var(49), FVar(10)*100, P2Dist X, P2BodyDist X, P2Dist Y
IgnoreHitPause = 1

[State -2, AppendToClipboard]
Type = AppendToClipboard
Trigger1 = Time >= 0
Text = "\nPOW:%2d, BOMB:%4d"
Params = Var(42), Var(44)
IgnoreHitPause = 1

;-----主な監視対象-----
;
;  Var(16)	グレイズ可否
;  Var(33)	ガードクラッシュ判定
;  Var(35)	カウンターヒット判定
;  Var(40)	霊力残量
;  Var(41)	霊力制御フラグ（0:通常、1:クラッシュ時）
;  Var(42)	霊力回復停止時間
;  Var(43)	ボムストック数
;  Var(44)	ボム回復時間
;  Var(49)	AIフラグ（0:オフ、1:オン）
;
; FVar(10)	ダメージ補正
;
; NumExplod	表示しているExplodの数
;
;----------------------

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; ここから下は-3のステートを書いてください、ここに書いたものはゲーム中
; に条件が成立すればいつでも開始するステートです。
;---------------------------------------------------------------------------

[Statedef -3]

;ゲーム中に常にいつでも開始したいステート、ここでは「着地音」に使用しています
;下の条件は「52か106のステートに移動して１フレーム目に」と言う事です。
;52と106はバックステップとジャンプの着地のステートです。
[State -3, Landing Sound]
type = PlaySnd
triggerall = Var(50) = 0
triggerall = Time = 1
trigger1 = stateno = 52 
trigger2 = stateno = 106 
value = 40, 0

[State -3, ジャンプ音]
type = PlaySnd
triggerall = Var(50) = 0
triggerall = time = 1
trigger1 = stateno = 40 
trigger1 = var(15) <= 0
value = 40, 1

[State -3, ハイジャンプ音]
type = PlaySnd
triggerall = Var(50) = 0
triggerall = time = 1
trigger1 = stateno = 40 
trigger1 = var(15) > 1
value = 40, 2

[State -3, ダッシュ音]
type = PlaySnd
triggerall = Var(50) = 0
triggerall = time = 1
trigger1 = stateno = 100 
value = 100, 0

[State -3, バックステップ音]
type = PlaySnd
triggerall = Var(50) = 0
triggerall = time = 1
trigger1 = stateno = 105
value = 105, 0

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; ハイジャンプ処理
[State -3, ハイジャンプ判定]
type = varset
triggerall = Var(50) = 0
trigger1 = stateno = 10
trigger1 = time = 0
trigger2 = stateno = 100
v = 15
value = 20

[State -3, ハイジャンプ消去]
type = varset
triggerall = Var(50) = 0
trigger1 = stateno = 52
trigger1 = time = 0
v = 15
value = 0

; 小ジャンプ処理
[State -3, 小ジャンプ判定]
type = varset
triggerall = Var(50) = 0
trigger1 = stateno = 40
trigger1 = command != "holdup"
v = 16
value = 1

[State -3, 小ジャンプ消去]
type = varset
triggerall = Var(50) = 0
trigger1 = stateno = 40
trigger1 = command = "holdup"
v = 16
value = 0

[State -3, velset_1]
type = velset
triggerall = Var(50) = 0
trigger1 = stateno = 50
trigger1 = anim = 42
trigger1 = time = 1
trigger1 = var(15) >= 1
x = 5
;y = -9


[State -3, velset_2]
type = velset
triggerall = Var(50) = 0
trigger1 = stateno = 50
trigger1 = anim = 43
trigger1 = time = 1
trigger1 = var(15) >= 1
x = -5
;y = -9

[State -3, 小ジャンプ]
type = veladd
triggerall = Var(50) = 0
trigger1 = stateno = 50
trigger1 = time = 1
trigger1 = var(16) = 1
y = 3

[State -3, AfterImage]
type = AfterImage
triggerall = Var(50) = 0
trigger1 = stateno = 50
trigger1 = time = 1
trigger1 = var(15) >= 1
time = 10
trans = add1
timegap = 1
framegap = 2
length = 8
palbright = 12,12,12
palcontrast = 225,225,225
palpostbright = 0,0,0
paladd = 0,0,0
palmul = 1,1,1

;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
;　お祓い棒
;＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝＝
[Statedef 6047]
Physics  = N
Anim     = 6045
SprPriority = 5

[State 6047, 移動速度]
Type = VelSet
Trigger1 = !IsHelper(6047)
Trigger1 = Time = 0
Y = -7

[State 6047, 変数増減]
Type = VarAdd
Trigger1 = !IsHelper(6047)
Trigger1 = Time > 40
var(0) = 25

[State 6047, 透明度]
Type = Trans
Trigger1 = !IsHelper(6047)
Trans = AddAlpha
Alpha = 256-var(0),var(0)

;**************************************************
[State 6047, 本体に付く位置]
Type = BindToRoot
TriggerAll = (IsHelper(6047))
TriggerAll = ((Root,Anim != 5100) && (Root,Anim != 5160))
Trigger1 = (Anim = 6045) && (Root,Anim != 1501)
Trigger2 = (Root,Anim = 5120) && (Root,AnimElem = 4,=0)
Time = 1
Pos = 0,-40

[State 6047, 本体に付く位置]
Type = BindToRoot
TriggerAll = (IsHelper(6047))
Trigger1 = ((Root,Anim = 5100) || (Root,Anim = 5160))
Time = 1
Pos = 0,-10

[State 6047, 本体に付く位置]
Type = BindToRoot
TriggerAll = (IsHelper(6047))
Trigger1 = (Anim = 6046)
Trigger2 = ((Root,Anim = 5110) || (Root,Anim = 5150) || (Root,Anim = 5170))
Time = 1
Pos = -16,13

[State 6047, 本体に付く位置]
Type = BindToRoot
TriggerAll = (IsHelper(6047))
Trigger1 = (Anim = 6045)
Trigger1 = (Root,Anim = 1501)
Time = 1
Pos = 35,-51

;**************************************************
[State 6047, アニメ]
Type = ChangeAnim
TriggerAll = (IsHelper(6047))
TriggerAll = Anim != 6045
Trigger1 = ((Root,Anim != 5110) && (Root,Anim != 5150) && (Root,Anim != 5120) && (Root,Anim != 5170))
Trigger2 = (Anim = 6047) && (AnimTime = 0)
Value = 6045

[State 6047, アニメ]
Type = ChangeAnim
TriggerAll = (IsHelper(6047))
Trigger1 = Anim != 6046
Trigger1 = ((Root,Anim = 5110) || (Root,Anim = 5150) || (Root,Anim = 5170))
Value = 6046

[State 6047, アニメ]
Type = ChangeAnim
TriggerAll = (IsHelper(6047))
Trigger1 = Anim != 6047
Trigger1 = (Root,Anim = 5120) && (Root,AnimElem = 3,=0)
Value = 6047

;**************************************************
[State 6047, 角度]
Type = AngleSet
TriggerAll = (IsHelper(6047))
Trigger1 = Anim = 6046 || Anim = 6047
Value = 0

[State 6047, 角度]
Type = AngleAdd
Trigger1 = Anim = 6045
Value = 36

[State 6047, 角度を有効]
Type = AngleDraw
Trigger1 = 1

;**************************************************
[State 6047, ヘルパーを消す]
Type = DestroySelf
Trigger1 = (IsHelper(6047))
Trigger1 = (Root,StateNo = [0,199]) || (Root,Anim = [5030,5040]) || (Root,Anim = 5090)
Trigger2 = (IsHelper(6047))
Trigger2 = (Root,Anim = [5200,5210]) ^^ (Root,StateNo = 5121) ^^ ((Root,Anim = 5120) && (Root,var(5) = 0) && (Root,AnimElem = 12,>=0))
Trigger3 = (!IsHelper(6047)) && (var(0) >249)
Trigger4 = (IsHelper(6047) && (Root,Anim != [5000,5170]) && (Root,Anim != 1501))


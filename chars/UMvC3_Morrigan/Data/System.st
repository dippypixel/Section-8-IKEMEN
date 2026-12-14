;-| System States |-------------------------------------------------------

;-------------------------------------------------------------------------
;削りKO
;-------------------------------------------------------------------------
[Statedef 178]
Type    = S
MoveType= H
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 5130
PowerAdd = 0
SprPriority = -5

[State 178, ChangeAnim]
Type = ChangeAnim
TriggerAll = Anim != 5131
Trigger1 = AnimTime = 0
Value = 5131

[State 178, 無敵]
Type = NotHitBy
Trigger1 = Alive = 0 || Life = 0
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 178, PosSet]
Type = PosSet
Trigger1 = 1
Y = 0
IgNoreHitPause = 1

[State 178, KOSnd]
Type = StopSnd
Trigger1 = Time = 0
Trigger1 = Alive = 0 || Life = 0
Channel = 0

;---------------------[ステート移行]
[State 178, ChangeState]
Type = ChangeState
TriggerAll = Anim = 5131
Trigger1 = AnimTime = 0
Value = IfElse(Alive,5110,5150)

;-------------------------------------------------------------------------
;投げ : 投げ抜け
;-------------------------------------------------------------------------
[Statedef 850]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = -3,0
Ctrl = 0
Anim = 850
PowerAdd = 0

;---------------------[無敵]
[State 850, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[効果音]
[State 850, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 850, 0

;---------------------[演出]
[State 850, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7020
ID = 7020
Pos = 30, -50
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 1.5, 1.5
OnTop = 1
OwnPal = 1
ReMoveOnGetHit = 1

[State 850, フラッシュ]
Type = EnvColor
Trigger1 = Time = 0
Value = 255,255,255
Under = 2
Time = 2

;---------------------[移動]
[State 850, 接地]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 850, 失速]
Type = VelMul
Trigger1 = 1
X = 0.90

[State 850, 停止]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0

;---------------------[ステート移行]
[State 850, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;投げ : 空中投げ抜け
;-------------------------------------------------------------------------
[Statedef 855]
Type    = A
MoveType= A
Physics = A
Juggle  = 0
VelSet = -7,-4
Ctrl = 0
Anim = 850
PowerAdd = 0

;---------------------[効果音]
[State 855, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 850, 0

;---------------------[演出]
[State 855, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7020
ID = 7020
Pos = 30, -50
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 1.5, 1.5
OnTop = 1
OwnPal = 1
ReMoveOnGetHit = 1

[State 855, フラッシュ]
Type = EnvColor
Trigger1 = Time = 0
Value = 255,255,255
Under = 2
Time = 2

;---------------------[移動]
[State 855, 失速]
Type = VelMul
Trigger1 = 1
X = 0.90

[State 855, 停止]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0

;---------------------[ステート移行]
[State 855, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

;-------------------------------------------------------------------------
;ENEMY : 投げ抜け
;-------------------------------------------------------------------------
[Statedef 860]
Type    = S
MoveType= H
Physics = N
VelSet = -3,0
Ctrl = 0
PowerAdd = 0

;---------------------[例外処理]
[State 860, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 860, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 860, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 860

;---------------------[移動]
[State 860, 接地]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 860, 失速]
Type = VelMul
Trigger1 = 1
X = 0.90

[State 860, 停止]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0

;---------------------[ステート移行]
[State 860, 待機状態へ]
Type = SelfState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;ENEMY : 空中投げ抜け
;-------------------------------------------------------------------------
[Statedef 865]
Type    = A
MoveType= H
Physics = N
VelSet = -7,-2
Ctrl = 0
PowerAdd = 0

;---------------------[例外処理]
[State 865, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 865, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 865, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 860

;---------------------[移動]
[State 865, 失速]
Type = VelMul
Trigger1 = 1
X = 0.90

[State 865, 停止]
Type = VelSet
Trigger1 = AnimElem = 4
X = 0

;---------------------[重力]
[State 865, 重力]
Type = Gravity
Trigger1 = 1

;---------------------[ステート移行]
[State 865, 待機状態へ]
Type = SelfState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

[State 865, 着地へ]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

;-------------------------------------------------------------------------
;Xファクター
;-------------------------------------------------------------------------
[Statedef 900]
Type    = U
MoveType= I
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 900
PowerAdd = 0
SprPriority = 2

;---------------------[初期処理]
[State 900, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 900, Xファクター発動ON]
Type = VarSet
Trigger1 = Time = 0
V = 10
Value = (Var(10) | 512)

[State 900, XファクターLv1設定]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) >= 400
V = 21
Value = 1

[State 900, XファクターLv2設定]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) < 400
Trigger1 = Ceil(1000 * Life / LifeMax) >= 150
V = 21
Value = 2

[State 900, XファクターLv3設定]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) < 150
V = 21
Value = 3

[State 900, Xファクター補正, Lv1]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) >= 400
FV = 1
Value = 1.20

[State 900, Xファクター補正, Lv2]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) < 400
Trigger1 = Ceil(1000 * Life / LifeMax) >= 150
FV = 1
Value = 1.375

[State 900, Xファクター補正, Lv3]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) < 150
FV = 1
Value = 1.55

[State 900, Xファクター制限時間, Lv1]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) >= 400
V = 20
Value = 600

[State 900, Xファクター制限時間, Lv2]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) < 400
Trigger1 = Ceil(1000 * Life / LifeMax) >= 150
V = 20
Value = 900

[State 900, Xファクター制限時間, Lv3]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = Ceil(1000 * Life / LifeMax) < 150
V = 20
Value = 1200

[State 900, 最低ダメージ保証]
Type = VarSet
TriggerAll = Time = 0
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)

;---------------------[アニメ]
[State 900, アニメ切替]
Type = ChangeAnim
Trigger1 = StateType = A
Trigger1 = Time = 0
Value = 901

;---------------------[サウンド]
[State 900, SE : Xファクター発動]
Type = PlaySnd
Trigger1 = Time = 0
Value = 900, 0
Persistent = 0

;---------------------[演出]
[State 900, 時間停止]
Type = Pause
Trigger1 = 1
Time = 2
MoveTime = 2

[State 900, Xファクター状態演出ON]
Type = PalFx
Trigger1 = Time = 0
Time = -1
Add = 0,0,0
Mul = 64,64,64

[State 900, ヘルパー呼出]
Type = Helper
TriggerAll = NumHelper(6950) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "X_Factor"
ID = 6950
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6950
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.35
Size.YScale = 0.35
Persistent = 0

[State 900, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "X_Factor"
ID = 6951
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6951
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5
Persistent = 0

;---------------------[無敵]
[State 900, 完全無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 3

;---------------------[ステート移行]
[State 900, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = (StateType = A) * 51
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : Xファクター発動中エフェクト
;-------------------------------------------------------------------------
[Statedef 6950]
Physics = N
Ctrl = 0
Anim = 6950
SprPriority = 9

;---------------------[当身関係]
[State 6950, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 6950, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[特殊効果]
[State 6950, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow

;---------------------[移動]
[State 6950, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = Root,Const(Size.Mid.Pos.X),Root,Const(Size.Mid.Pos.Y)

[State 6950, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Trigger1 = Root,StateType = L
Time = 1
Facing = 1
Pos = Root,Const(Size.Mid.Pos.X),-10

;---------------------[ヘルパー]
[State 6950, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "X_Factor"
ID = 6955
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6955
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07
Persistent = 0

;---------------------[ステート移行]
[State 6950, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,Var(20) <= 0

;-------------------------------------------------------------------------
;HELPER : Xファクター発動時の拡散光
;-------------------------------------------------------------------------
[Statedef 6951]
Physics = N
Ctrl = 0
Anim = 6951
SprPriority = 9

;Var(0)  = 透過値

;---------------------[当身関係]
[State 6951, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 6951, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[特殊効果]
[State 6951, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow

;---------------------[移動]
[State 6951, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = Root,Const(Size.Mid.Pos.X),Root,Const(Size.Mid.Pos.Y)

;---------------------[変数]
[State 6951, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time <= 3
Trigger1 = 1 || Var(0) := Var(0) + 64
Trigger2 = Time = 4
Trigger2 = 1 || Var(0) := 256
Trigger3 = Time >= 12
Trigger3 = 1 || Var(0) := Var(0) - 12

;---------------------[演出]
[State 6951, 透過処理]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = Var(0), 256

[State 6951, 伸縮処理]
Type = AngleDraw
Trigger1 = 1
Scale = 0.25 + (Time * 0.35), 0.25 + (Time * 0.35)

;---------------------[ステート移行]
[State 6951, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Var(0) < 0

;-------------------------------------------------------------------------
;HELPER : Xファクター残像ヘルパー
;-------------------------------------------------------------------------
[Statedef 6955]
MoveType= I
Physics = N
Ctrl = 0
Anim = 10000
SprPriority = -9

;Var(0)  = 伸縮用
;Var(1)  = 伸縮切替

;---------------------[当身関係]
[State 6955, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 6955, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[特殊効果]
[State 6955, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow

[State 6955, 不可視化]
Type = AssertSpecial
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger1 = Root,StateNo != [120,159]
Trigger1 = Root,StateNo != [5000,5299]
Flag = NoShadow
Flag2 = Invisible

;---------------------[移動]
[State 6955, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0

;---------------------[アニメ]
[State 6955, アニメ同期]
Type = ChangeAnim
Trigger1 = IsHelper
Value = Root,Anim
Elem = Root,AnimElemNo(0)

;---------------------[変数]
[State 6955, 変数 : 伸縮の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Var(0) >= 30
Trigger1 = 0 && Var(1) := 1
Trigger2 = Var(0) <= 0
Trigger2 = 0 && Var(1) := 0
Trigger3 = Var(1) = 0
Trigger3 = 1 || Var(0) := Var(0) + 1
Trigger4 = Var(1) = 1
Trigger4 = 1 || Var(0) := Var(0) - 1

;---------------------[演出]
[State 6955, 角度描画]
Type = AngleDraw
Trigger1 = IsHelper
Scale = 1.02 + (Var(0) * 0.002),1.02 + (Var(0) * 0.002)

[State 6955, 赤色に変える]
Type = PalFx
Trigger1 = IsHelper
Time = 1
Add = 128,-128,-128

[State 6955, 透過処理]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = 192, 192

[State 6955, 角度]
Type = AngleDraw
TriggerAll = IsHelper
Trigger1 = Root,StateNo = 650
Value = -20
IgNoreHitPause = 1

[State 6955, 角度]
Type = AngleSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 650
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 6955, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,Var(20) <= 0

;-------------------------------------------------------------------------
;HELPER : アドバンシングガードエフェクト
;-------------------------------------------------------------------------
[Statedef 8020]
MoveType= I
Physics = N
Ctrl = 0
Anim = 8020
VelSet = 0,0
SprPriority = 3

;Var(0)  = 透過値

;---------------------[ヘルパー]
[State 8020, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Advancing Guard"
ID = 12010
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 12010
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 1
Size.YScale = 1
Size.Ground.Back = 20
Size.Ground.Front = 20
Size.Air.Back = 20
Size.Air.Front = 20
Size.Height = 9999
Size.Proj.DoScale = 1
Size.Head.Pos = 0, 0
Size.Mid.Pos = 0, 0
Size.ShadowOffSet = 0
Persistent = 0

;---------------------[当身関係]
[State 8020, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 8020, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[特殊効果]
[State 8020, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow

;---------------------[変数]
[State 8020, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time <= 3
Trigger1 = 1 || Var(0) := Var(0) + 64
Trigger2 = Time = 4
Trigger2 = 1 || Var(0) := 256
Trigger3 = Time >= 12
Trigger3 = 1 || Var(0) := Var(0) - 12

;---------------------[演出]
[State 8020, 透過処理]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = Var(0), 256

[State 8020, 伸縮処理]
Type = AngleDraw
Trigger1 = 1
Scale = 0.25 + (Time * 0.0035), 0.25 + (Time * 0.0035)

;---------------------[ステート移行]
[State 8020, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Var(0) < 0

;-------------------------------------------------------------------------
;HELPER : ハイパーコンボカットイン
;-------------------------------------------------------------------------
[Statedef 9000]
Physics = N
Ctrl = 0
Anim = 9000
SprPriority = -9

;Var(0)  = 透過値
;Var(1)  = 伸縮値

;---------------------[アニメ]
[State 9000, アニメ切替]
Type = ChangeAnim
TriggerAll = (Random + GameTime) % 1000 <= 33
Trigger1 = Time = 0
Value = 9005 + (Random + GameTime) % 3

;---------------------[無敵]
[State 9000, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

;---------------------[演出]
[State 9000, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

;---------------------[位置]
[State 9000, 移動]
Type = PosSet
Trigger1 = Time < 50
X = -160 * Facing
Y = Pos Y - ScreenPos Y + 240

[State 9000, 前進]
Type = PosAdd
Trigger1 = Time >= 50
X = -4
Y = 4

;---------------------[変数]
[State 9000, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(0) := 256
Trigger2 = Time <= 16
Trigger2 = 1 || Var(0) := Var(0) - 16
Trigger3 = Time >= 48
Trigger3 = 1 || Var(0) := Var(0) + 8

[State 9000, 変数 : 伸縮の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(1) := 32
Trigger2 = Time <= 16
Trigger2 = 1 || Var(1) := Var(1) - 2
Trigger3 = Time >= 50
Trigger3 = 1 || Var(1) := Var(1) + 1

[State 9000, 透過]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = 256 - Var(0), Var(0)
IgNoreHitPause = 1

[State 9000, 伸縮]
Type = AngleDraw
Trigger1 = IsHelper
Trigger1 = Anim = 9000
Value = 0
Scale = 1.0 + Var(1) * 0.01,1.0 + Var(1) * 0.01
IgNoreHitPause = 1

[State 9000, 伸縮]
Type = AngleDraw
Trigger1 = IsHelper
Trigger1 = Anim = 9005
Value = 0
Scale = 0.43 + Var(1) * 0.01,0.43 + Var(1) * 0.01
IgNoreHitPause = 1

[State 9000, 伸縮]
Type = AngleDraw
Trigger1 = IsHelper
Trigger1 = Anim = 9006
Value = 0
Scale = 0.57 + Var(1) * 0.01,0.57 + Var(1) * 0.01
IgNoreHitPause = 1

[State 9000, 伸縮]
Type = AngleDraw
Trigger1 = IsHelper
Trigger1 = Anim = 9007
Value = 0
Scale = 0.57 + Var(1) * 0.01,0.57 + Var(1) * 0.01
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 9000, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger2 = Root,StateType = L
Trigger3 = Root,StateNo != [3000,3999]
Trigger4 = Time = 80

;-------------------------------------------------------------------------
;HELPER : ヘルパー分身対策
;-------------------------------------------------------------------------
[Statedef 10000]
MoveType= I
Physics = N
Ctrl = 0
Anim = 10000
VelSet = 0,0
SprPriority = 0

;---------------------[例外処理]
[State 10000, 間違いで本体が来たら立ちへ復帰]
Type = SelfState
Trigger1 = !IsHelper
Value = 0
Ctrl = 1

;---------------------[無敵]
[State 10000, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
Persistent = 1
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 10000, 不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
Flag2 = Invisible
Persistent = 1
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 10000, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0
IgNoreHitPause = 1

;-------------------------------------------------------------------------
;HELPER : 残像ヘルパー
;-------------------------------------------------------------------------
[Statedef 10001]
MoveType= I
Physics = N
Ctrl = 0
Anim = 10000
SprPriority = -9

;---------------------[当身関係]
[State 10001, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 10001, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[特殊効果]
[State 10001, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow

;---------------------[移動]
[State 10001, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0

;---------------------[アニメ]
[State 10001, アニメ同期]
Type = ChangeAnim
Trigger1 = IsHelper
Value = Root,Anim
Elem = Root,AnimElemNo(0)

;---------------------[演出]
[State 10001, 角度描画]
Type = AngleDraw
Trigger1 = IsHelper
Scale = 1 + (Time * 0.0055),1 + (Time * 0.0055)

[State 10001, 透過処理]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = 256 - (Time * 8), (Time * 8)

[State 10001, 角度]
Type = AngleDraw
TriggerAll = IsHelper
Trigger1 = Root,StateNo = 650
Value = -20
IgNoreHitPause = 1

[State 10001, 角度]
Type = AngleSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 650
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 10001, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Time * 8 >= 256
Trigger2 = Root,MoveType = H
Trigger2 = Root,StateNo != [5000,5299]
Trigger2 = Root,StateNo != [120,159]

;-------------------------------------------------------------------------
;HELPER : 残像ヘルパー
;-------------------------------------------------------------------------
[Statedef 10005]
MoveType= I
Physics = N
Ctrl = 0
Anim = 10000
SprPriority = -6

;---------------------[当身関係]
[State 10005, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 10005, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[特殊効果]
[State 10005, 不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
Flag2 = Invisible

;---------------------[移動]
[State 10005, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0

;---------------------[アニメ]
[State 10005, アニメ同期]
Type = ChangeAnim
Trigger1 = IsHelper
Value = Root,Anim
Elem = Root,AnimElemNo(0)

[State 10005, 例外アニメ]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,AnimExist(Anim) = 0
Value = 10000

[State 10005, 表示優先度]
Type = SprPriority
Trigger1 = IsHelper(10005)
Value = -7

[State 10005, 表示優先度]
Type = SprPriority
Trigger1 = IsHelper(10006)
Value = -8

[State 10005, 表示優先度]
Type = SprPriority
Trigger1 = IsHelper(10007)
Value = -9

;---------------------[演出]
[State 10005, 拡大表示]
Type = AngleDraw
Trigger1 = IsHelper(10005)
Scale = 1.015,1.015

[State 10005, 拡大表示]
Type = AngleDraw
Trigger1 = IsHelper(10006)
Scale = 1.035,1.035

[State 10005, 拡大表示]
Type = AngleDraw
Trigger1 = IsHelper(10007)
Scale = 1.055,1.055

[State 10005, 残像]
Type = AfterImage
TriggerAll = IsHelper(10005)
Trigger1 = Time = 0
Time = 2
Length = 16
PalBright = 2,2,2
PalContrast = 50,50,50
PalAdd = 0,0,0
PalMul = 0.67,0.67,0.67
TimeGap = 1
FrameGap = 1
Trans = Add

[State 10005, 残像]
Type = AfterImage
TriggerAll = IsHelper(10006)
Trigger1 = Time = 0
Time = 2
Length = 16
PalBright = 2,2,2
PalContrast = 40,40,40
PalAdd = 0,0,0
PalMul = 0.67,0.67,0.67
TimeGap = 1
FrameGap = 1
Trans = Add

[State 10005, 残像]
Type = AfterImage
TriggerAll = IsHelper(10007)
Trigger1 = Time = 0
Time = 2
Length = 16
PalBright = 2,2,2
PalContrast = 30,30,30
PalAdd = 0,0,0
PalMul = 0.67,0.67,0.67
TimeGap = 1
FrameGap = 1
Trans = Add

[State 10005, AfterImageTime]
Type = AfterImageTime
Trigger1 = 1
Time = 2

[State 10005, 強化カラーオーラ]
Type = Helper
TriggerAll = IsHelper(10005)
Trigger1 = NumHelper(10006) = 0
HelperType = Normal
Name = "P7 - P12 Effect"
ID = 10006
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 10005
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07

[State 10005, 強化カラーオーラ]
Type = Helper
TriggerAll = IsHelper(10006)
Trigger1 = NumHelper(10007) = 0
HelperType = Normal
Name = "P7 - P12 Effect"
ID = 10007
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 10005
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07

[State 10005, 角度]
Type = AngleDraw
TriggerAll = IsHelper
Trigger1 = Root,StateNo = 650
Value = -20
IgNoreHitPause = 1

[State 10005, 角度]
Type = AngleSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 650
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 10005, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger1 = Root,StateNo != [5000,5299]
Trigger1 = Root,StateNo != [120,159]

;-------------------------------------------------------------------------
;HELPER : アドバンシングガード
;-------------------------------------------------------------------------
[Statedef 12010]
Physics = N
Ctrl = 0
Anim = 12010
VelSet = 0,0
FaceP2 = 1

;---------------------[当身関係]
[State 12010, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 12010, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

;---------------------[移動]
[State 12010, 相手位置に移動]
Type = PosSet
TriggerAll = IsHelper
Trigger1 = Time = 0
X = Enemy(Root,Var(57)),Pos X
Y = Enemy(Root,Var(57)),Pos Y

[State 12010, 後退]
Type = PosAdd
TriggerAll = IsHelper
TriggerAll = Enemy(Root,Var(57)),StateType != A
Trigger1 = Time = 0
X = -80 - Enemy(Root,Var(57)),Const(Size.Ground.Front) - Enemy(Root,Var(57)),Const(Size.Ground.Back)

[State 12010, 後退]
Type = PosAdd
TriggerAll = IsHelper
TriggerAll = Enemy(Root,Var(57)),StateType = A
Trigger1 = Time = 0
X = -80 - Enemy(Root,Var(57)),Const(Size.Air.Front) - Enemy(Root,Var(57)),Const(Size.Air.Back)

;---------------------[特殊効果]
[State 12010, ぶつかり判定を有効化]
Type = PlayerPush
Trigger1 = 1
Value = 1

;---------------------[速度]
[State 12010, 減速]
Type = VelMul
Trigger1 = 1
X = 0.82

[State 12010, 初速度]
Type = VelSet
Trigger1 = Time = 0
X = 40

;---------------------[演出]
[State 12010, フラッシュ]
Type = Null;EnvColor
Trigger1 = Time = 0
Value = 255,255,255
Under = 2
Time = 2
MoveTime = 2
Persistent = 0

;---------------------[ステート移行]
[State 12010, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Time = 20

;-------------------------------------------------------------------------
;HELPER : ハイパーコンボ暗転
;-------------------------------------------------------------------------
[Statedef 39000]
Physics = N
Ctrl = 0
Anim = 7110
SprPriority = -99

;Var(0)  = 透過値

;---------------------[無敵]
[State 39000, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

;---------------------[位置]
[State 39000, 中央設置]
Type = PosSet
Trigger1 = IsHelper
X = 0
Y = 0

;---------------------[変数]
[State 39000, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time < 16
Trigger1 = 1 || Var(0) := Var(0) + 16
Trigger2 = Time = [16,79]
Trigger2 = 1 || Var(0) := Var(0) - 4

;---------------------[演出]
[State 39000, 拡大]
Type = AngleDraw
Trigger1 = IsHelper
Scale = 99999,99999
IgNoreHitPause = 1

[State 39000, 透過]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = Var(0), 256 - Var(0)
IgNoreHitPause = 1

[State 39000, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 39000, SE : ハイパーコンボ]
Type = PlaySnd
TriggerAll = IsHelper
TriggerAll = Root,StateNo != [3500,4999]
Trigger1 = Time = 0
Value = 39000, 0

[State 39000, SE : Lv3ハイパーコンボ]
Type = PlaySnd
TriggerAll = IsHelper
TriggerAll = Root,StateNo = [3500,4999]
Trigger1 = Time = 0
Value = 39000, 1

[State 39000, 黒背景]
Type = AssertSpecial
TriggerAll = IsHelper
Trigger1 = Time >= 16
Flag = NoBG
Flag2= NoFG
IgNoreHitPause = 1

;---------------------[演出]
[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7110
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 99999, 99999
SprPriority = -9999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7111
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7111
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7112
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7112
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7113
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7113
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7114
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7114
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7115
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7115
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7116
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7116
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7117
ID = 7110
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

[State 39000, Effect]
Type = Explod
Trigger1 = Time = 16
Anim = 7117
ID = 7110
Pos = -320, 0
PosType = Back
BindTime = -1
ReMoveTime = -1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -999
OwnPal = 1
ReMoveOnGetHit = 1

;---------------------[ステート移行]
[State 39000, 暗転終了へ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger2 = Root,StateType = L
Trigger3 = Root,StateNo != [3000,3999]
Trigger4 = Root,StateNo = 3505
Trigger5 = Root,StateNo = 3512
Value = 39001

;-------------------------------------------------------------------------
;HELPER : ハイパーコンボ暗転終了
;-------------------------------------------------------------------------
[Statedef 39001]
Anim = 10000

;---------------------[無敵]
[State 39001, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

;---------------------[効果音]
[State 39001, SE : 暗転終了]
Type = PlaySnd
Trigger1 = Time = 0
Value = 39001, 0

;---------------------[演出]
[State 39001, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

;---------------------[変数]
[State 39001, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(0) := 256
Trigger2 = Time <= 32
Trigger2 = 1 || Var(0) := Var(0) - 8

[State 39001, 背景暗転]
Type = BGPalFX
Trigger1 = Time <= 32
Time = 1
Add = Var(0),Var(0),Var(0)
Invertall = 0
Color = 256

;---------------------[位置]
[State 39001, 中央設置]
Type = PosSet
Trigger1 = IsHelper
X = 0
Y = 0

;---------------------[エフェクト]
[State 39001, エフェクト消去]
Type = ReMoveExplod
Trigger1 = NumExplod(7110)
ID = 7110

[State 39001, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7118
ID = 7118
Pos = 0, 0
PosType = Back
BindTime = -1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = -9999
OwnPal = 1

;---------------------[ステート移行]
[State 39001, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Time = 32

;-------------------------------------------------------------------------
;ENEMY : 壁バウンド相手硬直
;-------------------------------------------------------------------------
[Statedef 50050]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5030
PowerAdd = 0

;---------------------[例外処理]
[State 50050, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50050, Freeze Anim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

;---------------------[ステート移行]
[State 50050, 地面バウンド吹っ飛び下降へ]
Type = ChangeState
TriggerAll = PrevStateNo != 50059
Trigger1 = HitShakeOver
Value = 50051

[State 50050, 重複フラグステートへ]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 50059

;-------------------------------------------------------------------------
;ENEMY : 壁バウンド吹っ飛び
;-------------------------------------------------------------------------
[Statedef 50051]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0

;---------------------[例外処理]
[State 50051, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[速度]
[State 50051, 吹っ飛び速度]
Type = VelSet
Trigger1 = Time = 0
X = -16
Y = -4

;---------------------[重力]
[State 50051, 重力]
Type = VelAdd
Trigger1 = 1
Y = 0.25

;---------------------[演出]
[State 50051, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 50051, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50051, Change Anim when done with Transition]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Value = 5050

[State 50051, Coming Down Anim]
Type = ChangeAnim
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= IfElse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim + 10)
Value = Anim + 10
Persistent = 0

[State 50051, 喰らい中のアニメ指定(保険)]
Type = ChangeAnim2
Trigger1 = Anim != 5035
Trigger1 = Anim != [5050,5069]
Trigger2 = !SelfAnimExist(5035)
Trigger2 = !SelfAnimExist(5050)
Value = 50500
Persistent = 0

;---------------------[ステート移行]
[State 50051, 壁激突へ]
Type = ChangeState
TriggerAll = PrevStateNo != 50059
Trigger1 = BackEdgeBodyDist <= 10
Value = 50052

[State 50051, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

;-------------------------------------------------------------------------
;ENEMY : 壁激突
;-------------------------------------------------------------------------
[Statedef 50052]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5010
PowerAdd = 0

;---------------------[例外処理]
[State 50052, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[方向]
[State 50052, 振り向く]
Type = Turn
Trigger1 = Time = 0
Trigger1 = BackEdgeBodyDist > FrontEdgeBodyDist

;---------------------[移動]
[State 50052, 位置合わせ]
Type = PosAdd
Trigger1 = Time = 0
X = -BackEdgeBodyDist

;---------------------[演出]
[State 50052, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 50052, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 50052, 振動]
Type = EnvShake
Trigger1 = Time = 0
Time = 10
Freq = 90
Ampl = -4
Phase = 90

;---------------------[エフェクト]
[State 50052, Effect]
Type = GameMakeAnim
Trigger1 = Time = 0
Value = 72
Pos = 0, 0
Under = 0

;---------------------[サウンド]
[State 50052, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = F7, 2

;---------------------[アニメ]
[State 50052, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 50200

;---------------------[ステート移行]
[State 50052, 壁バウンドへ]
Type = ChangeState
Trigger1 = Time = 5
Value = 50053

;-------------------------------------------------------------------------
;ENEMY : 壁バウンド
;-------------------------------------------------------------------------
[Statedef 50053]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0

;---------------------[例外処理]
[State 50053, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[速度]
[State 50053, 吹っ飛び速度]
Type = VelSet
Trigger1 = Time = 0
X = 1
Y = -10

;---------------------[重力]
[State 50053, 重力]
Type = VelAdd
Trigger1 = 1
Y = 0.45

;---------------------[演出]
[State 50053, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 50053, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50053, Change Anim when done with Transition]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Value = 5050

[State 50053, Coming Down Anim]
Type = ChangeAnim
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= IfElse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim + 10)
Value = Anim + 10
Persistent = 0

[State 50053, 喰らいアニメ参照(保険)]
Type = ChangeAnim2
Trigger1 = Anim != 5035
Trigger1 = Anim != [5050,5069]
Trigger2 = !SelfAnimExist(5035)
Trigger2 = !SelfAnimExist(5050)
Value = 50500
Persistent = 0

;---------------------[ステート移行]
[State 50053, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

;-------------------------------------------------------------------------
;ENEMY : 壁バウンド重複フラグ
;-------------------------------------------------------------------------
[Statedef 50059]

;---------------------[ステート移行]
[State 50059, 壁バウンド相手硬直へ]
Type = ChangeState
Trigger1 = PrevStateNo != 50050
Value = 50050

[State 50059, 壁バウンド吹っ飛び下降へ]
Type = ChangeState
Trigger1 = 1
Value = 50051

;-------------------------------------------------------------------------
;ENEMY : 地面バウンド相手硬直
;-------------------------------------------------------------------------
[Statedef 50100]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5030
SprPriority = 2

;---------------------[例外処理]
[State 50100, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50100, Freeze Anim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

;---------------------[ステート移行]
[State 50100, 地面バウンド吹っ飛び下降へ]
Type = ChangeState
TriggerAll = PrevStateNo != 50109
Trigger1 = HitShakeOver
Value = 50101

[State 50100, 重複フラグステートへ]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 50109

;-------------------------------------------------------------------------
;ENEMY : 地面バウンド吹っ飛び下降
;-------------------------------------------------------------------------
[Statedef 50101]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5050
SprPriority = 2

;---------------------[例外処理]
[State 50101, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[重力]
[State 50101, Gravity]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

;---------------------[速度]
[State 50101, 吹っ飛び速度]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

;---------------------[アニメ]
[State 50101, Change Anim when done with Transition]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Value = 5050

[State 50101, Coming Down Anim]
Type = ChangeAnim
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= IfElse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim + 10)
Value = Anim + 10
Persistent = 0

[State 50101, 喰らいアニメ参照]
Type = ChangeAnim2
Trigger1 = Anim != [5050,5069]
Trigger2 = !SelfAnimExist(5050)
Value = 50600
Persistent = 0

;---------------------[ステート移行]
[State 50101, HIT_BOUNCE]
Type = ChangeState
TriggerAll = Alive
TriggerAll = PrevStateNo != 50109
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= IfElse((Anim = [5051,5059]) || (Anim = [5061,5069]), 0, 25)
Value = 50102

[State 50101, 相手のステートを返還]
Type = SelfState
TriggerAll = Alive
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= IfElse((Anim = [5051,5059]) || (Anim = [5061,5069]), 0, 25)
Value = 5200

[State 50101, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= IfElse((Anim = [5051,5059]) || (Anim = [5061,5069]), 0, 25)
Value = 5100

;-------------------------------------------------------------------------
;ENEMY : 床激突
;-------------------------------------------------------------------------
[Statedef 50102]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 50102, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[座標]
[State 50102, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 50102, 停止]
Type = PosFreeze
Trigger1 = 1
Value = 1

;---------------------[演出]
[State 50102, 振動]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 90
Ampl = -6
Phase = 90

;---------------------[エフェクト]
[State 50102, Effect]
Type = GameMakeAnim
Trigger1 = Time = 0
Value = 62
Pos = 0, 0
Under = 0

;---------------------[サウンド]
[State 50102, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = F7, 2

;---------------------[アニメ]
[State 50102, Hit Ground Anim (Normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != 5070
Trigger1 = (Anim != [5051,5059]) && (Anim != [5061,5069])
Trigger2 = !SelfAnimExist(5100 + (Anim % 10))
Value = 5100

[State 50102, Hit Ground Anim (for hit up)]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (Anim = [5051,5059]) || (Anim = [5061,5069])
Trigger1 = SelfAnimExist(5100 + (Anim % 10))
Value = 5100 + (Anim % 10)

;---------------------[ステート移行]
[State 50102, 相手バウンドの状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50103

;-------------------------------------------------------------------------
;ENEMY : 地面バウンド
;-------------------------------------------------------------------------
[Statedef 50103]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 50103, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[座標]
[State 50103, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;---------------------[速度]
[State 50103, 吹っ飛び速度]
Type = VelSet
Trigger1 = Time = 0
Y = -6

;---------------------[重力]
[State 50103, 重力]
Type = VelAdd
Trigger1 = 1
Y = 0.30

;---------------------[アニメ]
[State 50103, Coming hit Ground Anim (Normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != 5070
Trigger1 = Anim != [5101,5109]
Trigger2 = !SelfAnimExist(5160 + (Anim % 10))
Value = 5160

[State 50103, Coming hit Ground Anim (for hit up)]
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim = [5101,5109]
Trigger1 = SelfAnimExist(5160 + (Anim % 10))
Value = 5160 + (Anim % 10)

;---------------------[ステート移行]
[State 50103, 相手ダウン状態へ]
Type = ChangeState
TriggerAll = Alive
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 55102

[State 50103, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5110

;-------------------------------------------------------------------------
;ENEMY : 地面バウンド重複フラグ
;-------------------------------------------------------------------------
[Statedef 50109]

;---------------------[ステート移行]
[State 50109, 地面バウンド相手硬直へ]
Type = ChangeState
Trigger1 = PrevStateNo != 50100
Value = 50100

[State 50109, 地面バウンド吹っ飛び下降へ]
Type = ChangeState
Trigger1 = 1
Value = 50101

;-------------------------------------------------------------------------
;ENEMY : ハードダウン吹っ飛び
;-------------------------------------------------------------------------
[Statedef 50200]
Type    = A
MoveType= H
Physics = N
Ctrl = 0
Anim = 5035
SprPriority = 2

;---------------------[例外処理]
[State 50200, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[重力]
[State 50200, Gravity]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

;---------------------[速度]
[State 50200, 吹っ飛び速度]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

;---------------------[アニメ]
[State 50200, Change Anim when done with Transition]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Value = 5050

[State 50200, HIT_DIAGUP]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5052)
Value = 5052

[State 50200, Coming Down Anim]
Type = ChangeAnim
Trigger1 = Anim != 5052
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= IfElse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim + 10)
Value = Anim + 10
Persistent = 0

[State 50200, 喰らいアニメ参照]
Type = ChangeAnim2
Trigger1 = Anim != 5052
Trigger1 = Anim != 50200
Value = 50200
Persistent = 0

[State 50200, 喰らいアニメ参照]
Type = ChangeAnim2
Trigger1 = Anim != 5052
Trigger1 = Anim != 50201
Trigger1 = Vel Y >= -1
Value = 50201
Persistent = 0

[State 50200, 回転]
Type = AngleDraw
Trigger1 = Anim = 50201
Value = Time * 30 % 360

[State 50200, OffSet]
Type = OffSet
Trigger1 = Anim = 50201
Y = Const(Size.Mid.Pos.Y)

;---------------------[ステート移行]
[State 50200, HIT_BOUNCE]
Type = ChangeState
TriggerAll = Alive
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 55100

[State 50200, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

;-------------------------------------------------------------------------
;ENEMY : 膝崩れ相手硬直
;-------------------------------------------------------------------------
[Statedef 50250]
Type    = S
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5000
SprPriority = 2

;---------------------[例外処理]
[State 50250, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50250, Freeze Anim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

;---------------------[ステート移行]
[State 50250, 相手のステートを返還]
Type = SelfState
Trigger1 = PrevStateNo = 50259
Value = 5020

[State 50250, 膝崩れへ]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 50251

;-------------------------------------------------------------------------
;ENEMY : 膝崩れ
;-------------------------------------------------------------------------
[Statedef 50251]
Type    = S
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5000
SprPriority = 2

;---------------------[例外処理]
[State 50251, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50251, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5950)
Value = 5950

[State 50251, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5130)
Value = 5130

[State 50251, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5330)
Value = 5330

[State 50251, ChangeAnim]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5130
Value = 5131

[State 50251, 喰らいアニメ参照]
Type = ChangeAnim2
Trigger1 = Anim != 5130
Trigger1 = Anim != 5131
Trigger1 = Anim != 5330
Trigger1 = Anim != 5950
Trigger1 = Anim != 50250
Value = 50250
Persistent = 0

;---------------------[ステート移行]
[State 50251, 相手のステートを返還]
Type = SelfState
TriggerAll = Alive
Trigger1 = AnimTime = 0
Trigger2 = Time = 90
Value = 5120

[State 50251, 相手のステートを返還]
Type = SelfState
Trigger1 = AnimTime = 0
Trigger2 = Time = 90
Value = 5150

;-------------------------------------------------------------------------
;ENEMY : 膝崩れ重複フラグ
;-------------------------------------------------------------------------
[Statedef 50259]

;---------------------[ステート移行]
[State 50259, 膝崩れ相手硬直へ]
Type = ChangeState
Trigger1 = 1
Value = 50250

;-------------------------------------------------------------------------
;ENEMY : エリアル相手硬直
;-------------------------------------------------------------------------
[Statedef 50300]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5030
SprPriority = 2

;---------------------[例外処理]
[State 50300, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[アニメ]
[State 50300, Freeze Anim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

;---------------------[ステート移行]
[State 50300, エリアル吹っ飛び下降へ]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 50301

;-------------------------------------------------------------------------
;ENEMY : エリアル吹っ飛び下降
;-------------------------------------------------------------------------
[Statedef 50301]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5050
SprPriority = 2

;---------------------[例外処理]
[State 50301, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[速度]
[State 50301, 吹っ飛び速度]
Type = VelSet
Trigger1 = Time = 0
X = -12
Y = 16

;---------------------[重力]
[State 50301, Gravity]
Type = VelAdd
Trigger1 = 1
Y = 0.35

;---------------------[アニメ]
[State 50301, Change Anim when done with Transition]
Type = ChangeAnim
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Value = 5050

[State 50301, Coming Down Anim]
Type = ChangeAnim
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= IfElse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim + 10)
Value = Anim + 10
Persistent = 0

[State 50301, 喰らいアニメ参照]
Type = ChangeAnim2
Trigger1 = Anim != [5050,5069]
Trigger2 = !SelfAnimExist(5050)
Value = 50600
Persistent = 0

;---------------------[ステート移行]
[State 50301, HIT_BOUNCE]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= IfElse((Anim = [5051,5059]) || (Anim = [5061,5069]), 0, 25)
Value = 50302

;-------------------------------------------------------------------------
;ENEMY : エリアル床激突
;-------------------------------------------------------------------------
[Statedef 50302]
Type    = L
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 50302, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[座標]
[State 50302, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 50302, 停止]
Type = PosFreeze
Trigger1 = 1
Value = 1

;---------------------[演出]
[State 50302, EnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

;---------------------[アニメ]
[State 50302, Hit Ground Anim (Normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != 5070
Trigger1 = (Anim != [5051,5059]) && (Anim != [5061,5069])
Trigger2 = !SelfAnimExist(5100 + (Anim % 10))
Value = 5100

[State 50302, Hit Ground Anim (for hit up)]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (Anim = [5051,5059]) || (Anim = [5061,5069])
Trigger1 = SelfAnimExist(5100 + (Anim % 10))
Value = 5100 + (Anim % 10)

;---------------------[ステート移行]
[State 50302, 相手バウンドの状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50303

;-------------------------------------------------------------------------
;ENEMY : エリアル地面バウンド
;-------------------------------------------------------------------------
[Statedef 50303]
Type    = L
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 50303, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[座標]
[State 50303, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;---------------------[速度]
[State 50303, 吹っ飛び速度]
Type = VelSet
Trigger1 = Time = 0
Y = -6

;---------------------[重力]
[State 50303, 重力]
Type = VelAdd
Trigger1 = 1
Y = 0.35

;---------------------[アニメ]
[State 50303, Coming hit Ground Anim (Normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != 5070
Trigger1 = Anim != [5101,5109]
Trigger2 = !SelfAnimExist(5160 + (Anim % 10))
Value = 5160

[State 50303, Coming hit Ground Anim (for hit up)]
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim = [5101,5109]
Trigger1 = SelfAnimExist(5160 + (Anim % 10))
Value = 5160 + (Anim % 10)

;---------------------[ステート移行]
[State 50303, 相手ダウン状態へ]
Type = ChangeState
TriggerAll = Alive
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 55102

[State 50303, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5110

;-------------------------------------------------------------------------
;ENEMY : UMVC3地面激突
;-------------------------------------------------------------------------
[Statedef 55100]
Type    = L
MoveType= H
Physics = N
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 55100, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[速度]
[State 55100, 停止]
Type = VelSet
Trigger1 = Time = 0
X = 0

;---------------------[座標]
[State 55100, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 55100, 停止]
Type = PosFreeze
Trigger1 = 1
Value = 1

;---------------------[演出]
[State 55100, EnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

[State 55100, HitFallDamage]
Type = HitFallDamage
Trigger1 = Time = 0

[State 55100, Var] ;Save Fall Velocity
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = Floor(Vel Y)

;---------------------[エフェクト]
[State 55100, Effect]
Type = GameMakeAnim
Trigger1 = Time = 0
Value = 60 + (SysVar(1) > 5) + (SysVar(1) > 14)
Pos = 0, 0
Under = SysVar(1) <= 14

;---------------------[サウンド]
[State 55100, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = F7, (SysVar(1) > 5) + (SysVar(1) > 14)

;---------------------[アニメ]
[State 55100, Hit Ground Anim (Normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != 5070
Trigger1 = (Anim != [5051,5059]) && (Anim != [5061,5069])
Trigger2 = !SelfAnimExist(5100 + (Anim % 10))
Value = 5100

[State 55100, Hit Ground Anim (for hit up)]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = (Anim = [5051,5059]) || (Anim = [5061,5069])
Trigger1 = SelfAnimExist(5100 + (Anim % 10))
Value = 5100 + (Anim % 10)

;---------------------[ステート移行]
[State 55100, 相手バウンドの状態へ]
Type = ChangeState
TriggerAll = PrevStateNo != 55109
Trigger1 = AnimTime = 0
Value = 55101

[State 55100, 相手バウンドの状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 55109

;-------------------------------------------------------------------------
;ENEMY : UMVC3地面バウンド
;-------------------------------------------------------------------------
[Statedef 55101]
Type    = L
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 55101, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[座標]
[State 55101, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;---------------------[速度]
[State 55101, 吹っ飛び速度]
Type = VelSet
Trigger1 = Time = 0
Y = -4

;---------------------[重力]
[State 55101, 重力]
Type = VelAdd
Trigger1 = 1
Y = 0.40

;---------------------[アニメ]
[State 55101, Coming hit Ground Anim (Normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != 5070
Trigger1 = Anim != [5101,5109]
Trigger2 = !SelfAnimExist(5160 + (Anim % 10))
Value = 5160

[State 55101, Coming hit Ground Anim (for hit up)]
Type = ChangeAnim
TriggerAll = Time = 0
Trigger1 = Anim = [5101,5109]
Trigger1 = SelfAnimExist(5160 + (Anim % 10))
Value = 5160 + (Anim % 10)

;---------------------[ステート移行]
[State 55101, 相手ダウン状態へ]
Type = ChangeState
TriggerAll = Alive
TriggerAll = PrevStateNo != 55109
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 55102

[State 55101, 相手のステートを返還]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5110

;-------------------------------------------------------------------------
;ENEMY : UMVC3ダウン
;-------------------------------------------------------------------------
[Statedef 55102]
Type    = L
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
SprPriority = 2

;---------------------[例外処理]
[State 55102, 分裂したヘルパーの消去]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 55102, 無敵を無効化]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[座標]
[State 55102, 接地する]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;---------------------[演出]
[State 55102, EnvShake]
Type = FallEnvShake
Trigger1 = Time = 0

[State 55102, HitFallDamage]
Type = HitFallDamage
Trigger1 = Time = 0

[State 55102, Get Fall Velocity]
Type = VarSet
Trigger1 = Time = 0
Trigger1 = GetHitVar(Fall.YVel) != 0
sysvar(1) = Floor(Vel Y)

[State 55102, SE : 激突音]
Type = PlaySnd
Trigger1 = Time = 0
Trigger1 = !SysVar(0)
Value = F7, (SysVar(1) > 5) + (SysVar(1) > 14)

[State 55102, Effect : 激突エフェクト]
Type = GameMakeAnim
Trigger1 = Time = 0
Trigger1 = !SysVar(0)
Value = 60 + (SysVar(1) > 5) + (SysVar(1) > 14)
Pos = 0, 0
Under = SysVar(1) <= 14

;---------------------[速度]
[State 55102, 停止]
Type = VelSet
Trigger1 = Time = 0
Y = 0

;---------------------[アニメ]
[State 55102, For hit up/up-diag Type (from State 5081)]
Type = ChangeAnim
Persistent = 0
Trigger1 = SelfAnimExist(5110 + (Anim % 10))
Trigger1 = Anim = [5081,5089]
Value = 5110 + (Anim % 10)

[State 55102, Hit Ground Anim (normal)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != [5110,5119] ;Not already changed Anim
Trigger1 = Anim != [5161,5169]
Trigger2 = !SelfAnimExist(5170 + (Anim % 10))
Value = 5170

[State 55102, Hit Ground Anim (for hit up)]
Type = ChangeAnim
TriggerAll = Time = 0
TriggerAll = Anim != [5110,5119] ;Not already changed Anim
Trigger1 = Anim = [5161,5169]
Trigger1 = SelfAnimExist(5170 + (Anim % 10))
Value = 5170 + (Anim % 10)

[State 55102, For hit up Type]
Type = ChangeAnim
Persistent = 0
TriggerAll = Anim = [5171,5179]
TriggerAll = SelfAnimExist(5110 + (Anim % 10))
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit Ground Anim
Value = 5110 + (Anim % 10)

[State 55102, For normal]
Type = ChangeAnim
Persistent = 0
TriggerAll = Anim != [5111,5119]
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit Ground frame
Value = 5110

[State 55102, If just died]
Type = SelfState
TriggerAll = !Alive
Trigger1 = AnimTime = 0
Trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit Ground frame
Trigger3 = Anim = [5110,5119]
Trigger4 = Time = 40
Value = 5150

[State 55102, システム変数]
Type = VarSet
Trigger1 = SysVar(0)
Trigger1 = Time = 0
sysvar(0) = 0

[State 55102, Friction]
Type = VelMul
Trigger1 = 1
X = 0.85

[State 55102, 相手のステートを返還]
Type = SelfState
Trigger1 = Time = 40
Value = 5120

;-------------------------------------------------------------------------
;ENEMY : UMVC3地面激突の相手即復帰へ
;-------------------------------------------------------------------------
[Statedef 55109]

;---------------------[ステート移行]
[State 55109, UMVC3地面激突へ]
Type = ChangeState
Trigger1 = PrevStateNo != 55100
Value = 55100

[State 55109, UMVC3地面バウンドへ]
Type = ChangeState
Trigger1 = 1
Value = 55101

;-------------------------------------------------------------------------
;HELPER : エリアル地面バウンド演出補助
;-------------------------------------------------------------------------
[Statedef 65000]
Physics = N
Ctrl = 0
Anim = 10000
SprPriority = 0

;---------------------[効果音]
[State 65000, SE : 落下音]
Type = PlaySnd
Trigger1 = Time = 0
Value = 65000, 0

;---------------------[移動]
[State 65000, 相手に付着]
Type = PosSet
Trigger1 = IsHelper
X = Enemy(Root,Var(57)),Pos X
Y = Enemy(Root,Var(57)),Pos Y

;---------------------[ステート移行]
[State 65000, 相手地面激突時の演出へ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Enemy(Root,Var(57)),StateNo = 50302
Value = 65001

[State 65000, ヘルパー削除ステートへ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Enemy(Root,Var(57)),StateNo != [50300,50303]
Value = 10000

;-------------------------------------------------------------------------
[Statedef 65001];相手地面激突時の演出

;---------------------[効果音]
[State 65001, SE : 激突音]
Type = PlaySnd
Trigger1 = Time = 0
Value = 5100, 0

;---------------------[演出]
[State 65001, 振動]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 90
Ampl = -6
Phase = 90

[State 65001, 接地]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;---------------------[エフェクト]
[State 65001, Effect : 地面激突]
Type = Explod
Trigger1 = Time = 0
Anim = 7010
ID = 7010
Pos = 0,0
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 0.75, 0.75
SprPriority = -5
OwnPal = 1

;---------------------[移動]
[State 65001, 相手に付着]
Type = PosSet
Trigger1 = IsHelper
X = Enemy(Root,Var(57)),Pos X
Y = Enemy(Root,Var(57)),Pos Y

;---------------------[ステート移行]
[State 65001, ヘルパー削除ステートへ]
Type = ChangeState
Trigger1 = IsHelper
Value = 10000

;-------------------------------------------------------------------------
;HELPER : システム用常駐ヘルパー
;-------------------------------------------------------------------------
[Statedef 60660000]
Ctrl = 0
Anim = 10000

;Var(0)  = 相手のCtrl格納
;Var(1)  = 相手のStateNo格納
;Var(2)  = 
;Var(3)  = 
;Var(4)  = 
;Var(5)  = 
;Var(6)  = 
;Var(7)  = 
;Var(8)  = 
;Var(9)  = 

;---------------------[当身関係]
[State 60660000, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 60660000, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[移動]
[State 60660000, 振り返る]
Type = Turn
TriggerAll = IsHelper
Trigger1 = Facing != Root,Facing
IgNoreHitPause = 1

[State 60660000, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0,0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 60660000, 不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
Flag2 = Invisible
IgNoreHitPause = 1

;---------------------[変数]
[State 60660000, 相手状態の格納]
Type = Null
TriggerAll = IsHelper
TriggerAll = NumEnemy
Trigger1 = 1 || Var(0) := Enemy(Root,Var(57)),Ctrl
Trigger1 = 1 || Var(1) := Enemy(Root,Var(57)),StateNo
IgNoreHitPause = 1

;---------------------[コマンド識別]
[State 60660000, 先行入力 : FF Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "FF"
V = 1
Value = (Root,Var(1) | 2048)
IgNoreHitPause = 1

[State 60660000, 先行入力 : BB Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "BB"
V = 1
Value = (Root,Var(1) | 4096)
IgNoreHitPause = 1

[State 60660000, 先行入力 : UU Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "UU"
V = 1
Value = (Root,Var(1) | 8192)
IgNoreHitPause = 1

[State 60660000, 先行入力 : DD Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "DD"
V = 1
Value = (Root,Var(1) | 16384)
IgNoreHitPause = 1

[State 60660000, 先行入力 : UFUF Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "UFUF"
V = 1
Value = (Root,Var(1) | 32768)
IgNoreHitPause = 1

[State 60660000, 先行入力 : DFDF Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "DFDF"
V = 1
Value = (Root,Var(1) | 65536)
IgNoreHitPause = 1

[State 60660000, 先行入力 : UBUB Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "UBUB"
V = 1
Value = (Root,Var(1) | 131072)
IgNoreHitPause = 1

[State 60660000, 先行入力 : DBDB Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "DBDB"
V = 1
Value = (Root,Var(1) | 262144)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Recovery Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "recovery"
V = 1
Value = (Root,Var(1) | 524288)
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : X Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "x"
V = 1
Value = (Root,Var(1) | 8)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Y Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "y"
V = 1
Value = (Root,Var(1) | 16)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Z Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "z"
V = 1
Value = (Root,Var(1) | 32)
IgNoreHitPause = 1

[State 60660000, 先行入力 : A Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "a"
V = 1
Value = (Root,Var(1) | 1)
IgNoreHitPause = 1

[State 60660000, 先行入力 : B Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "b"
V = 1
Value = (Root,Var(1) | 2)
IgNoreHitPause = 1

[State 60660000, 先行入力 : C Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "c"
V = 1
Value = (Root,Var(1) | 4)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Start Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "start"
V = 1
Value = (Root,Var(1) | 64)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Fwd Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "fwd"
V = 1
Value = (Root,Var(1) | 128)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Back Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "back"
V = 1
Value = (Root,Var(1) | 256)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Up Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "up"
V = 1
Value = (Root,Var(1) | 512)
IgNoreHitPause = 1

[State 60660000, 先行入力 : Down Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "down"
V = 1
Value = (Root,Var(1) | 1024)
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : C Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = (Root,Var(1) & 4)
V = 1
Value = (Root,Var(1) | 8)
IgNoreHitPause = 1

[State 60660000, 先行入力 : C Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = (Root,Var(1) & 4)
V = 1
Value = (Root,Var(1) | 16)
IgNoreHitPause = 1

[State 60660000, 先行入力 : C Button]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = (Root,Var(1) & 4)
V = 1
Value = (Root,Var(1) | 2)
IgNoreHitPause = 1

[State 60660000, 先行入力 : System Command 00]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = Root,Command != "holdback"
Trigger1 = (Root,Var(1) & 2)
Trigger1 = (Root,Var(1) & 8)
Trigger2 = (Root,Var(1) & 8)
Trigger2 = (Root,Var(1) & 16)
Trigger3 = (Root,Var(1) & 2)
Trigger3 = (Root,Var(1) & 16)
V = 1
Value = (Root,Var(1) | 2048)
IgNoreHitPause = 1

[State 60660000, 先行入力 : System Command 00]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = Root,Command = "holdback"
Trigger1 = (Root,Var(1) & 2)
Trigger1 = (Root,Var(1) & 8)
Trigger2 = (Root,Var(1) & 8)
Trigger2 = (Root,Var(1) & 16)
Trigger3 = (Root,Var(1) & 2)
Trigger3 = (Root,Var(1) & 16)
V = 1
Value = (Root,Var(1) | 4096)
IgNoreHitPause = 1

[State 60660000, 先行入力 : X_Factor]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = (Root,Var(1) & 1)
Trigger1 = (Root,Var(1) & 2)
Trigger1 = (Root,Var(1) & 8)
Trigger1 = (Root,Var(1) & 16)
V = 1
Value = (Root,Var(1) | 1048576)
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S1 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S1-L"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 1),(Root,Var(2) | 16))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S1 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S1-M"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 2),(Root,Var(2) | 32))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S1 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S1-H"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 4),(Root,Var(2) | 64))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S1 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S1-S"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 8),(Root,Var(2) | 128))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S2 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S2-L"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 16),(Root,Var(2) | 1))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S2 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S2-M"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 32),(Root,Var(2) | 2))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S2 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S2-H"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 64),(Root,Var(2) | 4))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S2 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S2-S"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 128),(Root,Var(2) | 8))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S3 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S3-L"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 256),(Root,Var(2) | 4096))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S3 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S3-M"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 512),(Root,Var(2) | 8192))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S3 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S3-H"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 1024),(Root,Var(2) | 16384))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S3 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S3-S"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 2048),(Root,Var(2) | 32768))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S4 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S4-L"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 4096),(Root,Var(2) | 256))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S4 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S4-M"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 8192),(Root,Var(2) | 512))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S4 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S4-H"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 16384),(Root,Var(2) | 1024))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S4 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S4-S"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 32768),(Root,Var(2) | 2048))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S5 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S5-L"
V = 2
Value = (Root,Var(2) | 65536)
IgNoreHitPause = 1

[State 60660000, 先行入力 : S5 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S5-M"
V = 2
Value = (Root,Var(2) | 131072)
IgNoreHitPause = 1

[State 60660000, 先行入力 : S5 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S5-H"
V = 2
Value = (Root,Var(2) | 262144)
IgNoreHitPause = 1

[State 60660000, 先行入力 : S5 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S5-S"
V = 2
Value = (Root,Var(2) | 524288)
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S6 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S6-L"
V = 2
Value = (Root,Var(2) | 1048576)
IgNoreHitPause = 1

[State 60660000, 先行入力 : S6 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S6-M"
V = 2
Value = (Root,Var(2) | 2097152)
IgNoreHitPause = 1

[State 60660000, 先行入力 : S6 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S6-H"
V = 2
Value = (Root,Var(2) | 4194304)
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S7 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S7-L"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 8388608),(Root,Var(2) | 134217728))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S7 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S7-M"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 16777216),(Root,Var(2) | 268435456))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S7 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S7-H"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 33554432),(Root,Var(2) | 536870912))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S7 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S7-S"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 67108864),(Root,Var(2) | 1073741824))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : S8 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S8-L"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 134217728),(Root,Var(2) | 8388608))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S8 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S8-M"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 268435456),(Root,Var(2) | 16777216))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S8 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S8-H"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 536870912),(Root,Var(2) | 33554432))
IgNoreHitPause = 1

[State 60660000, 先行入力 : S8 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "S8-S"
V = 2
Value = IfElse(Root,P2Dist X > 0,(Root,Var(2) | 1073741824),(Root,Var(2) | 67108864))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : H1 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "H1"
V = 3
Value = IfElse(Root,P2Dist X > 0,(Root,Var(3) | 1),(Root,Var(3) | 2))
IgNoreHitPause = 1

[State 60660000, 先行入力 : H2 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "H2"
V = 3
Value = IfElse(Root,P2Dist X > 0,(Root,Var(3) | 2),(Root,Var(3) | 1))
IgNoreHitPause = 1

[State 60660000, 先行入力 : H3 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "H3"
V = 3
Value = IfElse(Root,P2Dist X > 0,(Root,Var(3) | 4),(Root,Var(3) | 8))
IgNoreHitPause = 1

[State 60660000, 先行入力 : H4 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "H4"
V = 3
Value = IfElse(Root,P2Dist X > 0,(Root,Var(3) | 8),(Root,Var(3) | 4))
IgNoreHitPause = 1

;---------------------[]
[State 60660000, 先行入力 : H5 Command]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Command = "H5"
V = 3
Value = (Root,Var(3) | 16)
IgNoreHitPause = 1

;---------------------[先行入力処理]
[State 60660000, 先行入力 : 有効時間の発生]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,Var(1) || Root,Var(2) || Root,Var(3)
Trigger1 = Root,Var(0) <= 0
V = 0
Value = Root,Var(30)
IgNoreHitPause = 1

[State 60660000, 先行入力 : コマンドの初期化]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo = [200,4999]
Trigger1 = Root,Time = [0,2]
Trigger2 = Root,Var(28) = -1
V = 0
Value = 0
IgNoreHitPause = 1

[State 60660000, 先行入力 : コマンドの初期化]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo = [200,4999]
Trigger1 = Root,Time = [0,2]
Trigger2 = Root,Var(28) = -1
V = 1
Value = 0
IgNoreHitPause = 1

[State 60660000, 先行入力 : コマンドの初期化]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo = [200,4999]
Trigger1 = Root,Time = [0,2]
Trigger2 = Root,Var(28) = -1
V = 2
Value = 0
IgNoreHitPause = 1

[State 60660000, 先行入力 : コマンドの初期化]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo = [200,4999]
Trigger1 = Root,Time = [0,2]
Trigger2 = Root,Var(28) = -1
V = 3
Value = 0
IgNoreHitPause = 1

;---------------------[P2MANE]























































;-------------------------------------------------------------------------
;P2NAME : 特殊演出対応
;-------------------------------------------------------------------------
;---------------------[dknさん]
;***シャルロットのヒールライト用ヘルパー
[Statedef 19858]
type    = A
movetype= I
physics = N
juggle  = 0
ctrl = 0
anim = IfElse(root,statetype=A,19859,19858)
velset = 0,0
poweradd = 0
sprpriority = 3

;無敵
[State 19858]
type = nothitby
trigger1 = 1
value = SCA
ignorehitpause = 1

[State 19858]
type = PalFX
trigger1 = time = 122
time = 128
add = 10,140,110
sinadd = -30,-30,-30,64
invertall = 0
color = 256

[State 19858, loop]
type = HitOverride
trigger1 = ishelper
attr = SCA,AA,AP,AT
stateno = 19858
time = -1
ignorehitpause = 1

[State 19858]
type = DestroySelf
trigger1 = Time = 297

;-------------------------------------------------------------------------
;---------------------[Iwakickさん]
[Statedef 100191]; VS iwakick
type = L
ctrl = 0
velset = 0,0
anim = 0

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysvar(0) = 0
sysvar(0) = 100191

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysvar(1) = 0
sysvar(1) = 13

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysvar(2) = 0
sysvar(2) = 0

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysvar(0) = 0
sysvar(0) = 100191

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysvar(1) = 0
sysvar(1) = 13

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysvar(2) = 0
sysvar(2) = 0

[State 191, 2]
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 191, 2]
type = AssertSpecial
trigger1 = 1
flag = Intro
flag2 = noshadow
flag3 = invisible

[state 191]
type = hitby
trigger1 = numenemy
trigger1 = enemy,authorname = "iwakick"
value = S, HT

[State 191, 3]
type = ChangeState
trigger1 = roundno = 1
trigger1 = time = 31
value = 190

[State 191, 3]
type = ChangeState
trigger1 = roundno > 1
trigger1 = time = 31
value = 5900

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysfvar(0) = 0
sysfvar(0) = 100000.0 + 1.2;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysfvar(1) = 0
sysfvar(1) = 100000.0 + 0.93;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysfvar(2) = 0
sysfvar(2) = 100000.0 + 1.2 * 0.78;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "silversamurai"
trigger1 = sysfvar(3) = 0
sysfvar(3) = 100000.0 + 0.93 * 0.78;任意の倍率

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysfvar(0) = 0
sysfvar(0) = 100000.0 + 1.2;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysfvar(1) = 0
sysfvar(1) = 100000.0 + 0.93;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysfvar(2) = 0
sysfvar(2) = 100000.0 + 1.2 * 0.78;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "spiral"
trigger1 = sysfvar(3) = 0
sysfvar(3) = 100000.0 + 0.93 * 0.78;任意の倍率

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "Vega"
trigger1 = sysfvar(2) = 0
sysfvar(2) = 100000.0 + 1.1;1.2;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "Vega"
trigger1 = sysfvar(3) = 0
sysfvar(3) = 100000.0 + 0.7;0.93;任意の倍率

[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "Omega Red"
trigger1 = sysfvar(2) = 0
sysfvar(2) = 100000.0 + 1.1;1.2;任意の倍率
[state a]
type = varset
trigger1 = enemy,authorname = "iwakick"
trigger1 = enemy,name = "Omega Red"
trigger1 = sysfvar(3) = 0
sysfvar(3) = 100000.0 + 0.7;0.93;任意の倍率

;---------------------------------------------------------------------------
[Statedef 100192]; VS iwakick helper
type = L
ctrl = 0
velset = 0,0
anim = 0

[state 191]
type = hitby
trigger1 = numenemy
trigger1 = enemy,authorname = "iwakick"
value = S, HT

[State 191, 2]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible

[State 191, 3]
type = destroyself
triggerall = ishelper
trigger1 = roundstate > 1
trigger2 = root,alive = 0

;---------------------------------------------------------------------------
[Statedef 100194]; VS iwakick helper
type = S
ctrl = 0
velset = 0,0
anim = 0
SprPriority = 65

[state a]
type = assertspecial
trigger1 = enemy,anim != 183
flag = invisible

[state a]
type = turn
triggerall = enemy,var(16) = 0
trigger1 = root,teamside = 1
trigger1 = facing = -1
trigger2 = root,teamside = 2
trigger2 = facing = 1

[state a]
type = varset
trigger1 = time = 0
v = 0
value = floor(screenpos y)
persistent = 0

[state a]
type = posset
trigger1 = time = 1
y = var(0) - var(0)

[state a]
type = varset
trigger1 = time = 2
v = 0
value = 240 - floor(screenpos y)
persistent = 0

[state a]
type = posset
trigger1 = time = 3
x = -facing * 60
y = -20 + var(0)

;---------------------------------------------------------
;VS処理
[state a]
type = posset
trigger1 = enemy,var(16)
x = facing * 240 + (var(1) * facing)
y = -180 + var(0) + var(2)
persistent = 0

[state a]
type = posadd
trigger1 = enemy,var(16) = [21,50]
x = -facing * facing * 16
y = -2

[state a]
type = posset
trigger1 = enemy,var(16) = 51
x = -facing * 240 + (var(1) * facing)
y = -240 + var(0) + var(2)

[state a]
type = posadd
trigger1 = enemy,var(16) > 80
x = 0.1

[state a]
type = SprPriority
trigger1 = enemy,var(16)
value = 54

[State 191, 3]
type = destroyself
triggerall = ishelper
trigger1 = roundstate > 1
trigger2 = root,alive = 0

;下記任意と明記された部分は対応者様側で任意の数値を代入して下さい。
;=========================================================
;ポージング
[state a]
type = changeanim
trigger1 = enemy,anim = 183
value = 100194;任意
persistent = 0

;↓下記changeanimは自由に編集して構いません。
[state a];任意(最後のアニメを繰り返したい、停止したい場合等)
type = Null;changeanim
trigger1 = enemy,anim = 183
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

;---------------------------------------------------------
;VS処理
[state a];カットインアニメのX軸調整(任意)
type = varset
trigger1 = 1
v = 1
value = 10

[state a];カットインアニメのY軸調整(任意)
type = varset
trigger1 = 1
v = 2
value = 0

[state a];任意(カットインアニメがない場合はポートレイトで代用、もしくは対応者様側で他画像指定して下さい)
type = changeanim
trigger1 = enemy,var(16)
value = 9003
persistent = 0

[state a];任意
type = angledraw
trigger1 = enemy,var(16)
scale = 1.2,0.93

;---------------------------------------------------------------------------
[Statedef 100195]; VS iwakick helper
type = S
ctrl = 0
velset = 0,0
anim = 0
sprpriority = 65

[State 191, 2]
type = AssertSpecial
trigger1 = enemy,var(16) < 1000
trigger2 = enemy,var(16) = [10000,1000000]
flag = invisible

[state a]
type = turn
triggerall = enemy,var(16) = 0
trigger1 = root,teamside = 1
trigger1 = facing = -1
trigger2 = root,teamside = 2
trigger2 = facing = 1

[state a]
type = varset
trigger1 = time = 1
v = 1
value = facing

[state a]
type = varadd
trigger1 = enemy,numhelper(18060)
trigger2 = enemy,numhelper(18062)
v = 10
value = 1

[state a]
type = posset
trigger1 = time = 0
y = 0

[state a]
type = varset
trigger1 = time = 0
v = 0
value = floor(screenpos y)
persistent = 0

[state a]
type = varset
trigger1 = time = 1
v = 0
value = 240 - floor(screenpos y)
persistent = 0

[state a]
type = posset
trigger1 = var(10) = 23
x = facing * (-100)
y = -20 + var(0)

;---------------------------------------------------------
;VS処理
[state a]
type = posset
trigger1 = enemy,var(16) > 1000000
x = (-facing * (enemy,var(0))) + (-facing*var(1))
y = var(0) + 240 + var(2)
persistent = 0

[state a]
type = posadd
trigger1 = enemy,var(16) = [1000000,1000010]
x = 1
y = -10

[state a]
type = posadd
trigger1 = enemy,var(16) > 1000010
x = 0.05
y = -0.1

[state a]
type = SprPriority
trigger1 = 1
value = 62

[State 191, 3]
type = destroyself
triggerall = ishelper
trigger1 = roundstate > 1
trigger2 = root,alive = 0
trigger3 = root,stateno = [1,199]
trigger4 = enemy,stateno = 199
trigger5 = enemy,stateno = 192

;下記任意と明記された部分は対応者様側で任意の数値を代入して下さい。
;=========================================================
;ポージング
[state a]
type = changeanim
trigger1 = enemy,var(16) > 1000
value = 100195;任意
persistent = 0

;↓下記changeanimは自由に編集して構いません。
[state a];任意(最後のアニメを繰り返したい、停止したい場合等)
type = Null;changeanim
trigger1 = enemy,var(16) > 1000
trigger1 = animtime = -1
value = anim
elem = animelemno(0)

;---------------------------------------------------
;音声処理
[state a];登場時音声
type = playsnd
TriggerAll = IsHelper
trigger1 = enemy,var(16) > 1000
value = 100000 + Root,Var(33),100191;任意
channel = 1
volume = 200
persistent = 0

[state a];カットイン音声
type = playsnd
TriggerAll = IsHelper
trigger1 = enemy,var(16) > 1000000
value = 100000 + Root,Var(33),100195;任意
channel = 2
volume = 200
persistent = 0

;---------------------------------------------------------
;VS処理
;※SFF画像登録の初期軸が0,0で
;画像サイズが500*500の場合の推奨代入値は
;X = 0
;Y = -(元の画像Yの数値*Scale) - ((元の画像Yの数値/2)*Scale)
;例
;画像サイズ500で[Size]項目のxscaleが0.5の場合
;-(500*0.5) - ((500/2)*0.5)
;結果
;X = 0
;Y = -375 ここから細かい画像位置を調整して下さい

[state a];カットインアニメのX軸調整(任意)
type = varset
trigger1 = 1
v = 1
value = 55

[state a];カットインアニメのY軸調整(任意)
type = varset
trigger1 = 1
v = 2
value = -375 + 30

[state a];任意(カットインアニメがない場合はポートレイトで代用、もしくは対応者様側で他画像指定して下さい)
type = changeanim
trigger1 = enemy,var(16) > 10000
value = 9003
persistent = 0

[state a];任意
type = angledraw
trigger1 = enemy,var(16) > 10000
scale = 1.2,0.93

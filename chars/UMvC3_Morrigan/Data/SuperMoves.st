;-| Super Attacks |-------------------------------------------------------
;-------------------------------------------------------------------------
;飛行
;-------------------------------------------------------------------------
[Statedef 500]
Type    = A
MoveType= I
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 500
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 500, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 500, StopSnd]
Type = StopSnd
Trigger1 = Time = 0
Channel = 0

;---------------------[変数]
[State 500, 飛行時間]
Type = VarSet
Trigger1 = Time = 0
V = 23
Value = 111

[State 500, 使用フラグ]
Type = VarAdd
Trigger1 = Time = 0
V = 24
Value = 1

[State 500, 使用回数]
Type = VarAdd
Trigger1 = Time = 0
V = 29
Value = 1

;---------------------[サウンド]
[State 500, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 500, 0

;---------------------[速度]
[State 500, VelSet]
Type = VelSet
TriggerAll = Pos Y >= 0
Trigger1 = Time = 0
Y = -9

[State 500, VelMul]
Type = VelMul
Trigger1 = 1
Y = 0.9

;---------------------[ヘルパー]
[State 500, ヘルパー呼出]
Type = Helper
TriggerAll = NumHelper(505) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 505
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 505
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

;---------------------[状態変化]
[State 500, ガード無効]
Type = AssertSpecial
Trigger1 = 1
Flag = NoStandGuard
Flag2 = NoCrouchGuard
Flag3 = NoAirGuard
IgNoreHitPause = 1

;---------------------[強化カラー]
[State 500, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [7,12]
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 500, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 501
Ctrl = 1

;-------------------------------------------------------------------------
;飛行・移動
;-------------------------------------------------------------------------
[Statedef 501]
Type    = A
MoveType= I
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 1
Anim = 501
PowerAdd = 0
SprPriority = 2

;---------------------[アニメ]
[State 501, ChangeAnim]
Type = ChangeAnim
triggerAll = Anim != 502
Trigger1 = Vel X > 0
Value = 502

[State 501, ChangeAnim]
Type = ChangeAnim
TriggerAll = Anim != 503
Trigger1 = Vel X < 0
Value = 503

[State 501, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 501
Trigger1 = Anim != 500
Trigger1 = Vel X = 0
Trigger2 = Anim = 500
Trigger2 = AnimTime = 0
Value = 501

;---------------------[変数]
[State 501, 横軸コマンドReset]
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

[State 501, 縦軸コマンドReset]
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 0

[State 501, 横軸コマンド];1 = 前, -1 = 後ろ, 0 = ニュートラル
Type = VarSet
Trigger1 = Var(59) <= 0
V = 5
Value = Command = "holdfwd" - Command = "holdback"

[State 501, 縦軸コマンド];1 = 下降, -1 = 上昇, 0 = ニュートラル
Type = VarSet
Trigger1 = Var(59) <= 0
V = 6
Value = Command = "holddown" - Command = "holdup"

[State 501, 飛行挙動制御]
Type = VarSet
Trigger1 = Time = 0
V = 25
Value = 0

[State 501, 飛行挙動制御 : 後退]
Type = VarSet
Trigger1 = Var(25) <= 0
V = 40
Value = (Var(40) | 2048) - 2048
IgNoreHitPause = 1

[State 501, 飛行挙動制御 : 前進]
Type = VarSet
Trigger1 = Var(25) >= 30
V = 40
Value = (Var(40) | 2048)
IgNoreHitPause = 1

[State 501, 飛行挙動制御 : 後退カウント]
Type = VarAdd
Trigger1 = !(Var(40) & 2048)
V = 25
Value = 1
IgNoreHitPause = 1

[State 501, 飛行挙動制御 : 前進カウント]
Type = VarAdd
Trigger1 = (Var(40) & 2048)
V = 25
Value = -1
IgNoreHitPause = 1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 1
V = 5
Value = 0

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
Trigger1 = !(Var(40) & 2048)
V = 5
Value = 1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
Trigger1 = (Var(40) & 2048)
V = 5
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
Trigger1 = P2BodyDist X >= 180
V = 5
Value = 1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
Trigger1 = P2BodyDist X <= 170
V = 5
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
Trigger1 = P2BodyDist X <= 180
V = 5
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
Trigger1 = Enemy(Var(57)),StateNo != [120,159]
Trigger1 = P2BodyDist X >= 180
Trigger2 = Enemy(Var(57)),StateNo = [120,159]
Trigger2 = P2BodyDist X <= 50
V = 5
Value = 1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
Trigger1 = P2BodyDist X <= 180
V = 5
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
Trigger1 = Pos Y <= -120
V = 5
Value = 1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 1
V = 6
Value = 0

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
Trigger1 = P2BodyDist Y >= -60
V = 6
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
Trigger1 = P2BodyDist Y >= -120
V = 6
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
Trigger1 = P2BodyDist Y >= 5
V = 6
Value = 1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
Trigger1 = Enemy(Var(57)),StateType = A
Trigger1 = P2BodyDist Y <= -5
Trigger2 = Enemy(Var(57)),StateType != A
Trigger2 = Pos Y >= -45
V = 6
Value = -1

[State 501, AI]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
Trigger1 = Pos Y <= -160
V = 6
Value = 1

;---------------------[速度]
[State 501, holdfwd]
Type = VelAdd
TriggerAll = Vel X <= 6
Trigger1 = Var(5) = 1
X = 0.25

[State 501, holdback]
Type = VelAdd
TriggerAll = Vel X >= -6
Trigger1 = Var(5) = -1
X = -0.25


[State 501, holdup]
Type = VelAdd
TriggerAll = Vel Y >= -3
Trigger1 = Var(6) = -1
Y = -0.25

[State 501, holddown]
Type = VelAdd
TriggerAll = Vel Y <= 3
Trigger1 = Var(6) = 1
Y = 0.25


[State 501, VelMul]
Type = VelMul
Trigger1 = Var(5) = 0
X = 0.9

[State 501, VelMul]
Type = VelMul
Trigger1 = Var(6) = 0
Y = 0.9

[State 501, Turn]
Type = Turn
Trigger1 = P2Dist X < -10

[State 501, PosSet]
Type = PosSet
Trigger1 = Pos Y > -5
Y = -5

[State 501, VelSet]
Type = VelSet
Trigger1 = Vel X = [-0.20,0.20]
X = 0

[State 501, VelSet]
Type = VelSet
Trigger1 = Vel Y = [-0.20,0.20]
Y = 0

[State 501, PosSet]
Type = PosSet
Trigger1 = Pos Y <= -330
Y = -330

;---------------------[状態変化]
[State 501, ガード無効]
Type = AssertSpecial
Trigger1 = 1
Flag = NoStandGuard
Flag2 = NoCrouchGuard
Flag3 = NoAirGuard
IgNoreHitPause = 1

;---------------------[強化カラー]
[State 501, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [11,12]
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 501, End]
Type = ChangeState
Trigger1 = Var(23) <= 0
Value = 502

;---------------------------------------------------------------------------
; 飛行終了
[Statedef 502]
Type    = A
Physics = N
Ctrl = 0
Anim = 101

;---------------------[初期処理]
[State 502, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[変数]
[State 502, 飛行時間]
Type = VarSet
Trigger1 = Time = 0
V = 23
Value = 0

;---------------------[コントロール]
[State 502, CtrlSet]
Type = CtrlSet
Trigger1 = Time = 5
Value = 1

;---------------------[速度]
[State 502, 重力]
Type = Gravity
Trigger1 = Time >= 5

[State 502, 失速]
Type = VelMul
Trigger1 = Time >= 5
X = 0.92

;---------------------[ステート移行]
[State 502, 着地]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

;-------------------------------------------------------------------------
;Soul Fist : L
;-------------------------------------------------------------------------
[Statedef 1000]

;---------------------[ステート移行]
[State 1000, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1001

;-------------------------------------------------------------------------
;Soul Fist
;-------------------------------------------------------------------------
[Statedef 1001]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1000
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 1001, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 1001, 浮いている場合は空中の姿勢へ]
Type = StateTypeSet
TriggerAll = Time = 0
Trigger1 = Pos Y < 0
StateType = A

[State 1001, 使用回数]
Type = VarAdd
TriggerAll = StateType = A
Trigger1 = Time = 0
V = 29
Value = 1

;---------------------[状態変化]
[State 1001, Physics = N]
Type = StateTypeSet
Trigger1 = Var(23) > 0
Physics = N

;---------------------[速度]
[State 1001, VelSet]
Type = VelSet
TriggerAll = StateType = A
Trigger1 = Time = 0
X = -3
Y = -6

[State 1001, 重力]
Type = VelAdd
TriggerAll = StateType = A
Trigger1 = Var(23) <= 0
Trigger1 = AnimElem = 9, < 0
Y = 0.30

[State 1001, Gravity]
Type = Gravity
TriggerAll = StateType = A
Trigger1 = Var(23) <= 0
Trigger1 = AnimElem = 9, >= 0

[State 1001, 失速]
Type = VelMul
TriggerAll = StateType = A
Trigger1 = AnimElem = 9, >= 0
X = 0.92

[State 1001, 失速]
Type = VelMul
TriggerAll = StateType = A
Trigger1 = Var(23) > 0
Trigger1 = AnimElem = 9, < 0
X = 0.85

[State 1001, 失速]
Type = VelMul
TriggerAll = StateType = A
Trigger1 = Var(23) > 0
Y = 0.85

;---------------------[アニメ]
[State 1001, ChangeAnim]
Type = ChangeAnim
TriggerAll = PrevStateNo = 1020
Trigger1 = Time = 0
Value = 1020

[State 1001, ChangeAnim]
Type = ChangeAnim
TriggerAll = StateType = A
Trigger1 = Time = 0
Value = 1001

[State 1001, ChangeAnim]
Type = ChangeAnim
TriggerAll = StateType = A
TriggerAll = PrevStateNo = 1010
Trigger1 = Time = 0
Value = 1011

[State 1001, ChangeAnim]
Type = ChangeAnim
TriggerAll = StateType = A
TriggerAll = PrevStateNo = 1020
Trigger1 = Time = 0
Value = 1021

[State 1001, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

[State 1001, ヘルパー呼出]
Type = Helper
TriggerAll = NumHelper(1004) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 1004
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1004
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07

;----------------------------[コントロール]
[State 1001, CtrlSet]
Type = CtrlSet
TriggerAll = StateType = A
Trigger1 = AnimElem = 10
Value = 1

;----------------------------[攻撃]
[State 1001, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 1001, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = StateType != A
Trigger1 = AnimElem = 8
Trigger2 = StateType = A
Trigger2 = AnimElem = 9
MoveType = I

[State 1001, 前方に余白]
Type = Width
Trigger1 = 1
Player = 10,0

[State 1001, ヘルパー呼出]
Type = Helper
TriggerAll = PrevStateNo = 1000
Trigger1 = AnimElem = 6
HelperType = Normal
Name = "Soul Fist : L"
ID = IfElse(StateType = A,1006,1005)
Pos = IfElse(StateType = A,60,6), IfElse(StateType = A,-54,-56)
PosType = P1
Facing = 1
StateNo = 1005
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.5
Size.YScale = 0.5

[State 1001, ヘルパー呼出]
Type = Helper
TriggerAll = PrevStateNo = 1010
Trigger1 = AnimElem = 6
HelperType = Normal
Name = "Soul Fist : M"
ID = IfElse(StateType = A,1016,1015)
Pos = IfElse(StateType = A,60,6), IfElse(StateType = A,-54,-56)
PosType = P1
Facing = 1
StateNo = 1005
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.5
Size.YScale = 0.5

[State 1001, ヘルパー呼出]
Type = Helper
TriggerAll = PrevStateNo = 1020
Trigger1 = AnimElem = 6
HelperType = Normal
Name = "Soul Fist : H"
ID = IfElse(StateType = A,1026,1025)
Pos = IfElse(StateType = A,35,2), IfElse(StateType = A,-85,-85)
PosType = P1
Facing = 1
StateNo = 1005
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.5
Size.YScale = 0.5

;---------------------[強化カラー]
[State 1001, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [11,12]
Trigger1 = Time <= 20
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1001, 着地へ]
Type = ChangeState
TriggerAll = StateType = A
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

[State 1001, 飛行状態へ]
Type = ChangeState
TriggerAll = Var(23) > 0
Trigger1 = AnimElem = 9
Value = 501

[State 1001, 待機状態へ]
Type = ChangeState
TriggerAll = StateType != A
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : ソウルフィスト
;-------------------------------------------------------------------------
[Statedef 1005]
MoveType= A
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6300
SprPriority = 3

;---------------------[速度]
[State 1005, 弱速度]
Type = VelSet
TriggerAll = IsHelper(1005) || IsHelper(1006)
Trigger1 = Time = 0
X = IfElse(IsHelper(1005),3,3)
Y = IfElse(IsHelper(1005),0,2)

[State 1005, 中速度]
Type = VelSet
TriggerAll = IsHelper(1015) || IsHelper(1016)
Trigger1 = Time = 0
X = IfElse(IsHelper(1015),6,5)
Y = IfElse(IsHelper(1015),0,3)

[State 1005, 強速度]
Type = VelSet
TriggerAll = IsHelper(1025) || IsHelper(1026)
Trigger1 = Time = 0
X = IfElse(IsHelper(1025),6,6)
Y = IfElse(IsHelper(1025),-3,0)

;---------------------[連続技補正]
[State 1005, 補正値計算 : コンボ補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 0
Value = 0.90 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
Persistent = 0
IgNoreHitPause = 1

[State 1005, 補正値計算 : のけぞり復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 3
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
Persistent = 0
IgNoreHitPause = 1

[State 1005, 補正値計算 : 受身復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 4
Value = 0.975 ** (Enemy(Root,Var(57)),GetHitVar(HitCount) - Root,FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 1005, 最低ダメージ保証]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = Root,FVar(0) <= IfElse(Root,Var(20) > 0,0.35,0.20)
FV = 0
Value = IfElse(Root,Var(20) > 0,0.35,0.20)
Persistent = 0
IgNoreHitPause = 1

[State 1005, 攻撃力補正]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 1005, 攻撃力補正]
Type = AttackMulSet
TriggerAll = IsHelper
Trigger1 = Parent,IsHelper(3205)
Value = 0.75 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[当身関係]
[State 1005, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1005, 打撃と投げ無敵]
Type = HitBy
Trigger1 = IsHelper
Value = SCA,NP,SP,HP
Time = -1
IgNoreHitPause = 1

[State 1005, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 1006
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 1005, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

;---------------------[エフェクト]
[State 1005, 光粒子]
Type = Explod
TriggerAll = IsHelper
Trigger1 = Time % 6 = 0
Anim = 6245
ID = 6245
Pos = 0, 0
PosType = P1
BindTime = 1
Vel = -0.5 - Random % 10 * 0.1, 0 + Random % 10 * 0.1
Accel = 0, 0.05
Random = 0, 0
ReMoveTime = -2
Scale = 0.15, 0.15
SprPriority = 3
OwnPal = 1

[State 1005, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 1007
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1007
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1005, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 1009
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1009
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

;---------------------[効果音]
[State 1005, SE : 射出]
Type = PlaySnd
Trigger1 = Time = 0
Value = 1000, 0
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 1005, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Proj.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 1005, カウンターヒット演出]
Type = EnvColor
TriggerAll = IsHelper
TriggerAll = (Root,Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 1005, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = RoundState <= 2
Trigger1 = !MoveContact && !MoveReversed
Attr = A,SP         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAFP      ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Medium   ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 1,Hit    ;Hit,Miss,Dodge
Damage = 85, 15
GetPower = 80, 60
GivePower = 40, 30
PauseTime = 1, 1
Guard.PauseTime = 1, 1
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = -5, -5
HitSound = S1, 8
GuardSound = S1, 101
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(21 * Root,FVar(3))
YAccel = .35
Ground.Velocity = -4, 0
Guard.Velocity = -5
Air.Velocity = -1, -4
AirGuard.Velocity = -2, -4
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 3
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(30 * Root,FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 1005, 消失ステートへ]
Type = ChangeState
Trigger1 = MoveContact || MoveReversed
Trigger2 = FrontEdgeBodyDist <= -50
Trigger3 = Pos Y >= 0
Value = 1006

;-------------------------------------------------------------------------
;HELPER : ソウルフィスト消失
;-------------------------------------------------------------------------
[Statedef 1006]
MoveType= I
Physics = N
VelSet = 0,0
Anim = 6301
SprPriority = 3

;---------------------[当身関係]
[State 1006, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1006, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 1006, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1006, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0

;-------------------------------------------------------------------------
[Statedef 1007]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6302
SprPriority = 2

;Var(5)  = 親ID

[State 1007, 親ID]
Type = VarSet
TriggerAll = IsHelper
Trigger1 = Time = 0
V = 5
Value = Parent,ID

[State 1007, ChangeState]
Type = ChangeState
Trigger1 = Parent,StateNo = 1006
Trigger2 = Parent,StateNo = 1056
Value = 1008

[State 1007, ヘルパー消去]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = PlayerIDExist(Var(5)) = 0
Trigger2 = Parent,StateNo != 1005
Trigger2 = Parent,StateNo != 1055
IgNoreHitPause = 1

[State 1007, ChangeAnim]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Parent,Anim = 6300
Value = Anim
Elem = Parent,AnimElemNo(0)
IgNoreHitPause = 1

[State 1007, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 1007, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 1007, 親に追従]
Type = BindToParent
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0
IgNoreHitPause = 1

;-------------------------------------------------------------------------
[Statedef 1008]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6303
SprPriority = 2

[State 1008, ヘルパー消去]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = PlayerIDExist(Var(5)) = 0
Trigger2 = Parent,StateNo != 1006
Trigger2 = Parent,StateNo != 1056
IgNoreHitPause = 1

[State 1008, ChangeAnim]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Parent,Anim = 6301
Value = Anim
Elem = Parent,AnimElemNo(0)
IgNoreHitPause = 1

[State 1008, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 1008, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 1008, 親に追従]
Type = BindToParent
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0
IgNoreHitPause = 1

;-------------------------------------------------------------------------
[Statedef 1009]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6269
SprPriority = 4

;Var(0)   = 透過値

;Var(5)  = 親ID

[State 1009, 親ID]
Type = VarSet
TriggerAll = IsHelper
Trigger1 = Time = 0
V = 5
Value = Parent,ID

[State 1009, ChangeAnim]
Type = ChangeAnim
TriggerAll = IsHelper
TriggerAll = Root,StateType = A
TriggerAll = Time = 0
Trigger1 = Root,IsHelper(1026) = 0
Value = 6270

[State 1009, ヘルパー消去]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = PlayerIDExist(Var(5)) = 0
Trigger2 = Parent,StateNo != [1005,1006]
Trigger2 = Parent,StateNo != [1055,1056]
Trigger3 = Var(0) >= 256
IgNoreHitPause = 1

[State 1009, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 1009, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 1009, 親に追従]
Type = BindToParent
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0
IgNoreHitPause = 1

[State 1009, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(0) := 192
Trigger2 = Var(0) < 256
Trigger2 = Parent,StateNo != 1005
Trigger2 = Parent,StateNo != 1055
Trigger2 = 1 || Var(0) := Var(0) + 16

[State 1009, AngleDraw]
Type = AngleDraw
TriggerAll = IsHelper
Trigger1 = Parent,IsHelper(1025)
Value = 25
IgNoreHitPause = 1

[State 1009, 透過]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = 256 - Var(0), Var(0)
IgNoreHitPause = 1

;-------------------------------------------------------------------------
;Soul Fist : M
;-------------------------------------------------------------------------
[Statedef 1010]

;---------------------[ステート移行]
[State 1010, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1001

;-------------------------------------------------------------------------
;Soul Fist : H
;-------------------------------------------------------------------------
[Statedef 1020]

;---------------------[ステート移行]
[State 1020, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1001

;-------------------------------------------------------------------------
;Soul Drain
;-------------------------------------------------------------------------
[Statedef 1050]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1050
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 1050, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 1050, 浮いている場合は空中の姿勢へ]
Type = StateTypeSet
TriggerAll = Time = 0
Trigger1 = Pos Y < 0
StateType = A

[State 1050, 使用回数]
Type = VarAdd
TriggerAll = StateType = A
Trigger1 = Time = 0
V = 29
Value = 1

;---------------------[状態変化]
[State 1050, Physics = N]
Type = StateTypeSet
Trigger1 = Var(23) > 0
Physics = N

;---------------------[速度]
[State 1050, VelSet]
Type = VelSet
TriggerAll = StateType = A
Trigger1 = Time = 0
X = -3
Y = -6

[State 1050, 重力]
Type = VelAdd
TriggerAll = StateType = A
Trigger1 = Var(23) <= 0
Trigger1 = AnimElem = 9, < 0
Y = 0.25

[State 1050, Gravity]
Type = Gravity
TriggerAll = StateType = A
Trigger1 = Var(23) <= 0
Trigger1 = AnimElem = 9, >= 0

[State 1050, 失速]
Type = VelMul
TriggerAll = StateType = A
Trigger1 = AnimElem = 9, >= 0
X = 0.92

[State 1050, 失速]
Type = VelMul
TriggerAll = StateType = A
Trigger1 = Var(23) > 0
Trigger1 = AnimElem = 9, < 0
X = 0.85

[State 1050, 失速]
Type = VelMul
TriggerAll = StateType = A
Trigger1 = Var(23) > 0
Y = 0.85

;---------------------[アニメ]
[State 1050, ChangeAnim]
Type = ChangeAnim
TriggerAll = StateType = A
Trigger1 = Time = 0
Value = 1051

[State 1050, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

[State 1050, ヘルパー呼出]
Type = Helper
TriggerAll = NumHelper(1004) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 1004
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1004
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07

;----------------------------[コントロール]
[State 1050, CtrlSet]
Type = CtrlSet
TriggerAll = StateType = A
Trigger1 = AnimElem = 10
Value = 1

;----------------------------[攻撃]
[State 1050, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 1050, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = StateType != A
Trigger1 = AnimElem = 8
Trigger2 = StateType = A
Trigger2 = AnimElem = 9
MoveType = I

[State 1050, 前方に余白]
Type = Width
Trigger1 = 1
Player = 10,0

[State 1050, ヘルパー呼出]
Type = Helper
Trigger1 = AnimElem = 6
HelperType = Normal
Name = "Soul Drain"
ID = IfElse(StateType = A,1056,1055)
Pos = IfElse(StateType = A,60,6), IfElse(StateType = A,-54,-56)
PosType = P1
Facing = 1
StateNo = 1055
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.5
Size.YScale = 0.5

;---------------------[強化カラー]
[State 1050, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [11,12]
Trigger1 = Time <= 20
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1050, 着地へ]
Type = ChangeState
TriggerAll = StateType = A
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

[State 1050, 飛行状態へ]
Type = ChangeState
TriggerAll = Var(23) > 0
Trigger1 = AnimElem = 9
Value = 501

[State 1050, 待機状態へ]
Type = ChangeState
TriggerAll = StateType != A
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : ソウルドレイン
;-------------------------------------------------------------------------
[Statedef 1055]
MoveType= A
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6300
SprPriority = 3

;---------------------[速度]
[State 1055, 速度]
Type = VelSet
TriggerAll = IsHelper(1055) || IsHelper(1056)
Trigger1 = Time = 0
X = IfElse(IsHelper(1055),3,3)
Y = IfElse(IsHelper(1055),0,2)

;---------------------[連続技補正]
[State 1055, 補正値計算 : コンボ補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 0
Value = 0.90 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
Persistent = 0
IgNoreHitPause = 1

[State 1055, 補正値計算 : のけぞり復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 3
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
Persistent = 0
IgNoreHitPause = 1

[State 1055, 補正値計算 : 受身復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 4
Value = 0.975 ** (Enemy(Root,Var(57)),GetHitVar(HitCount) - Root,FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 1055, 最低ダメージ保証]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = Root,FVar(0) <= IfElse(Root,Var(20) > 0,0.35,0.20)
FV = 0
Value = IfElse(Root,Var(20) > 0,0.35,0.20)
Persistent = 0
IgNoreHitPause = 1

[State 1055, 攻撃力補正]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 1055, 攻撃力補正]
Type = AttackMulSet
TriggerAll = IsHelper
Trigger1 = Parent,IsHelper(3205)
Value = 0.75 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[当身関係]
[State 1055, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1055, 打撃と投げ無敵]
Type = HitBy
Trigger1 = IsHelper
Value = SCA,NP,SP,HP
Time = -1
IgNoreHitPause = 1

[State 1055, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 1056
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 1055, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

;---------------------[エフェクト]
[State 1055, 光粒子]
Type = Explod
TriggerAll = IsHelper
Trigger1 = Time % 6 = 0
Anim = 6245
ID = 6245
Pos = 0, 0
PosType = P1
BindTime = 1
Vel = -0.5 - Random % 10 * 0.1, 0 + Random % 10 * 0.1
Accel = 0, 0.05
Random = 0, 0
ReMoveTime = -2
Scale = 0.15, 0.15
SprPriority = 3
OwnPal = 1

[State 1055, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 1007
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1007
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1055, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Effect"
ID = 1009
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1009
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

;---------------------[効果音]
[State 1055, SE : 射出]
Type = PlaySnd
Trigger1 = Time = 0
Value = 1000, 0
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 1055, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Proj.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 1055, カウンターヒット演出]
Type = EnvColor
TriggerAll = IsHelper
TriggerAll = (Root,Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 1055, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = RoundState <= 2
Trigger1 = !MoveContact && !MoveReversed
Attr = A,SP         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAFP      ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Medium   ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 1,Hit    ;Hit,Miss,Dodge
Damage = 85, 15
GetPower = 0, 0
GivePower = 0, 0
PauseTime = 1, 1
Guard.PauseTime = 1, 1
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = -5, -5
HitSound = S1, 8
GuardSound = S1, 101
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(21 * Root,FVar(3))
YAccel = .35
Ground.Velocity = -4, 0
Guard.Velocity = -5
Air.Velocity = -1, -4
AirGuard.Velocity = -2, -4
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 3
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(30 * Root,FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 1055, 消失ステートへ]
Type = ChangeState
Trigger1 = MoveContact || MoveReversed
Trigger2 = FrontEdgeBodyDist <= -50
Trigger3 = Pos Y >= 0
Value = 1056

;-------------------------------------------------------------------------
;HELPER : ソウルドレイン消失
;-------------------------------------------------------------------------
[Statedef 1056]
MoveType= I
Physics = N
VelSet = 0,0
Anim = 6301
SprPriority = 3

;---------------------[当身関係]
[State 1056, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1056, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 1056, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 1056, ヘルパー呼出]
Type = Helper
TriggerAll = NumTarget
TriggerAll = Target,IsHelper = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Helper"
ID = 1057
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1057
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

;---------------------[パワーゲージ]
[State 1056, ゲージ増加]
Type = PowerAdd
TriggerAll = NumTarget
TriggerAll = Target,IsHelper = 0
Trigger1 = Time = 0
Value = IfElse(Target,Power >= 300,300,Target,Power)

[State 1056, 掴んだ相手のゲージ吸収]
Type = TargetPowerAdd
TriggerAll = NumTarget
TriggerAll = Target,IsHelper = 0
Trigger1 = Time = 0
Value = -300

;---------------------[ステート移行]
[State 1056, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0

;-------------------------------------------------------------------------
;HELPER : 吸収したゲージのソウルエフェクト
;-------------------------------------------------------------------------
[Statedef 1057]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000

[State 1057, SE]
Type = PlaySnd
TriggerAll = IsHelper
Trigger1 = Time = 0
Value = 1050, 0

[State 1057, ヘルパー呼出]
Type = Helper
TriggerAll = NumEnemy
TriggerAll = Parent,NumTarget
TriggerAll = Enemy(0),MoveType = H
TriggerAll = Enemy(0),StateNo != [120,159]
Trigger1 = Time = 0
HelperType = Normal
Name = "P2soul"
ID = 1058
Pos = Floor((Enemy(0),Pos X - Pos X) * Facing), Floor((Enemy(0),Pos Y + Enemy(0),Const(Size.Mid.Pos.Y)) - Pos Y)
PosType = P1
Facing = 1
StateNo = 1058
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1057, ヘルパー呼出]
Type = Helper
TriggerAll = NumEnemy
TriggerAll = Parent,NumTarget
TriggerAll = Enemy(0),MoveType = H
TriggerAll = Enemy(0),StateNo != [120,159]
Trigger1 = Time = 0
HelperType = Normal
Name = "P2soul"
ID = 1058
Pos = Floor((Enemy(0),Pos X - Pos X) * Facing), Floor((Enemy(0),Pos Y + Enemy(0),Const(Size.Mid.Pos.Y)) - Pos Y)
PosType = P1
Facing = 1
StateNo = 1058
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1057, ヘルパー呼出]
Type = Helper
TriggerAll = NumEnemy
TriggerAll = Parent,NumTarget
TriggerAll = Enemy(0),MoveType = H
TriggerAll = Enemy(0),StateNo != [120,159]
Trigger1 = Time = 0
HelperType = Normal
Name = "P2soul"
ID = 1058
Pos = Floor((Enemy(0),Pos X - Pos X) * Facing), Floor((Enemy(0),Pos Y + Enemy(0),Const(Size.Mid.Pos.Y)) - Pos Y)
PosType = P1
Facing = 1
StateNo = 1058
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1057, ヘルパー呼出]
Type = Helper
TriggerAll = NumEnemy >= 2
TriggerAll = Parent,NumTarget
TriggerAll = Enemy(1),MoveType = H
TriggerAll = Enemy(1),StateNo != [120,159]
Trigger1 = Time = 0
HelperType = Normal
Name = "P4soul"
ID = 1059
Pos = Floor((Enemy(1),Pos X - Pos X) * Facing), Floor((Enemy(1),Pos Y + Enemy(1),Const(Size.Mid.Pos.Y)) - Pos Y)
PosType = P1
Facing = 1
StateNo = 1058
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1057, ヘルパー呼出]
Type = Helper
TriggerAll = NumEnemy >= 2
TriggerAll = Parent,NumTarget
TriggerAll = Enemy(1),MoveType = H
TriggerAll = Enemy(1),StateNo != [120,159]
Trigger1 = Time = 0
HelperType = Normal
Name = "P4soul"
ID = 1059
Pos = Floor((Enemy(1),Pos X - Pos X) * Facing), Floor((Enemy(1),Pos Y + Enemy(1),Const(Size.Mid.Pos.Y)) - Pos Y)
PosType = P1
Facing = 1
StateNo = 1058
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1057, ヘルパー呼出]
Type = Helper
TriggerAll = NumEnemy >= 2
TriggerAll = Parent,NumTarget
TriggerAll = Enemy(1),MoveType = H
TriggerAll = Enemy(1),StateNo != [120,159]
Trigger1 = Time = 0
HelperType = Normal
Name = "P4soul"
ID = 1059
Pos = Floor((Enemy(1),Pos X - Pos X) * Facing), Floor((Enemy(1),Pos Y + Enemy(1),Const(Size.Mid.Pos.Y)) - Pos Y)
PosType = P1
Facing = 1
StateNo = 1058
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.5
Size.YScale = 0.5

[State 1057, 消失]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Time
Value = 10000
IgNoreHitPause = 1

;-------------------------------------------------------------------------
;HELPER : ソウル
;-------------------------------------------------------------------------
[Statedef 1058]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000
SprPriority = 0

;Var(0)  = 乱数

[State 1058, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1058, 影を不可視化]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
IgNoreHitPause = 1

[State 1058, VelAdd]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Time >= 15
Trigger1 = RootDist Y < 50
Trigger1 = Vel Y >= -5
Y = -0.8

[State 1058, VelAdd]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Time >= 15
Trigger1 = RootDist Y > 50
Trigger1 = Vel Y <= 5
Y = 0.8

[State 1058, VelAdd]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Time >= 15
Trigger1 = RootDist X >= 0
X = 0.5

[State 1058, VelAdd]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Time >= 15
Trigger1 = RootDist X <= 0
X = -0.5

[State 1058, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = -10 + ((Random % 200) * 0.1)
Y = -10 + ((Random % 200) * 0.1)

[State 1058, VarRandom]
Type = VarRandom
Trigger1 = Time = 0
V = 0
Range = -3,3

[State 1058, Effect]
Type = Explod
Trigger1 = 1
Anim = 6247
ID = 6247
Pos = 0, 0
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.25, 0.25
SprPriority = Var(0)
OwnPal = 1

[State 1058, 消失]
Type = ChangeState
TriggerAll = IsHelper
TriggerAll = Time >= 25
Trigger1 = RootDist X = [-15,15]
Trigger1 = RootDist Y = [0,80]
Trigger2 = Time >= 200
Value = 1059
IgNoreHitPause = 1

;-------------------------------------------------------------------------
[Statedef 1059]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000
SprPriority = 0

[State 1059, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1059, 影を不可視化]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
IgNoreHitPause = 1

[State 1059, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 1050, 1 + (Random % 2)

[State 1059, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 6321
ID = 6321
Pos = 0, 0
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.1, 0.1
SprPriority = 10
OwnPal = 1

[State 1059, 消失]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Time
Value = 10000
IgNoreHitPause = 1

;-------------------------------------------------------------------------
;Shadow Blade : L
;-------------------------------------------------------------------------
[Statedef 1100]

;---------------------[ステート移行]
[State 1100, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1101

;-------------------------------------------------------------------------
;Shadow Blade
;-------------------------------------------------------------------------
[Statedef 1101]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1100
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[連続技補正]
[State 1101, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.90 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
IgNoreHitPause = 1

[State 1101, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.20)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.20)
IgNoreHitPause = 1

;---------------------[エフェクト]
[State 1101, Effect : ジャンプ]
Type = Explod
TriggerAll = StateType != A
Trigger1 = AnimElem = 4
Anim = 7000
ID = 7000
Pos = 0, Ceil(Pos Y)
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 0.75, 0.75
SprPriority = -2
OwnPal = 1

[State 1101, 残像]
Type = AfterImage
Trigger1 = Time = 0
Time = 2
Length = 12
PalBright = 0,0,30
PalContrast = 120,80,255
PalPostBright = 0,0,0
PalAdd = 0,0,0
PalMul = 1,1,1
TimeGap = 1
FrameGap = 2
Trans = Add1
IgNoreHitPause = 1

[State 1101, AfterImageTime]
Type = AfterImageTime
Trigger1 = Vel Y < -1
Time = 2
IgNoreHitPause = 1

;---------------------[初期処理]
[State 1101, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 1101, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

[State 1101, 空中の姿勢へ]
Type = StateTypeSet
Trigger1 = Time = 0
Trigger1 = Pos Y < 0
Trigger2 = AnimElem = 4
StateType = A

[State 1101, 使用回数]
Type = VarAdd
TriggerAll = StateType = A
Trigger1 = Time = 0
V = 29
Value = 1

[State 1101, 飛行制限時間の初期化]
Type = VarSet
TriggerAll = StateType = A
Trigger1 = Time = 0
V = 23
Value = 0
IgNoreHitPause = 1

;---------------------[速度]
[State 1101, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 5
Y = -7

[State 1101, VelSet]
Type = VelSet
TriggerAll = PrevStateNo = 1110
Trigger1 = AnimElem = 4
X = 6
Y = -11

[State 1101, VelSet]
Type = VelSet
TriggerAll = PrevStateNo = 1120
Trigger1 = AnimElem = 4
X = 12
Y = -13

[State 1101, VelMul];X-Factor, Lv1
Type = VelMul
TriggerAll = Var(21) = 1
Trigger1 = AnimElem = 4
X = 1.20
Y = 1.20

[State 1101, VelMul];X-Factor, Lv2
Type = VelMul
TriggerAll = Var(21) = 2
Trigger1 = AnimElem = 4
X = 1.325
Y = 1.325

[State 1101, VelMul];X-Factor, Lv3
Type = VelMul
TriggerAll = Var(21) >= 3
Trigger1 = AnimElem = 4
X = 1.45
Y = 1.45

[State 1101, 重力]
Type = VelAdd
Trigger1 = StateType = A
Y = 0.50

[State 1101, 重力];X-Factor, Lv1
Type = VelAdd
TriggerAll = Var(21) = 1
Trigger1 = StateType = A
Y = 0.10

[State 1101, 重力];X-Factor, Lv2
Type = VelAdd
TriggerAll = Var(21) = 2
Trigger1 = StateType = A
Y = 0.1625

[State 1101, 重力];X-Factor, Lv3
Type = VelAdd
TriggerAll = Var(21) >= 3
Trigger1 = StateType = A
Y = 0.225

[State 1101, Vel]
type=velmul
trigger1= vel y<0
x=.95

[State 1101, Vel]
type=velset
trigger1= anim=1101
x=0

;---------------------[強化カラー]
[State 1101, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [7,12]
Trigger1 = Time <= 15
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[効果音]
[State 1101, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 40, 1
Persistent = 0
IgNoreHitPause = 1

;---------------------[アニメ]
[State 1101, ChangeAnim]
Type = ChangeAnim
TriggerAll = PrevStateNo = 1110
Trigger1 = Time = 0
Value = 1110

[State 1101, ChangeAnim]
Type = ChangeAnim
TriggerAll = PrevStateNo = 1120
Trigger1 = Time = 0
Value = 1120

[State 1101, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

[State 1101, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 1101
Trigger1 = AnimElemTime(4) > 0
Trigger1 = Vel Y > -1
Value = 1101

;----------------------------[攻撃]
[State 1101, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 1101, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = Anim = 1101
MoveType = I

[State 1101, VarAdd]
Type = VarAdd
Trigger1 = MoveContact = 1 || MoveReversed = 1
V = 5
Value = 1

[State 1101, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = PrevStateNo = 1100
TriggerAll = StateType != A
Trigger1 = !MoveContact && !MoveReversed
Attr = S,SA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 80, 25
GetPower = 80, 60
GivePower = 40, 30
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -45
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High   ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(15 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(15 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(15 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 15
Guard.HitTime = 15
Guard.CtrlTime = 15
AirGuard.HitTime = 15
AirGuard.CtrlTime = 15
Down.HitTime = Floor(15 * FVar(3))
YAccel = .35
Ground.Velocity = -1, -10
Guard.Velocity = -2
Air.Velocity = -1, -10
AirGuard.Velocity = -2, -2
Down.Velocity = -1, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(40 * FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 1101, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = PrevStateNo = 1100
TriggerAll = StateType = A
Trigger1 = !MoveContact && !MoveReversed
Trigger1 = AnimElemTime(4) >= 0
Attr = A,SA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 80, 25
GetPower = 80, 60
GivePower = 40, 30
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -65
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High   ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(15 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(15 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(15 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 15
Guard.HitTime = 15
Guard.CtrlTime = 15
AirGuard.HitTime = 15
AirGuard.CtrlTime = 15
Down.HitTime = Floor(15 * FVar(3))
YAccel = .35
Ground.Velocity = -1, -10
Guard.Velocity = -2
Air.Velocity = -1, -10
AirGuard.Velocity = -2, -2
Down.Velocity = -1, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(40 * FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 1101, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = PrevStateNo = 1110
TriggerAll = StateType != A
TriggerAll = Var(5) < 3
Trigger1 = Time % 3 = 0
Attr = S,SA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 35, 10
GetPower = 30, 20
GivePower = 15, 10
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -45
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High   ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 16
Guard.HitTime = 16
Guard.CtrlTime = 16
AirGuard.HitTime = 16
AirGuard.CtrlTime = 16
Down.HitTime = Floor(16 * FVar(3))
YAccel = .35
Ground.Velocity = -1, -10
Guard.Velocity = -2
Air.Velocity = -1, -10
AirGuard.Velocity = -2, -2
Down.Velocity = -1, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(45 * FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 1101, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = PrevStateNo = 1110
TriggerAll = StateType = A
TriggerAll = Var(5) < 3
Trigger1 = Time % 3 = 0
Trigger1 = AnimElemTime(4) >= 0
Attr = A,SA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 35, 10
GetPower = 30, 20
GivePower = 15, 10
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -65
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High   ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 16
Guard.HitTime = 16
Guard.CtrlTime = 16
AirGuard.HitTime = 16
AirGuard.CtrlTime = 16
Down.HitTime = Floor(16 * FVar(3))
YAccel = .35
Ground.Velocity = -1, -10
Guard.Velocity = -2
Air.Velocity = -1, -10
AirGuard.Velocity = -2, -2
Down.Velocity = -1, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(45 * FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 1101, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = PrevStateNo = 1120
TriggerAll = StateType != A
TriggerAll = Var(5) < 5
Trigger1 = Time % 2 = 0
Attr = S,SA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 28, 9
GetPower = 30, 20
GivePower = 15, 10
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -45
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High   ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(18 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(18 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(18 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 18
Guard.HitTime = 18
Guard.CtrlTime = 18
AirGuard.HitTime = 18
AirGuard.CtrlTime = 18
Down.HitTime = Floor(18 * FVar(3))
YAccel = .35
Ground.Velocity = -1, -10
Guard.Velocity = -2
Air.Velocity = -1, -10
AirGuard.Velocity = -2, -2
Down.Velocity = -1, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(50 * FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 1101, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = PrevStateNo = 1120
TriggerAll = StateType = A
TriggerAll = Var(5) < 5
Trigger1 = Time % 2 = 0
Trigger1 = AnimElemTime(4) >= 0
Attr = A,SA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 28, 9
GetPower = 20, 15
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -65
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High   ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(18 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(18 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(18 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 18
Guard.HitTime = 18
Guard.CtrlTime = 18
AirGuard.HitTime = 18
AirGuard.CtrlTime = 18
Down.HitTime = Floor(18 * FVar(3))
YAccel = .35
Ground.Velocity = -1, -10
Guard.Velocity = -2
Air.Velocity = -1, -10
AirGuard.Velocity = -2, -2
Down.Velocity = -1, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(50 * FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 1101, 着地へ]
Type = ChangeState
TriggerAll = StateType = A
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 1102

;---------------------------------------------------------------------------
; 着地
[Statedef 1102]
Type    = S
Physics = S
Ctrl = 0
Anim = 1102

[State 1102, 1]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 1102, 2]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 1102, 3]
Type = CtrlSet
Trigger1 = PalNo = [7,12]
Value = 1

[State 1102, SE : 着地音]
Type = PlaySnd
Trigger1 = Time = 0
Value = 52, 0

[State 1102, Effect : 着地]
Type = Explod
Trigger1 = Time = 0
Anim = 7001
ID = 7001
Pos = 0,0
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 0.75, 0.75
SprPriority = -2
OwnPal = 1

[State 1102, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;Shadow Blade : M
;-------------------------------------------------------------------------
[Statedef 1110]

;---------------------[ステート移行]
[State 1110, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1101

;-------------------------------------------------------------------------
;Shadow Blade : H
;-------------------------------------------------------------------------
[Statedef 1120]

;---------------------[ステート移行]
[State 1120, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1101

;-------------------------------------------------------------------------
;Vector Drain : L
;-------------------------------------------------------------------------
[Statedef 1200]

;---------------------[ステート移行]
[State 1200, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1201

;-------------------------------------------------------------------------
;Vector Drain
;-------------------------------------------------------------------------
[Statedef 1201]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1200
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 1201, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 1201, VarSet : コマンド判定・弱]
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

[State 1201, VarSet : コマンド判定・中]
Type = VarSet
TriggerAll = PrevStateNo = 1210
Trigger1 = Time = 0
V = 5
Value = 1

[State 1201, VarSet : コマンド判定・強]
Type = VarSet
TriggerAll = PrevStateNo = 1220
Trigger1 = Time = 0
V = 5
Value = 2

[State 1201, ChangeAnim]
Type = ChangeAnim
TriggerAll = PrevStateNo = 1210
Trigger1 = Time = 0
Value = 1210

[State 1201, ChangeAnim]
Type = ChangeAnim
TriggerAll = PrevStateNo = 1220
Trigger1 = Time = 0
Value = 1220

[State 1201, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[攻撃]
[State 1201, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 1201, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 3
Trigger2 = PrevStateNo = 1220
Trigger2 = AnimElem = 2
MoveType = I

[State 1201, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
TriggerAll = Enemy(Var(57)),StateNo != [30,49]
Trigger1 = !MoveContact && !MoveReversed
Attr = S,ST         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = M-        ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
Priority = 2,Miss   ;Hit,Miss,Dodge
SparkNo = -1
Ground.SlideTime = 20
Ground.HitTime = 20
Air.HitTime = 20
YAccel = .35
SprPriority = 3
P1Facing = 1
P2Facing = 1
Guard.Dist = 0
Fall = 1
Fall.Recover = 0
Fall.Damage = 0
ID = 1000
NoChainID = 9999
NumHits = 0

[State 1201, ヒット定義]
Type = HitDef
TriggerAll = PalNo = [9,12]
TriggerAll = RoundState <= 2
Trigger1 = !MoveContact && !MoveReversed
Attr = S,ST         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MA        ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
Priority = 2,Miss   ;Hit,Miss,Dodge
SparkNo = -1
Ground.SlideTime = 20
Ground.HitTime = 20
Air.HitTime = 20
YAccel = .35
SprPriority = 3
P1Facing = 1
P2Facing = 1
Guard.Dist = 0
Fall = 1
Fall.Recover = 0
Fall.Damage = 0
ID = 1000
NoChainID = 9999
NumHits = 0

;---------------------[強化カラー]
[State 1201, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [7,12]
Trigger1 = Time <= 10
Trigger2 = PalNo = [11,12]
Trigger2 = Time <= 20
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[相手制御]
[State 1201, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(1000)
TriggerAll = Target(1000),IsHelper = 0
Trigger1 = MoveHit
Value = 1221
ID = 1000
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1201, 投げ成立ステートへ]
Type = ChangeState
TriggerAll = NumTarget(1000)
Trigger1 = Target(1000),StateNo = 1221
Trigger1 = MoveHit
Value = 1211
Persistent = 0
IgNoreHitPause = 1

[State 1201, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;Vector Drain : M
;-------------------------------------------------------------------------
[Statedef 1210]

;---------------------[ステート移行]
[State 1210, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1201

;-------------------------------------------------------------------------
;ベクタードレイン : 投げ成立
;-------------------------------------------------------------------------
[Statedef 1211]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1211
PowerAdd = 0

;---------------------[例外処理]
[State 1211, 相手がいない場合は退去]
Type = ChangeState
Trigger1 = NumTarget(1000) = 0
Value = (Pos Y < 0) * 51
Ctrl = 1

;---------------------[無敵]
[State 1211, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;---------------------[演出]
[State 1211, 画面端に余白を作る]
Type = Width
Trigger1 = 1
Edge = 30,0

[State 1211, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0

;---------------------[サウンド]
[State 1211, SE : 掴み]
Type = PlaySnd
Trigger1 = Time = 0
Value = 810, 0

;---------------------[相手制御]
[State 1211, Bind 1]
type=targetbind
trigger1= animelemtime(1)>=0 && animelemtime(2)<0
pos=59,-71
[State 1211, Bind 2]
type=targetbind
trigger1= animelemtime(2)>=0 && animelemtime(3)<0
pos=64,-76
[State 1211, Bind 3]
type=targetbind
trigger1= animelemtime(3)>=0
pos=60,-76

[State 1211, 上昇へ]
Type = ChangeState
trigger1= !animtime
value=1212

;-------------------------------------------------------------------------
;上昇
;-------------------------------------------------------------------------
[Statedef 1212]
Type    = A
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1212
PowerAdd = 0

;---------------------[無敵]
[State 1212, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;---------------------[演出]
[State 1212, 画面端に余白を作る]
Type = Width
Trigger1 = 1
Edge = 30,0

[State 1212, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0

;---------------------[速度]
[State 1212, Vel]
type=velmul
trigger1= vel x
x=.97

[State 1212, Vel]
type=velset
Trigger1 = Time = 0
x=0
y=-5

[State 1212, Vel]
type=velmul
trigger1= 1
y=.97

;---------------------[エフェクト]
[State 1211, jet]
type=helper
trigger1= !numhelper(6020)
helpertype=normal
stateno=6026
ID=6020
name="Jets"
postype=p1
ownpal=1

[State 1211, Dust]
type=explod
Trigger1 = Time = 0
anim=7000
ID=7000
sprpriority=-2
postype=p1
pos=-54,-ceil(pos y)
scale=.5,.5
ownpal=1
pausemovetime=-1
supermovetime=-1

;---------------------[相手制御]
[State 1212, Bind]
type=targetbind
trigger1= 1
pos=42,-81

[State 1212, throw]
Type = TargetState
Trigger1 = Time = 0
Value = 1222

[State 1212, 下降へ]
Type = ChangeState
Trigger1 = Time = 75
Value = 1213

;-------------------------------------------------------------------------
;下降
;-------------------------------------------------------------------------
[Statedef 1213]
Type    = A
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1213
PowerAdd = 0

;---------------------[無敵]
[State 1213, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;---------------------[演出]
[State 1213, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0

;---------------------[速度]
[State 1213, Vel]
type=velset
Trigger1 = Time = 0
x=-10
y=-14

[State 1213, Vel]
type=VelMul
trigger1= 1
X=.92

[State 1213, Vel]
type=velset
Trigger1 = AnimElemTime(6) = 0
x=0

[State 1213, Vel]
type=veladd
trigger1= 1
y=.75

;---------------------[サウンド]
[State 1213, SE : 放り投げ]
Type = PlaySnd
Trigger1 = AnimElem = 4 || AnimElem = 6 || AnimElem = 8
Value = 0, 3
Channel = 1

;---------------------[エフェクト]
[State 1213, Effect]
Type = Explod
Trigger1 = AnimElem = 6
Anim = 6310
ID = 6310
Pos = 0, -70
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.5, 0.9
SprPriority = 4
OwnPal = 1

;---------------------[相手制御]
[State 1213, Bind 1]
type=targetbind
trigger1= animelemtime(1)>=0 && animelemtime(2)<0
pos=42,-81
[State 1213, Bind 2]
type=targetbind
trigger1= animelemtime(2)>=0 && animelemtime(3)<0
pos=25,-95
[State 1213, Bind 3]
type=targetbind
trigger1= animelemtime(3)>=0 && animelemtime(4)<0
pos=2,-98
[State 1213, Bind 4]
type=targetbind
trigger1= animelemtime(4)>=0 && animelemtime(5)<0
pos=-23,-90
[State 1213, Bind 5]
type=targetbind
trigger1= animelemtime(5)>=0 && animelemtime(6)<0
pos=-37,-74
[State 1213, Bind 6]
type=targetbind
trigger1= animelemtime(6)>=0 && animelemtime(7)<0
trigger2= animelemtime(9)>=4
pos=2,-38
[State 1213, Bind 7]
type=targetbind
trigger1= animelemtime(7)>=0 && animelemtime(8)<0
pos=48,-41
[State 1213, Bind 8]
type=targetbind
trigger1= animelemtime(8)>=0 && animelemtime(9)<0
pos=2,-44
[State 1213, Bind 9]
type=targetbind
trigger1= animelemtime(9)>=0 && animelemtime(9)<4
pos=-46,-41

[State 1213, 掴んだ相手のステート変更]
Type = TargetState
Trigger1 = Time = 0
Value = 1223

[State 1213, 着地～飛び退きへ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -Ceil(Vel Y)
Value = 1215

;-------------------------------------------------------------------------
;着地～飛び退き
;-------------------------------------------------------------------------
[Statedef 1215]
Type    = C
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1215
PowerAdd = 0

;---------------------[無敵]
[State 1215, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;---------------------[演出]
[State 1215, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0

;---------------------[移動]
[State 1215, Pos]
type=posset
trigger1= animelemtime(2)<0
y=0

;---------------------[速度]
[State 1215, Vel]
type=velset
trigger1= animelemtime(2)<0
x=0
y=0

[State 1215, Vel]
type=velset
trigger1= animelem=2
x=-2
y=-7

;---------------------[ステートタイプ]
[State 1215, Type]
type=statetypeset
trigger1= animelemtime(2)>=0
statetype=A
physics=A

;---------------------[演出]
[State 1215, shake]
type=envshake
trigger1= !time
time=18
freq=120
ampl=6

;---------------------[サウンド]
[State 1215, Snd]
type=playsnd
trigger1= !time
value=5100,0

;---------------------[エフェクト]
[State 1215, Dust]
type=explod
trigger1= !time
anim=7010
ID=7010
sprpriority=-2
postype=p2
pos=0,0
ownpal=1
scale=.75,.75

;---------------------[相手制御]
[State 1215, Bind 1]
type=targetbind
trigger1= animelemtime(1)>=0 && animelemtime(2)<0
pos=48,0

[State 1215, ヒット数を増やす]
Type = HitAdd
Trigger1 = Time = 0
Value = 1

[State 1215, ゲージ増加]
Type = PowerAdd
Trigger1 = Time = 0
Value = 80

[State 1215, 掴んだ相手のゲージ増加]
Type = TargetPowerAdd
Trigger1 = Time = 0
Value = 40
ID = 1000

[State 1215, 掴んだ相手のライフ減少]
Type = TargetLifeAdd
TriggerAll = Var(5) = 0
Trigger1 = Time = 0
Value = -Floor(120 * Const(Data.Attack) / 100 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(0) * FVar(2) * FVar(1))
ID = 1000

[State 1215, 掴んだ相手のライフ減少]
Type = TargetLifeAdd
TriggerAll = Var(5) = 1
Trigger1 = Time = 0
Value = -Floor(150 * Const(Data.Attack) / 100 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(0) * FVar(2) * FVar(1))
ID = 1000

[State 1215, 掴んだ相手のライフ減少]
Type = TargetLifeAdd
TriggerAll = Var(5) = 2
Trigger1 = Time = 0
Value = -Floor(170 * Const(Data.Attack) / 100 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(0) * FVar(2) * FVar(1))
ID = 1000

[State 1215, 掴んだ相手のステート変更]
Type = TargetState
Trigger1 = Time = 0
Value = 1225
ID = 1000

;---------------------[ステート移行]
[State 1215, 着地へ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

;-------------------------------------------------------------------------
;Vector Drain : H
;-------------------------------------------------------------------------
[Statedef 1220]

;---------------------[ステート移行]
[State 1220, 技実行]
Type = ChangeState
Trigger1 = 1
Value = 1201

;-------------------------------------------------------------------------
;ENEMY : 掴まれ
;-------------------------------------------------------------------------
[Statedef 1221]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
PowerAdd = 0

;---------------------[例外処理]
[State 1221, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 1221, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 1221, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 1221

;---------------------[演出]
[State 1221, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1221, ステート返還]
Type = SelfState
Trigger1 = !GetHitVar(IsBound)
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : 掴まれ2
;-------------------------------------------------------------------------
[Statedef 1222]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
PowerAdd = 0

;---------------------[例外処理]
[State 1222, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 1222, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 1222, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 1222

;---------------------[演出]
[State 1222, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1222, ステート返還]
Type = SelfState
Trigger1 = !GetHitVar(IsBound)
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : 投げられ
;-------------------------------------------------------------------------
[Statedef 1223]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0

;---------------------[例外処理]
[State 1223, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 1223, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 1223, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 1223

[State 1223, spr]
type=sprpriority
trigger1= (animelemtime(6)>=0 && animelemtime(7)<0) || animelemtime(8)>=8
value=2

[State 1223, spr]
type=sprpriority
trigger1= (animelemtime(6)<0 || animelemtime(7)>=0) && animelemtime(8)<8
value=0

;---------------------[演出]
[State 1223, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1223, ステート返還]
Type = SelfState
Trigger1 = !GetHitVar(IsBound)
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : 放られ
;-------------------------------------------------------------------------
[Statedef 1225]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0
SprPriority = 0

;---------------------[例外処理]
[State 1225, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 1225, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[速度]
[State 1225, 吹っ飛び速度]
Type = VelSet
Trigger1 = AnimElemTime(2) = 0
X = -2
Y = -6

;---------------------[重力]
[State 1225, 重力]
Type = VelAdd
Trigger1 = AnimElemTime(2) >= 0
Y = 0.45

;---------------------[演出]
[State 1225, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 1225, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[アニメ]
[State 1225, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 1225

[State 1225, Turn]
Type = Turn
TriggerAll = AnimElemTime(2) >= 0
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -10
Persistent=0

;---------------------[ステート移行]
[State 1225, ダウンステートへ]
Type = ChangeState
TriggerAll = AnimElemTime(2) >= 0
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -10
Value = 55100

;-------------------------------------------------------------------------
;Shadow Servant(強化カラー)
;-------------------------------------------------------------------------
[Statedef 1900]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 1900
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 1900, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[ヘルパー]
[State 1900, ヘルパー呼出]
Type = Helper
Trigger1 = AnimElem = 4
HelperType = Normal
Name = "bat"
ID = 6099
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6101
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

;---------------------[無敵]
[State 1900, 無敵]
Type = NotHitBy
Trigger1 = Time <= 29
Trigger2 = PalNo = [11,12]
Trigger2 = Time <= 59
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[攻撃]
[State 1900, ヘルパー呼出]
Type = Helper
Trigger1 = AnimElem = 8
HelperType = Normal
Name = "Helper"
ID = 1904
Pos = 50, 0
PosType = P1
Facing = 1
StateNo = 1904
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0

;---------------------[ステート移行]
[State 1900, 着地へ]
Type = ChangeState
TriggerAll = StateType = A
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

[State 1900, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = (StateType = A) * 51
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : シャドウサーヴァント親(強化カラー)
;-------------------------------------------------------------------------
[Statedef 1904]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000

;---------------------[初期処理]
[State 1904, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 1904, 画面内に居座るように]
Type = PosAdd
TriggerAll = IsHelper
TriggerAll = Time = 0
Trigger1 = FrontEdgeBodyDist <= 0
X = FrontEdgeBodyDist
IgNoreHitPause = 1

[State 1904, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3100, 0

;---------------------[無敵]
[State 1904, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1904, 不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
Flag2 = Invisible
IgNoreHitPause = 1

;---------------------[連続技補正]
[State 1904, 補正値計算 : コンボ補正]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = NumHelper(1905)
Trigger1 = Helper(1905),MoveHit
Trigger2 = NumHelper(1906)
Trigger2 = Helper(1906),MoveHit
Trigger3 = NumHelper(1907)
Trigger3 = Helper(1907),MoveHit
Trigger4 = NumHelper(1908)
Trigger4 = Helper(1908),MoveHit
Trigger5 = NumHelper(1909)
Trigger5 = Helper(1909),MoveHit
FV = 0
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
IgNoreHitPause = 1

[State 1904, 補正値計算 : のけぞり復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = NumHelper(1905)
Trigger1 = Helper(1905),MoveHit
Trigger2 = NumHelper(1906)
Trigger2 = Helper(1906),MoveHit
Trigger3 = NumHelper(1907)
Trigger3 = Helper(1907),MoveHit
Trigger4 = NumHelper(1908)
Trigger4 = Helper(1908),MoveHit
Trigger5 = NumHelper(1909)
Trigger5 = Helper(1909),MoveHit
FV = 3
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
IgNoreHitPause = 1

[State 1904, 補正値計算 : 受身復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = NumHelper(1905)
Trigger1 = Helper(1905),MoveHit
Trigger2 = NumHelper(1906)
Trigger2 = Helper(1906),MoveHit
Trigger3 = NumHelper(1907)
Trigger3 = Helper(1907),MoveHit
Trigger4 = NumHelper(1908)
Trigger4 = Helper(1908),MoveHit
Trigger5 = NumHelper(1909)
Trigger5 = Helper(1909),MoveHit
FV = 4
Value = 0.975 ** (Enemy(Root,Var(57)),GetHitVar(HitCount) - Root,FVar(6))
IgNoreHitPause = 1

[State 1904, 最低ダメージ保証]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = Root,FVar(0) <= 0.50
Trigger1 = NumHelper(1905)
Trigger1 = Helper(1905),MoveHit
Trigger2 = NumHelper(1906)
Trigger2 = Helper(1906),MoveHit
Trigger3 = NumHelper(1907)
Trigger3 = Helper(1907),MoveHit
Trigger4 = NumHelper(1908)
Trigger4 = Helper(1908),MoveHit
Trigger5 = NumHelper(1909)
Trigger5 = Helper(1909),MoveHit
FV = 0
Value = 0.50
IgNoreHitPause = 1

[State 1904, ヘルパー呼出]
Type = Helper
Trigger1 = Time % 5 = 0
HelperType = Normal
Name = "Shadow Servant"
ID = 1905 + Floor((Time + 1) / 5)
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 1905
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.83
Size.YScale = 1.07

[State 1904, PosAdd]
Type = PosAdd
Trigger1 = Time % 5 = 0
X = 50

[State 1904, 画面内に居座るように];強化カラー
Type = PosAdd
TriggerAll = IsHelper
TriggerAll = Root,PalNo = [9,12]
Trigger1 = FrontEdgeBodyDist <= 0
X = FrontEdgeBodyDist
IgNoreHitPause = 1

[State 1904]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Time = 20
Value = 10000

;-------------------------------------------------------------------------
;HELPER : シャドウサーヴァント(強化カラー)
;-------------------------------------------------------------------------
[Statedef 1905]
MoveType= A
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6315
SprPriority = 3

;Var(10) = 連打認識

;---------------------[攻撃力補正]
[State 1905, 攻撃力補正]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[当身関係]
[State 1905, 一部攻撃以外無敵]
Type = HitBy
Trigger1 = IsHelper
Value = SCA,HP
Time = 1
IgNoreHitPause = 1

[State 1905, 無敵]
Type = NotHitBy
TriggerAll = IsHelper
Trigger1 = Root,PalNo = [11,12]
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 1905, 飛び道具消失へ]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 3106
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 1905, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 1905, PalFx]
Type = PalFx
Trigger1 = 1
Time = 1
Add = 128,128,128
Mul = 256,256,256
InvertAll = 1
Color = 0
IgNoreHitPause = 1

[State 1905, 透過]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = 192, 192
IgNoreHitPause = 1

[State 1905, カウンターヒット演出]
Type = EnvColor
TriggerAll = IsHelper
TriggerAll = (Root,Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

;---------------------[移動]
[State 1905, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 1905, VelSet]
Type = VelSet
Trigger1 = AnimElemTime(7) = 0
Y = -11
Persistent = 0

[State 1905, 重力]
Type = VelAdd
Trigger1 = AnimElemTime(7) >= 0
Y = 0.50

;---------------------[演出]
[State 1905, Effect : Spark]
Type = Explod
TriggerAll = NumEnemy
TriggerAll = MoveReversed = 0
Trigger1 = MoveContact = 1
Trigger1 = Enemy(0),MoveType = H
Trigger1 = Enemy(0),StateNo != 5150
Anim = IfElse((Enemy(0),StateNo != [120,159]),8005,8011)
ID = 8000
Pos = 5 + Floor((Enemy(0),Pos X - Pos X) * Facing), -50 + Floor(Enemy(0),Pos Y - Pos Y)
PosType = P1
BindTime = 1
Random = 10, 20
ReMoveTime = -2
Scale = 1, 1
OnTop = 1
OwnPal = 1

[State 1905, Effect : Spark]
Type = Explod
TriggerAll = NumEnemy >= 2
TriggerAll = MoveReversed = 0
Trigger1 = MoveContact = 1
Trigger1 = Enemy(1),MoveType = H
Trigger1 = Enemy(1),StateNo != 5150
Anim = IfElse((Enemy(1),StateNo != [120,159]),8005,8011)
ID = 8000
Pos = 5 + Floor((Enemy(1),Pos X - Pos X) * Facing), -50 + Floor(Enemy(1),Pos Y - Pos Y)
PosType = P1
BindTime = 1
Random = 10, 20
ReMoveTime = -2
Scale = 1, 1
OnTop = 1
OwnPal = 1

[State 1905, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 6317
ID = 6317
Pos = 0, 0
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 0.5, 0.5
SprPriority = 4
OwnPal = 1

;---------------------[攻撃]
[State 1905, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
Trigger1 = !MoveContact && !MoveReversed
Attr = A,SP         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAFDP     ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 60, 15
GetPower = 0, 0
GivePower = 20, 10
PauseTime = 1, 1
Guard.PauseTime = 1, 1
SparkNo = -1
Guard.SparkNo = -1
SparkXY = 0, 0
HitSound = S1, 8
GuardSound = S1, 101
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(19 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(19 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(19 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(19 * Root,FVar(3))
YAccel = .35
Ground.Velocity = -6, -7
Guard.Velocity = -1
Air.Velocity = -6, -7
AirGuard.Velocity = -1, -1
Down.Velocity = -6, -7
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(40 * Root,FVar(4))
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 1905, 消失ステートへ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = AnimElemTime(7) > 0
Trigger1 = Vel Y > -1
Value = 3106

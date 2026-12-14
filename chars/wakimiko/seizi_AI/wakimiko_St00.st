;---------------------------------------------------------------------------
; ステイトの解説
; [Statedef STATENO]
; type = ?      S/C/A/L  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｌ：ダウン
; movetype = ?  I/A/H    Ｉ：通常状態/Ａ：攻撃状態/Ｈ：ダメージをくらってる状態
; physics = ?   S/C/A/N  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｎ：無し
; juggle = ?             その攻撃に使うジャグル数
;

;---------------------------------------------------------------------------
; タイムオーバーで負けた時
[Statedef 170]
type = S
ctrl = 0
anim = 170
velset = 0,0

[State 170, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

;---------------------------------------------------------------------------
; 勝った動作１
[Statedef 180]
type = S

[State 180, ランダム]
type = ChangeState
trigger1 = Random <= 499
trigger1 = Time = 0
value = 182

[State 180, 1]
type = ChangeState
trigger1 = Time = 0
value = 181

;---------------------------------------------------------------------------
; 勝った動作2
[Statedef 181]
type = S
ctrl = 0
anim = 160
velset = 0,0

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1

[State 181, 1]
type = AssertSpecial
trigger1 = Time < 210
flag = roundnotover

;---------------------------------------------------------------------------
; 勝った動作3
[Statedef 182]
type = S
ctrl = 0
anim = 161
velset = 0,0

[State 181, 1]
type = NotHitBy
trigger1 = 1
value = SCA
time = 1


;---------------------------------------------------------------------------
; 開始前の動作
[Statedef 191]
type = S
ctrl = 0
anim = 190
velset = 0,0

[State 191, VSD0魔理沙時特殊イントロ]
type = ChangeState
trigger1 = Time = 0
trigger1 = P2Name = "MARISA,K" || P4Name = "MARISA,K"
value = 193

[State 191, パートナーD0魔理沙時特殊イントロ]
type = ChangeState
trigger1 = Time = 0
trigger1 = P1Name = "MARISA,K" || P3Name = "MARISA,K"
value = 194

[State 180, ランダム]
type = ChangeState
trigger1 = Random <= 499
trigger1 = Time = 0
value = 192

[State 191, 1] 
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 191, 3]
type = PlaySnd
trigger1 = Time = 50
value = 9,0

[State 191, 4] 
type = ChangeState
trigger1 = AnimTime = 0
value = 0

;---------------------------------------------------------------------------
; 開始前の動作2
[Statedef 192]
type = S
ctrl = 0
anim = 191
velset = 0,0

[State 192, 1] 
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 192, 3]
type = PlaySnd
trigger1 = Time = 50
value = 9,0

[State 192, 4] 
type = ChangeState
trigger1 = AnimTime = 0
value = 0

;---------------------------------------------------------------------------
; VSD0魔理沙時の特殊イントロ
[Statedef 193]
type = S
ctrl = 0
anim = 193
velset = 0,0

[State 193, 1] 
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 191, 2]
type = PlaySnd
trigger1 = Time = 50
value = 9,0

[State 193, 3] 
type = ChangeState
trigger1 = AnimTime = 0
value = 0

;---------------------------------------------------------------------------
; パートナーD0魔理沙時の特殊イントロ
[Statedef 194]
type = S
ctrl = 0
anim = 194
velset = 0,0

[State 192, 1] 
type = AssertSpecial
trigger1 = 1
flag = Intro

[State 192, 4] 
type = ChangeState
trigger1 = AnimTime = 0
value = 0

;---------------------------------------------------------------------------
; 挑発の動作
[Statedef 195]
type = S
ctrl = 0
anim = 195
velset = 0,0
movetype = I
physics = S
sprpriority = 2

[State 195, 1]
type = CtrlSet
trigger1 = Time = 40
value = 1

[State 195, 2]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 空中技 着地_1(昇月脚他)
[Statedef 13]
Type    = C
Physics = C
Anim    = 13
Ctrl    = 0

[State 13, 1]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 13, 2]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 13, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
; 空中技 着地_2(龍脚)
[Statedef 14]
Type    = C
Physics = C
Anim    = 14
Ctrl    = 0

[State 14, 1]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 14, 2]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 14, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
; 空中技 着地_3(夢想封印)
[Statedef 15]
Type    = C
Physics = C
Anim    = 15
Ctrl    = 0

[State 15, 1]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 15, 2]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 15, 4]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;---------------------------------------------------------------------------
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュ　移動
;--------------------------------------------------
[StateDef 10100]
Type = S
MoveType = I
Physics = N
Anim = 10100
Ctrl = 0
VelSet = 0, 0
SprPriority = 1

[State 10100, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAutoTurn

[State 10100, VelSet]
Type = VelSet
Trigger1 = Time = 5
X = Const(Velocity.Run.Fwd.X)

[State 10100, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 5
Value = S10100, 20
Channel = 6

[State 10100, AfterImage]
Type = AfterImage
Trigger1 = Time = 5
Time = 40
Length = 10
PalBright = 0, 0, 0
PalContrast = 0, 0, 192
PalAdd = -60, -60, -60
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

[State 10100, Helper];ダッシュエフェクト
Type = Helper
Trigger1 = Time = 5
Persistent = 0
OwnPal = 1
Facing = 1
PosType = P1
Pos = -2, -35
ID = 30020
StateNo = 30020
Name = " "

[State 10100, ChangeState]
Type = ChangeState
TriggerAll = Time > 16
Trigger1 = Command != "holdfwd"
Trigger2 = Time > 40
Value = 10101

[State 10100, ChangeState]
Type = ChangeState
TriggerAll = Time > 5
Trigger1 = Command = "holdfwd"
Trigger1 = Command = "holdup"
Value = 10102

;Time = 6から移行可能

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュ　停止
;--------------------------------------------------
[StateDef 10101]
Type = S
MoveType = I
Physics = N
Anim = 10101
Ctrl = 0
SprPriority = 1

[State 10101, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAutoTurn

[State 10101, VelMul]
Type = VelMul
Trigger1 = 1
X = 0.92

[State 10101, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]高速ジャンプ（準備）
;--------------------------------------------------
[StateDef 10102]
Type = S
Physics = N
Anim = 10102
Ctrl = 0
SprPriority = 1

[State 10102, VelMul]
Type = VelMul
Trigger1 = 1
X = 0.96

[State 10102, Helper];高速ジャンプエフェクト
Type = Helper
Trigger1 = AnimTime = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30000
StateNo = 30000
Name = " "

[State 10102, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 10102, VarSet]
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Command = "holdfwd"
Trigger1 = Command != "holdback"
sysvar(1) = 1

[State 10102, VarSet]
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Command != "holdfwd"
Trigger1 = Command = "holdback"
sysvar(1) = -1

[State 10102, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse((SysVar(1)=1), 4.5, (IfElse((SysVar(1)=-1), -4.5, 0)))
Y = IfElse(SysVar(1)=0, -10.0, -10.0)

[State 10102, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10103
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]高速ジャンプ（上昇）
;--------------------------------------------------
[StateDef 10103]
Type = A
Physics = A

[State 10103, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = IfElse((Vel X >0), 42, (IfElse((Vel X <0), 43, 41)))

[State 10103, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 10103, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoAirGuard

[State 10103, AfterImage]
Type = AfterImage
Trigger1 = Time = 0
Time = 40
Length = 10
PalBright = 0, 0, 0
PalContrast = 0, 0, 192
PalAdd = -60, -60, -60
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

[State 10103, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Value = 51

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]バックステップ　移動
;--------------------------------------------------
[StateDef 10105]
Type = S
MoveType = I
Physics = N
Anim = 105
Ctrl = 0
VelSet = 0, 0
SprPriority = 0

[State 10105, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 4
StateType = A

[State 10105, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAutoTurn

[State 10105, VelSet]
Type = VelSet
Trigger1 = Time = 4
X = Const(Velocity.Run.Back.X)
Y = Const(Velocity.Run.Back.Y)

[State 10105, VelAdd]
Type = VelAdd
Trigger1 = Time > 4
Y = 0.30

[State 10105, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 4
Value = S10100, 20
Channel = 6

[State 10105, AfterImage]
Type = AfterImage
Trigger1 = Time = 4
Time = 20
Length = 10
PalBright = 0, 0, 0
PalContrast = 0, 0, 192
PalAdd = -60, -60, -60
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

[State 10105, Helper];バックステップエフェクト
Type = Helper
Trigger1 = Time = 4
Persistent = 0
OwnPal = 1
Facing = -1
PosType = P1
Pos = 3, -40
ID = 30020
StateNo = 30021
Name = " "

[State 10105, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 10105, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 10106

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]バックステップ　停止
;--------------------------------------------------
[StateDef 10106]
Type = S
MoveType = I
Physics = S
Anim = 106
Ctrl = 0
VelSet = 0, 0
SprPriority = 0

[State 10106, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoWalk
Flag2 = NoAutoTurn

[State 10106, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ダッシュ
;--------------------------------------------------
[StateDef 10110]
Type = A
MoveType = I
Physics = N
Anim = 10110
Ctrl = 0
VelSet = 0, 0
SprPriority = 0

[State 10110, VarAdd];空中ダッシュ回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 10
Value = -1

[State 10110, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 19
Physics = A

[State 10110, VelSet]
Type = VelSet
Trigger1 = Time = 7
X = 4.5
Y = -2.0

[State 10110, VelAdd]
Type = VelAdd
Trigger1 = Time > 7
Trigger1 = Time < 19
Y = 0.17

[State 10110, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 7
Value = S10100, 20
Channel = 6

[State 10110, AfterImage]
Type = AfterImage
Trigger1 = Time = 7
Time = 30
Length = 10
PalBright = 0, 0, 0
PalContrast = 0, 0, 192
PalAdd = -60, -60, -60
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

[State 10110, Helper];ダッシュエフェクト
Type = Helper
Trigger1 = Time = 7
Persistent = 0
OwnPal = 1
Facing = 1
PosType = P1
Pos = -2, -35
ID = 30020
StateNo = 30020
Name = " "

[State 10110, CtrlSet]
Type = CtrlSet
Trigger1 = Time = 12
Value = 1

[State 10110, ChangeState]
Type = ChangeState
Trigger1 = Time > 24
Value = 51

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中バックダッシュ
;--------------------------------------------------
[StateDef 10115]
Type = A
MoveType = I
Physics = N
Anim = 10115
Ctrl = 0
VelSet = 0, 0
SprPriority = 0

[State 10115, VarAdd];空中ダッシュ回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 10
Value = -1

[State 10115, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 14
Physics = A

[State 10115, VelSet]
Type = VelSet
Trigger1 = Time = 2
X = -4.5
Y = -2.5

[State 10115, VelAdd]
Type = VelAdd
Trigger1 = Time > 2
Trigger1 = Time < 14
Y = 0.25

[State 10115, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 2
Value = S10100, 20
Channel = 6

[State 10115, AfterImage]
Type = AfterImage
Trigger1 = Time = 2
Time = 40
Length = 10
PalBright = 0, 0, 0
PalContrast = 0, 0, 192
PalAdd = -60, -60, -60
PalMul = 1, 1, 1
Trans = Add
TimeGap = 1
FrameGap = 3

[State 10115, Helper];バックダッシュエフェクト
Type = Helper
Trigger1 = Time = 2
Persistent = 0
OwnPal = 1
Facing = -1
PosType = P1
Pos = 0, -60
ID = 30020
StateNo = 30021
Name = " "

[State 10115, CtrlSet]
Type = CtrlSet
Trigger1 = Time = 10
Value = 1

[State 10115, ChangeState]
Type = ChangeState
Trigger1 = Time > 25
Value = 51


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]グレイズ技多重ステート
;--------------------------------------------------
[StateDef 10119]
Type = U
MoveType= U
Physics = U
Ctrl = 0

;■■■■■■■■■■■■■■■
;異常時
;TriggerAll = Var(12) = 0
;==============================

;--------------------終了
[State 0, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 0
Trigger1 = Time >= 0
Value = 0

;■■■■■■■■■■■■■■■
;ダッシュ立ち拳
;TriggerAll = Var(12) = 10205
;==============================

;--------------------速度設定
[State 10205, VelMul]
Type = VelMul
TriggerAll = Var(12) = 10205
Trigger1 = Time < 11
X = 0.9

[State 10205, VelSet]
Type = VelSet
TriggerAll = Var(12) = 10205
Trigger1 = Time = 11
X = 6.5

[State 10205, VelAdd]
Type = VelAdd
TriggerAll = Var(12) = 10205
Trigger1 = Time > 11
X = -0.5

;--------------------素振り音
[State 10205, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 10205
Trigger1 = Time = 11
Value = S10100, 17
Channel = 1

;--------------------ヒット後処理
[State 10205, VarSet];ダメージ補正
Type = VarSet
TriggerAll = Var(12) = 10205
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 10205, Helper];ヒットエフェクト
Type = Helper
TriggerAll = Var(12) = 10205
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -40
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10205, Helper];ガードエフェクト
Type = Helper
TriggerAll = Var(12) = 10205
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -40
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10205, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10205
Trigger1 = Time = 0
V = 32
Value = 1

[State 10205, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10205
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 10205, HitDef]
Type = HitDef
TriggerAll = Var(12) = 10205
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Floor(FVar(10)*85), 9
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 24
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 90
Ground.Velocity = -7.5-(2*Var(35)), -3.5-(1*Var(35))
Guard.Velocity = -4
Air.Velocity = -7.5-(2*Var(35)),-3.5-(1*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------カウンターヒット判定
[State 10205, VarSet] 
Type = VarSet
TriggerAll = Var(12) = 10205
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10205, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 10205
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 10205, Helper]
Type = Helper
TriggerAll = Var(12) = 10205
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -40
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10205, TargetState]
Type = TargetState
TriggerAll = Var(12) = 10205
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Value = 7040
Persistent = 0
IgnoreHitPause = 1

[State 10205, Helper]
Type = Helper
TriggerAll = Var(12) = 10205
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
PosType = P2
Pos = 0, 0
ID = 7043
StateNo = 7043
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10205, VarSet] 
Type = VarSet
TriggerAll = Var(12) = 10205
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 10205, StateTypeSet]
Type = StateTypeSet
TriggerAll = Var(12) = 10205
Trigger1 = MoveContact
Trigger1 = AnimElem = 7
MoveType = I

;--------------------終了
[State 10205, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 10205
Trigger1 = AnimElem = 7
Value = 206

;■■■■■■■■■■■■■■■
;ダッシュ立ち蹴
;TriggerAll = Var(12) = 10225
;==============================

;--------------------速度設定
[State 10225, VelMul]
Type = VelMul
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = Time < 10
X = 0.9

[State 10225, VelSet]
Type = VelSet
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = Time = 10
X = 5.0
Y = -6

[State 10225, StateTypeSet]
Type = StateTypeSet
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = Time = 10
StateType = A
Physics = N

[State 10225, VelAdd]
Type = VelAdd
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = Time > 13
Y = 0.52

;--------------------素振り音
[State 10225, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = AnimElem = 6
Value = S100, 17
Channel = 1

;--------------------ヒット後処理
[State 10225, VarSet];ダメージ補正
Type = VarSet
TriggerAll = Var(12) = 10225
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 10225, Helper];ヒットエフェクト
Type = Helper
TriggerAll = Var(12) = 10225
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 50, -50
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10225, Helper];ガードエフェクト
Type = Helper
TriggerAll = Var(12) = 10225
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 50, -50
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10225, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10225
Trigger1 = Time = 0
V = 32
Value = 1

[State 10225, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10225
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 10225, HitDef]
Type = HitDef
TriggerAll = Var(12) = 10225
Trigger1 = Var(34)
Trigger1 = Anim = 10230
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Floor(FVar(10)*100), 10
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 24
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 85
Ground.Velocity = -2-(2*Var(35)), -7-(2*Var(35))
Guard.Velocity = -5
Air.Velocity = -2-(2*Var(35)),-6.5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------カウンターヒット判定
[State 10225, VarSet] 
Type = VarSet
TriggerAll = Var(12) = 10225
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10225, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 10225
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 10225, Helper]
Type = Helper
TriggerAll = Var(12) = 10225
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 50, -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10225, VarSet] 
Type = VarSet
TriggerAll = Var(12) = 10225
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 10225, StateTypeSet]
Type = StateTypeSet
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 10225, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 10225
Trigger1 = Anim = 10230
Trigger1 = AnimElem = 8
Value = 226

;■■■■■■■■■■■■■■■
;ダッシュしゃがみ蹴
;TriggerAll = Var(12) = 10425
;==============================

;--------------------速度設定
[State 10425, VelSet]
Type = VelSet
TriggerAll = Var(12) = 10425
Trigger1 = Time = 0
X = 6.0

;--------------------素振り音
[State 10425, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 10425
Trigger1 = AnimElem = 4
Value = S100, 17
Channel = 1

;--------------------ヒット後処理
[State 10425, VarSet];ダメージ補正
Type = VarSet
TriggerAll = Var(12) = 10425
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 10425, Helper];ヒットエフェクト
Type = Helper
TriggerAll = Var(12) = 10425
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10425, Helper];ガードエフェクト
Type = Helper
TriggerAll = Var(12) = 10425
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10425, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10425
Trigger1 = Time = 0
V = 32
Value = 1

[State 10425, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10425
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 10425, HitDef]
Type = HitDef
TriggerAll = Var(12) = 10425
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = C, NA
HitFlag = M
GuardFlag = L
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Floor(FVar(10)*100), 10
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 24
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 75
Ground.Velocity = 0, -5.5-(2*Var(35))
Guard.Velocity = -6
Air.Velocity = 0,-5.5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------カウンターヒット判定
[State 10425, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10425
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10425, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 10425
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 10425, Helper]
Type = Helper
TriggerAll = Var(12) = 10425
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10425, VarSet]
Type = VarSet
TriggerAll = Var(12) = 10425
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 10425, StateTypeSet]
Type = StateTypeSet
TriggerAll = Var(12) = 10425
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 10425, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 10425
Trigger1 = AnimElem = 8
Value = 10426

;■■■■■■■■■■■■■■■
;昇天蹴Ｂ
;TriggerAll = Var(12) = 11030
;==============================

[State 11030, NotHitBy]
Type = NotHitBy
TriggerAll = Var(12) = 11030
Trigger1 = Time < 20
Value = , AA, AT
Time = 1

;--------------------速度設定
[State 11030, VelSet]
Type = VelSet
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 6
X = 5.0
Y = -5.98

[State 11030, StateTypeSet]
Type = StateTypeSet
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 6
StateType = A
Physics = N

[State 11030, VelAdd]
Type = VelAdd
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 6, >0
Y = 0.46

[State 11030, VelMul]
Type = VelMul
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 9, >=0
X = 0.95

;--------------------素振り音
[State 11030, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 5
Value = S10200, 3
Channel = 1

[State 11030, Explod]
Type = Explod
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 5
Anim = 16220
ID = 16220
Pos = 0, 0
PosType = P1
BindTime = -1
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1
IgnoreHitPause = 1

[State 11030, Explod]
Type = Explod
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 5
Anim = 16225
ID = 16225
Pos = 0, 0
PosType = P1
SprPriority = 2
OnTop = 0
OwnPal = 1
IgnoreHitPause = 1

[State 11030, Explod]
Type = Explod
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 5
Anim = 16226
ID = 16226
Pos = 0, 0
PosType = P1
SprPriority = 2
OnTop = 0
OwnPal = 1
IgnoreHitPause = 1

;--------------------相打ち判定
[State 11030, VarSet]
Type = VarSet
TriggerAll = Var(12) = 11030
Trigger1 = Time = 0
V = 32
Value = 1

[State 11030, VarSet]
Type = VarSet
TriggerAll = Var(12) = 11030
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 11030, HitDef]
Type = HitDef
TriggerAll = Var(12) = 11030
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = Floor(FVar(10)*100), 10
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 22
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 22
Guard.Dist = 85
Ground.Velocity = -0.5, -10-(2*Var(35))
Guard.Velocity = -6
Air.Velocity = -0.5, -10-(2*Var(35))
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 11030, VarSet];ダメージ補正
Type = VarSet
TriggerAll = Var(12) = 11030
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 11030, Helper];ヒットエフェクト
Type = Helper
TriggerAll = Var(12) = 11030
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(30+(-30+P2Dist X)*0.5), Floor(-50+(50+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11030, Helper];ガードエフェクト
Type = Helper
TriggerAll = Var(12) = 11030
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(30+(-30+P2Dist X)*0.5), Floor(-50+(50+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------カウンターヒット判定
[State 11030, VarSet] 
Type = VarSet
TriggerAll = Var(12) = 11030
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 11030, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 11030
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 11030, Helper]
Type = Helper
TriggerAll = Var(12) = 11030
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(30+(-30+P2Dist X)*0.5), Floor(-50+(50+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11030, VarSet] 
Type = VarSet
TriggerAll = Var(12) = 11030
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 11030, StateTypeSet]
Type = StateTypeSet
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 11030, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 11030
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 8
Value = 11031

;■■■■■■■■■■■■■■■
;夢想妙珠　弾射出
;TriggerAll = Var(12) = 13021
;==============================

;--------------------数値変化
[State 13021, VarSet]
Type = VarSet
TriggerAll = Var(12) = 13021
Trigger1 = Time = 0
V = 20
Value = 0

[State 13021, VarAdd]
Type = VarAdd
TriggerAll = Var(12) = 13021
Trigger1 = Time > 0
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 0
V = 20
Value = 45

;--------------------射撃音
[State 13021, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 13021
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
Value = S10200, 6
Channel = 2

[State 13021, Helper]
Type = Helper
TriggerAll = Var(12) = 13021
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
OwnPal = 1
PosType = P1
Pos = 9, -58
ID = 16420
StateNo = 16420
Name = "Musou"

[State 13021, PlayerPush]
Type = PlayerPush
TriggerAll = Var(12) = 13021
Trigger1 = 1
Value = 0

;--------------------次へ
[State 13021, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 13021
Trigger1 = Time = 84
Value = 13022

;■■■■■■■■■■■■■■■
;夢想妙珠（空中）　弾射出
;TriggerAll = Var(12) = 13026
;==============================

;--------------------数値変化
[State 13026, VarSet]
Type = VarSet
TriggerAll = Var(12) = 13026
Trigger1 = Time = 0
V = 20
Value = 0

[State 13026, VarAdd]
Type = VarAdd
TriggerAll = Var(12) = 13026
Trigger1 = Time > 0
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 0
V = 20
Value = 45

;--------------------射撃音
[State 13026, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 13026
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
Value = S10200, 6
Channel = 2

[State 13026, Helper]
Type = Helper
TriggerAll = Var(12) = 13026
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
OwnPal = 1
PosType = P1
Pos = 9, -58
ID = 16420
StateNo = 16420
Name = "Musou"

[State 13026, PlayerPush]
Type = PlayerPush
TriggerAll = Var(12) = 13026
Trigger1 = 1
Value = 0

;--------------------次へ
[State 13026, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 13026
Trigger1 = Time = 84
Value = 13027

;■■■■■■■■■■■■■■■
;夢想封印　弾射出
;TriggerAll = Var(12) = 13031
;==============================

;--------------------数値変化
[State 13031, VarSet]
Type = VarSet
TriggerAll = Var(12) = 13031
Trigger1 = Time = 0
V = 20
Value = 0

[State 13031, VarAdd]
Type = VarAdd
TriggerAll = Var(12) = 13031
Trigger1 = Time > 0
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 0
V = 20
Value = 45

;--------------------射撃音
[State 13031, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 13031
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
Value = S10200, 10
Channel = 2

[State 13031, Helper]
Type = Helper
TriggerAll = Var(12) = 13031
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
OwnPal = 1
PosType = P1
Pos = 9, -58
ID = 16420
StateNo = 16430
Name = "Musou"

[State 13031, PlayerPush]
Type = PlayerPush
TriggerAll = Var(12) = 13031
Trigger1 = 1
Value = 0

;--------------------次へ
[State 13031, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 13031
Trigger1 = Time = 84
Value = 13022

;■■■■■■■■■■■■■■■
;夢想封印（空中）　弾射出
;TriggerAll = Var(12) = 13036
;==============================

;--------------------数値変化
[State 13036, VarSet]
Type = VarSet
TriggerAll = Var(12) = 13036
Trigger1 = Time = 0
V = 20
Value = 0

[State 13036, VarAdd]
Type = VarAdd
TriggerAll = Var(12) = 13036
Trigger1 = Time > 0
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 0
V = 20
Value = 45

;--------------------射撃音
[State 13036, PlaySnd]
Type = PlaySnd
TriggerAll = Var(12) = 13036
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
Value = S10200, 10
Channel = 2

[State 13036, Helper]
Type = Helper
TriggerAll = Var(12) = 13036
Trigger1 = Time <= 43
Trigger1 = TimeMod = 6, 1
OwnPal = 1
PosType = P1
Pos = 9, -58
ID = 16420
StateNo = 16430
Name = "Musou"

[State 13036, PlayerPush]
Type = PlayerPush
TriggerAll = Var(12) = 13036
Trigger1 = 1
Value = 0

;--------------------次へ
[State 13036, ChangeState]
Type = ChangeState
TriggerAll = Var(12) = 13036
Trigger1 = Time = 84
Value = 13027

;■■■■■■■■■■■■■■■
;幻想之月　ジャンプ
;TriggerAll = Var(12) = 13601
;==============================

;[State 13601, ChangeAnim]
;Type = ChangeAnim
;TriggerAll = Var(12) = 13601
;Trigger1 = Time = 0
;Value = IfElse((Vel X >0), 42, (IfElse((Vel X <0), 43, 41)))

;[State 13601, AfterImage]
;Type = AfterImage
;TriggerAll = Var(12) = 13601
;Trigger1 = Time = 0
;Time = 80
;Length = 10
;PalBright = 0, 0, 0
;PalContrast = 192, 0, 0
;PalAdd = -60, -60, -60
;PalMul = 1, 1, 1
;Trans = Add
;TimeGap = 1
;FrameGap = 3

;[State 13601, PlayerPush]
;Type = PlayerPush
;TriggerAll = Var(12) = 13601
;Trigger1 = 1
;Value = 0

;[State 13601, NotHitBy]
;Type = NotHitBy
;TriggerAll = Var(12) = 13601
;Trigger1 = 1
;Value = , NT
;Time = 1

;[State 13601, VelAdd]
;Type = VelAdd
;TriggerAll = Var(12) = 13601
;Trigger1 = 1
;Y = 0.50*Const(Movement.YAccel)

;[State 13601, ChangeState]
;Type = ChangeState
;TriggerAll = Var(12) = 13601
;Trigger1 = Vel Y > 0
;Trigger1 = Pos Y > 0
;着地ステートへ(52だった)
;Value = 13

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]空中やられ　硬直
;--------------------------------------------------
[Statedef 7000]
Type = A
MoveType= H
Physics = N
Ctrl = 0
VelSet = 0, 0

[State 7000, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 5030

[State 7000, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 7000, SelfState]
Type = SelfState
Trigger1 = HitShakeOver
Value = 5030

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]ガードクラッシュ　硬直
;--------------------------------------------------
;各Animについて
; 5910	ガードクラッシュ
;
;------------------------------
[Statedef 7010]
Type = S
MoveType = H
Physics = N
Ctrl = 0

[State 7010, SelfState]
Type = SelfState
Trigger1 = Life = 0
Value = 5020

;--------------------ガードクラッシュに対応してないキャラ
[State 7010, ChangeAnim]
Type = ChangeAnim
TriggerAll = !SelfAnimExist(5910)
Trigger1 = Time = 0
Trigger2 = !HitShakeOver
Value = 5012

;--------------------ガードクラッシュに対応しているキャラ
[State 7010, ChangeAnim]
Type = ChangeAnim
TriggerAll = SelfAnimExist(5910)
Trigger1 = Time = 0
Trigger2 = !HitShakeOver
Value = 5910

[State 7010, PosSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 7010, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------次へ
[State 7010, ChangeState]
Type = ChangeState
Trigger1 = Time > 0
;Trigger1 = HitShakeOver
Value = 7011

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]ガードクラッシュ　ガクガク
;--------------------------------------------------
;各Animについて
; 5910	ガードクラッシュ
;
;------------------------------
[Statedef 7011]
Type = S
MoveType = H
Physics = N

;--------------------ガードクラッシュに対応してないキャラ
[State 7011, ChangeAnim]
Type = ChangeAnim
Trigger1 = !SelfAnimExist(5910)
Value = 5012

[State 7011, PosAdd]
Type = PosAdd
Trigger1 = !SelfAnimExist(5910)
Trigger1 = HitShakeOver
X = IfElse(Time%2=0, 1, -1)

;--------------------ガードクラッシュに対応しているキャラ
[State 7011, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Trigger1 = SelfAnimExist(5910)
Value = 5910

;--------------------共通処理
[State 7011, HitFallSet]
Type = HitFallSet
Trigger1 = Time = 0
Value = 0

[State 7011, DefenceMulSet]
Type = DefenceMulSet
Trigger1 = HitOver
Value = 1

[State 7011, ChangeState]
Type = ChangeState
Trigger1 = Time = 50
Value = 7012

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]ガードクラッシュ　終了
;--------------------------------------------------
;各Animについて
; 5910	ガードクラッシュ
; 5911	ガードクラッシュ　終了
;
;------------------------------
[Statedef 7012]
Type = S
MoveType = H
Physics = N

;--------------------ガードクラッシュに対応してないキャラ
[State 7012, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5012
Value = 5012

[State 7012, PosAdd]
Type = PosAdd
Trigger1 = !SelfAnimExist(5910)
Trigger1 = HitShakeOver
X = IfElse(Time%2=0, 1, -1)

;--------------------ガードクラッシュに対応しているキャラ
[State 7012, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5910
Trigger1 = SelfAnimExist(5911)
Value = 5911

;--------------------共通処理
[State 7012, SelfState]
Type = SelfState
Trigger1 = Time = 4
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]回転やられ　硬直
;--------------------------------------------------
;各Animについて
; 5975		回転やられ　開始＆回転
; 5977		回転やられ　通常キャラ用
;
;------------------------------
[Statedef 7020]
Type = S
MoveType = H
Physics = N
Ctrl = 0
VelSet = 0, 0

[State 7020, SelfState]
Type = SelfState
Trigger1 = Life = 0
Value = 5020

;--------------------回転やられに対応してないキャラ
[State 7020, ChangeAnim]
Type = ChangeAnim
Trigger1 = !SelfAnimExist(5975)
Trigger1 = GetHitVar(HitShakeTime) > 0
Value = 5012

;--------------------回転やられに対応しているキャラ
[State 7020, ChangeAnim]
Type = ChangeAnim
Trigger1 = SelfAnimExist(5975)
Trigger1 = GetHitVar(HitShakeTime) > 0
Value = 5975

;--------------------共通処理
[State 7020, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 7020, HitVelSet]
Type = HitVelSet
Trigger1 = GetHitVar(HitShakeTime) <= 2
X = 1

[State 7020, ChangeState]
Type = ChangeState
Trigger1 = GetHitVar(HitShakeTime) <= 1
Value = 7021

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]回転やられ　回転
;--------------------------------------------------
;各Animについて
; 5975		回転やられ　開始＆回転
; 5977		回転やられ　通常キャラ用
;
;------------------------------
[Statedef 7021]
Type = S
MoveType = H
Physics = S

;--------------------回転やられに対応してないキャラ
[State 7021, ChangeAnim]
Type = ChangeAnim
Trigger1 = !SelfAnimExist(5975)
Value = 5012

[State 7021, PosAdd]
Type = PosAdd
Trigger1 = !SelfAnimExist(5975)
X = IfElse(Time%2=0, 1, -1)

;--------------------回転やられに対応しているキャラ
[State 7021, ChangeAnim]
Type = ChangeAnim
Trigger1 = SelfAnimExist(5975)
Trigger1 = Time = 0
Value = 5975

;--------------------共通処理
[State 7021, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 7021, HitFallSet]
Type = HitFallSet
Trigger1 = Time = 0
Value = 0

[State 7021, DefenceMulSet]
Type = DefenceMulSet
Trigger1 = HitOver
Value = 1

[State 7021, ChangeState]
Type = ChangeState
Trigger1 = Time = 25
Value = 7022

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]回転やられ　終了
;--------------------------------------------------
;各Animについて
; 5975		回転やられ　開始＆回転
; 5976		回転やられ　終了
; 5977		回転やられ　通常キャラ用
;
;------------------------------
[Statedef 7022]
Type = S
MoveType = H
Physics = S
Velset = 0, 0

;--------------------回転やられに対応してないキャラ
[State 7022, ChangeAnim]
Type = ChangeAnim
Trigger1 = !SelfAnimExist(5975)
Value = 5012

;--------------------回転やられに対応しているキャラ
[State 7022, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5975
Trigger1 = SelfAnimExist(5976)
Trigger1 = Time = 0
Value = 5976

;--------------------共通処理
[State 7022, DefenceMulSet]
Type = DefenceMulSet
Trigger1 = HitOver
Value = 1

[State 7022, SelfState]
Type = SelfState
Trigger1 = Time = 9
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]超必殺やられ　硬直
;--------------------------------------------------
[StateDef 7030]
Type = A
MoveType= H
Physics = N
Anim = 5030
Ctrl = 0
VelSet = 0, 0

[State 7030, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 7030, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 7031

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]超必殺やられ　吹き飛び
;--------------------------------------------------
[StateDef 7031]
Type = A
MoveType= H
Physics = N
Anim = IfElse(SelfAnimExist(5035), 5035, 5050)

[State 7031, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value = 5050

[State 7031, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 7031, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

[State 7031, SelfState]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]超必殺やられ（カメラ不追）　硬直
;--------------------------------------------------
[StateDef 7035]
Type = A
MoveType= H
Physics = N
Anim = 5030
Ctrl = 0
VelSet = 0, 0

[State 7035, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 7035, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

[State 7035, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 7036

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]超必殺やられ（カメラ不追）　吹き飛び
;--------------------------------------------------
[StateDef 7036]
Type = A
MoveType= H
Physics = N
Anim = IfElse(SelfAnimExist(5035), 5035, 5050)

[State 7031, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value = 5050

[State 7036, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 7036, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

[State 7036, ScreenBound]
Type = ScreenBound
Trigger1 = 1
Value = 1
Movecamera = 1, 0

[State 7036, SelfState]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]壁バウンドやられ　硬直
;--------------------------------------------------
[StateDef 7040]
Type = A
MoveType= H
Physics = N
Anim = 5030
Ctrl = 0
VelSet = 0, 0

[State 7040, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 7040, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 7041

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]壁バウンドやられ　吹き飛び
;--------------------------------------------------
[StateDef 7041]
Type = A
MoveType= H
Physics = N
Anim = IfElse(SelfAnimExist(5035), 5035, 5050)

[State 7041, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value = 5050

[State 7041, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 7041, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

[State 7041, SelfState]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 5100

[State 7041, ChangeState]
Type = ChangeState
TriggerAll = Time > 0
Trigger1 = (Vel X >0) && (FrontEdgeBodyDist < 3)
Trigger2 = (Vel X <0) && ( BackEdgeBodyDist < 3)
Value = 7042

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]壁バウンドやられ　壁バウンド
;--------------------------------------------------
[StateDef 7042]
Type = A
MoveType= H
Physics = N

[State 7042, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 7042, Turn]
Type = Turn
Trigger1 = Time = 0
Trigger1 = FrontEdgeBodyDist > BackEdgeBodyDist

[State 7042, PosFreeze]
Type = PosFreeze
Trigger1 = Time < 2

[State 7042, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time < 2
Value = 5030

[State 7042, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 2
Value = 7041

[State 7042, VelSet]
Type = VelSet
Trigger1 = Time = 2
X = -0.25*Abs(Vel X)
Y = -10

[State 7042, SelfState]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -0.5*Const(Size.Mid.Pos.Y)
Value = 5100

[State 7042, SelfState];復帰へ
Type = SelfState
TriggerAll = Vel Y > 4
TriggerAll = Pos Y < -10
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1 = (Command = "holdfwd") || (Command = "holdback")
Trigger1 = (Command = "a") || (Command = "b") || (Command = "c")
Value = 5210

;-----ここから毎フレーム処理
[State 7042, Offset]
Type = Offset
Trigger1 = Time >= 2
Y = Const(Size.Mid.Pos.Y)

[State 7042, VelAdd]
Type = VelAdd
Trigger1 = Time > 2
Y = GetHitVar(YAccel)

[State 7042, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 2
Value = 30*(Time-2)


;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]相手壁バウンド判定　相手に張付き
;--------------------------------------------------
[StateDef 7043]
Type = A
MoveType= I
Physics = N
Anim = 16900
Ctrl = 0

[State 7043, PosAdd]
Type = PosAdd
Trigger1 = Floor(P2Dist X) != 0
Trigger2 = Floor(P2Dist Y) != 0
X = Floor(P2Dist X)
Y = Floor(P2Dist Y)

[State 7043, ChangeState]
Type = ChangeState
TriggerAll = Time > 0
Trigger1 = P2StateNo = 7042
Trigger2 = P2StateNo = 7047
Value = 7044

[State 7043, DestroySelf]
Type = DestroySelf
Trigger1 = Time > 0
Trigger1 = P2StateNo != [7040,7042]
Trigger1 = P2StateNo != [7045,7047]

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]相手壁バウンド判定　効果音
;--------------------------------------------------
[StateDef 7044]
Type = A
MoveType= I
Physics = N

[State 7044, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S10100, 11

[State 7044, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 100
Ampl = 3

[State 7044, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]床バウンドやられ　硬直
;--------------------------------------------------
[StateDef 7045]
Type = A
MoveType= H
Physics = N
Anim = 5030
Ctrl = 0
VelSet = 0, 0

[State 7045, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim

[State 7045, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 7046

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]床バウンドやられ　吹き飛び
;--------------------------------------------------
[StateDef 7046]
Type = A
MoveType= H
Physics = N
Anim = IfElse(SelfAnimExist(5035), 5035, 5050)

[State 7046, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 5035
Trigger1 = AnimTime = 0
Value = 5050

[State 7046, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 7046, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

[State 7046, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -0.5*Const(Size.Mid.Pos.Y)
Value = 7047

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[相手]床バウンドやられ　床バウンド
;--------------------------------------------------
[StateDef 7047]
Type = A
MoveType= H
Physics = N

[State 7047, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 7047, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 7047, Turn]
Type = Turn
Trigger1 = Time = 0
Trigger1 = Vel X > 0

[State 7047, PosFreeze]
Type = PosFreeze
Trigger1 = Time < 2

[State 7047, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time < 2
Value = 7045

[State 7047, ChangeAnim2]
Type = ChangeAnim2
Trigger1 = Time = 2
Value = 7041

[State 7047, VelSet]
Type = VelSet
Trigger1 = Time = 2
X = -0.25*Abs(Vel X)
Y = -10

[State 7047, SelfState]
Type = SelfState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -0.5*Const(Size.Mid.Pos.Y)
Value = 5100

[State 7047, SelfState];復帰へ
Type = SelfState
TriggerAll = Vel Y > 4
TriggerAll = Pos Y < -10
TriggerAll = Alive
TriggerAll = CanRecover
Trigger1 = (Command = "holdfwd") || (Command = "holdback")
Trigger1 = (Command = "a") || (Command = "b") || (Command = "c")
Value = 5210

;-----ここから毎フレーム処理
[State 7047, Offset]
Type = Offset
Trigger1 = Time >= 2
Y = Const(Size.Mid.Pos.Y)

[State 7047, VelAdd]
Type = VelAdd
Trigger1 = Time > 2
Y = GetHitVar(YAccel)

[State 7047, AngleDraw]
Type = AngleDraw
Trigger1 = Time > 2
Value = 30*(Time-2)

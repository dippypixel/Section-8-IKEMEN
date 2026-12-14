;-| Normal Attacks |------------------------------------------------------
;-------------------------------------------------------------------------
;立ち弱攻撃
;-------------------------------------------------------------------------
[Statedef 200]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 200
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 200, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 200, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 200, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.75 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 200, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 200, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = 0, 0
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 200, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 200, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 4
MoveType = I

[State 200, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 200, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 3
Attr = S,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = LA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Light    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 2,Hit    ;Hit,Miss,Dodge
Damage = 40, 0
GetPower = 40, 30
GivePower = 20, 15
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8001
Guard.SparkNo = S8010
SparkXY = -15, -30
HitSound = S1, 0
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = Floor(11 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(11 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(11 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 9
Guard.HitTime = 9
Guard.CtrlTime = 9
AirGuard.HitTime = 9
AirGuard.CtrlTime = 9
Down.HitTime = Floor(11 * FVar(3))
YAccel = .35
Ground.Velocity = -2.5, 0
Guard.Velocity = -3.5
Air.Velocity = -0.5, -2.5
AirGuard.Velocity = -1.5, -2.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -4
Guard.CornerPush.VelOff = -5
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -3
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(20 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 200, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;立ち中攻撃
;-------------------------------------------------------------------------
[Statedef 210]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 210
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 210, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 210, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 210, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.80 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 210, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 210, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 0, 1
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 210, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 210, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 5
MoveType = I

[State 210, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 210, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 4
Attr = S,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Medium   ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 3,Hit    ;Hit,Miss,Dodge
Damage = 55, 0
GetPower = 60, 40
GivePower = 30, 20
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8002
Guard.SparkNo = S8010
SparkXY = -25, -65
HitSound = S1, 1
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 14
Guard.HitTime = 14
Guard.CtrlTime = 14
AirGuard.HitTime = 14
AirGuard.CtrlTime = 14
Down.HitTime = Floor(16 * FVar(3))
YAccel = .35
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -0.5, -2.5
AirGuard.Velocity = -1.5, -2.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -6
Guard.CornerPush.VelOff = -6
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -3
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(40 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 210, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;Splash Libido
;-------------------------------------------------------------------------
[Statedef 215]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 215
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 215, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 215, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 215, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.80 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 215, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 215, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 0, 1
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 215, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 215, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 6
MoveType = I

[State 215, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 215, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 5
Attr = S,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Medium   ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 70, 0
GetPower = 60, 40
GivePower = 30, 20
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -35, -50
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = Floor(31 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(31 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(31 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 29
Guard.HitTime = 29
Guard.CtrlTime = 29
AirGuard.HitTime = 29
AirGuard.CtrlTime = 29
Down.HitTime = Floor(31 * FVar(3))
YAccel = .35
Ground.Velocity = -4.5, 0
Guard.Velocity = -4.5
Air.Velocity = -0.5, -2.5
AirGuard.Velocity = -1.5, -2.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -7
Guard.CornerPush.VelOff = -8
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -3
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(30 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 215, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;立ち強攻撃
;-------------------------------------------------------------------------
[Statedef 220]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 220
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 220, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 220, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 220, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
TriggerAll = AnimElemNo(0) = 3
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 220, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
TriggerAll = AnimElemNo(0) = 5
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 220, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
TriggerAll = AnimElemNo(0) = 7
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 220, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
TriggerAll = AnimElemNo(0) = 9
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 220, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
IgNoreHitPause = 1

;---------------------[効果音]
[State 220, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = 0, 2
Persistent = 0
IgNoreHitPause = 1

;---------------------[移動]
[State 220, 前進]
Type = PosAdd
TriggerAll = Time = 0
Trigger1 = PrevStateNo = 210
Trigger2 = PrevStateNo = 410
X = 12

[State 220, 前進]
Type = PosAdd
Trigger1 = AnimElem = 3
Trigger2 = AnimElem = 5
Trigger3 = AnimElem = 7
X = 8

[State 220, 前進]
Type = PosAdd
Trigger1 = AnimElem = 11
X = 12

;---------------------[攻撃]
[State 220, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 220, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 10
MoveType = I

[State 220, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 220, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
Trigger1 = AnimElem = 3
Trigger2 = AnimElem = 5
Trigger3 = AnimElem = 7
Trigger4 = AnimElem = 9
Attr = S,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 25, 0
GetPower = 20, 15
GivePower = 10, 5
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -25, -45
HitSound = S1, 5
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(25 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(25 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(25 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(25 * FVar(3))
YAccel = .35
Ground.Velocity = -3, 0
Guard.Velocity = -0.5
Air.Velocity = -0.5, -2.5
AirGuard.Velocity = -1.5, -2.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -3
Guard.CornerPush.VelOff = -4
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -3
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(40 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ヘルパー]
[State 220, Effect]
Type = Helper
Trigger1 = AnimElem = 3
HelperType = Normal
Name = "Effect"
ID = 221
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 221
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.8
Size.YScale = 0.8
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 220, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;Deep Crescendo
;-------------------------------------------------------------------------
[Statedef 225]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 225
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 225, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 225, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 225, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 225, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 225, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 0, 2
Persistent = 0
IgNoreHitPause = 1

;---------------------[移動]
[State 225, 前進]
Type = PosAdd
TriggerAll = Time = 0
Trigger1 = PrevStateNo = 210
Trigger2 = PrevStateNo = 220
Trigger3 = PrevStateNo = 410
Trigger4 = PrevStateNo = 420
X = 12

;---------------------[攻撃]
[State 225, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 225, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 6
MoveType = I

[State 225, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 225, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = [4,5]
Attr = S,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 70, 0
GetPower = 80, 60
GivePower = 40, 30
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -20, -60
HitSound = S1, 6
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(19 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(19 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(19 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(19 * FVar(3))
YAccel = .35
Ground.Velocity = -0.5, -7
Guard.Velocity = -8
Air.Velocity = -0.5, -6
AirGuard.Velocity = -1.5, -1
Down.Velocity = -4, -2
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
Fall.RecoverTime = Floor(30 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 225, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;スペシャルアタック
;-------------------------------------------------------------------------
[Statedef 250]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 250
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 250, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 250, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 250, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.90 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 250, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 250, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = 0, 3
Persistent = 0
IgNoreHitPause = 1

;---------------------[移動]
[State 250, 前進]
Type = PosAdd
TriggerAll = Time = 0
Trigger1 = PrevStateNo = 210
Trigger2 = PrevStateNo = 220
Trigger3 = PrevStateNo = 225
Trigger4 = PrevStateNo = 410
Trigger5 = PrevStateNo = 420
X = 12

;---------------------[変数]
[State 250, エリアルレイヴ始動フラグOFF]
Type = VarSet
Trigger1 = 1
V = 10
Value = (Var(10) | 128) - 128

[State 250, エリアルレイヴ始動フラグON]
Type = VarSet
Trigger1 = MoveHit = [1,6]
V = 10
Value = (Var(10) | 128)
IgNoreHitPause = 1

[State 250, エリアルレイヴフラグON]
Type = VarSet
Trigger1 = MoveHit
V = 10
Value = (Var(10) | 1024)
IgNoreHitPause = 1

;---------------------[攻撃]
[State 250, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 250, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 4
MoveType = I

[State 250, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 250, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 3
Attr = S,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 80, 0
GetPower = 100, 75
GivePower = 50, 35
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8003
Guard.SparkNo = S8010
SparkXY = -25, -45
HitSound = S1, 3
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(19 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(19 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(19 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(19 * FVar(3))
YAccel = .28
Ground.Velocity = -1, -13
Guard.Velocity = -1
Air.Velocity = -1, -13
AirGuard.Velocity = -1, -4
Down.Velocity = -4, -2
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
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 250, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;しゃがみ弱攻撃
;-------------------------------------------------------------------------
[Statedef 400]
Type    = C
MoveType= A
Physics = C
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 400
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 400, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 400, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 400, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
TriggerAll = AnimElemNo(0) = 2
Trigger1 = 1 || FVar(0) := 0.75 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 400, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
TriggerAll = AnimElemNo(0) = 4
Trigger1 = 1 || FVar(0) := 0.75 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 400, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
IgNoreHitPause = 1

;---------------------[効果音]
[State 400, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = 0, 0
Persistent = 0
IgNoreHitPause = 1

[State 400, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 0, 0
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 400, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 400, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 5
MoveType = I

[State 400, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 400, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
Trigger1 = AnimElem = 2
Trigger2 = AnimElem = 4
Attr = C,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Light    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 2,Hit    ;Hit,Miss,Dodge
Damage = 30, 0
GetPower = 20, 15
GivePower = 10, 5
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8001
Guard.SparkNo = S8010
SparkXY = -15, -20
HitSound = S1, 0
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = Floor(11 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(11 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(11 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 8
Guard.HitTime = 8
Guard.CtrlTime = 8
AirGuard.HitTime = 8
AirGuard.CtrlTime = 8
Down.HitTime = Floor(11 * FVar(3))
YAccel = .35
Ground.Velocity = -1.5, 0
Guard.Velocity = -2.5
Air.Velocity = -0.5, -2.5
AirGuard.Velocity = -1.5, -2.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -2
Guard.CornerPush.VelOff = -2
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -2
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(20 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 400, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;-------------------------------------------------------------------------
;しゃがみ中攻撃
;-------------------------------------------------------------------------
[Statedef 410]
Type    = C
MoveType= A
Physics = C
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 410
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 410, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 410, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 410, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.80 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 410, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 410, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = 0, 1
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 410, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 410, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 4
MoveType = I

[State 410, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 410, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 3
Attr = C,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Medium   ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 3,Hit    ;Hit,Miss,Dodge
Damage = 53, 0
GetPower = 60, 40
GivePower = 30, 20
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8002
Guard.SparkNo = S8010
SparkXY = -25, -25
HitSound = S1, 1
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(16 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 14
Guard.HitTime = 14
Guard.CtrlTime = 14
AirGuard.HitTime = 14
AirGuard.CtrlTime = 14
Down.HitTime = Floor(16 * FVar(3))
YAccel = .35
Ground.Velocity = -3, 0
Guard.Velocity = -4
Air.Velocity = -0.5, -2.5
AirGuard.Velocity = -1.5, -2.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -5
Guard.CornerPush.VelOff = -6
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -3
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(40 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 410, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;-------------------------------------------------------------------------
;しゃがみ強攻撃
;-------------------------------------------------------------------------
[Statedef 420]
Type    = C
MoveType= A
Physics = C
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 420
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 420, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 420, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 420, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.90 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 420, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 420, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 0, 2
Persistent = 0
IgNoreHitPause = 1

;---------------------[移動]
[State 420, 前進]
Type = PosAdd
TriggerAll = Time = 0
Trigger1 = PrevStateNo = 210
Trigger2 = PrevStateNo = 410
X = 12

;---------------------[攻撃]
[State 420, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 420, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 5
MoveType = I

[State 420, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 420, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 4
Attr = C,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = LA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 60, 0
GetPower = 80, 60
GivePower = 40, 30
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8004
Guard.SparkNo = S8010
SparkXY = -35, -25
HitSound = S1, 2
GuardSound = S1, 100
Ground.Type = Low  ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = Floor(21 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(21 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(21 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(21 * FVar(3))
YAccel = .65
Ground.Velocity = -0.5, -4.5
Guard.Velocity = -5
Air.Velocity = -0.5, -4.5
AirGuard.Velocity = -1.5, -4.5
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = -5
Guard.CornerPush.VelOff = -6
Air.CornerPush.VelOff = -2
AirGuard.CornerPush.VelOff = -3
Down.CornerPush.VelOff = -2
Air.Juggle = 0
SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(20 * FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 420, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;-------------------------------------------------------------------------
;空中弱攻撃
;-------------------------------------------------------------------------
[Statedef 600]
Type    = A
MoveType= A
Physics = A
Juggle  = 0
Ctrl = 0
Anim = 600
PowerAdd = 0
SprPriority = 2

;---------------------[初期処理]
[State 600, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 600, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 600, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.75 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 600, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 600, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = 0, 0
Persistent = 0
IgNoreHitPause = 1

;---------------------[状態変化]
[State 600, Physics = N]
Type = StateTypeSet
Trigger1 = Var(23) > 0
Physics = N

;---------------------[速度]
[State 600, 失速]
Type = VelMul
Trigger1 = Var(23) > 0
X = 0.9
Y = 0.9

[State 600, 停止]
Type = VelSet
Trigger1 = Var(23) > 0
Trigger1 = Vel X = [-0.20,0.20]
X = 0

[State 600, 停止]
Type = VelSet
Trigger1 = Var(23) > 0
Trigger1 = Vel Y = [-0.20,0.20]
Y = 0

[State 600, 失速]
Type = VelMul
Trigger1 = PrevStateNo = [100,199]
Trigger2 = PrevStateNo = [500,599]
X = 0.9

;---------------------[攻撃]
[State 600, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 600, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 4
MoveType = I

[State 600, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 600, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = [2,3]
Attr = A,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = HA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Light    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 2,Hit    ;Hit,Miss,Dodge
Damage = 40, 0
GetPower = 40, 30
GivePower = 20, 15
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8001
Guard.SparkNo = S8010
SparkXY = -25, -50
HitSound = S1, 0
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(6 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(6 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(6 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 5
Guard.HitTime = 5
Guard.CtrlTime = 5
AirGuard.HitTime = 5
AirGuard.CtrlTime = 5
Down.HitTime = Floor(6 * FVar(3))
YAccel = .35
Ground.Velocity = -3, 0
Guard.Velocity = -3
Air.Velocity = -1, -7.5
AirGuard.Velocity = -2, -2
Down.Velocity = -3, -2
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(20 * FVar(4))
Fall.Damage = 0
ID = 600
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 600, 着地へ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

[State 600, 飛行状態へ]
Type = ChangeState
TriggerAll = Var(23) > 0
Trigger1 = AnimTime = 0
Value = 501

[State 600, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

;-------------------------------------------------------------------------
;空中中攻撃
;-------------------------------------------------------------------------
[Statedef 610]
Type    = A
MoveType= A
Physics = A
Juggle  = 0
Ctrl = 0
Anim = 610
PowerAdd = 0
SprPriority = 2

;---------------------[初期処理]
[State 610, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 610, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 610, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.80 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 610, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 610, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = 0, 1
Persistent = 0
IgNoreHitPause = 1

;---------------------[状態変化]
[State 610, Physics = N]
Type = StateTypeSet
Trigger1 = Var(23) > 0
Physics = N

;---------------------[速度]
[State 610, 失速]
Type = VelMul
Trigger1 = Var(23) > 0
X = 0.9
Y = 0.9

[State 610, 停止]
Type = VelSet
Trigger1 = Var(23) > 0
Trigger1 = Vel X = [-0.20,0.20]
X = 0

[State 610, 停止]
Type = VelSet
Trigger1 = Var(23) > 0
Trigger1 = Vel Y = [-0.20,0.20]
Y = 0

[State 610, 失速]
Type = VelMul
Trigger1 = PrevStateNo = [100,199]
Trigger2 = PrevStateNo = [500,599]
X = 0.9

;---------------------[攻撃]
[State 610, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 610, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 4
MoveType = I

[State 610, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 610, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = 3
Attr = A,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = HA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Medium   ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 3,Hit    ;Hit,Miss,Dodge
Damage = 55, 0
GetPower = 60, 40
GivePower = 30, 20
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8002
Guard.SparkNo = S8010
SparkXY = -15, -65
HitSound = S1, 1
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(12 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(12 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(12 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 10
Guard.HitTime = 10
Guard.CtrlTime = 10
AirGuard.HitTime = 10
AirGuard.CtrlTime = 10
Down.HitTime = Floor(12 * FVar(3))
YAccel = .35
Ground.Velocity = -4, 0
Guard.Velocity = -5
Air.Velocity = -1, -6
AirGuard.Velocity = -2, -2
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(28 * FVar(4))
Fall.Damage = 0
ID = 600
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 610, 着地へ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

[State 610, 飛行状態へ]
Type = ChangeState
TriggerAll = Var(23) > 0
Trigger1 = AnimTime = 0
Value = 501

[State 610, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

;-------------------------------------------------------------------------
;空中強攻撃
;-------------------------------------------------------------------------
[Statedef 620]
Type    = A
MoveType= A
Physics = A
Juggle  = 0
Ctrl = 0
Anim = 620
PowerAdd = 0
SprPriority = 2

;---------------------[初期処理]
[State 620, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 620, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

;---------------------[連続技補正]
[State 620, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 620, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 0
IgNoreHitPause = 1

;---------------------[効果音]
[State 620, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = 0, 2
Persistent = 0
IgNoreHitPause = 1

;---------------------[状態変化]
[State 620, Physics = N]
Type = StateTypeSet
Trigger1 = Var(23) > 0
Physics = N

;---------------------[速度]
[State 620, 失速]
Type = VelMul
Trigger1 = Var(23) > 0
X = 0.9
Y = 0.9

[State 620, 停止]
Type = VelSet
Trigger1 = Var(23) > 0
Trigger1 = Vel X = [-0.20,0.20]
X = 0

[State 620, 停止]
Type = VelSet
Trigger1 = Var(23) > 0
Trigger1 = Vel Y = [-0.20,0.20]
Y = 0

[State 620, 失速]
Type = VelMul
Trigger1 = PrevStateNo = [100,199]
Trigger2 = PrevStateNo = [500,599]
X = 0.9

;---------------------[攻撃]
[State 620, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 620, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 8
MoveType = I

[State 620, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 620, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
Trigger1 = AnimElemNo(0) = [6,7]
Attr = A,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = HA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 70, 0
GetPower = 80, 60
GivePower = 40, 30
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8004
Guard.SparkNo = S8010
SparkXY = -30, -20
HitSound = S1, 2
GuardSound = S1, 100
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(14 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(14 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(14 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 12
Guard.HitTime = 12
Guard.CtrlTime = 12
AirGuard.HitTime = 12
AirGuard.CtrlTime = 12
Down.HitTime = Floor(14 * FVar(3))
YAccel = .35
Ground.Velocity = -10, 0
Guard.Velocity = -10
Air.Velocity = -1, -5
AirGuard.Velocity = -2, -2
Down.Velocity = -10, -2
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(30 * FVar(4))
Fall.Damage = 0
ID = 600
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[ステート移行]
[State 620, 着地へ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

[State 620, 飛行状態へ]
Type = ChangeState
TriggerAll = Var(23) > 0
Trigger1 = AnimTime = 0
Value = 501

[State 620, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

;-------------------------------------------------------------------------
;空中スペシャルアタック
;-------------------------------------------------------------------------
[Statedef 650]
Type    = A
MoveType= A
Physics = A
Juggle  = 0
Ctrl = 0
Anim = 650
PowerAdd = 0
SprPriority = 2

;---------------------[初期処理]
[State 650, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 650, アニメ切替 : Xファクター状態]
Type = ChangeAnim
TriggerAll = Var(21) > 0
Trigger1 = Time = 0
Value = Anim + 100000 * Var(21)

[State 650, 角度]
Type = AngleDraw
Trigger1 = 1
Value = -20
IgNoreHitPause = 1

[State 650, ヒット回数初期化]
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

[State 650, ヒット回数]
Type = VarAdd
Trigger1 = MoveContact = 1 || MoveReversed = 1
V = 5
Value = 1

;---------------------[連続技補正]
[State 650, 補正値計算]
Type = Null
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
Trigger1 = 1 || FVar(0) := 0.85 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(3) := 0.95 ** Enemy(Var(57)),GetHitVar(HitCount)
Trigger1 = 1 || FVar(4) := 0.975 ** (Enemy(Var(57)),GetHitVar(HitCount) - FVar(6))
Persistent = 10
IgNoreHitPause = 1

[State 650, 最低ダメージ保証]
Type = VarSet
TriggerAll = !MoveReversed
TriggerAll = MoveHit = 1
Trigger1 = FVar(0) <= IfElse(Var(20) > 0,0.35,0.10)
FV = 0
Value = IfElse(Var(20) > 0,0.35,0.10)
Persistent = 10
IgNoreHitPause = 1

;---------------------[効果音]
[State 650, SE : 振り音]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = 0, 3
Persistent = 0
IgNoreHitPause = 1

;---------------------[速度]
[State 650, 失速]
Type = VelMul
Trigger1 = PrevStateNo = [100,199]
Trigger2 = PrevStateNo = [500,599]
X = 0.9

;---------------------[変数]
[State 650, エリアルフィニッシュON]
Type = VarSet
TriggerAll = (Var(10) & 1024)
TriggerAll = NumTarget(650)
Trigger1 = MoveHit = 1
V = 10
Value = (Var(10) | 2048)
Persistent = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 650, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 650, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 13
MoveType = I

[State 650, カウンターヒット演出]
Type = EnvColor
TriggerAll = (Var(10) & 2)
TriggerAll = !MoveReversed
Trigger1 = MoveHit = 1
Value = 255,255,255
Under = 1
Time = 1
MoveTime = 1
Persistent = 0
IgNoreHitPause = 1

[State 650, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = AnimElemNo(0) = [4,12]
TriggerAll = Var(5) < 3
Trigger1 = !MoveContact && !MoveReversed
Trigger2 = MoveContact = 3 || MoveReversed = 3
Attr = A,NA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = HA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Hard     ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 4,Hit    ;Hit,Miss,Dodge
Damage = 35, 0
GetPower = 30, 20
GivePower = 15, 10
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8010
SparkXY = -30, -20
HitSound = S1, 7
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = Floor(8 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Ground.HitTime = Floor(8 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Air.HitTime = Floor(8 * FVar(3)) + IfElse((Var(10) & 2),2,0)
Guard.SlideTime = 6
Guard.HitTime = 6
Guard.CtrlTime = 6
AirGuard.HitTime = 6
AirGuard.CtrlTime = 6
Down.HitTime = Floor(8 * FVar(3))
YAccel = .65
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -1, -4
AirGuard.Velocity = -2, -2
Down.Velocity = -4, -2
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 1
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Floor(50 * FVar(4))
Fall.Damage = 0
ID = 650
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[相手制御]
[State 650, 相手地面バウンド状態へ]
Type = TargetState
TriggerAll = (Var(10) & 1024)
TriggerAll = NumTarget(650)
Trigger1 = MoveHit = 1
Value = 50300
ID = 650
Persistent = 10
IgNoreHitPause = 1

[State 650, 相手を振り向かせる]
Type = TargetFacing
TriggerAll = (Var(10) & 1024)
TriggerAll = NumTarget(650)
Trigger1 = MoveHit = 1
Trigger1 = Facing = Target(650),Facing
Value = -1
ID = 650
Persistent = 10
IgNoreHitPause = 1

;---------------------[ヘルパー]
[State 650, ヘルパー呼出]
Type = Helper
TriggerAll = (Var(10) & 1024)
TriggerAll = NumTarget(650)
TriggerAll = NumHelper(65000) = 0
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "Hit"
ID = 65000
Pos = 0, 0
PosType = P2
Facing = 1
StateNo = 65000
KeyCtrl = 0
OwnPal = 1
Size.XScale = 0.5
Size.YScale = 0.5
Persistent = 0
IgNoreHitPause = 1

[State 650, エフェクト]
Type = Helper
Trigger1 = AnimElem = 1
HelperType = Normal
Name = "Effect"
ID = 651
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 651
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.5
Size.YScale = 0.5
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 650, 着地へ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

[State 650, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 51
Ctrl = 1

;-------------------------------------------------------------------------
;投げ : 掴み
;-------------------------------------------------------------------------
[Statedef 800]
Type    = S
MoveType= A
Physics = S
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 800
PowerAdd = 0
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 800, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[コマンド判定]
[State 800, 前後判定 : 前]
Type = VarSet
Trigger1 = Time = 0
V = 10
Value = (Var(10) | 4) - 4

[State 800, 前後判定 : 後ろ]
Type = VarSet
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = Command = "holdback"
V = 10
Value = (Var(10) | 4)

;---------------------[攻撃]
[State 800, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 800, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = AnimElem = 2
MoveType = I

[State 800, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
TriggerAll = Enemy(Var(57)),StateNo != [30,49]
Trigger1 = AnimElemNo(0) = 1
Attr = S,NT         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = M-        ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
Priority = 1,Miss   ;Hit,Miss,Dodge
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
ID = 800
NoChainID = 9999
NumHits = 0

;---------------------[相手制御]
[State 800, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(800)
TriggerAll = Target(800),IsHelper = 0
Trigger1 = MoveHit
Value = 820
ID = 800
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 800, 投げ成立ステートへ]
Type = ChangeState
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 820
Trigger1 = MoveHit
Value = 810
Persistent = 0
IgNoreHitPause = 1

[State 800, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;空中投げ : 掴み
;-------------------------------------------------------------------------
[Statedef 805]
Type    = A
MoveType= A
Physics = A
Juggle  = 0
Ctrl = 0
Anim = 805
PowerAdd = 0
SprPriority = 2

;---------------------[初期処理]
[State 805, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[コマンド判定]
[State 805, 前後判定 : 前]
Type = VarSet
Trigger1 = Time = 0
V = 10
Value = (Var(10) | 4) - 4

[State 805, 前後判定 : 後ろ]
Type = VarSet
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = Command = "holdback"
V = 10
Value = (Var(10) | 4)

;---------------------[攻撃]
[State 805, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 805, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
Trigger1 = AnimElemNo(0) = 1
Attr = A,NT         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = A-        ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
Priority = 1,Miss   ;Hit,Miss,Dodge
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
ID = 800
NoChainID = 9999
NumHits = 0

;---------------------[相手制御]
[State 805, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(800)
TriggerAll = Target(800),IsHelper = 0
Trigger1 = MoveHit
Value = 840
ID = 800
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 805, 投げ成立ステートへ]
Type = ChangeState
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 840
Trigger1 = MoveHit
Value = 830
Persistent = 0
IgNoreHitPause = 1

[State 805, 空中強攻撃へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 620

;-------------------------------------------------------------------------
;投げ : 投げ成立
;-------------------------------------------------------------------------
[Statedef 810]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 810
PowerAdd = 0

;---------------------[例外処理]
[State 810, 相手がいない場合は退去]
Type = ChangeState
TriggerAll = AnimElemTime(6) < 0
Trigger1 = NumTarget(800) = 0
Value = 0
Ctrl = 1

;---------------------[相手方向]
[State 810, 自分振り向く]
Type = Turn
Trigger1 = AnimElemTime(4) = 0
Trigger1 = (Var(10) & 4)

[State 810, 相手振り向かせる]
Type = TargetFacing
Trigger1 = AnimElemTime(4) = 0
Trigger1 = (Var(10) & 4)
Value = -1

;---------------------[演出]
[State 810, 画面端に余白を作る]
Type = Width
Trigger1 = AnimElemTime(6) < 0
Edge = 50,0

[State 810, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0

;---------------------[サウンド]
[State 810, SE : 掴み]
Type = PlaySnd
Trigger1 = Time = 0
Value = 810, 0

[State 810, SE : 放り投げ]
Type = PlaySnd
Trigger1 = AnimElemTime(6) = 0
Value = 0, 3

[State 810, SE : 地面叩きつけ]
Type = PlaySnd
Trigger1 = NumTarget
Trigger1 = AnimElemTime(6) = 0
Value = 5100, 0

;---------------------[無敵]
[State 810, 無敵]
Type = NotHitBy
Trigger1 = AnimElemTime(6) < 0
Value = SCA,AA,AP,AT
Time = 1

;---------------------[演出]
[State 810, shake]
Type = EnvShake
Trigger1 = NumTarget
Trigger1 = Target,StateNo = 821
Time = 12
Freq = 60
Ampl = 6
Persistent = 0

[State 810, Effect]
Type = Explod
Trigger1 = NumTarget
Trigger1 = AnimElemTime(6) = 0
Anim = 7010
ID = 7010
Pos = 82, 0
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.75, 0.75
SprPriority = -5
OwnPal = 1

;---------------------[相手制御]
[State 810, 掴んだ相手の位置]
Type = TargetBind
Trigger1 = AnimElemTime(2) < 0
Time = 1
ID = 800
Pos = 66, -76

[State 810, 掴んだ相手の位置2]
Type = TargetBind
Trigger1 = AnimElemTime(2) >= 0
Trigger1 = AnimElemTime(3) < 0
Time = 1
ID = 800
Pos = 60, -77

[State 810, 掴んだ相手の位置3]
Type = TargetBind
Trigger1 = AnimElemTime(3) >= 0
Trigger1 = AnimElemTime(4) < 0
Time = 1
ID = 800
Pos = -4, -72

[State 810, 掴んだ相手の位置4]
Type = TargetBind
Trigger1 = AnimElemTime(4) >= 0
Trigger1 = AnimElemTime(5) < 0
Time = 1
ID = 800
Pos = 52, -70

[State 810, 掴んだ相手の位置5]
Type = TargetBind
Trigger1 = AnimElemTime(5) >= 0
Trigger1 = AnimElemTime(6) < 0
Time = 1
ID = 800
Pos = 72, -38

[State 810, 掴んだ相手の位置6]
Type = TargetBind
Trigger1 = AnimElemTime(6) = 0
Time = 1
ID = 800
Pos = 82, 0

[State 810, ヒット数を増やす]
Type = HitAdd
Trigger1 = AnimElemTime(6) = 0
Value = 1

[State 810, ゲージ増加]
Type = PowerAdd
Trigger1 = AnimElemTime(6) = 0
Value = 80

[State 810, 掴んだ相手のゲージ増加]
Type = TargetPowerAdd
Trigger1 = AnimElemTime(6) = 0
Value = 40
ID = 800

[State 810, 掴んだ相手のライフ減少]
Type = TargetLifeAdd
Trigger1 = AnimElemTime(6) = 0
Value = -Floor(80 * Const(Data.Attack) / 100 * FVar(0) * FVar(2) * FVar(1))
ID = 800

[State 810, 投げ抜け判定OFF]
Type = VarSet
Trigger1 = Time = 0
Trigger2 = Time > 8
V = 5
Value = 0

[State 810, 投げ抜け可能状態の判定]
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 0

[State 810, 投げ抜け可能ON]
Type = VarSet
TriggerAll = Time = 0
TriggerAll = NumHelper(60660000 + ID)
Trigger1 = Helper(60660000 + ID),Var(0)
Trigger2 = Helper(60660000 + ID),Var(1) = 52
V = 6
Value = 1

[State 810, 投げ抜け判定ON]
type = VarSet
TriggerAll = PalNo != [9,12]
TriggerAll = Var(6)
TriggerAll = NumTarget(800)
TriggerAll = Time = [0,7]
Trigger1 = Target(800),Command = "holdfwd" || Target(800),Command = "holdback"
Trigger1 = Target(800),Command = "b"
V = 5
Value = 1

[State 810, 掴んだ相手のステート変更]
Type = TargetState
TriggerAll = NumTarget(800)
Trigger1 = Var(5)
Trigger1 = Time = 8
Value = 860
ID = 800

[State 810, 掴んだ相手のステート変更]
Type = TargetState
Trigger1 = AnimElemTime(6) = 0
Value = 821
ID = 800

[State 810, 投げ抜け時に向き戻す]
Type = Turn
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 860
Trigger1 = (Var(10) & 4)

[State 810, 投げ抜け時に相手向き戻す]
Type = TargetFacing
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 860
Trigger1 = (Var(10) & 4)
Value = -1

;---------------------[連続技補正]
[State 810, 補正値計算 : 投げ始動補正]
Type = Null
Trigger1 = AnimElemTime(6) = 0
Trigger1 = 1 || FVar(2) := FVar(2) * 0.5
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 810, 投げ抜けられ]
Type = ChangeState
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 860
Value = 850

[State 810, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;ENEMY : 掴まれ
;-------------------------------------------------------------------------
[Statedef 820]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
PowerAdd = 0

;---------------------[例外処理]
[State 820, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 820, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 820, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 820

;---------------------[演出]
[State 820, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 820, 落下解除]
Type = HitFallSet
Trigger1 = !GetHitVar(IsBound)
Value = 0
XVel = -7

[State 820, 立ちの姿勢へ]
Type = StateTypeSet
Trigger1 = !GetHitVar(IsBound)
StateType = S

[State 820, ステート返還直前に着陸]
Type = PosSet
Trigger1 = !GetHitVar(IsBound)
Y = 0

;---------------------[ステート移行]
[State 820, ステート返還]
Type = SelfState
Trigger1 = !GetHitVar(IsBound)
Value = 5000

;-------------------------------------------------------------------------
;ENEMY : 投げられ
;-------------------------------------------------------------------------
[Statedef 821]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0

;---------------------[例外処理]
[State 821, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 821, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[移動]
[State 821, Pos]
Type = PosSet
Trigger1 = 1
Y = 0

;---------------------[演出]
[State 821, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 821, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[アニメ]
[State 821, 喰らい中のアニメ指定(保険)]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 821
Persistent = 0

;---------------------[ステート移行]
[State 821, ダウンステートへ]
Type = ChangeState
Trigger1 = Time >= 12
Value = 55101

;-------------------------------------------------------------------------
;空中投げ : 投げ成立
;-------------------------------------------------------------------------
[Statedef 830]
Type    = A
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 830
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 830, 相手がいない場合は退去]
Type = ChangeState
Trigger1 = NumTarget(800) = 0
Value = 51
Ctrl = 1

;---------------------[演出]
[State 830, 画面端に余白を作る]
Type = Width
Trigger1 = 1
Edge = 30,0

[State 830, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0

;---------------------[サウンド]
[State 830, SE : 掴み]
Type = PlaySnd
Trigger1 = Time = 0
Value = 810, 0

;---------------------[無敵]
[State 830, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;---------------------[速度]
[State 830, Vel]
type=velmul
trigger1= vel x
x=.97

[State 830, Vel]
type=velmul
trigger1= 1
y=.95

[State 830, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = -3

;---------------------[ヘルパー]
[State 830, jet]
type=helper
trigger1= !numhelper(6020)
helpertype=normal
stateno=6026
ID=6020
name="Jets"
postype=p1
ownpal=1

;---------------------[相手制御]
[State 830, 掴んだ相手の位置]
Type = TargetBind
Trigger1 = 1
Time = 1
ID = 800
Pos = 42, -81

[State 830, 投げ抜け判定OFF]
Type = VarSet
Trigger1 = Time = 0
Trigger2 = Time > 8
V = 5
Value = 0

[State 830, 投げ抜け可能状態の判定]
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 0

[State 830, 投げ抜け可能ON]
Type = VarSet
TriggerAll = Time = 0
TriggerAll = NumHelper(60660000 + ID)
Trigger1 = Helper(60660000 + ID),Var(0)
Trigger2 = Helper(60660000 + ID),Var(1) = 52
V = 6
Value = 1

[State 830, 投げ抜け判定ON]
type = VarSet
TriggerAll = PalNo != [9,12]
TriggerAll = Var(6)
TriggerAll = NumTarget(800)
TriggerAll = Time = [0,7]
Trigger1 = Target(800),Command = "holdfwd" || Target(800),Command = "holdback"
Trigger1 = Target(800),Command = "b"
V = 5
Value = 1

[State 830, 掴んだ相手のステート変更]
Type = TargetState
TriggerAll = NumTarget(800)
Trigger1 = Var(5)
Trigger1 = Time = 8
Value = 865
ID = 800

[State 830, 掴んだ相手の位置(投げ抜け時)]
Type = TargetBind
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 865
Time = 1
ID = 800
Pos = 50, -50

;---------------------[ステート移行]
[State 830, 投げ抜けられ]
Type = ChangeState
TriggerAll = NumTarget(800)
Trigger1 = Target(800),StateNo = 865
Value = 855

[State 830, 下降へ]
Type = ChangeState
Trigger1 = Time = 60
Value = 831

;-------------------------------------------------------------------------
;下降
;-------------------------------------------------------------------------
[Statedef 831]
Type    = A
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 831
PowerAdd = 0

;---------------------[無敵]
[State 831, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1

;---------------------[速度]
[State 831, Vel]
type=velset
Trigger1 = Time = 0
x=-10
y=-10

[State 831, Vel]
type=VelMul
trigger1= 1
X=.92

[State 831, Vel]
type=velset
Trigger1 = AnimElemTime(6) = 0
x=0

;---------------------[重力]
[State 831, Vel]
type=veladd
trigger1= 1
y=.7

;---------------------[サウンド]
[State 831, SE : 放り投げ]
Type = PlaySnd
trigger1= animelem=4 || animelem=6 || animelem=8
Value = 0, 3
Channel = 1

;---------------------[エフェクト]
[State 831, spiral]
type=explod
trigger1= animelem=5
anim=6265
ID=6265
sprpriority=2
postype=p1
facing=-1
bindtime=-1
ownpal=1

;---------------------[相手制御]
[State 831, Bind 1]
type=targetbind
trigger1= animelemtime(1)>=0 && animelemtime(2)<0
pos=42,-81
[State 831, Bind 2]
type=targetbind
trigger1= animelemtime(2)>=0 && animelemtime(3)<0
pos=25,-95
[State 831, Bind 3]
type=targetbind
trigger1= animelemtime(3)>=0 && animelemtime(4)<0
pos=2,-98
[State 831, Bind 4]
type=targetbind
trigger1= animelemtime(4)>=0 && animelemtime(5)<0
pos=-23,-90
[State 831, Bind 5]
type=targetbind
trigger1= animelemtime(5)>=0 && animelemtime(6)<0
pos=-37,-74
[State 831, Bind 6]
type=targetbind
trigger1= animelemtime(6)>=0 && animelemtime(7)<0
trigger2= animelemtime(9)>=4
pos=2,-38
[State 831, Bind 7]
type=targetbind
trigger1= animelemtime(7)>=0 && animelemtime(8)<0
pos=48,-41
[State 831, Bind 8]
type=targetbind
trigger1= animelemtime(8)>=0 && animelemtime(9)<0
pos=2,-44
[State 831, Bind 9]
type=targetbind
trigger1= animelemtime(9)>=0 && animelemtime(9)<4
pos=-46,-41

[State 831, 掴んだ相手のステート変更]
Type = TargetState
Trigger1 = Time = 0
Value = 841
ID = 800

;---------------------[ステート移行]
[State 831, 着地～飛び退きへ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -Ceil(Vel Y)
Value = 832

;-------------------------------------------------------------------------
;着地～飛び退き
;-------------------------------------------------------------------------
[Statedef 832]
Type    = C
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 832
PowerAdd = 0

;---------------------[相手方向]
[State 832, 自分振り向く]
Type = Turn
Trigger1 = Time = 0
Trigger1 = (Var(10) & 4)

[State 832, 相手振り向かせる]
Type = TargetFacing
Trigger1 = Time = 0
Trigger1 = (Var(10) & 4)
Value = -1

;---------------------[移動]
[State 832, Pos]
type=posset
trigger1= animelemtime(2)<0
y=0

;---------------------[速度]
[State 832, Vel]
type=velset
trigger1= animelemtime(2)<0
x=0
y=0

[State 832, Vel]
type=velset
trigger1= animelem=2
x=-2
y=-7

;---------------------[ステートタイプ]
[State 832, Type]
type=statetypeset
trigger1= animelemtime(2)>=0
statetype=A
physics=A

;---------------------[演出]
[State 832, shake]
type=envshake
trigger1= !time
time=18
freq=120
ampl=6

;---------------------[サウンド]
[State 832, Snd]
type=playsnd
trigger1= !time
value=5100,0

;---------------------[エフェクト]
[State 832, Dust]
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
[State 832, Bind 1]
type=targetbind
trigger1= animelemtime(1)>=0 && animelemtime(2)<0
pos=48,0

[State 832, ヒット数を増やす]
Type = HitAdd
Trigger1 = Time = 0
Value = 1

[State 832, ゲージ増加]
Type = PowerAdd
Trigger1 = Time = 0
Value = 80

[State 832, 掴んだ相手のゲージ増加]
Type = TargetPowerAdd
Trigger1 = Time = 0
Value = 40
ID = 800

[State 832, 掴んだ相手のライフ減少]
Type = TargetLifeAdd
Trigger1 = Time = 0
Value = -Floor(80 * Const(Data.Attack) / 100 * FVar(0) * FVar(2) * FVar(1))
ID = 800

[State 832, 掴んだ相手のステート変更]
Type = TargetState
Trigger1 = Time = 0
Value = 842
ID = 800

;---------------------[連続技補正]
[State 832, 補正値計算 : 投げ始動補正]
Type = Null
Trigger1 = Time = 0
Trigger1 = 1 || FVar(2) := FVar(2) * 0.5
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 832, 着地へ]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

;-------------------------------------------------------------------------
;ENEMY : 掴まれ
;-------------------------------------------------------------------------
[Statedef 840]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
PowerAdd = 0

;---------------------[例外処理]
[State 840, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 840, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 840, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 840

;---------------------[演出]
[State 840, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 840, ステート返還]
Type = SelfState
Trigger1 = !GetHitVar(IsBound)
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : 投げられ
;-------------------------------------------------------------------------
[Statedef 841]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0

;---------------------[例外処理]
[State 841, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 841, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 841, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 841

[State 841, spr]
type=sprpriority
trigger1= (animelemtime(6)>=0 && animelemtime(7)<0) || animelemtime(8)>=8
value=2

[State 841, spr]
type=sprpriority
trigger1= (animelemtime(6)<0 || animelemtime(7)>=0) && animelemtime(8)<8
value=0

;---------------------[演出]
[State 841, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 841, ステート返還]
Type = SelfState
Trigger1 = !GetHitVar(IsBound)
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : 放られ
;-------------------------------------------------------------------------
[Statedef 842]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0
SprPriority = 0

;---------------------[例外処理]
[State 842, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 842, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[速度]
[State 842, 吹っ飛び速度]
Type = VelSet
Trigger1 = AnimElemTime(2) = 0
X = -2
Y = -6

;---------------------[重力]
[State 842, 重力]
Type = VelAdd
Trigger1 = AnimElemTime(2) >= 0
Y = 0.45

;---------------------[演出]
[State 842, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 842, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

;---------------------[アニメ]
[State 842, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 842

[State 842, Turn]
Type = Turn
TriggerAll = AnimElemTime(2) >= 0
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -10
Persistent=0

;---------------------[ステート移行]
[State 842, ダウンステートへ]
Type = ChangeState
TriggerAll = AnimElemTime(2) >= 0
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= -10
Value = 55100

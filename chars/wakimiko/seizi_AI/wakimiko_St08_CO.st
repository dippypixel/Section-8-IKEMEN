
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち
;--------------------------------------------------
[StateDef 0]
Type = S
Physics = S
SprPriority = 0

[State 0, ChangeAnim_1]
type = ChangeAnim
triggerall = var(50) = 0
trigger1 = Anim != 0 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 0

[State 0, ChangeAnim_2]
type = ChangeAnim
triggerall = var(50) = 1
trigger1 = Anim != 1 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 1

[State 0, VelSet]
Type = VelSet
Trigger1 = Time = 0
Y = 0

[State 0, VelSet]
Type = VelSet
Trigger1 = Abs(Vel X) < 2
Trigger2 = Time = 4
X = 0

[State 0, ChangeState]
Type = ChangeState
Trigger1 = !Alive
Value = 5050

[State 0, NotHitBy];開戦前攻撃防止
Type = NotHitBy
Trigger1 = RoundState < 2
Value = SCA
Time = 30

;---------- 異常ヘルパー削除
[State 0, DestroySelf]
Type = DestroySelf
Trigger1 = IsHelper

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがむ
;--------------------------------------------------
[StateDef 10]
Type = C
Physics = C
Anim = 10

[State 10, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0

[State 10, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ
;--------------------------------------------------
[StateDef 11]
Type = C
Physics = C
Anim = 11
SprPriority = 0

[State 11, Null]
Type = Null
Trigger1 = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立つ
;--------------------------------------------------
[StateDef 12]
Type = S
Physics = S
Anim = 12

[State 12, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0

;---------------------------------------------------------------------------
; FrontWalk_AI
[Statedef 18]
type    = S
physics = S
sprpriority = 0
ctrl = 0

[State 18, 1]
type = Turn
trigger1 = P2dist X < 0

[State 18, 1]
type = VelSet
trigger1 = 1
x = const(velocity.walk.fwd.x)

[State 18, 3]
type = ChangeAnim
triggerall = vel x > 0
trigger1 = Anim != 20 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 20

[State 18, 5]
type = ChangeState 
trigger1 = vel X = 0 
value = 0 
ctrl = 1 

;---------------------------------------------------------------------------
; BackWalk_AI
[Statedef 19]
type    = S
physics = S
sprpriority = 0
ctrl = 0

[State 19, 1]
type = Turn
trigger1 = P2dist X < 0

[State 19, 2]
type = VelSet
trigger1 = 1
x = const(velocity.walk.back.x)

[State 19, 4]
type = ChangeAnim
triggerall = vel x < 0
trigger1 = Anim != 21 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 21

[State 19, 5] 
type = ChangeState 
trigger1 = vel X = 0
value = 0 
ctrl = 1 

[State 19, 5] 
type = ChangeState 
trigger1 = p2bodydist X > 150
value = 20
ctrl = 1 

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]歩く
;--------------------------------------------------
[StateDef 20]
Type = S
Physics = S
SprPriority = 0

[State -1, AI]
Type = ChangeState
triggerall = var(59) > 0
trigger1 = time = 0
trigger1 = var(58)
value = 0
ctrl = 1
IgnoreHitPause = 1

[State 20, VelSet]
Type = VelSet
trigger1 = !var(59)
Trigger1 = Command != "holdback"
trigger2 = var(59)
X = Const(Velocity.Walk.Fwd.X)

[State 20, VelSet]
Type = VelSet
trigger1 = !var(59)
Trigger1 = Command = "holdback"
X = Const(Velocity.Walk.Back.X)

[State 20, ChangeAnim]
Type = ChangeAnim
Trigger1 = Vel X > 0
Trigger1 = Anim != 20
Value = 20

[State 20, ChangeAnim]
Type = ChangeAnim
Trigger1 = Vel X < 0
Trigger1 = Anim != 21
Value = 21

[State 20, ChangeAnim]
Type = ChangeAnim
Trigger1 = Vel X = 0
Trigger1 = Anim != 0
Value = 0

;--------------------------------------------------
;AI Front mid Jump
[StateDef 34]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(1) = 1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;--------------------------------------------------
;AI Rong Back Jump
[StateDef 35]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(1) = -1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;--------------------------------------------------
;AI Front Rong Jump
[StateDef 36]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(1) = 1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;--------------------------------------------------
;AI Back Jump
[StateDef 37]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(1) = -1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;--------------------------------------------------
;AI up Jump
[StateDef 38]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(1) = 0

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;--------------------------------------------------
;AI Front Jump
[StateDef 39]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(1) = 1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ジャンプ（準備）
;--------------------------------------------------
[StateDef 40]
Type = S
Physics = S
Anim = 40
Ctrl = 0
SprPriority = 1

[State -1, AI]
Type = ChangeState
triggerall = var(59) > 0
trigger1 = time = 0
value = 0
ctrl = 1
IgnoreHitPause = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 40, VarSet]
Type = VarSet
Trigger1 = Command = "holdfwd"
sysvar(1) = 1

[State 40, VarSet]
Type = VarSet
Trigger1 = Command = "holdback"
sysvar(1) = -1

[State 40, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = IfElse(SysVar(1)=0, Const(Velocity.Jump.Neu.X), IfElse(SysVar(1)=1, Const(Velocity.Jump.Fwd.X), Const(Velocity.Jump.Back.X)))
Y = Const(Velocity.Jump.Y)

[State 40, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 50
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ジャンプ（上昇）
;--------------------------------------------------
[StateDef 50]
Type = A
Physics = A

[State 50, VarSet]
Type = VarSet
Trigger1 = Time = 0
sysvar(1) = 0

[State 50, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = IfElse((Vel X)=0, 41, IfElse((Vel X)>0, 42, 43))

[State 50, ChangeAnim]
Type = ChangeAnim
Trigger1 = Vel Y > -2
Trigger1 = SelfAnimExist(Anim + 3)
Persistent = 0
Value = Anim + 3

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ジャンプ（下降）
;--------------------------------------------------
[StateDef 51]
Type = A
Physics = A

[State 51, Null]
Type = Null
Trigger1 = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]着地
;--------------------------------------------------
[StateDef 52]
Type = S
Physics = S
Ctrl = 0
Anim = 47
VelSet = 0, 0

[State 52, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 52, Turn]
Type = Turn
Trigger1 = Time = 1
Trigger1 = P2Dist X < -5

[State 52, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S10100, 19
Channel = 6

[State 52, CtrlSet]
Type = CtrlSet
Trigger1 = Time = 1
Value = 1

[State 52, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ガード（開始）
;--------------------------------------------------
[StateDef 10120]
Type = U
Physics = U

[State 10120, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 10120 + (StateType = C) + (StateType = A)*2 + (Var(41))*5

[State 10120, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = S
Physics = S

[State 10120, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = C
Physics = C

[State 10120, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = A
Physics = A

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10120, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 10120, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 10120, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = S
Trigger1 = P2StateType = C
StateType = C
Physics = C

[State 10120, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = C
Trigger1 = P2StateType != C
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 10120, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10130 + (StateType = C) + (StateType = A)*2

[State 10120, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 10140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ちガード（ガード中）
;--------------------------------------------------
[StateDef 10130]
Type = S
Physics = S

[State 10130, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 10130 + (Var(41))*5
Value = 10130 + (Var(41))*5

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10130, Hi to Lo]
Type = ChangeState
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = Command = "holddown"
Value = 131

[State 10130, Hi to Lo]
Type = ChangeState
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = P2StateType = C
Value = 131
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 10130, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 10140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみガード（ガード中）
;--------------------------------------------------
[StateDef 10131]
Type = C
Physics = C

[State 10131, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 131 + (Var(41))*5
Value = 10131 + (Var(41))*5

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10131, Lo to Hi]
Type = ChangeState
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = Command != "holddown"
Value = 130

[State 10131, Lo to Hi]
Type = ChangeState
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = P2StateType != C
Value = 130
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 10131, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 10140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ガード（ガード中）
;--------------------------------------------------
[StateDef 10132]
Type = A
Physics = N

[State 10132, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 132 + (Var(41))*5
Value = 10132 + (Var(41))*5

[State 10132, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 10132, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(0) = (Pos Y >= 0) && (Vel Y > 0)

[State 10132, VelSet]
Type = VelSet
Trigger1 = SysVar(0)
Y = 0

[State 10132, PosSet]
Type = PosSet
Trigger1 = SysVar(0)
Y = 0

[State 10132, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Trigger1 = Command = "holdback"
Trigger1 = InGuardDist
Value = 10130

[State 10132, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Value = 52

[State 10132, ChangeState]
Type = ChangeState
Trigger1 = Command != "holdback"
Trigger2 = !InGuardDist
Value = 10140

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ガード（終了）
;--------------------------------------------------
[StateDef 10140]
Type = U
Physics = U
Ctrl = 1

[State 10140, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 10140 + (StateType = C) + (StateType = A)*2 + (Var(41))*5

[State 10140, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = S
Physics = S

[State 10140, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = C
Physics = C

[State 10140, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 0 && StateType = A
Physics = A

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10140, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 10140, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 10140, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = S
Trigger1 = P2StateType = C
StateType = C
Physics = C

[State 10140, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = C
Trigger1 = P2StateType != C
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

;--------------------ガード後に空中で再行動可能にする処理
[State 10140, ChangeAnim]
Type = ChangeAnim
Trigger1 = StateType = A
Trigger1 = Anim = 142 + (Var(41))*5
Trigger1 = AnimTime = 0
Value = 41
Elem = 5

[State 10140, ChangeState]
Type = ChangeState
Trigger1 = Anim = 41
Value = 51
Ctrl = 1
;--------------------

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ちガード（ヒット硬直中）
;--------------------------------------------------
[StateDef 10150]
Type = S
MoveType= H
Physics = N
VelSet = 0,0

[State 10150, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = 10150 + (Var(41))*5

[State 10150, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 10151 + 2*(Command = "holddown")

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10150, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 10150, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 10150, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = S
Trigger1 = P2StateType = C
StateType = C
Physics = C

[State 10150, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = C
Trigger1 = P2StateType != C
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ちガード（仰け反り）
;--------------------------------------------------
[StateDef 10151]
Type = S
MoveType= H
Physics = S
Anim = 10150 + (Var(41))*5

[State 10151, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 10151, VelSet]
Type = VelSet
Trigger1 = Time = GetHitVar(SlideTime)
Trigger2 = HitOver
X = 0

[State 10151, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10151, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 10151, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 10151, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = S
Trigger1 = P2StateType = C
StateType = C
Physics = C

[State 10151, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = C
Trigger1 = P2StateType != C
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 10151, ChangeState]
Type = ChangeState
Trigger1 = HitOver
Value = 10130
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみガード（ヒット硬直中）
;--------------------------------------------------
[StateDef 10152]
Type = C
MoveType= H
Physics = N
VelSet = 0,0

[State 10152, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = 151 + (Var(41))*5

[State 10152, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 151 + 2*(Command = "holddown")

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10152, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 10152, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 10152, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = S
Trigger1 = P2StateType = C
StateType = C
Physics = C

[State 10152, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = C
Trigger1 = P2StateType != C
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみガード（仰け反り）
;--------------------------------------------------
[StateDef 10153]
Type = C
MoveType= H
Physics = C
Anim = 10151 + (Var(41))*5

[State 10153, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1

[State 10153, VelSet]
Type = VelSet
Trigger1 = Time = GetHitVar(SlideTime)
Trigger2 = HitOver
X = 0

[State 10153, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
[State 10153, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = S && Command = "holddown"
StateType = C
Physics = C

[State 10153, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 0;		条件：AIスイッチOFF
Trigger1 = StateType = C && Command != "holddown"
StateType = S
Physics = S

[State 10153, Hi to Lo]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = S
Trigger1 = P2StateType = C
StateType = C
Physics = C

[State 10153, Lo to Hi]
Type = StateTypeSet
Trigger1 = Var(49) = 1;		条件：AIスイッチON
Trigger1 = StateType = C
Trigger1 = P2StateType != C
StateType = S
Physics = S
;■■■■■■■■■■■■■■■■■■■■■■■■■

[State 10153, ChangeState]
Type = ChangeState
Trigger1 = HitOver
Value = 131
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ガード（ヒット硬直中）
;--------------------------------------------------
[StateDef 10154]
Type = A
MoveType= H
Physics = N
VelSet = 0,0

[State 10154, ChangeAnim]
Type = ChangeAnim
Trigger1 = 1
Value = 10152 + (Var(41))*5

[State 10154, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 10155

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中ガード（仰け反り）
;--------------------------------------------------
[StateDef 10155]
Type = A
MoveType= H
Physics = N
Anim = 10152 + (Var(41))*5

[State 10155, HitVelSet]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

[State 10155, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 10155, CtrlSet]
Type = CtrlSet
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 1

;--------------------ガード後に空中で再行動可能にする処理
[State 10155, ChangeAnim]
Type =ChangeAnim
Trigger1 = Time = GetHitVar(CtrlTime)
Value = 41
Elem = 5

[State 10155, ChangeState]
Type = ChangeState
Trigger1 = Anim = 41
Value = 51
Ctrl = 1
;--------------------

[State 10155, VarSet]
Type = VarSet
Trigger1 = 1
sysvar(0) = (Pos Y >= 0) && (Vel Y > 0)

[State 10155, VarSet]
Type = VelSet
Trigger1 = SysVar(0)
Y = 0

[State 10155, PosSet]
Type = PosSet
Trigger1 = SysVar(0)
Y = 0

[State 10155, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Trigger1 = Command = "holdback"
Trigger1 = InGuardDist
Value = 130

[State 10155, ChangeState]
Type = ChangeState
Trigger1 = SysVar(0)
Value = 52

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ラウンド開始前
;--------------------------------------------------
[StateDef 5900]
Type = S

[State 5900, VarRangeSet]
Type = VarRangeSet
Trigger1 = RoundsExisted = 0
Value = 0

[State 5900, VarRangeSet]
Type = VarRangeSet
Trigger1 = RoundsExisted = 0
fValue = 0

;--------------------初期化項目
[State 5900, VarSet];霊力残量初期化
Type = VarSet
Trigger1 = Time = 0
V = 40
Value = 1000

[State 5900, VarSet];霊力フラグ初期化
Type = VarSet
Trigger1 = Time = 0
V = 41
Value = 0

[State 5900, VarSet];霊力回復待機時間初期化
Type = VarSet
Trigger1 = Time = 0
V = 42
Value = 0

[State 5900, VarSet];ボムストック数初期化
Type = VarSet
Trigger1 = Time = 0
V = 43
Value = 2

[State 5900, VarSet];敗北判定フラグリセット
Type = VarSet
Trigger1 = RoundsExisted = 0;初出場時
Trigger1 = Time = 0
V = 51
Value = 0
;--------------------

[State 5900, ChangeAnim];立ちポーズ変更
type = ChangeAnim
triggerall = var(50) = 1
Trigger1 = Time = 0
value = 1

[State 5900, PowerSet]
Type = PowerSet
Trigger1 = RoundNo = 1      ;ラウンド１で
Trigger1 = RoundsExisted = 0;初出場時
Trigger1 = Power < 1000
Value = 1000

[State 5900, ChangeState]
Type = ChangeState
Trigger1 = RoundNo = 1      ;ラウンド１で
Trigger1 = RoundsExisted = 0;初出場時
Value = 190

[State 5900, ChangeState]
Type = ChangeState
Trigger1 = RoundNo > 1      ;ラウンド２以降で
Trigger1 = RoundsExisted = 0;初出場時
Value = 192

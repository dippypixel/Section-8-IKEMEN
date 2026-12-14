;-| Hyper Attacks |-------------------------------------------------------
;-------------------------------------------------------------------------
;Finishing Shower
;-------------------------------------------------------------------------
[Statedef 3000]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3000
PowerAdd = -1000
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 3000, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[演出]
[State 3000, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7100
ID = 7100
Pos = -5, -60
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.5, 0.5
SprPriority = 99
OwnPal = 1
ReMoveOnGetHit = 1
Under = 0

[State 3000, 無敵]
Type = NotHitBy
Trigger1 = Time = 18
Value = SCA,AA,AP,AT
Time = 70

[State 3000, 暗転の時間停止]
Type = Pause
Trigger1 = Time = 18
Time = 70
MoveTime = 70

[State 3000, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "SuperPause"
ID = 39000
Pos = 0, 0
PosType = Back
StateNo = 39000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 3000, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Cut-in"
ID = 9000
Pos = 0, 0
PosType = Back
StateNo = 9000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

;---------------------[エフェクト]
[State 3000, Dust]
Type = Helper
Trigger1 = AnimElemTime(9) >= 0 && !NumHelper(3003)
Trigger1 = Pos Y >= 0
HelperType = Normal
StateNo = 3003
ID = 3003
Name = "F.S. Dust"
PosType = P1
Pos = 0, -Ceil(Pos Y)
OwnPal = 1
Size.XScale = 0.5
Size.YScale = 0.5
Persistent = 0
SuperMoveTime = 9999

;---------------------[サウンド]
[State 3000, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3000, 0

;---------------------[速度]
[State 3000, Vel]
Type = VelSet
Trigger1 = AnimElem = 9
X = -0.5
Y = 0

[State 3000, StateType]
Type = StateTypeSet
Trigger1 = AnimElemTime(4) >= 0
StateType = A
Physics = N

;---------------------[攻撃]
[State 3000, bullets]
Type = Helper
Trigger1 = AnimElemNo(0) = 10
Trigger1 = AnimElemTime(10) % 2 = 0
HelperType = Normal
StateNo = 3005
ID = 3005
Name = "Bullet"
PosType = P1
Size.XScale = 1
Size.YScale = 1
OwnPal = 1

;---------------------[強化カラー]
[State 3000, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [9,12]
Trigger1 = Time <= 90
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3000, 着地へ]
Type = ChangeState
TriggerAll = StateType = A
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

[State 3000, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = (StateType = A) * 51
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : フィニッシングシャワー
;-------------------------------------------------------------------------
[Statedef 3005]
MoveType= A
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 3005
SprPriority = 3

;Var(10) = 連打認識

;---------------------[連続技補正]
[State 3005, 補正値計算 : コンボ補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 0
Value = 0.98 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
Persistent = 0
IgNoreHitPause = 1

[State 3005, 補正値計算 : のけぞり復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 3
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
Persistent = 0
IgNoreHitPause = 1

[State 3005, 補正値計算 : 受身復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
Trigger1 = MoveHit
FV = 4
Value = 0.975 ** (Enemy(Root,Var(57)),GetHitVar(HitCount) - Root,FVar(6))
Persistent = 0
IgNoreHitPause = 1

[State 3005, 最低ダメージ保証]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = !MoveReversed
TriggerAll = MoveHit
Trigger1 = Root,FVar(0) <= 0.50
FV = 0
Value = 0.50
Persistent = 0
IgNoreHitPause = 1

[State 3005, 攻撃力補正]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[変数]
[State 3005, posvar]
type=varset
trigger1= !time
fvar(0)=-20-(random/28.6)
ignorehitpause=1

[State 3005, sprpriorityvar]
type=varset
trigger1= !time
var(0)=ifelse(random<667,3,-1)
ignorehitpause=1

[State 3005, sprpriority]
type=sprpriority
trigger1= 1
value=var(0)

;---------------------[バインド]
[State 3005, Bind]
Type = BindToRoot
Trigger1 = Time = 0
Pos = FVar(0), 1.65 * FVar(0)
IgNoreHitPause = 1

;---------------------[サウンド]
[State 3005, Snd]
Type = PlaySnd
Trigger1 = Time = 1
Value = 3000, 1

;---------------------[当身関係]
[State 3005, 打撃と投げ無敵]
Type = HitBy
Trigger1 = IsHelper
Value = SCA,HP
Time = -1
IgNoreHitPause = 1

[State 3005, 無敵]
Type = NotHitBy
TriggerAll = IsHelper
Trigger1 = Root,PalNo = [7,12]
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 3005, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 3006
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[速度]
[State 3005, Vel]
Type = VelSet
Trigger1 = Time = 1
X = 10
Y = (1.65 * FVar(0) + 45) / 8.0

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Vel Y > -1.5
Y = -0.2

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Vel Y < 1.5
Y = 0.2

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
Trigger1 = Vel Y < 0.5
Trigger1 = Time >= 20
Y = 0.2

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
TriggerAll = Root,Var(59) <= 0
TriggerAll = Time = [2,25]
Trigger1 = Root,Command = "holdup"
Y = -0.4

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
TriggerAll = Root,Var(59) <= 0
TriggerAll = Time = [2,25]
Trigger1 = Root,Command = "holddown"
Y = 0.4

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
TriggerAll = Root,Var(59) > 0
TriggerAll = (Root,Var(58) >= 10) || (Root,Var(50) <= Root,Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (Root,FVar(39) > 0)
TriggerAll = Time = [2,25]
Trigger1 = Enemy(Var(57)),StateType != C
Trigger1 = Enemy(Var(57)),StateType != L
Trigger1 = Pos Y > Enemy(Root,Var(57)),Pos Y + Enemy(Root,Var(57)),Const(Size.Mid.Pos.Y)
Trigger2 = Enemy(Var(57)),StateType = C
Trigger2 = Pos Y > Enemy(Root,Var(57)),Pos Y + Enemy(Root,Var(57)),Const(Size.Mid.Pos.Y) / 2
Trigger3 = Enemy(Var(57)),StateType = L
Trigger3 = Pos Y > -10
Y = -0.4

[State 3005, Vel]
Type = VelAdd
TriggerAll = IsHelper
TriggerAll = Root,Var(59) > 0
TriggerAll = (Root,Var(58) >= 10) || (Root,Var(50) <= Root,Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (Root,FVar(39) > 0)
TriggerAll = Time = [2,25]
Trigger1 = Enemy(Var(57)),StateType != C
Trigger1 = Enemy(Var(57)),StateType != L
Trigger1 = Pos Y < Enemy(Root,Var(57)),Pos Y + Enemy(Root,Var(57)),Const(Size.Mid.Pos.Y)
Trigger2 = Enemy(Var(57)),StateType = C
Trigger2 = Pos Y < Enemy(Root,Var(57)),Pos Y + Enemy(Root,Var(57)),Const(Size.Mid.Pos.Y) / 2
Trigger3 = Enemy(Var(57)),StateType = L
Trigger3 = Pos Y < -10
Y = 0.4

[State 3005, Vel]
Type = VelMul
Trigger1 = Vel Y > 0 && Pos Y > -10
Y = 0.75

[State 3005, Vel]
Type = VelSet
Trigger1 = Pos Y >= 0
Y = 0

;---------------------[エフェクト]
[State 3005, jet]
type=explod
trigger1= time>=1 && !numexplod(6271)
anim=6271
ID=6271
sprpriority=(var(0)+1)
postype=p1
pos=-12,0
bindtime=-1
removetime=-1
scale=.5,.5
ownpal=1

[State 3005, shot]
type=explod
trigger1= time=0
anim=6272
ID=6272
sprpriority=(var(0)+1)
postype=p1
pos=-15,0
scale=.5,.5
ownpal=1

[State 3005, trail]
type=explod
trigger1= time>=2 && !(time%2)
anim=6273+(vel y>=1.5)+(vel y>=3)+(vel y<=-1.5)+(vel y<=-3)
ID=6273
sprpriority=(var(0)+1)
postype=p1
pos=-15,0
vfacing=ifelse(vel y<=0,1,-1)
scale=.5,.5
ownpal=1

;---------------------[位置]
[State 3005, PosSet]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0
IgNoreHitPause = 1

;---------------------[コマンド]
[State 3005, ボタン連打受付]
Type = VarSet
TriggerAll = IsHelper
TriggerAll = Root,StateNo = 3000
Trigger1 = Root,Var(59) <= 0
V = 10
Value = (Root,Var(1) & 8) || (Root,Var(1) & 16) || (Root,Var(1) & 2)

[State 3005, ボタン連打受付]
Type = VarSet
TriggerAll = IsHelper
TriggerAll = Root,StateNo = 3000
TriggerAll = Root,Var(59) > 0 || Root,FVar(39) > 0
TriggerAll = (Root,Var(58) >= 10) || (Root,Var(50) <= Root,Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (Root,FVar(39) > 0)
Trigger1 = 1
V = 10
Value = (Root,Var(58) >= 10) || (Root,Var(50) <= Root,Var(58) * 100 && (Random + GameTime) % 1000 <= 100)

;---------------------[]
[State 3005, 攻撃判定の無力化]
Type = StateTypeSet
Trigger1 = MoveContact || MoveReversed
MoveType = I

;---------------------[攻撃]
[State 3005, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = RoundState <= 2
Trigger1 = !MoveContact && !MoveReversed
Attr = A,HP         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAFP      ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 3,Hit    ;Hit,Miss,Dodge
Damage = IfElse(Var(10),12,10), IfElse(Var(10),4,3)
GetPower = 0, 0
GivePower = 20, 10
PauseTime = 1, 1
Guard.PauseTime = 1, 1
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = -5, -5
HitSound = S1, 8
GuardSound = S1, 101
Ground.Type = High  ;High,Low,Trip,Non
Air.Type = High
Ground.SlideTime = Floor(26 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(26 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(26 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 25
Guard.HitTime = 25
Guard.CtrlTime = 25
AirGuard.HitTime = 25
AirGuard.CtrlTime = 25
Down.HitTime = Floor(26 * Root,FVar(3))
YAccel = .35
Ground.Velocity = -4, 0
Guard.Velocity = -5
Air.Velocity = -1, -1.5
AirGuard.Velocity = -2, -1.5
Down.Velocity = -4, -1.5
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
Fall.RecoverTime = Floor(50 * Root,FVar(4))
Fall.Damage = 0
ID = 1000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = IfElse(Var(10),2,1)

[State 3005, End]
Type = ChangeState
Trigger1 = MoveHit || MoveReversed
Trigger2 = FrontEdgeBodyDist <= -80
Trigger3 = Time = 0
Trigger3 = Root,MoveType = H
Value = 3006
IgNoreHitPause = 1

;-------------------------------------------------------------------------
;HELPER : フィニッシングシャワー消失
;-------------------------------------------------------------------------
[Statedef 3006]
MoveType= I
Physics = N
VelSet = 0,0
Anim = 3005
SprPriority = 3

;---------------------[当身関係]
[State 3006, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 3006, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[エフェクト]
[State 3005, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 6311
ID = 6311
Pos = 0, 0
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 0
PauseMoveTime = 0
Scale = 1, 1
SprPriority = 5
OwnPal = 1

;---------------------[演出]
[State 3006, removejet]
type=removeexplod
trigger1= numexplod(6271)
ID=6271
ignorehitpause=1

[State 3006, Fade]
type=trans
trigger1= 1
trans=addalpha
alpha=ceil(256-17*time),ceil(17*time)

;---------------------[ヘルパー消去]
[State 3006, End]
type=destroyself
trigger1= time>=15

;-------------------------------------------------------------------------
;Shadow Servant
;-------------------------------------------------------------------------
[Statedef 3100]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3100
;PowerAdd = -1000
SprPriority = 2
FaceP2 = 1

[State 3100, 強化カラー]
Type = ChangeState
Trigger1 = PalNo = [9,12]
Value = 1900

[State 3100, ゲージ消費]
Type = PowerAdd
Trigger1 = Time = 0
Value = -1000

;---------------------[初期処理]
[State 3100, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[演出]
[State 3100, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7100
ID = 7100
Pos = 0, -60
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.5, 0.5
SprPriority = 99
OwnPal = 1
ReMoveOnGetHit = 1
Under = 0

[State 3100, 無敵]
Type = NotHitBy
Trigger1 = Time = 10
Value = SCA,AA,AP,AT
Time = 70

[State 3100, 暗転の時間停止]
Type = Pause
Trigger1 = Time = 10
Time = 70
MoveTime = 70

[State 3100, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "SuperPause"
ID = 39000
Pos = 0, 0
PosType = Back
StateNo = 39000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 3100, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Cut-in"
ID = 9000
Pos = 0, 0
PosType = Back
StateNo = 9000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

;---------------------[ヘルパー]
[State 3100, ヘルパー呼出]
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
[State 3100, 無敵]
Type = NotHitBy
Trigger1 = Time <= 99
Trigger2 = PalNo = [9,12]
Trigger2 = Time <= 129
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[攻撃]
[State 3100, ヘルパー呼出]
Type = Helper
Trigger1 = AnimElem = 8
HelperType = Normal
Name = "Helper"
ID = 3104
Pos = 50, 0
PosType = P1
Facing = 1
StateNo = 3104
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0

;---------------------[ステート移行]
[State 3100, 着地へ]
Type = ChangeState
TriggerAll = StateType = A
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52
Ctrl = 1

[State 3100, 待機状態へ]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = (StateType = A) * 51
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : シャドウサーヴァント親
;-------------------------------------------------------------------------
[Statedef 3104]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000

;---------------------[初期処理]
[State 3104, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3104, 画面内に居座るように]
Type = PosAdd
TriggerAll = IsHelper
TriggerAll = Time = 0
Trigger1 = FrontEdgeBodyDist <= 0
X = FrontEdgeBodyDist
IgNoreHitPause = 1

[State 3104, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3100, 0

;---------------------[無敵]
[State 3104, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 3104, 不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
Flag2 = Invisible
IgNoreHitPause = 1

;---------------------[連続技補正]
[State 3104, 補正値計算 : コンボ補正]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = NumHelper(3105)
Trigger1 = Helper(3105),MoveHit
Trigger2 = NumHelper(3106)
Trigger2 = Helper(3106),MoveHit
Trigger3 = NumHelper(3107)
Trigger3 = Helper(3107),MoveHit
Trigger4 = NumHelper(3108)
Trigger4 = Helper(3108),MoveHit
Trigger5 = NumHelper(3109)
Trigger5 = Helper(3109),MoveHit
FV = 0
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
IgNoreHitPause = 1

[State 3104, 補正値計算 : のけぞり復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = NumHelper(3105)
Trigger1 = Helper(3105),MoveHit
Trigger2 = NumHelper(3106)
Trigger2 = Helper(3106),MoveHit
Trigger3 = NumHelper(3107)
Trigger3 = Helper(3107),MoveHit
Trigger4 = NumHelper(3108)
Trigger4 = Helper(3108),MoveHit
Trigger5 = NumHelper(3109)
Trigger5 = Helper(3109),MoveHit
FV = 3
Value = 0.95 ** Enemy(Root,Var(57)),GetHitVar(HitCount)
IgNoreHitPause = 1

[State 3104, 補正値計算 : 受身復帰補正]
Type = ParentVarSet
TriggerAll = IsHelper
Trigger1 = NumHelper(3105)
Trigger1 = Helper(3105),MoveHit
Trigger2 = NumHelper(3106)
Trigger2 = Helper(3106),MoveHit
Trigger3 = NumHelper(3107)
Trigger3 = Helper(3107),MoveHit
Trigger4 = NumHelper(3108)
Trigger4 = Helper(3108),MoveHit
Trigger5 = NumHelper(3109)
Trigger5 = Helper(3109),MoveHit
FV = 4
Value = 0.975 ** (Enemy(Root,Var(57)),GetHitVar(HitCount) - Root,FVar(6))
IgNoreHitPause = 1

[State 3104, 最低ダメージ保証]
Type = ParentVarSet
TriggerAll = IsHelper
TriggerAll = Root,FVar(0) <= 0.50
Trigger1 = NumHelper(3105)
Trigger1 = Helper(3105),MoveHit
Trigger2 = NumHelper(3106)
Trigger2 = Helper(3106),MoveHit
Trigger3 = NumHelper(3107)
Trigger3 = Helper(3107),MoveHit
Trigger4 = NumHelper(3108)
Trigger4 = Helper(3108),MoveHit
Trigger5 = NumHelper(3109)
Trigger5 = Helper(3109),MoveHit
FV = 0
Value = 0.50
IgNoreHitPause = 1

[State 3104, ヘルパー呼出]
Type = Helper
Trigger1 = Time % 5 = 0
HelperType = Normal
Name = "Shadow Servant"
ID = 3105 + Floor((Time + 1) / 5)
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 3105
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 0
PauseMoveTime = 0
Size.XScale = 0.83
Size.YScale = 1.07

[State 3104, PosAdd]
Type = PosAdd
Trigger1 = Time % 5 = 0
X = 50

[State 3104, 画面内に居座るように];強化カラー
Type = PosAdd
TriggerAll = IsHelper
TriggerAll = Root,PalNo = [9,12]
Trigger1 = FrontEdgeBodyDist <= 0
X = FrontEdgeBodyDist
IgNoreHitPause = 1

[State 3104]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Time = 20
Value = 10000

;-------------------------------------------------------------------------
;HELPER : シャドウサーヴァント
;-------------------------------------------------------------------------
[Statedef 3105]
MoveType= A
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6315
SprPriority = 3

;Var(10) = 連打認識

;---------------------[攻撃力補正]
[State 3105, 攻撃力補正]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[当身関係]
[State 3105, 一部攻撃以外無敵]
Type = HitBy
Trigger1 = IsHelper
Value = SCA,HP
Time = -1
IgNoreHitPause = 1

[State 3105, 無敵]
Type = NotHitBy
TriggerAll = IsHelper
Trigger1 = Root,PalNo = [7,12]
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 3105, 飛び道具消失へ]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 3106
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[特殊効果]
[State 3105, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 3105, PalFx]
Type = PalFx
Trigger1 = 1
Time = 1
Add = 128,128,128
Mul = 256,256,256
InvertAll = 1
Color = 0
IgNoreHitPause = 1

[State 3105, 透過]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = 192, 192
IgNoreHitPause = 1

[State 3105, カウンターヒット演出]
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
[State 3105, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 3105, VelSet]
Type = VelSet
Trigger1 = AnimElemTime(7) = 0
Y = -11
Persistent = 0

[State 3105, 重力]
Type = VelAdd
Trigger1 = AnimElemTime(7) >= 0
Y = 0.50

;---------------------[演出]
[State 3105, Effect : Spark]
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

[State 3105, Effect : Spark]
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

[State 3105, Effect]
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
[State 3105, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
Trigger1 = !MoveContact && !MoveReversed
Attr = A,HP         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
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
[State 3105, 消失ステートへ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = AnimElemTime(7) > 0
Trigger1 = Vel Y > -1
Value = 3106

;-------------------------------------------------------------------------
;HELPER : シャドウサーヴァント消失
;-------------------------------------------------------------------------
[Statedef 3106]
MoveType= I
Physics = N
Ctrl = 0
Anim = 6316

;---------------------[当身関係]
[State 3106, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 3106, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

;---------------------[変数]
[State 3106, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(0) := 192
Trigger2 = 1 || Var(0) := Var(0) - 32

;---------------------[特殊効果]
[State 3106, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 3106, PalFx]
Type = PalFx
Trigger1 = 1
Time = 1
Add = 128,128,128
Mul = 256,256,256
InvertAll = 1
Color = 0
IgNoreHitPause = 1

[State 3106, 透過]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = Var(0), 192
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3106, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0
Trigger2 = Var(0) < 0

;-------------------------------------------------------------------------
;Astral Vision
;-------------------------------------------------------------------------
[Statedef 3200]
Type    = S
MoveType= I
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3200
PowerAdd = -1000
SprPriority = 2
FaceP2 = 1

;---------------------[初期処理]
[State 3200, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

[State 3200, 制限時間]
Type = VarSet
Trigger1 = Time = 10
V = 22
Value = 590

;---------------------[無敵]
[State 3200, 無敵]
Type = NotHitBy
Trigger1 = PalNo = [9,12]
Trigger2 = PalNo = [7,12]
Trigger2 = Time <= 90
Value = SCA,AA,AP,AT
Time = 1
Persistent = 1
IgNoreHitPause = 1

;---------------------[演出]
[State 3200, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7100
ID = 7100
Pos = 0, -60
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.5, 0.5
SprPriority = 99
OwnPal = 1
ReMoveOnGetHit = 1
Under = 0

[State 3200, 無敵]
Type = NotHitBy
Trigger1 = Time = 10
Value = SCA,AA,AP,AT
Time = 70

[State 3200, 暗転の時間停止]
Type = Pause
Trigger1 = Time = 10
Time = 70
MoveTime = 70

[State 3200, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "SuperPause"
ID = 39000
Pos = 0, 0
PosType = Back
StateNo = 39000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 3200, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Cut-in"
ID = 9000
Pos = 0, 0
PosType = Back
StateNo = 9000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

;---------------------[ヘルパー]
[State 3200, 分身]
Type = Helper
Trigger1 = Time = 86
HelperType = Normal
Name = "Astral Vision"
ID = 3205
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 3205
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07

;---------------------[ステート移行]
[State 3200, 待機状態へ]
Type = ChangeState
Trigger1 = Time = 99
Value = 0
Ctrl = 1

;-------------------------------------------------------------------------
;HELPER : 分身
;-------------------------------------------------------------------------
[Statedef 3205];START
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 3205
SprPriority = -1

;Var(0)   = 透過値

;Var(5)   = 連続ヒット回数

[State 3205, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 3205, 再起動]
Type = HitOverRide
Trigger1 = 1
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

[State 3205, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3200, 0

[State 3205, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3200, 1

[State 3205, Turn]
Type = Turn
TriggerAll = IsHelper
Trigger1 = Facing = Root,Facing

[State 3205, 影を不可視化]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
IgNoreHitPause = 1

[State 3205, Vel]
Type = VelSet
TriggerAll = IsHelper
Trigger1 = !Time
X = 6 * Facing * Root,Facing

[State 3205, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger2 = Time >= 3
Trigger2 = Var(0) < 256
Trigger2 = 1 || Var(0) := Var(0) + 16
IgNoreHitPause = 1

[State 3205, 透過]
Type = Trans
Trigger1 = IsHelper
Trans = AddAlpha
Alpha = 256 - Var(0), Var(0)
IgNoreHitPause = 1

[State 3205, ヘルパー消滅]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Root,Var(22) <= 0
Trigger2 = Root,RoundState = 4
Trigger3 = Root,Alive = 0 || Root,Life = 0
Value = 3207

[State 3205, ChangeState]
Type = ChangeState
Trigger1 = Time = 13
Value = 3206

;-------------------------------------------------------------------------
;HELPER : 分身
;-------------------------------------------------------------------------
[Statedef 3206]
Physics = N

[State 3206, 攻撃力補正]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 0.75 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 3206, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 3206, 再起動]
Type = HitOverRide
Trigger1 = 1
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0
IgNoreHitPause = 1

[State 3206, 透過]
Type = Trans
Trigger1 = IsHelper
Trans = Add1
IgNoreHitPause = 1

[State 3206, ヘルパー呼出]
Type = Helper
TriggerAll = NumHelper(6288) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "Helper"
ID = 6288
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6288
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.35
Size.YScale = 0.35

[State 3206, 不可視化]
Type = AssertSpecial
TriggerAll = IsHelper
Trigger1 = Root,StateNo = [810,819]
Trigger2 = Root,StateNo = [830,839]
Trigger3 = Root,StateNo = [1211,1219]
Flag = NoShadow
Flag2 = Invisible
IgNoreHitPause = 1

[State 3206, Anim]
Type = ChangeAnim
Trigger1 = IsHelper
Value = Root,Anim
Elem = Root,AnimElemNo(0)
IgNoreHitPause = 1

[State 3206, CustomStatesAnim]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger1 = Root,StateNo != [5000,5299]
Trigger1 = Root,StateNo != [120,159]
Trigger2 = !Root,SelfAnimExist(Root,Anim)
Value = 5010
IgNoreHitPause = 1

[State 3206, 角度]
Type = AngleDraw
TriggerAll = IsHelper
Trigger1 = Root,StateNo = 650
Value = -20
IgNoreHitPause = 1

[State 3206, 角度]
Type = AngleSet
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 650
Value = 0
IgNoreHitPause = 1

[State 3206, Pos]
Type = BindToRoot
Trigger1 = IsHelper
Time = 1
Facing = -1
Pos = 2 * Root,P2Dist X, 0
IgNoreHitPause = 1

[State 3206, 画像表示の優先度]
Type = SprPriority
Trigger1 = IsHelper
Value = -1
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,StateType = S
StateType = S
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,StateType = C
StateType = C
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,StateType = A
StateType = A
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,StateType = L
StateType = L
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,MoveType = A
MoveType = A
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,MoveType = H
MoveType = H
IgNoreHitPause = 1

[State 3206, StateTypeSet]
Type = StateTypeSet
TriggerAll = IsHelper
Trigger1= Root,MoveType = I
MoveType = I
IgNoreHitPause = 1

[State 3206, ヒット回数]
Type = VarSet
Trigger1 = AnimElemTime(1) = 0
V = 5
Value = 0

[State 3206, ヒット回数]
Type = VarAdd
Trigger1 = Anim = 650 || Anim = 100650 || Anim = 200650 || Anim = 300650
Trigger1 = MoveContact = 1 || MoveReversed = 1
V = 5
Value = 1

[State 3206, MoveHitReSet]
Type = MoveHitReSet
Trigger1 = AnimElemTime(1) = 0
Trigger2 = Anim = 220 || Anim = 100220 || Anim = 200220 || Anim = 300220
Trigger2 = AnimElem = 4 || AnimElem = 6 || AnimElem = 8
Trigger3 = Anim = 400 || Anim = 100400 || Anim = 200400 || Anim = 300400
Trigger3 = AnimElem = 3

;---------------------[通常攻撃]
[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 200 || Anim = 100200 || Anim = 200200 || Anim = 300200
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
Ground.SlideTime = Floor(11 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(11 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(11 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 9
Guard.HitTime = 9
Guard.CtrlTime = 9
AirGuard.HitTime = 9
AirGuard.CtrlTime = 9
Down.HitTime = Floor(11 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -2.5
AirGuard.Velocity = 0, -2.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(20 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 210 || Anim = 100210 || Anim = 200210 || Anim = 300210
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
Ground.SlideTime = Floor(16 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(16 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(16 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 14
Guard.HitTime = 14
Guard.CtrlTime = 14
AirGuard.HitTime = 14
AirGuard.CtrlTime = 14
Down.HitTime = Floor(16 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -2.5
AirGuard.Velocity = 0, -2.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(40 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 215 || Anim = 100215 || Anim = 200215 || Anim = 300215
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
Ground.SlideTime = Floor(31 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(31 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(31 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 29
Guard.HitTime = 29
Guard.CtrlTime = 29
AirGuard.HitTime = 29
AirGuard.CtrlTime = 29
Down.HitTime = Floor(31 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -2.5
AirGuard.Velocity = 0, -2.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(30 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 220 || Anim = 100220 || Anim = 200220 || Anim = 300220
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
Ground.SlideTime = Floor(25 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(25 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(25 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(25 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -2.5
AirGuard.Velocity = 0, -2.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(40 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 225 || Anim = 100225 || Anim = 200225 || Anim = 300225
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
Ground.Velocity = 0, -7
Guard.Velocity = 0
Air.Velocity = 0, -6
AirGuard.Velocity = 0, -1
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(30 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 250 || Anim = 100250 || Anim = 200250 || Anim = 300250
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
Ground.SlideTime = Floor(19 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(19 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(19 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(19 * Root,FVar(3))
YAccel = .28
Ground.Velocity = 1, -13
Guard.Velocity = 1
Air.Velocity = 1, -13
AirGuard.Velocity = 1, -4
Down.Velocity = 4, -2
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
Fall.RecoverTime = Floor(50 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 400 || Anim = 100400 || Anim = 200400 || Anim = 300400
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
Ground.SlideTime = Floor(11 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(11 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(11 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 8
Guard.HitTime = 8
Guard.CtrlTime = 8
AirGuard.HitTime = 8
AirGuard.CtrlTime = 8
Down.HitTime = Floor(11 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -2.5
AirGuard.Velocity = 0, -2.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(20 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 410 || Anim = 100410 || Anim = 200410 || Anim = 300410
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
Ground.SlideTime = Floor(16 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(16 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(16 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 14
Guard.HitTime = 14
Guard.CtrlTime = 14
AirGuard.HitTime = 14
AirGuard.CtrlTime = 14
Down.HitTime = Floor(16 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -2.5
AirGuard.Velocity = 0, -2.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(40 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 420 || Anim = 100420 || Anim = 200420 || Anim = 300420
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
Ground.SlideTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(21 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 19
Guard.HitTime = 19
Guard.CtrlTime = 19
AirGuard.HitTime = 19
AirGuard.CtrlTime = 19
Down.HitTime = Floor(21 * Root,FVar(3))
YAccel = .65
Ground.Velocity = 0, -4.5
Guard.Velocity = 0
Air.Velocity = 0, -4.5
AirGuard.Velocity = 0, -4.5
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(20 * Root,FVar(4))
Fall.Damage = 0
ID = 200
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 600 || Anim = 100600 || Anim = 200600 || Anim = 300600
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
Ground.SlideTime = Floor(6 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(6 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(6 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 5
Guard.HitTime = 5
Guard.CtrlTime = 5
AirGuard.HitTime = 5
AirGuard.CtrlTime = 5
Down.HitTime = Floor(6 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 1, -7.5
AirGuard.Velocity = 2, -2
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(20 * Root,FVar(4))
Fall.Damage = 0
ID = 600
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 610 || Anim = 100610 || Anim = 200610 || Anim = 300610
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
Ground.SlideTime = Floor(12 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(12 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(12 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 10
Guard.HitTime = 10
Guard.CtrlTime = 10
AirGuard.HitTime = 10
AirGuard.CtrlTime = 10
Down.HitTime = Floor(12 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 1, -6
AirGuard.Velocity = 2, -2
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(28 * Root,FVar(4))
Fall.Damage = 0
ID = 600
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = !MoveContact && !MoveReversed
TriggerAll = Anim = 620 || Anim = 100620 || Anim = 200620 || Anim = 300620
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
Ground.SlideTime = Floor(14 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(14 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(14 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 12
Guard.HitTime = 12
Guard.CtrlTime = 12
AirGuard.HitTime = 12
AirGuard.CtrlTime = 12
Down.HitTime = Floor(14 * Root,FVar(3))
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 1, -5
AirGuard.Velocity = 2, -2
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(30 * Root,FVar(4))
Fall.Damage = 0
ID = 600
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 650 || Anim = 100650 || Anim = 200650 || Anim = 300650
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
Ground.SlideTime = Floor(8 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Ground.HitTime = Floor(8 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Air.HitTime = Floor(8 * Root,FVar(3)) + IfElse((Root,Var(10) & 2),2,0)
Guard.SlideTime = 6
Guard.HitTime = 6
Guard.CtrlTime = 6
AirGuard.HitTime = 6
AirGuard.CtrlTime = 6
Down.HitTime = Floor(8 * Root,FVar(3))
YAccel = .65
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 1, -4
AirGuard.Velocity = 2, -2
Down.Velocity = 0, -2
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
Fall.RecoverTime = Floor(50 * Root,FVar(4))
Fall.Damage = 0
ID = 650
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1

;---------------------[相手制御]
[State 3206, 相手地面バウンド状態へ]
Type = TargetState
TriggerAll = IsHelper
TriggerAll = (Root,Var(10) & 1024)
TriggerAll = NumTarget(650)
Trigger1 = MoveHit = 1
Value = 50300
ID = 650
Persistent = 10
IgNoreHitPause = 1

[State 3206, 相手を振り向かせる]
Type = TargetFacing
TriggerAll = IsHelper
TriggerAll = (Root,Var(10) & 1024)
TriggerAll = NumTarget(650)
Trigger1 = MoveHit = 1
Trigger1 = Facing != Target(650),Facing
Value = 1
ID = 650
Persistent = 10
IgNoreHitPause = 1

;---------------------[必殺技]
[State 3206, ヘルパー呼出]
Type = Helper
TriggerAll = IsHelper
TriggerAll = Anim = 1000 || Anim = 101000 || Anim = 201000 || Anim = 301000 || Anim = 1001 || Anim = 101001 || Anim = 201001 || Anim = 301001
TriggerAll = Root,PrevStateNo = 1000
TriggerAll = Var(5) < 1
Trigger1 = AnimElem = 6
Trigger1 = 1 || Var(5) := Var(5) + 1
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

[State 3206, ヘルパー呼出]
Type = Helper
TriggerAll = IsHelper
TriggerAll = Anim = 1000 || Anim = 101000 || Anim = 201000 || Anim = 301000 || Anim = 1011 || Anim = 101011 || Anim = 201011 || Anim = 301011
TriggerAll = Root,PrevStateNo = 1010
TriggerAll = Var(5) < 1
Trigger1 = AnimElem = 6
Trigger1 = 1 || Var(5) := Var(5) + 1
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

[State 3206, ヘルパー呼出]
Type = Helper
TriggerAll = IsHelper
TriggerAll = Anim = 1020 || Anim = 101020 || Anim = 201020 || Anim = 301020 || Anim = 1021 || Anim = 101021 || Anim = 201021 || Anim = 301021
TriggerAll = Root,PrevStateNo = 1020
TriggerAll = Var(5) < 1
Trigger1 = AnimElem = 6
Trigger1 = 1 || Var(5) := Var(5) + 1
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

[State 3206, ヘルパー呼出]
Type = Helper
TriggerAll = IsHelper
TriggerAll = Anim = 1050 || Anim = 101050 || Anim = 201050 || Anim = 301050 || Anim = 1051 || Anim = 101051 || Anim = 201051 || Anim = 301051
TriggerAll = Var(5) < 1
Trigger1 = AnimElem = 6
Trigger1 = 1 || Var(5) := Var(5) + 1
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

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 1100 || Anim = 101100 || Anim = 201100 || Anim = 301100
TriggerAll = Root,PrevStateNo = 1100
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

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 1100 || Anim = 101100 || Anim = 201100 || Anim = 301100
TriggerAll = Root,PrevStateNo = 1100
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

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 1110 || Anim = 101110 || Anim = 201110 || Anim = 301110
TriggerAll = Root,PrevStateNo = 1110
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

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 1110 || Anim = 101110 || Anim = 201110 || Anim = 301110
TriggerAll = Root,PrevStateNo = 1110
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

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 1120 || Anim = 101120 || Anim = 201120 || Anim = 301120
TriggerAll = Root,PrevStateNo = 1120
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

[State 3206, ヒット定義]
Type = HitDef
TriggerAll = IsHelper
TriggerAll = Root,RoundState <= 2
TriggerAll = Anim = 1120 || Anim = 101120 || Anim = 201120 || Anim = 301120
TriggerAll = Root,PrevStateNo = 1120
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

[State 3206, ヘルパー消滅]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Root,Var(22) <= 0
Trigger2 = Root,RoundState = 4
Trigger3 = Root,Alive = 0 || Root,Life = 0
Value = 3207

;-------------------------------------------------------------------------
[Statedef 3207]
Physics = N
Ctrl = 0

[State 3207, アストラルヴィジョン制限時間を切る]
Type = ParentVarSet
Trigger1 = IsHelper
V = 22
Value = 0
IgNoreHitPause = 1

[State 3207, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 3207, 再起動]
Type = HitOverRide
Trigger1 = 1
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = -1
ForceAir = 0
IgNoreHitPause = 1

[State 3207, Anim]
Type = ChangeAnim
Trigger1 = 1
Value = Anim
Elem = AnimElemNo(0)
IgNoreHitPause = 1

[State 3207, CustomStatesAnim]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger1 = Root,StateNo != [5000,5299]
Trigger1 = Root,StateNo != [120,159]
Trigger2 = !Root,SelfAnimExist(Root,Anim)
Value = 5010
IgNoreHitPause = 1

[State 3207, 画像表示の優先度]
Type = SprPriority
Trigger1 = IsHelper
Value = -1
IgNoreHitPause = 1

[State 3207, 影を不可視化]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
IgNoreHitPause = 1

[State 3207, SE]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3200, 0

[State 3207, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 6280
ID = 6280
Pos = 0, -60
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = 5
OwnPal = 1

[State 3207, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 6287
ID = 6287
Pos = 0, -65
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 1, 1
SprPriority = 5
OwnPal = 1

[State 3207, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 6318
ID = 6318
Pos = 0, -65
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = 5
OwnPal = 1

[State 3207, 変数 : 透過の移り変わり]
Type = Null
TriggerAll = IsHelper
Trigger1 = Time = 0
Trigger1 = 1 || Var(0) := 32
Trigger2 = Var(0) < 256
Trigger2 = 1 || Var(0) := Var(0) + 32
IgNoreHitPause = 1

[State 3207, 透過]
Type = Trans
Trigger1 = 1
Trans = AddAlpha
Alpha = 256 - Var(0), Var(0)
IgNoreHitPause = 1

[State 3207, ヘルパー消滅]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Time = 10
Trigger2 = Var(0) >= 256

;-------------------------------------------------------------------------
;Darkness Illusion
;-------------------------------------------------------------------------
[Statedef 3500]
Type    = A
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3500
PowerAdd = -3000
SprPriority = 2
FaceP2 = 1

;---------------------[攻撃力]
[State 3500, 攻撃力補正]
Type = AttackMulSet
Trigger1 = 1
Value = 1.0 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(2) * FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[初期処理]
[State 3500, 先行入力 : 有効時間の初期化]
Type = Null
TriggerAll = Var(59) <= 0
TriggerAll = Time = 0
Trigger1 = 1 || Var(0) := 0
Trigger1 = 1 || Var(1) := 0
Trigger1 = 1 || Var(2) := 0
Trigger1 = 1 || Var(3) := 0
IgNoreHitPause = 1

;---------------------[無敵]
[State 3500, 無敵]
Type = NotHitBy
Trigger1 = Time <= 97
Trigger2 = PalNo = [9,12]
Value = SCA,AA,AP,AT
Time = 1

;---------------------[演出]
[State 3500, Effect]
Type = Explod
Trigger1 = Time = 0
Anim = 7100
ID = 7100
Pos = 0, -65
PosType = P1
BindTime = 1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.5, 0.5
SprPriority = 99
OwnPal = 1
ReMoveOnGetHit = 1
Under = 0

[State 3500, 無敵]
Type = NotHitBy
Trigger1 = Time = 16
Value = SCA,AA,AP,AT
Time = 70

[State 3500, 暗転の時間停止]
Type = Pause
Trigger1 = Time = 16
Time = 70
MoveTime = 70

[State 3500, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "SuperPause"
ID = 39000
Pos = 0, 0
PosType = Back
StateNo = 39000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 3500, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "Cut-in"
ID = 9000
Pos = 0, 0
PosType = Back
StateNo = 9000
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

;----------------------------[ヘルパー]
[State 3500, jet]
Type = Helper
Trigger1 = !NumHelper(6020)
Trigger1 = AnimElem = 4
HelperType = Normal
StateNo = 6020
ID = 6020
Name = "Jets"
PosType = P1
OwnPal = 1

;----------------------------[移動]
[State 3500, VelSet]
Type = VelSet
Trigger1 = AnimElem = 4
X = 10

;----------------------------[攻撃]
[State 3500, 相手ガード認識範囲]
Type = AttackDist
Trigger1 = 1
Value = Ceil((Const(Size.Attack.Dist) * 1) * (Const(Size.XScale) * 2))
IgNoreHitPause = 1

[State 3500, ヒット定義]
Type = HitDef
TriggerAll = RoundState <= 2
Trigger1 = !MoveContact && !MoveReversed
Attr = A,HT         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag = MA      ;HLMA
AffectTeam = E      ;EBF
Priority = 4,Miss   ;Hit,Miss,Dodge
Damage = 25, 6
GetPower = 0, 0
GivePower = 20, 15
PauseTime = 10, 10
Guard.PauseTime = 10, 10
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = -15, -55
HitSound = S1, 2
GuardSound = S1, 100
Ground.SlideTime = 5
Ground.HitTime = 5
Air.HitTime = 5
YAccel = .35
Ground.Velocity = 0, 0
Guard.Velocity = -1
Air.Velocity = 0, 0
AirGuard.Velocity = -1, -1
Down.Velocity = 0, 0
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
SprPriority = 3
P1Facing = 1
P2Facing = 1
Fall = 1
Fall.Recover = 0
Fall.Damage = 0
ID = 3000
NoChainID = 9999
Kill = 0
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120

;---------------------[相手制御]
[State 3500, ステート奪取]
Type = TargetState
TriggerAll = Pos Y < 0
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
Trigger1 = MoveHit
Value = 3523
ID = 3000
Persistent = 0
IgNoreHitPause = 1

[State 3500, ステート奪取]
Type = TargetState
TriggerAll = Pos Y >= 0
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
Trigger1 = MoveHit
Value = 3520
ID = 3000
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3500, 空中投げ成立ステートへ]
Type = ChangeState
TriggerAll = Pos Y < 0
TriggerAll = NumTarget(3000)
Trigger1 = Target(3000),StateNo = 3523
Trigger1 = MoveHit
Trigger2 = PalNo = [9,12]
Trigger2 = MoveHit
Value = 3511
Persistent = 0
IgNoreHitPause = 1

[State 3500, 投げ成立ステートへ]
Type = ChangeState
TriggerAll = NumTarget(3000)
Trigger1 = Target(3000),StateNo = 3520
Trigger1 = MoveHit
Trigger2 = PalNo = [9,12]
Trigger2 = MoveHit
Value = 3510
Persistent = 0
IgNoreHitPause = 1

[State 3500, Failure]
Type = ChangeState
Trigger1 = MoveGuarded || MoveReversed
Value = 3504
Persistent = 0
IgNoreHitPause = 1

[State 3500, End]
Type = ChangeState
Trigger1 = Time = 165
Trigger2 = Pos Y >= 0
Trigger2 = Time = 164
Value = IfElse(Pos Y < 0,3505,52)

;-------------------------------------------------------------------------
;ガードされて失敗
;-------------------------------------------------------------------------
[Statedef 3504]
Type    = A
MoveType= I
Physics = A
Juggle  = 0
VelSet = -2,-6
Ctrl = 0
Anim = 3504
PowerAdd = 0

;---------------------[強化カラー]
[State 3504, ゲージ還元]
Type = PowerAdd
TriggerAll = PalNo = [9,12]
Trigger1 = Time = 0
Value = 2000

[State 3504, 無敵]
Type = NotHitBy
Trigger1 = PalNo = 12
Value = SCA,AA,AP,AT
Time = 1

;-------------------------------------------------------------------------
;失敗
;-------------------------------------------------------------------------
[Statedef 3505]
Type    = A
MoveType= I
Physics = A
Juggle  = 0
;VelSet = 0,0
Ctrl = 0
Anim = 3505
PowerAdd = 0

[State 3505, VelMul]
Type = VelMul
Trigger1 = 1
X = 0.85

;---------------------[強化カラー]
[State 3505, ゲージ還元]
Type = PowerAdd
TriggerAll = PalNo = [9,12]
Trigger1 = Time = 0
Value = 2000

[State 3505, 無敵]
Type = NotHitBy
Trigger1 = PalNo = 12
Value = SCA,AA,AP,AT
Time = 1

;-------------------------------------------------------------------------
;ダークネスイリュージョン : 投げ成立
;-------------------------------------------------------------------------
[Statedef 3510]
Type    = S
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3510
PowerAdd = 0

;---------------------[攻撃力]
[State 3510, 攻撃力補正]
Type = AttackMulSet
Trigger1 = !IsHelper
Value = 1.0 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(2) * FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 3510, 攻撃力補正(ヘルパー)]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3510, Anim]
Type = ChangeAnim
Trigger1 = IsHelper
Value = Root,Anim
Elem = Root,AnimElemNo(0)
IgNoreHitPause = 1

;---------------------[無敵]
[State 3510, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[演出]
[State 3510, 画面端に余白を作る]
Type = Width
Trigger1 = 1
Edge = 30,0
IgNoreHitPause = 1

[State 3510, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3510, FX]
Type = Explod
Trigger1 = AnimElem = 32
Anim = 6250
ID = 6250
SprPriority = 4
PosType = P1
Pos = 0, 0
Scale = 0.80,0.80
ReMoveOnGetHit = 1
OwnPal = 1
Persistent = 0

[State 3510, FX]
Type = Explod
Trigger1 = AnimElem = 40
Anim = 6256
ID = 6256
SprPriority = 4
PosType = P1
Pos = 0, 0
Scale = 0.80,0.80
ReMoveOnGetHit = 1
OwnPal = 1
Persistent = 0

;----------------------------[サウンド]
[State 3510, SE : ジャンプ音]
Type = PlaySnd
TriggerAll = !IsHelper
Trigger1 = AnimElem = 50
Value = 40, 0
Persistent = 0

;----------------------------[エフェクト]
[State 3510, Effect : ジャンプ]
Type = Explod
TriggerAll = !IsHelper
Trigger1 = AnimElem = 50
Anim = 7000
ID = 7000
Pos = 0,0
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 0.75, 0.75
SprPriority = -2
OwnPal = 1
Persistent = 0

[State 3510, Effect]
Type = Explod
TriggerAll = IsHelper
Trigger1 = Time = 0
Anim = 6280
ID = 6280
Pos = 0, -60
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = 5
OwnPal = 1
Persistent = 0

[State 3510, Effect]
Type = Explod
TriggerAll = IsHelper
Trigger1 = Time = 0
Anim = 6287
ID = 6287
Pos = 0, -65
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 1, 1
SprPriority = 5
OwnPal = 1
Persistent = 0

[State 3510, Effect]
Type = Explod
TriggerAll = IsHelper
Trigger1 = Time = 0
Anim = 6318
ID = 6318
Pos = 0, -65
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = 5
OwnPal = 1
Persistent = 0

;----------------------------[ヘルパー]
[State 3510, jet]
Type = Helper
Trigger1 = !NumHelper(6020)
Trigger1 = AnimElem = 50
HelperType = Normal
StateNo = 6020
ID = 6020
Name = "Jets"
PosType = P1
OwnPal = 1
Persistent = 0

[State 3510, 分身]
Type = Helper
TriggerAll = !IsHelper
Trigger1 = NumHelper(3509) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "bunshin"
ID = 3509
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 3510
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07
Persistent = 0

[State 3510, 画像表示の優先度]
Type = SprPriority
Trigger1 = IsHelper
Value = -1
IgNoreHitPause = 1

[State 3510, Pos]
Type = BindToRoot
TriggerAll = IsHelper
Trigger1 = Root,NumTarget
Time = 1
Facing = -1
Pos = 2 * Root,P2Dist X, 0
IgNoreHitPause = 1

[State 3510, Pos]
Type = BindToRoot
TriggerAll = IsHelper
Trigger1 = Root,NumTarget = 0
Time = 1
Facing = -1
Pos = 120, 0
IgNoreHitPause = 1

;---------------------[相手制御]
[State 3510, 掴んだ相手の位置]
Type = TargetBind
Trigger1 = AnimElemTime(42) < 0
Time = 1
Pos = 60, 0
IgNoreHitPause = 1

;---------------------[移動]
[State 3510, VelSet]
Type = VelSet
Trigger1 = AnimElem = 50
Y = -10
Persistent = 0

[State 3510, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 50
StateType = A

[State 3510, 重力]
Type = VelAdd
Trigger1 = StateType = A
Y = 0.48

[State 3510, PosAdd]
Type = PosAdd
Trigger1 = Time < 15
Trigger1 = Pos X * Facing < -60
X = IfElse(Pos X * Facing < -75,10,IfElse(Pos X * Facing < -70,4,IfElse(Pos X * Facing < -65,2,1)))
IgNoreHitPause = 1

[State 3510, PosAdd]
Type = PosAdd
Trigger1 = Time < 15
Trigger1 = Pos X * Facing > -60
X = IfElse(Pos X * Facing > -45,-10,IfElse(Pos X * Facing > -50,-4,IfElse(Pos X * Facing > -55,-2,-1)))
IgNoreHitPause = 1

[State 3510, PosSet]
Type = PosSet
Trigger1 = Time = 15
Trigger2 = Pos X * Facing = [-51,-49]
X = -60 * Facing
IgNoreHitPause = 1

;---------------------[攻撃]
[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 2
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -75
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 5
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -25
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 8
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -75
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 13
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, -75
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 22
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 30
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 31
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 32
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 33
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 6, 6
Guard.PauseTime = 6, 6
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
Trigger1 = AnimElem = 42
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 50, 15
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,6)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, -11
Guard.Velocity = 0
Air.Velocity = 0, -11
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -11
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -6
EnvShake.Phase = 120
Persistent = 0

;---------------------[相手制御]
[State 3510, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 5 || AnimElemNo(0) = 22
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3521
Persistent = 4
IgNoreHitPause = 1

[State 3510, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 2 || AnimElemNo(0) = 8 || AnimElemNo(0) = [13,15]
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3522
Persistent = 4
IgNoreHitPause = 1

[State 3510, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = [30,33]
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3522
Persistent = 6
IgNoreHitPause = 1

[State 3510, ステート奪取]
Type = TargetState
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) >= 42
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3526
Persistent = 8
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3510, ChangeState]
Type = ChangeState
TriggerAll = !IsHelper
TriggerAll = PalNo != [9,12]
TriggerAll = NumTarget = 0
Trigger1 = AnimElem = 49
Value = 0
Ctrl = 1

[State 3510, ChangeState]
Type = ChangeState
TriggerAll = IsHelper
TriggerAll = Root,PalNo != [9,12]
TriggerAll = NumTarget = 0
Trigger1 = AnimElem = 49
Trigger2 = Root,MoveType = H
Trigger3 = Root,StateNo != [3510,3519]
Value = 3207

[State 3510, ChangeState]
Type = ChangeState
Trigger1 = AnimElemTime(50) >= 0
Trigger1 = NumTarget
Trigger1 = Pos Y <= -60 && (Pos Y - (Target,Pos Y) = [-60,50])
Trigger2 = !IsHelper
Trigger2 = PalNo = [9,12]
Trigger2 = AnimElemTime(50) >= 0
Trigger2 = Pos Y <= -60
Trigger2 = (Pos Y - (Enemy(Var(57)),Pos Y) = [-60,50]) || (Time >= 110)
Trigger3 = IsHelper
Trigger3 = Root,PalNo = [9,12]
Trigger3 = AnimElemTime(50) >= 0
Trigger3 = Pos Y <= -60
Trigger3 = (Pos Y - (Enemy(Var(57)),Pos Y) = [-60,50]) || (Time >= 110)
Value = 3511

;-------------------------------------------------------------------------
;ダークネスイリュージョン : 空中
;-------------------------------------------------------------------------
[Statedef 3511]
Type    = A
MoveType= A
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3511
PowerAdd = 0

;---------------------[攻撃力]
[State 3511, 攻撃力補正]
Type = AttackMulSet
Trigger1 = !IsHelper
Value = 1.0 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(2) * FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 3511, 攻撃力補正(ヘルパー)]
Type = AttackMulSet
Trigger1 = IsHelper
Value = 1.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 3511, 攻撃力補正];強化カラー
Type = AttackMulSet
TriggerAll = !IsHelper
TriggerAll = PalNo = [11,12]
Trigger1 = Anim = 3511
Trigger1 = AnimElemTime(31) >= 0
Trigger2 = Anim = 3512
Trigger2 = AnimElemTime(64) >= 0
Value = 1280.0 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(2) * FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

[State 3511, 攻撃力補正(ヘルパー)];強化カラー
Type = AttackMulSet
TriggerAll = IsHelper
TriggerAll = Root,PalNo = [11,12]
Trigger1 = Anim = 3511
Trigger1 = AnimElemTime(31) >= 0
Trigger2 = Anim = 3512
Trigger2 = AnimElemTime(64) >= 0
Value = 1280.0 * IfElse((Root,PalNo = [9,12]),1.5,1.0) * Root,FVar(2) * Root,FVar(1)
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3511, ChangeAnim]
Type = ChangeAnim
TriggerAll = PrevStateNo != 3510
Trigger1 = Time = 0
Value = 3512

[State 3511, Anim]
Type = ChangeAnim
Trigger1 = IsHelper
Value = Root,Anim
Elem = Root,AnimElemNo(0)
IgNoreHitPause = 1

;---------------------[無敵]
[State 3511, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 3511, 分身]
Type = Helper
TriggerAll = !IsHelper
Trigger1 = NumHelper(3509) = 0
Trigger1 = Time = 0
HelperType = Normal
Name = "bunshin"
ID = 3509
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 3511
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 0.83
Size.YScale = 1.07
Persistent = 0

;---------------------[演出]
[State 3511, 画面端に余白を作る]
Type = Width
Trigger1 = 1
Edge = 30,0
IgNoreHitPause = 1

[State 3511, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3511, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo != 3510
Trigger1 = Time < 15
Trigger1 = Pos X * Facing < -60
X = IfElse(Pos X * Facing < -75,10,IfElse(Pos X * Facing < -70,4,IfElse(Pos X * Facing < -65,2,1)))
IgNoreHitPause = 1

[State 3511, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo != 3510
Trigger1 = Time < 15
Trigger1 = Pos X * Facing > -60
X = IfElse(Pos X * Facing > -45,-10,IfElse(Pos X * Facing > -50,-4,IfElse(Pos X * Facing > -55,-2,-1)))
IgNoreHitPause = 1

[State 3511, PosSet]
Type = PosSet
TriggerAll = PrevStateNo != 3510
Trigger1 = Time = 15
Trigger2 = Pos X * Facing = [-51,-49]
X = -60 * Facing
IgNoreHitPause = 1

[State 3511, PosAdd]
Type = PosAdd
TriggerAll = PrevStateNo != 3510
Trigger1 = Time < 15
Trigger1 = Pos Y <= -50
Y = IfElse(Pos Y <= -65,10,IfElse(Pos Y <= -60,4,IfElse(Pos Y <= -55,2,1)))
IgNoreHitPause = 1

[State 3511, PosSet]
Type = PosSet
TriggerAll = PrevStateNo != 3510
Trigger1 = Time = 15
Trigger1 = Pos Y <= -50
Trigger2 = Pos Y = [-51,-49]
Y = -50
IgNoreHitPause = 1

[State 3511, Effect]
Type = Explod
TriggerAll = IsHelper
Trigger1 = PrevStateNo != 3510
Trigger1 = Time = 0
Anim = 6280
ID = 6280
Pos = 0, -60
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = 5
OwnPal = 1
Persistent = 0

[State 3511, Effect]
Type = Explod
TriggerAll = IsHelper
Trigger1 = PrevStateNo != 3510
Trigger1 = Time = 0
Anim = 6287
ID = 6287
Pos = 0, -65
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 1, 1
SprPriority = 5
OwnPal = 1
Persistent = 0

[State 3511, Effect]
Type = Explod
TriggerAll = IsHelper
Trigger1 = PrevStateNo != 3510
Trigger1 = Time = 0
Anim = 6318
ID = 6318
Pos = 0, -65
PosType = P1
BindTime = -1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = 5
OwnPal = 1
Persistent = 0

[State 3511, FX]
Type = Explod
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 36
Anim = 6250
ID = 6250
SprPriority = 4
PosType = P1
Pos = 0, 0
Scale = 0.80,0.80
ReMoveOnGetHit = 1
OwnPal = 1
Persistent = 0

[State 3511, FX]
Type = Explod
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 39
Anim = 6256
ID = 6256
SprPriority = 4
PosType = P1
Pos = 0, 0
Scale = 0.80,0.80
ReMoveOnGetHit = 1
OwnPal = 1
Persistent = 0

[State 3511, FX]
Type = Explod
Trigger1 = Anim = 3511
Trigger1 = AnimElem = 30
Trigger2 = Anim = 3512
Trigger2 = AnimElem = 63
Anim = 6256
ID = 6256
SprPriority = 4
PosType = P1
Pos = 0, -130
Scale = 0.80,-0.80
BindTime = -1
ReMoveOnGetHit = 1
OwnPal = 1
Persistent = 0

[State 3511, VarSet : Time代行]
Type = Null
Trigger1 = Anim = 3511
Trigger1 = AnimElemNo(0) = 25
Trigger1 = 1 || Var(6) := 0 - 1
Trigger2 = Anim = 3512
Trigger2 = AnimElemNo(0) = 58
Trigger2 = 1 || Var(6) := 0 - 1

[State 3511, VarSet : Time代行]
Type = Null
Trigger1 = Anim = 3511
Trigger1 = AnimElemNo(0) = 26
Trigger1 = 1 || Var(6) := Var(6) + 1
Trigger2 = Anim = 3512
Trigger2 = AnimElemNo(0) = 59
Trigger2 = 1 || Var(6) := Var(6) + 1

[State 3511, VarSet]
Type = Null
TriggerAll = Anim = 3511
Trigger1 = Var(6) = 0
Trigger1 = 1 || Var(5) := 0
Trigger2 = Var(6) >= 8
Trigger2 = Var(6) % 4 = 0
Trigger2 = 1 || Var(5) := Var(5) + 1

[State 3511, VarSet]
Type = Null
TriggerAll = Anim = 3512
Trigger1 = Var(6) = 0
Trigger1 = 1 || Var(5) := 0
Trigger2 = Var(6) >= 8
Trigger2 = Var(6) % 4 = 0
Trigger2 = 1 || Var(5) := Var(5) + 1

[State 3511, AngleDraw]
Type = AngleDraw
Trigger1 = Anim = 3511
Trigger1 = AnimElemNo(0) = 26
Trigger2 = Anim = 3512
Trigger2 = AnimElemNo(0) = 59
Value = Var(5)
IgNoreHitPause = 1

[State 3511, 画像表示の優先度]
Type = SprPriority
Trigger1 = IsHelper
Value = -1
IgNoreHitPause = 1

[State 3511, 振り向く]
Type = Turn
TriggerAll = !IsHelper
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(58) = 0
Persistent = 0

[State 3511, Pos]
Type = BindToRoot
TriggerAll = IsHelper
Trigger1 = Root,NumTarget
Time = 1
Facing = -1
Pos = 2 * Root,P2Dist X, 0
IgNoreHitPause = 1

[State 3511, Pos]
Type = BindToRoot
TriggerAll = IsHelper
Trigger1 = Root,NumTarget = 0
Time = 1
Facing = -1
Pos = 120, 0
IgNoreHitPause = 1

[State 3511, Pos]
Type = BindToRoot
TriggerAll = IsHelper
TriggerAll = Anim = 3512
Trigger1 = Root,NumTarget = 0
Time = 1
Facing = -1
Pos = 2 * Root,P2Dist X, 0
IgNoreHitPause = 1

[State 3511, SE]
Type = PlaySnd
TriggerAll = !IsHelper
Trigger1 = Anim = 3511
Trigger1 = AnimElemTime(28) = 0
Trigger2 = Anim = 3512
Trigger2 = AnimElemTime(61) = 0
Value = 3500, 0
Persistent = 0

;---------------------[相手制御]
[State 3511, 掴んだ相手の位置]
Type = TargetBind
Trigger1 = Anim = 3511
Trigger1 = AnimElemTime(4) >= 0
Trigger1 = AnimElemTime(31) < 0
Trigger2 = Anim = 3512
Trigger2 = AnimElemTime(5) >= 0
Trigger2 = AnimElemTime(42) < 0
Time = 1
Pos = 60, -10
IgNoreHitPause = 1

[State 3511, 掴んだ相手の位置]
Type = TargetBind
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(49) >= 0
Trigger1 = AnimElemTime(50) < 0
Time = 1
Pos = P2Dist X, -5
IgNoreHitPause = 1

[State 3511, 掴んだ相手の位置2]
Type = TargetBind
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(50) >= 0
Trigger1 = AnimElemTime(51) < 0
Time = 1
Pos = P2Dist X, -10
IgNoreHitPause = 1

[State 3511, 掴んだ相手の位置3]
Type = TargetBind
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(51) >= 0
Trigger1 = AnimElemTime(52) < 0
Time = 1
Pos = P2Dist X, -15
IgNoreHitPause = 1

[State 3511, 掴んだ相手の位置4]
Type = TargetBind
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(52) >= 0
Trigger1 = AnimElemTime(53) < 0
Time = 1
Pos = P2Dist X, -20
IgNoreHitPause = 1

[State 3511, 掴んだ相手の位置5]
Type = TargetBind
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(53) >= 0
Trigger1 = AnimElemTime(54) < 0
Time = 1
Pos = P2Dist X, -25
IgNoreHitPause = 1

[State 3511, 掴んだ相手の位置6]
Type = TargetBind
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(54) >= 0
Trigger1 = AnimElemTime(64) < 0
Time = 1
Pos = P2Dist X, -20
IgNoreHitPause = 1

[State 3511, VelSet]
Type = VelSet
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(42) = 0
X = -1
Y = -8
Persistent = 0

[State 3511, 重力]
Type = VelAdd
Trigger1 = AnimElemTime(42) >= 0
Trigger1 = AnimElemTime(46) < 0
Y = 0.48

[State 3511, VelSet]
Type = VelSet
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(49) = 0
X = 6.33
Y = 2
Persistent = 0

[State 3511, VelSet]
Type = VelSet
Trigger1 = Anim = 3512
Trigger1 = AnimElemTime(58) = 0
X = 0
Y = 0
Persistent = 0

[State 3511, PosSet]
Type = PosSet
Trigger1 = Pos Y >= 0
Y = 0
IgNoreHitPause = 1

;---------------------[攻撃]
[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3511
Trigger1 = AnimElem = 4
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3511
Trigger1 = AnimElem = 8
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 15, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -45
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3511
Trigger1 = AnimElem = 13
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, IfElse(AnimElemNo(0) = 17,-55,-45)
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3511
Trigger1 = AnimElem = 17
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, IfElse(AnimElemNo(0) = 17,-55,-45)
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3511
Trigger1 = AnimElem = 21
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 15, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, IfElse(AnimElemNo(0) = 17,-55,-45)
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];地上打ち落とし
Type = HitDef
TriggerAll = Anim = 3511
Trigger1 = AnimElem = 31
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 40, 10
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 30, 30
Guard.PauseTime = 30, 30
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 8
Guard.Velocity = 0
Air.Velocity = 0, 8
AirGuard.Velocity = -1, -1
Down.Velocity = 0, 8
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -6
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 5
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 9
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8004
Guard.SparkNo = S8011
SparkXY = 5, -75
HitSound = S1, IfElse(IsHelper,-1,1)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 12
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 16
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 21
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 28
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8005
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,2)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 34
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 35
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 36
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 37
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 5, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 4
Guard.PauseTime = 4, 4
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -65
HitSound = S1, IfElse(IsHelper,-1,5)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3510, ヒット定義]
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 42
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 50, 15
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 8, 8
Guard.PauseTime = 8, 8
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,6)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .55
Ground.Velocity = 0, -10
Guard.Velocity = 0
Air.Velocity = 0, -10
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -10
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -6
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];空中シェルキック1
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 49
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 12
Guard.PauseTime = 4, 12
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .25
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];空中シェルキック2
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 50
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 12
Guard.PauseTime = 4, 12
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .25
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];空中シェルキック3
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 51
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 12
Guard.PauseTime = 4, 12
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .25
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];空中シェルキック4
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 52
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 12
Guard.PauseTime = 4, 12
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .25
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];空中シェルキック5
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 53
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 10, 2
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 4, 12
Guard.PauseTime = 4, 12
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .25
Ground.Velocity = 0, 0
Guard.Velocity = 0
Air.Velocity = 0, -1
AirGuard.Velocity = -1, -1
Down.Velocity = 0, -1
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = (!NumTarget && !IsHelper)
Guard.Kill = 0
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -4
EnvShake.Phase = 120
Persistent = 0

[State 3511, ヒット定義];空中打ち落とし
Type = HitDef
TriggerAll = Anim = 3512
Trigger1 = AnimElem = 64
Attr = A,HA         ;SCA,NA,NP,NT,SA,SP,ST,HA,HP,HT
HitFlag = MAF       ;HLMAFDP+-
GuardFlag =         ;HLMA
AffectTeam = E      ;EBF
AnimType = Heavy    ;Light,Medium,Hard,Back,Up,DiagUp,Heavy
Air.AnimType = Back
Fall.AnimType = Back
Priority = 5,Hit    ;Hit,Miss,Dodge
Damage = 40, 10
GetPower = 0, 0
GivePower = 10, 5
PauseTime = 30, 30
Guard.PauseTime = 30, 30
SparkNo = S8006 + (Random + GameTime) % 4
Guard.SparkNo = S8011
SparkXY = 5, -55
HitSound = S1, IfElse(IsHelper,-1,7)
GuardSound = S1, 100
Ground.Type = Low   ;High,Low,Trip,Non
Air.Type = Low
Ground.SlideTime = 35
Ground.HitTime = 35
Air.HitTime = 35
Guard.SlideTime = 35
Guard.HitTime = 35
Guard.CtrlTime = 35
AirGuard.HitTime = 35
AirGuard.CtrlTime = 35
Down.HitTime = 35
YAccel = .45
Ground.Velocity = 0, 8
Guard.Velocity = 0
Air.Velocity = 0, 8
AirGuard.Velocity = -1, -1
Down.Velocity = 0, 8
Ground.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0
Down.CornerPush.VelOff = 0
Air.Juggle = 0
SprPriority = 0
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Fall.RecoverTime = 50
Fall.Damage = 0
ID = 3000
NoChainID = 9999
HitOnce = 0
Kill = 1
Guard.Kill = 1
NumHits = 1
EnvShake.Time = 10
EnvShake.Freq = 120
EnvShake.Ampl = -6
EnvShake.Phase = 120
Persistent = 0

;---------------------[相手制御]
[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3511
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 4 || AnimElemNo(0) = 13 || AnimElemNo(0) = 21
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3524
Persistent = 4
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3511
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 8 || AnimElemNo(0) = 17
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3525
Persistent = 4
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3511
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 31
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3526
Persistent = 30
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = PalNo = [11,12]
TriggerAll = Anim = 3511
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 31
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3528
Persistent = 30
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3512
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 5 || AnimElemNo(0) = 12 || AnimElemNo(0) = 21 || (AnimElemNo(0) = [49,53])
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3524
Persistent = 4
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3512
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 9 || AnimElemNo(0) = 16 || (AnimElemNo(0) = [28,29]) || (AnimElemNo(0) = [34,37])
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3525
Persistent = 4
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3512
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 42
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3526
Persistent = 8
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = Anim = 3512
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 64
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3526
Persistent = 30
IgNoreHitPause = 1

[State 3511, ステート奪取]
Type = TargetState
TriggerAll = PalNo = [11,12]
TriggerAll = Anim = 3512
TriggerAll = NumTarget(3000)
TriggerAll = Target(3000),IsHelper = 0
TriggerAll = AnimElemNo(0) = 64
Trigger1 = MoveHit = 1
Trigger2 = Target(3000),StateNo != [3520,3529]
Value = 3528
Persistent = 30
IgNoreHitPause = 1

;---------------------[ヘルパー]
[State 3511, ヘルパー呼出]
Type = Helper
TriggerAll = !IsHelper
TriggerAll = Anim = 3511
TriggerAll = NumTarget
TriggerAll = NumHelper(3518) = 0
TriggerAll = AnimElemNo(0) = 31
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "Hit"
ID = 3518
Pos = 0, 0
PosType = P2
Facing = 1
StateNo = 3518
KeyCtrl = 0
OwnPal = 1
Size.XScale = 0.5
Size.YScale = 0.5
Persistent = 0
IgNoreHitPause = 1

[State 3511, ヘルパー呼出]
Type = Helper
TriggerAll = !IsHelper
TriggerAll = Anim = 3512
TriggerAll = NumTarget
TriggerAll = NumHelper(3518) = 0
TriggerAll = AnimElemNo(0) = 64
Trigger1 = MoveHit = 1
HelperType = Normal
Name = "Hit"
ID = 3518
Pos = 0, 0
PosType = P2
Facing = 1
StateNo = 3518
KeyCtrl = 0
OwnPal = 1
Size.XScale = 0.5
Size.YScale = 0.5
Persistent = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3511, ChangeState]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger2 = Root,StateNo != [3510,3519]
Value = 3207

[State 3511, ChangeState]
Type = ChangeState
Trigger1 = Anim = 3511
Trigger1 = AnimElem = 35
Trigger2 = Anim = 3512
Trigger2 = AnimElem = 68
Value = 3512

;-------------------------------------------------------------------------
;終了
;-------------------------------------------------------------------------
[Statedef 3512]
Type    = A
MoveType= I
Physics = N
Juggle  = 0
VelSet = 0,0
Ctrl = 0
Anim = 3505
PowerAdd = 0

[State 3512, 無敵]
Type = NotHitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 3512, 重力]
Type = VelAdd
Trigger1 = StateType = A
Y = 0.48

;---------------------[ステート移行]
[State 3512, 着地]
Type = ChangeState
TriggerAll = !IsHelper
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 52

[State 3512, ChangeState]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 3207

;-------------------------------------------------------------------------
;HELPER : 地面激突の演出補助
;-------------------------------------------------------------------------
[Statedef 3518]
Physics = N
Ctrl = 0
Anim = 10000
SprPriority = 0

;---------------------[移動]
[State 3518, 相手に付着]
Type = PosSet
Trigger1 = IsHelper
X = Enemy(Root,Var(57)),Pos X
Y = Enemy(Root,Var(57)),Pos Y

;---------------------[ステート移行]
[State 3518, 相手地面激突時の演出へ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Enemy(Root,Var(57)),StateNo = 55100
Value = 3519

[State 3518, ヘルパー削除ステートへ]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Enemy(Root,Var(57)),StateNo != [3520,3529]
Value = 10000

;-------------------------------------------------------------------------
[Statedef 3519];相手地面激突時の演出

;---------------------[効果音]
[State 3519, SE : 激突音]
Type = PlaySnd
Trigger1 = Time = 0
Value = 5100, 0

[State 3519, SE : 激突音]
Type = PlaySnd
Trigger1 = Time = 0
Value = 3500, 1

;---------------------[演出]
[State 3519, 振動]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 90
Ampl = -6
Phase = 90

[State 3519, 接地]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;---------------------[エフェクト]
[State 3519, Effect : 地面激突]
Type = Explod
Trigger1 = Time = 0
Anim = 6320
ID = 6320
Pos = 0,0
PosType = P1
BindTime = 1
ReMoveTime = -2
Scale = 0.5, 0.5
SprPriority = -5
OwnPal = 1

;---------------------[移動]
[State 3519, 相手に付着]
Type = PosSet
Trigger1 = IsHelper
X = Enemy(Root,Var(57)),Pos X
Y = Enemy(Root,Var(57)),Pos Y

;---------------------[ステート移行]
[State 3519, ヘルパー削除ステートへ]
Type = ChangeState
Trigger1 = IsHelper
Value = 10000

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン掴まれ初回
;-------------------------------------------------------------------------
[Statedef 3520]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5010
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3520, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3520, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3520, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3521

;---------------------[演出]
[State 3520, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3520, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3520, Fall]
Type = HitFallSet
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3520, PosAdd]
Type = PosAdd
Trigger1 = Pos X * Facing < 0
X = IfElse(Pos X * Facing < -15,10,IfElse(Pos X * Facing < -10,4,IfElse(Pos X * Facing < -5,2,1)))
IgNoreHitPause = 1

[State 3520, PosAdd]
Type = PosAdd
Trigger1 = Pos X * Facing > 0
X = IfElse(Pos X * Facing > 15,-10,IfElse(Pos X * Facing > 10,-4,IfElse(Pos X * Facing > 5,-2,-1)))
IgNoreHitPause = 1

[State 3520, PosSet]
Type = PosSet
Trigger1 = Time = 15
Trigger2 = Pos X * Facing = [-1,1]
X = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3520, ステート返還]
Type = SelfState
Trigger1 = Time = 200
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン掴まれ
;-------------------------------------------------------------------------
[Statedef 3521]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5010
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3521, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3521, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3521, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3521

;---------------------[演出]
[State 3521, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3521, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3521, Fall]
Type = HitFallSet
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3521, ステート返還]
Type = SelfState
Trigger1 = Time = 200
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン掴まれ2
;-------------------------------------------------------------------------
[Statedef 3522]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5000
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3522, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3522, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3522, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3522

;---------------------[演出]
[State 3522, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3522, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3522, Fall]
Type = HitFallSet
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3522, ステート返還]
Type = SelfState
Trigger1 = Time = 200
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン空中掴まれ初回
;-------------------------------------------------------------------------
[Statedef 3523]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5010
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3523, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3523, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3523, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3524

;---------------------[演出]
[State 3523, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3523, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

[State 3523, PosAdd]
Type = PosAdd
Trigger1 = Pos X * Facing < 0
X = IfElse(Pos X * Facing < -15,10,IfElse(Pos X * Facing < -10,4,IfElse(Pos X * Facing < -5,2,1)))
IgNoreHitPause = 1

[State 3523, PosAdd]
Type = PosAdd
Trigger1 = Pos X * Facing > 0
X = IfElse(Pos X * Facing > 15,-10,IfElse(Pos X * Facing > 10,-4,IfElse(Pos X * Facing > 5,-2,-1)))
IgNoreHitPause = 1

[State 3523, PosSet]
Type = PosSet
Trigger1 = Time = 15
Trigger2 = Pos X * Facing = [-1,1]
X = 0
IgNoreHitPause = 1

[State 3523, PosAdd]
Type = PosAdd
Trigger1 = Time < 15
Trigger1 = P2Dist Y < 10
Y = IfElse(P2Dist Y < -5,-10,IfElse(P2Dist Y < 0,-4,IfElse(P2Dist Y < 5,-2,-1)))
IgNoreHitPause = 1

[State 3523, PosAdd]
Type = PosAdd
Trigger1 = Time < 15
Trigger1 = P2Dist Y > 10
Y = IfElse(P2Dist Y > 25,10,IfElse(P2Dist Y > 20,4,IfElse(P2Dist Y > 15,2,1)))
IgNoreHitPause = 1

[State 3523, PosAdd]
Type = PosAdd
Trigger1 = Time >= 15
Y = P2Dist Y - 10
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3523, ステート返還]
Type = SelfState
Trigger1 = Time = 200
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン空中掴まれ
;-------------------------------------------------------------------------
[Statedef 3524]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5010
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3524, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3524, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3524, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3524

;---------------------[演出]
[State 3524, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3524, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3524, ステート返還]
Type = SelfState
Trigger1 = Time = 200
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン空中掴まれ2
;-------------------------------------------------------------------------
[Statedef 3525]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5000
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3525, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3525, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3525, 喰らい中のアニメ指定]
Type = ChangeAnim2
Trigger1 = Time = 0
Value = 3525

;---------------------[演出]
[State 3525, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3525, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3525, ステート返還]
Type = SelfState
Trigger1 = Time = 200
Value = 5050

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン相手ヒットポーズ
;-------------------------------------------------------------------------
[Statedef 3526]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5030
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3526, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3526, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3526, Freeze Anim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim
IgNoreHitPause = 1

;---------------------[演出]
[State 3526, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3526, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 3526, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 3527

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン投げられ
;-------------------------------------------------------------------------
[Statedef 3527]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5035
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3527, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3527, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3527, Change Anim when done with Transition]
Type = ChangeAnim
TriggerAll = !SelfAnimExist(5052)
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Trigger3 = !SelfAnimExist(5035)
Trigger4 = HitOver  ;Hit is Over
Value = 5050
Persistent = 0

[State 3527, Change Anim when done with Transition]
Type = ChangeAnim
TriggerAll = SelfAnimExist(5052)
Trigger1 = AnimTime = 0
Trigger1 = Anim = 5035
Trigger2 = Time = 0     ;If no transition Anim
Trigger2 = Anim != 5035
Trigger2 = (Anim != [5051, 5059]) && (Anim != [5061, 5069])
Trigger2 = Anim != 5090 ;Not if hit off Ground Anim
Trigger3 = !SelfAnimExist(5035)
Trigger4 = HitOver  ;Hit is Over
Value = 5052
Persistent = 0

[State 3527, Coming Down Anim]
Type = ChangeAnim
Trigger1 = Anim = [5050,5059]
Trigger1 = Vel Y >= IfElse(Anim = 5050, 1, -2)
Trigger1 = SelfAnimExist(Anim + 10)
Value = Anim + 10
Persistent = 0

[State 3527, 喰らいアニメ参照]
Type = ChangeAnim2
Trigger1 = Anim != [5035,5069]
Trigger2 = !SelfAnimExist(5035)
Trigger2 = !SelfAnimExist(5050)
Value = 50300
Persistent = 0

;---------------------[演出]
[State 3527, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3527, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[速度]
[State 3527, 吹っ飛び速度]
Type = HitVelSet
Trigger1 = Time = 0
X = 1
Y = 1

;---------------------[重力]
[State 3527, 重力]
Type = VelAdd
Trigger1 = 1
Y = GetHitVar(YAccel)

;---------------------[ステート移行]
[State 3527, ChangeState]
Type = ChangeState
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 55100

;-------------------------------------------------------------------------
;ENEMY : ダークネスイリュージョン相手即死
;-------------------------------------------------------------------------
[Statedef 3528]
Type    = A
MoveType= H
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 5030
PowerAdd = 0
SprPriority = 1

;---------------------[例外処理]
[State 3528, ヘルパーを掴んでしまった場合の対策]
Type = DestroySelf
Trigger1 = IsHelper
IgNoreHitPause = 1

;---------------------[無敵]
[State 3528, 無敵を解除]
Type = HitBy
Trigger1 = 1
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

;---------------------[アニメ]
[State 3528, Freeze Anim]
Type = ChangeAnim
Trigger1 = Time > 0
Value = Anim
IgNoreHitPause = 1

;---------------------[演出]
[State 3528, 縦スクロール固定]
Type = ScreenBound
Trigger1 = 1
Value = 1
MoveCamera = 1,0
IgNoreHitPause = 1

[State 3528, ぶつかり判定の消失]
Type = PlayerPush
Trigger1 = 1
Value = 0
IgNoreHitPause = 1

;---------------------[ダメージ]
[State 3528, 即死]
Type = LifeSet
Trigger1 = Time = 0
Value = 0

;---------------------[ステート移行]
[State 3528, ChangeState]
Type = ChangeState
Trigger1 = HitShakeOver
Value = 3527

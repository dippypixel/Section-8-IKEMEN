;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;超必殺技
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; さて、これは超必殺技のステートです。
; 注目する事はgetpowerが0になっている事です、通常超必殺はゲージを使って
; 発動する物なのでゲージが増えるのは変ですね？なので0になっています
; 攻撃の状態はattr = S, HAですＳ：立ち状態 Ｈ：超必殺 Ａ：攻撃です。
; 後、上でHitDefは一つに統合できると書きましたがここではそれを使用しています。
; HitDefを見ると
; trigger1 = AnimElem = 5
; trigger2 = AnimElem = 12
; となっていますね？これの意味は「スプライトステートの５枚目と９枚目の絵の時に」
; という意味になります、triggerが1と2なのは条件を表しもし両方とも1ならば
; 意味が変わってきます。例えば「スプライトステートの１枚目の２０フレーム目」とするなら
; trigger1 = AnimElem = 1
; trigger1 = time = 20
; と書けばＯＫです。
;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
; 夢想封印_弱
[Statedef 1500]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= -1000
anim = 1500
ctrl = 0
sprpriority = 2



[State 1500, 変数初期化]

Type = VarSet

Trigger1 = Time = 0

var(6) = 0

[State 1500, 変数初期化2]
Type = VarSet
Trigger1 = Time = 0
var(8) = 0

[State 1500, 変数セット(強弱判定)]
Type = VarSet
Trigger1 = Time = 1
var(8) = 1

[State 1500, 変数増減]

Type = VarAdd

Trigger1 =  Time = [66,103]

var(6) = IfElse(var(6)=2,-2,1)

Persistent = 6



[State 1500, 移動速度]

Type = VelSet

Trigger1 = Time = 45

Y = -.6



[State 1500, 移動速度]

Type = VelSet

Trigger1 = Time = 57

Y = 0

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = animelem = 7,<=0
value = SCA

[State 1500, 2]
type = SuperPause
trigger1 = time = 5
time = 40
movetime = 40
anim = -1

[State 1500, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = 4,-102
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1500, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = 4,-102
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1500, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1500, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1500, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1500, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

[State 1500, 7, 状態変更]
Type = StateTypeSet
Trigger1 = var(59) <= 11
Trigger1 = Time = 175

Trigger2 = var(59) > 11
Trigger2 = Time = 135
MoveType = I

[State 1500, 8, 重力]
Type = Gravity
Trigger1 = var(59) <= 11
Trigger1 = Time > 179
Trigger2 = var(59) > 11
Trigger2 = Time > 139

;---------------------[音]
;[State 1500, 音]
;Type = PlaySnd
;Trigger1 = Time = [65,107]
;Value = s1,5+var(42)*3
;Channel = 1
;Persistent = 6


[State 1500, 無敵]

Type = NotHitBy

Trigger1 = Time = 0
Value = SCA

Time = 50



[State 1500, アニメ]

Type = ChangeAnim

Trigger1 = var(59) <= 11
Trigger1 = Time >= 175

Trigger2 = var(59) > 11
Trigger2 = Time >= 135
Value = 1501

Persistent = 0



[State 1500, 状態変更]

Type = StateTypeSet

Trigger1 = var(59) <= 11
Trigger1 = Time = 175

Trigger2 = var(59) > 11
Trigger2 = Time = 135
MoveType = I



[State 1500, 重力]

Type = Gravity

Trigger1 = var(59) <= 11
Trigger1 = Time > 179
Trigger2 = var(59) > 11
Trigger2 = Time > 139

;---------------------[ヘルパー]
[State 1500, お祓い棒]
Type = Helper
Trigger1 = (Anim = 3000) && (AnimElem = 5,=0)
StateNo = 6047
ID = 6048
Name = "Oharaibou"
Pos = -4,-96
PosType = P1
Ownpal = 1
SuperMoveTime = 1000
PauseMoveTime = 1000

[State 1500, 音]
type = PlaySnd
trigger1 = Time = 53
trigger2 = Time = 72
trigger3 = Time = 93
trigger4 = Time = 108
value = 1550,0

[state 1500, 光球_緑];
type = Helper
trigger1 = Time = 53
stateno = 1550
id = 1550
name = "kougyoku_g"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

[state 1500, 光球_黄];
type = Helper
trigger1 = Time = 72
stateno = 1551
id = 1551
name = "kougyoku_y"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

[state 1500, 光球_青];
type = Helper
trigger1 = Time = 93
stateno = 1552
id = 1552
name = "kougyoku_b"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

[state 1500, 光球_赤];
type = Helper
trigger1 = Time = 108
stateno = 1553
id = 1553
name = "kougyoku_r"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

;----[終了]

[state a]
type = changestate
Trigger1 = (Anim = 1501)

Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
value = 15

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
; 夢想封印_強
[Statedef 1505]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= -1000
anim = 1500
ctrl = 0
sprpriority = 2

[State 1505, 変数初期化]
Type = VarSet
Trigger1 = Time = 0
var(6) = 0

[State 1500, 変数初期化2]
Type = VarSet
Trigger1 = Time = 0
var(8) = 0

[State 1500, 変数セット(強弱判定)]
Type = VarSet
Trigger1 = Time = 1
var(8) = 2

[State 1505, 変数増減]
Type = VarAdd
Trigger1 =  Time = [66,103]
var(6) = IfElse(var(6)=2,-2,1)
Persistent = 6

[State 1505, 移動速度]
Type = VelSet
Trigger1 = Time = 45
Y = -.6

[State 1505, 移動速度]
Type = VelSet
Trigger1 = Time = 57
Y = 0

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = animelem = 7,<=0
value = SCA

[State 1505, 2]
type = SuperPause
trigger1 = time = 5
time = 40
movetime = 40
anim = -1

[State 1505, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = 4,-102
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1505, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = 4,-102
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1505, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1505, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1505, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1505, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

[State 1505, 状態変更]

Type = StateTypeSet

Trigger1 = var(59) <= 11
Trigger1 = Time = 175

Trigger2 = var(59) > 11
Trigger2 = Time = 135
MoveType = I



[State 1505, 重力]

Type = Gravity

Trigger1 = var(59) <= 11
Trigger1 = Time > 179
Trigger2 = var(59) > 11
Trigger2 = Time > 139

;---------------------[音]
;[State 1505, 音]
;Type = PlaySnd
;Trigger1 = Time = [65,107]
;Value = s1,5+var(42)*3
;Channel = 1
;Persistent = 6

[State 1505, 無敵]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA
Time = 50

[State 1505, アニメ]
Type = ChangeAnim
Trigger1 = var(59) <= 11
Trigger1 = Time >= 175

Trigger2 = var(59) > 11
Trigger2 = Time >= 135
Value = 1501
Persistent = 0

[State 1505, 状態変更]
Type = StateTypeSet
Trigger1 = var(59) <= 11
Trigger1 = Time = 175

Trigger2 = var(59) > 11
Trigger2 = Time = 135
MoveType = I

[State 1505, 重力]
Type = Gravity
Trigger1 = var(59) <= 11
Trigger1 = Time > 179
Trigger2 = var(59) > 11
Trigger2 = Time = 139

;---------------------[ヘルパー]
[State 1505, お祓い棒]
Type = Helper
Trigger1 = (Anim = 3000) && (AnimElem = 5,=0)
StateNo = 6047
ID = 6048
Name = "Oharaibou"
Pos = -4,-96
PosType = P1
Ownpal = 1
SuperMoveTime = 1000
PauseMoveTime = 1000

[State 1505, 音]
type = PlaySnd
trigger1 = Time = 53
trigger2 = Time = 72
trigger3 = Time = 93
trigger4 = Time = 108
value = 1550,0

[state 1505, 光球_緑];
type = Helper
trigger1 = Time = 53
stateno = 1550
id = 1550
name = "kougyoku_g"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

[state 1505, 光球_黄];
type = Helper
trigger1 = Time = 72
stateno = 1551
id = 1551
name = "kougyoku_y"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

[state 1505, 光球_青];
type = Helper
trigger1 = Time = 93
stateno = 1552
id = 1552
name = "kougyoku_b"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

[state 1505, 光球_赤];
type = Helper
trigger1 = Time = 108
stateno = 1553
id = 1553
name = "kougyoku_r"
sprpriority = 2
pos = -20,-70
postype = p1
helpertype = normal
keyctrl = 0 
ownpal = 1
IgnoreHitPause = 1

;----[終了]

[state a]
type = changestate
Trigger1 = (Anim = 1501)
Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
value = 15

;---------------------------------------------------------------------------
;(HELPER)光球_緑
[Statedef 1550]
MoveType = A
Physics  = N
Anim     = 1550
SprPriority = 5

[State 1550, 変数]
Type = VarSet
Trigger1 = MoveContact = 1
var(0) = 1

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
var(0) = 0

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(0) = .5*((P2Dist X)/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(1) = .5*((P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 0
fvar(2) = 3

[State 1550, 変数]
Type = VarAdd
Trigger1 = (Time > 25) && (var(0) = 1)
fvar(2) = -.4

[State 1550, 移動速度(弱時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 1
X = 10
Y = -5

[State 1550, 移動速度(強時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 2
X = 8
Y = 5

[State 1550, 速度乗算]
Type = VelMul
Trigger1 = (Time = [1,25])
X = .89
Y = .89

[State 1550, 移動速度]
Type = VelSet
Trigger1 = (Time = [1,25]) && (Vel X = [-.8,.8]) && (Vel Y = [-.8,.8])
Trigger2 = (Time > 25) && (var(0) = 1)
X = 0
Y = 0

[State 1550, 速度加算]
Type = VelAdd
Trigger1 = (Time > 25) && (var(0) = 0)
X = fvar(0)
Y = fvar(1)

;**************************************************
[State 1550, 変数]
Type = ParentVarSet
Trigger1 = MoveHit = 1
var(7) = 8
IgnoreHitPause = 1
Persistent = 1

;**************************************************
[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (var(0) = 1)
Value = Anim+0
IgnoreHitPause = 1
Persistent = 0

[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (fvar(2) <= 0)
Value = 10000
Persistent = 0

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1550, 特殊効果]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

;**************************************************
[State 1550, 角度]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time < 26)
Trigger2 = (Time > 25) && (var(0) = 0)
Scale = IfElse(Time<10,.1+Time*.1,1),IfElse(Time<10,.1+Time*.1,1)

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time > 25) && (var(0) = 1)
Scale = fvar(2),fvar(2)

;**************************************************
[State 1550, 弾道の軌跡]
Type = Explod
Trigger1 = (Time > 25) && (var(0) = 0)
Trigger1 = (FrontEdgeDist > -10) && (BackEdgeDist > -10)
Trigger1 = (Pos Y < 100) || (ScreenPos Y > -280)
Anim = 1550
ID = 9550
Pos = IfElse((Facing=1),Ceil(6*Cos(Time*1)),Ceil(6*Cos(-Time*1))),IfElse((Facing=1),Ceil(6*Sin(Time*1)),Ceil(6*Sin(-Time*1)))
Scale = .4,.4
Ownpal = 0
SprPriority = 3
IgnoreHitPause = 1
Persistent = 5

;**************************************************
[State 1550, ヒット定義]
Type = HitDef
Trigger1 = ((Time = 0) && (!MoveContact) && (!MoveReversed))
Trigger2 = (Time > 25) && (var(0) = 0)
Attr              = A, HP
Damage            = 40,5
GetPower          = 0,0
AnimType          = Hard
HitFlag           = MAF
GuardFlag         = MA
Priority          = 4,Hit
PauseTime         = 0,50
SparkNo           = -1
Guard.SparkNo     = -1
SparkXY           = -25,-25
HitSound          = S410,0
GuardSound        = S122,0
Ground.Type       = High
Air.Type          = High
Ground.SlideTime  = 19
Ground.HitTime    = 19
Air.HitTime       = 19
Ground.Velocity   = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,7.5,-7.5),IfElse(EnemyNear,Facing=-1,7.5,-7.5)),-7
Air.Velocity      = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
AirGuard.Velocity = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(92*(Root,var(16)/1000.0))
EnvShake.Time = 6
EnvShake.Ampl = 3
EnvShake.Freq = 60
SprPriority = 5
ID = 2007

;**************************************************
[State 1550, ヘルパーを消す]
Type = DestroySelf
Trigger1 = (fvar(2) <= -2)
Trigger2 = (FrontEdgeDist < -100) || (BackEdgeDist < -100)
Trigger3 = (Pos Y > 150) || (ScreenPos Y < -300)

;---------------------------------------------------------------------------
;(HELPER)光球_黄色
[Statedef 1551]
MoveType = A
Physics  = N
Anim     = 1551
SprPriority = 5

[State 1550, 変数]
Type = VarSet
Trigger1 = MoveContact = 1
var(0) = 1

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
var(0) = 0

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(0) = .5*((P2Dist X)/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(1) = .5*((P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 0
fvar(2) = 3

[State 1550, 変数]
Type = VarAdd
Trigger1 = (Time > 25) && (var(0) = 1)
fvar(2) = -.4

[State 1550, 移動速度(弱時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 1
X = 3
Y = -8

[State 1550, 移動速度(強時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 2
X = 5
Y = -8

[State 1550, 速度乗算]
Type = VelMul
Trigger1 = (Time = [1,25])
X = .89
Y = .89

[State 1550, 移動速度]
Type = VelSet
Trigger1 = (Time = [1,25]) && (Vel X = [-.8,.8]) && (Vel Y = [-.8,.8])
Trigger2 = (Time > 25) && (var(0) = 1)
X = 0
Y = 0

[State 1550, 速度加算]
Type = VelAdd
Trigger1 = (Time > 25) && (var(0) = 0)
X = fvar(0)
Y = fvar(1)

;**************************************************
[State 1550, 変数]
Type = ParentVarSet
Trigger1 = MoveHit = 1
var(7) = 8
IgnoreHitPause = 1
Persistent = 1

;**************************************************
[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (var(0) = 1)
Value = Anim+3
IgnoreHitPause = 1
Persistent = 0

[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (fvar(2) <= 0)
Value = 10000
Persistent = 0

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1550, 特殊効果]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

;**************************************************
[State 1550, 角度]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time < 26)
Trigger2 = (Time > 25) && (var(0) = 0)
Scale = IfElse(Time<10,.1+Time*.1,1),IfElse(Time<10,.1+Time*.1,1)

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time > 25) && (var(0) = 1)
Scale = fvar(2),fvar(2)

;**************************************************
[State 1550, 軌跡]
Type = Explod
Trigger1 = (Time > 25) && (var(0) = 0)
Trigger1 = (FrontEdgeDist > -10) && (BackEdgeDist > -10)
Trigger1 = (Pos Y < 100) || (ScreenPos Y > -280)
Anim = 1551
ID = 9551
Pos = IfElse((Facing=1),Ceil(6*Cos(Time*1)),Ceil(6*Cos(-Time*1))),IfElse((Facing=1),Ceil(6*Sin(Time*1)),Ceil(6*Sin(-Time*1)))
Scale = .4,.4
Ownpal = 0
SprPriority = 3
IgnoreHitPause = 1
Persistent = 5

;**************************************************
[State 1550, ヒット定義]
Type = HitDef
Trigger1 = ((Time = 0) && (!MoveContact) && (!MoveReversed))
Trigger2 = (Time > 25) && (var(0) = 0)
Attr              = A, HP
Damage            = 40,5
GetPower          = 0,0
AnimType          = Hard
HitFlag           = MAF
GuardFlag         = MA
Priority          = 4,Hit
PauseTime         = 0,50
SparkNo           = -1
Guard.SparkNo     = -1
SparkXY           = -25,-25
HitSound          = S410,0
GuardSound        = S122,0
Ground.Type       = High
Air.Type          = High
Ground.SlideTime  = 19
Ground.HitTime    = 19
Air.HitTime       = 19
Ground.Velocity   = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,7.5,-7.5),IfElse(EnemyNear,Facing=-1,7.5,-7.5)),-7
Air.Velocity      = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
AirGuard.Velocity = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(92*(Root,var(16)/1000.0))
EnvShake.Time = 6
EnvShake.Ampl = 3
EnvShake.Freq = 60
SprPriority = 5
ID = 2007

;**************************************************
[State 1550, ヘルパーを消す]
Type = DestroySelf
Trigger1 = (fvar(2) <= -2)
Trigger2 = (FrontEdgeDist < -100) || (BackEdgeDist < -100)
Trigger3 = (Pos Y > 150) || (ScreenPos Y < -300)

;---------------------------------------------------------------------------
;(HELPER)光球_青色
[Statedef 1552]
MoveType = A
Physics  = N
Anim     = 1552
SprPriority = 5

[State 1550, 変数]
Type = VarSet
Trigger1 = MoveContact = 1
var(0) = 1

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
var(0) = 0

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(0) = .5*((P2Dist X)/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(1) = .5*((P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 0
fvar(2) = 3

[State 1550, 変数]
Type = VarAdd
Trigger1 = (Time > 25) && (var(0) = 1)
fvar(2) = -.4

[State 1550, 移動速度(弱時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 1
X = -3
Y = -8

[State 1550, 移動速度(強時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 2
X = -5
Y = -8

[State 1550, 速度乗算]
Type = VelMul
Trigger1 = (Time = [1,25])
X = .89
Y = .89

[State 1550, 移動速度]
Type = VelSet
Trigger1 = (Time = [1,25]) && (Vel X = [-.8,.8]) && (Vel Y = [-.8,.8])
Trigger2 = (Time > 25) && (var(0) = 1)
X = 0
Y = 0

[State 1550, 速度加算]
Type = VelAdd
Trigger1 = (Time > 25) && (var(0) = 0)
X = fvar(0)
Y = fvar(1)

;**************************************************
[State 1550, 変数]
Type = ParentVarSet
Trigger1 = MoveHit = 1
var(7) = 8
IgnoreHitPause = 1
Persistent = 1

;**************************************************
[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (var(0) = 1)
Value = Anim+3
IgnoreHitPause = 1
Persistent = 0

[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (fvar(2) <= 0)
Value = 10000
Persistent = 0

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1550, 特殊効果]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

;**************************************************
[State 1550, 角度]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time < 26)
Trigger2 = (Time > 25) && (var(0) = 0)
Scale = IfElse(Time<10,.1+Time*.1,1),IfElse(Time<10,.1+Time*.1,1)

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time > 25) && (var(0) = 1)
Scale = fvar(2),fvar(2)

;**************************************************
[State 1550, 軌跡]
Type = Explod
Trigger1 = (Time > 25) && (var(0) = 0)
Trigger1 = (FrontEdgeDist > -10) && (BackEdgeDist > -10)
Trigger1 = (Pos Y < 100) || (ScreenPos Y > -280)
Anim = 1552
ID = 1552
Pos = IfElse((Facing=1),Ceil(6*Cos(Time*1)),Ceil(6*Cos(-Time*1))),IfElse((Facing=1),Ceil(6*Sin(Time*1)),Ceil(6*Sin(-Time*1)))
Scale = .4,.4
Ownpal = 0
SprPriority = 3
IgnoreHitPause = 1
Persistent = 5

;**************************************************
[State 1550, ヒット定義]
Type = HitDef
Trigger1 = ((Time = 0) && (!MoveContact) && (!MoveReversed))
Trigger2 = (Time > 25) && (var(0) = 0)
Attr              = A, HP
Damage            = 40,5
GetPower          = 0,0
AnimType          = Hard
HitFlag           = MAF
GuardFlag         = MA
Priority          = 4,Hit
PauseTime         = 0,50
SparkNo           = -1
Guard.SparkNo     = -1
SparkXY           = -25,-25
HitSound          = S410,0
GuardSound        = S122,0
Ground.Type       = High
Air.Type          = High
Ground.SlideTime  = 19
Ground.HitTime    = 19
Air.HitTime       = 19
Ground.Velocity   = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,7.5,-7.5),IfElse(EnemyNear,Facing=-1,7.5,-7.5)),-7
Air.Velocity      = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
AirGuard.Velocity = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(92*(Root,var(16)/1000.0))
EnvShake.Time = 6
EnvShake.Ampl = 3
EnvShake.Freq = 60
SprPriority = 5
ID = 2007

;**************************************************
[State 1550, ヘルパーを消す]
Type = DestroySelf
Trigger1 = (fvar(2) <= -2)
Trigger2 = (FrontEdgeDist < -100) || (BackEdgeDist < -100)
Trigger3 = (Pos Y > 150) || (ScreenPos Y < -300)

;---------------------------------------------------------------------------
;(HELPER)光球_赤色
[Statedef 1553]
MoveType = A
Physics  = N
Anim     = 1553
SprPriority = 5

[State 1550, 変数]
Type = VarSet
Trigger1 = MoveContact = 1
var(0) = 1

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
var(0) = 0

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(0) = .5*((P2Dist X)/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 25
fvar(1) = .5*((P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))/(Abs(P2Dist X)+Abs(P2Dist Y+(EnemyNear,Const(Size.Mid.Pos.Y)))+.0000001))

[State 1550, 変数]
Type = VarSet
Trigger1 = Time = 0
fvar(2) = 3

[State 1550, 変数]
Type = VarAdd
Trigger1 = (Time > 25) && (var(0) = 1)
fvar(2) = -.4

[State 1550, 移動速度(弱時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 1
X = -10
Y = -10

[State 1550, 移動速度(強時)]
Type = VelSet
Trigger1 = Time = 0
Triggerall = root,var(8) = 2
X = -8
Y = 5

[State 1550, 速度乗算]
Type = VelMul
Trigger1 = (Time = [1,25])
X = .89
Y = .89

[State 1550, 移動速度]
Type = VelSet
Trigger1 = (Time = [1,25]) && (Vel X = [-.8,.8]) && (Vel Y = [-.8,.8])
Trigger2 = (Time > 25) && (var(0) = 1)
X = 0
Y = 0

[State 1550, 速度加算]
Type = VelAdd
Trigger1 = (Time > 25) && (var(0) = 0)
X = fvar(0)
Y = fvar(1)

;**************************************************
[State 1550, 変数]
Type = ParentVarSet
Trigger1 = MoveHit = 1
var(7) = 8
IgnoreHitPause = 1
Persistent = 1

;**************************************************
[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (var(0) = 1)
Value = Anim+3
IgnoreHitPause = 1
Persistent = 0

[State 1550, アニメ]
Type = ChangeAnim
Trigger1 = (Time > 25) && (fvar(2) <= 0)
Value = 10000
Persistent = 0

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1550, 特殊効果]
Type = AssertSpecial
Trigger1 = 1
Flag = Noshadow
IgnoreHitPause = 1

;**************************************************
[State 1550, 角度]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time < 26)
Trigger2 = (Time > 25) && (var(0) = 0)
Scale = IfElse(Time<10,.1+Time*.1,1),IfElse(Time<10,.1+Time*.1,1)

[State 1550, 角度を有効]
Type = AngleDraw
Trigger1 = (Time > 25) && (var(0) = 1)
Scale = fvar(2),fvar(2)

;**************************************************
[State 1550, 軌跡]
Type = Explod
Trigger1 = (Time > 25) && (var(0) = 0)
Trigger1 = (FrontEdgeDist > -10) && (BackEdgeDist > -10)
Trigger1 = (Pos Y < 100) || (ScreenPos Y > -280)
Anim = 1553
ID = 9553
Pos = IfElse((Facing=1),Ceil(6*Cos(Time*1)),Ceil(6*Cos(-Time*1))),IfElse((Facing=1),Ceil(6*Sin(Time*1)),Ceil(6*Sin(-Time*1)))
Scale = .4,.4
Ownpal = 0
SprPriority = 3
IgnoreHitPause = 1
Persistent = 5

;**************************************************
[State 1550, ヒット定義]
Type = HitDef
Trigger1 = ((Time = 0) && (!MoveContact) && (!MoveReversed))
Trigger2 = (Time > 25) && (var(0) = 0)
Attr              = A, HP
Damage            = 40,5
GetPower          = 0,0
AnimType          = Hard
HitFlag           = MAF
GuardFlag         = MA
Priority          = 4,Hit
PauseTime         = 0,12
SparkNo           = -1
Guard.SparkNo     = -1
SparkXY           = -25,-25
HitSound          = S410,0
GuardSound        = S122,0
Ground.Type       = High
Air.Type          = High
Ground.SlideTime  = 19
Ground.HitTime    = 19
Air.HitTime       = 19
Ground.Velocity   = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,7.5,-7.5),IfElse(EnemyNear,Facing=-1,7.5,-7.5)),-7
Air.Velocity      = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
AirGuard.Velocity = IfElse(Facing=1,IfElse(EnemyNear,Facing=1,8,-8),IfElse(EnemyNear,Facing=-1,8,-8)),-6.5
Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(92*(Root,var(16)/1000.0))
EnvShake.Time = 6
EnvShake.Ampl = 3
EnvShake.Freq = 60
SprPriority = 5
ID = 2007

;**************************************************
[State 1550, ヘルパーを消す]
Type = DestroySelf
Trigger1 = (fvar(2) <= -2)
Trigger2 = (FrontEdgeDist < -100) || (BackEdgeDist < -150)
Trigger3 = (Pos Y > 150) || (ScreenPos Y < -300)

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; 封魔陣
[Statedef 1700]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= -1000
anim = 1700
ctrl = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 6 && time <=60
value = SCA

[State 1700, 2]
type = SuperPause
trigger1 = time = 6
time = 40
movetime = 40
anim = -1

[State 1700, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = 0,-125
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1700, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = 0,-125
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1700, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1700, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1700, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1700, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

;[State 1700, 7, 状態変更]
;Type = StateTypeSet
;Trigger1 = Time = 135
;MoveType = I

;---------------------[音]
[State 1750, 音]
Type = PlaySnd
trigger1 = Time = 49
Value = 1450,0

;-------------------------
[State 1700, 結界下部分]
Type = Explod
Trigger1 = Time = 50
anim = 1800
sprpriority = -1
postype = p1
pos = 0,5
bindtime = 1
under = 0
ownpal = 1
removetime = 57
scale = 1.0,0.8

;----------------------[結界]
[State 1750, Projectile]
type = Projectile
trigger1 = Time = 49
projid = 1750
projanim = 1750
projremovetime = 60
projhits = 10
projmisstime = 5
velocity = 0,0
postype = p1
projpriority = 9999
attr = S, HA
damage = 20,2
givepower = 20,20
animtype = hard
hitflag = MAFP
GuardFlag = MA
pausetime = 2,15
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 25
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
air.juggle = 8
fall = 1
fall.recover = 0

[State 1700, エフェクトの終わり部分を表示させる]
Type = Explod
Trigger1 = Time = 107
anim = 1751
sprpriority = -1
postype = p1
pos = 0,0
bindtime = 1
supermoveTime = 1
under = 0
ownpal = 1

[State 1700, 結界下部分その２]
Type = Explod
Trigger1 = Time = 107
anim = 1801
sprpriority = -1
postype = p1
pos = 0,5
bindtime = 1
under = 0
ownpal = 1
scale = 1.0,0.8

[State 1700, ステート変更]
Type = ChangeState
Trigger1 = Time = 120
Value = 1701
Ctrl = 0

;---------------------------------------------------------------------------
; 封魔陣 終わり
[Statedef 1701]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= 0
anim = 1701
ctrl = 0
sprpriority = 2

[State 1701, end]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; 陰陽宝玉_弱
[Statedef 1900]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 10
poweradd= -1000
anim = 1900
ctrl = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 6 && time <=60
value = SCA

[State 1900, 2]
type = SuperPause
trigger1 = time = 6
time = 40
movetime = 40
anim = -1

[State 1900, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = 0,-85
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1900, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = 0,-85
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1900, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1900, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1900, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1900, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

;[State 1900, 7, 状態変更]
;Type = StateTypeSet
;Trigger1 = Time = 135
;MoveType = I

;---------------------[音]
[State 1900, 音]
Type = PlaySnd
trigger1 = Time = 49
Value = 1450,0

;---------------------[陰陽宝玉]
[State 1900, Projectile]
type = Projectile
trigger1 = Time = 49
projid = 1950
projanim = 2053
projremovetime = 62
projhits = 4
projmisstime = 10
velocity = 0,0
offset = 90,-65
postype = p1
projpriority = 9999
attr = S, HA
damage = 27,3
givepower = 25,30
animtype = medium
hitflag = MAFP
GuardFlag = MA
pausetime = 7,8
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 22
ground.Velocity = -1,-2
guard.velocity = -1.0
air.Velocity = -1,-2
air.juggle = 1
fall = 1

[State 1900, エフェクトの終わり部分を表示させる]
Type = Explod
Trigger1 = Time = 107
anim = 2054
sprpriority = 9999
postype = p1
pos = 90,-65
bindtime = -1
supermoveTime = 1
under = 0
ownpal = 1

[State 1900, ステート変更]
Type = ChangeState
Trigger1 = Time = 122
Value = 1901
Ctrl = 0

;---------------------------------------------------------------------------
; 陰陽宝玉_弱 終わり
[Statedef 1901]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= 0
anim = 1901
ctrl = 0
sprpriority = 2

[State 1901, end]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; 陰陽宝玉_強
[Statedef 1905]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 10
poweradd= -1000
anim = 1905
ctrl = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 6 && time <=60
value = SCA

[State 1905, 2]
type = SuperPause
trigger1 = time = 6
time = 40
movetime = 40
anim = -1

[State 1905, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = 0,-85
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1905, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = 0,-85
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1905, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1905, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1905, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1905, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

;[State 1905, 7, 状態変更]
;Type = StateTypeSet
;Trigger1 = Time = 135
;MoveType = I

;---------------------[音]
[State 1905, 音]
Type = PlaySnd
trigger1 = Time = 49
Value = 1450,0

;---------------------[陰陽宝玉]
[State 1905, Projectile]
type = Projectile
trigger1 = Time = 49
projid = 1950
projanim = 2053
projremovetime = 62
projhits = 4
projmisstime = 10
velocity = 0,0
offset = 80,-100
postype = p1
projpriority = 9999
attr = S, HA
damage = 27,3
givepower = 25,30
animtype = medium
hitflag = MAFP
GuardFlag = MA
pausetime = 7,8
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 22
ground.Velocity = -1,-2
guard.velocity = -1.0
air.Velocity = -1,-2
air.juggle = 1
fall = 1

[State 1905, エフェクトの終わり部分を表示させる]
Type = Explod
Trigger1 = Time = 107
anim = 2054
sprpriority = 9999
postype = p1
pos = 80,-100
bindtime = -1
supermoveTime = 1
under = 0
ownpal = 1

[State 1905, ステート変更]
Type = ChangeState
Trigger1 = Time = 122
Value = 1906
Ctrl = 0

;---------------------------------------------------------------------------
; 陰陽宝玉_強 終わり
[Statedef 1906]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= 0
anim = 1906
ctrl = 0
sprpriority = 2

[State 1906, end]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; 空中陰陽宝玉_弱
[Statedef 1910]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 10
poweradd= -1000
anim = 1910
ctrl = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 6 && time <=60
value = SCA

[State 1910, 2]
type = SuperPause
trigger1 = time = 6
time = 40
movetime = 40
anim = -1

[State 1910, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = -10,-75
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1910, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = -10,-75
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1910, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1910, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1910, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1910, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

;[State 1910, 7, 状態変更]
;Type = StateTypeSet
;Trigger1 = Time = 135
;MoveType = I

;---------------------[音]
[State 1910, 音]
Type = PlaySnd
trigger1 = Time = 49
Value = 1450,0

;---------------------[陰陽宝玉]
[State 1910, Projectile]
type = Projectile
trigger1 = Time = 49
projid = 1950
projanim = 2053
projremovetime = 62
projhits = 4
projmisstime = 10
velocity = 0,0
offset = 50,-20
postype = p1
projpriority = 9999
attr = S, HA
damage = 27,3
givepower = 25,30
animtype = medium
hitflag = MAFP
GuardFlag = MA
pausetime = 7,8
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 22
ground.Velocity = -1,-2
guard.velocity = -1.0
air.Velocity = -1,-2
air.juggle = 1
fall = 1

[State 1910, エフェクトの終わり部分を表示させる]
Type = Explod
Trigger1 = Time = 107
anim = 2054
sprpriority = 9999
postype = p1
pos = 50,-20
bindtime = -1
supermoveTime = 1
under = 0
ownpal = 1

[State 1910, ステート変更]
Type = ChangeState
Trigger1 = Time = 122
Value = 1911
Ctrl = 0

;---------------------------------------------------------------------------
; 空中陰陽宝玉 終わり(強弱共通)
[Statedef 1911]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= 0
anim = 1911
ctrl = 0
sprpriority = 2

[State 1911, 重力設定]
type = VelAdd
trigger1 = 1
y = .45

[State 1911, ChangeState]
type = ChangeState
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 13

;---------------------------------------------------------------------------
; 空中陰陽宝玉_強
[Statedef 1915]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 10
poweradd= -1000
anim = 1915
ctrl = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 6 && time <=60
value = SCA

[State 1915, 2]
type = SuperPause
trigger1 = time = 6
time = 40
movetime = 40
anim = -1

[State 1915, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = -10,-75
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1915, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = -10,-75
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1915, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1915, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1915, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1915, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

;[State 1915, 7, 状態変更]
;Type = StateTypeSet
;Trigger1 = Time = 135
;MoveType = I

;---------------------[音]
[State 1915, 音]
Type = PlaySnd
trigger1 = Time = 49
Value = 11,1

;---------------------[陰陽宝玉]
[State 1915, Projectile]
type = Projectile
trigger1 = Time = 49
projid = 1950
projanim = 2053
projremovetime = 62
projhits = 4
projmisstime = 10
velocity = 0,0
offset = 50,-70
postype = p1
projpriority = 9999
attr = S, HA
damage = 27,3
givepower = 25,30
animtype = medium
hitflag = MAFP
GuardFlag = MA
pausetime = 7,8
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = High
ground.slidetime = 5
ground.hittime  = 22
ground.Velocity = -1,-2
guard.velocity = -1.0
air.Velocity = -1,-2
air.juggle = 1
fall = 1

[State 1915, エフェクトの終わり部分を表示させる]
Type = Explod
Trigger1 = Time = 107
anim = 2054
sprpriority = 9999
postype = p1
pos = 50,-70
bindtime = -1
supermoveTime = 1
under = 0
ownpal = 1

[State 1915, ステート変更]
Type = ChangeState
Trigger1 = Time = 122
Value = 1911
Ctrl = 0

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; 夢想封印_瞬 開始
[Statedef 1600]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= -2000
anim = 1600
ctrl = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 0 && time <=40
value = SCA

[State 1600, 2]
type = SuperPause
trigger1 = time = 5
time = 40
movetime = 40
anim = -1

[State 1600, 5]
type = Explod
trigger1 = time = 1
anim = 6000
sprpriority = -1
postype = p1
pos = -4,-85
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1600, 5]
type = Explod
trigger1 = Time = 6
anim = 6001
sprpriority = 3
postype = p1
pos = -4,-85
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 1600, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1600, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 1600, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,0

[State 1600, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

[State 1600, 7, 状態変更]
Type = StateTypeSet
Trigger1 = Time = 135
MoveType = I

;---------------------[効果音]
;[State 1600, 6];
;type = PlaySnd
;trigger1 = Time = 0
;value = 2000,0

;[State 1600, 6];
;type = PlaySnd
;trigger1 = animelem = 7
;value = 2000,1

;[State 1600, 6];攻撃
;type = PlaySnd
;trigger1 = animelem = 5
;value = 2000,2

;---------------------[音]
;[State 1600, 音]
;Type = PlaySnd
;Trigger1 = Time = [65,107]
;Value = s1,5+var(42)*3
;Channel = 1
;Persistent = 6


[State 1600, ReversalDef];当身判定
type = ReversalDef
triggerall = AnimElemTime(1) >= 0 && AnimElemTime(1) <= 75
trigger1 = time = 40
attr = S,HP
reversal.attr = SCA,AA
sparkxy = 0,0
;sparkno = s4110
pausetime = 15,50
hitsound  = s800,0
p1stateno = 1601

[State 1600,changestate]
type = changestate
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 夢想封印_瞬 発動
[Statedef 1601]
type    = S
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= 0
anim = 1601
ctrl = 0
sprpriority = 2

;---------------------[音]
;[State 1601, 音]
;Type = PlaySnd
;Trigger1 = Time = [65,107]
;Value = s1,5+var(42)*3
;Channel = 1
;Persistent = 6


[State 1601,AssertSpecial];ガード不可
type = AssertSpecial
trigger1 = Time >= 0 && Time <= 69
flag = unguardable

[State 1610,Explod];発動時のダッシュ効果
type = Explod
trigger1 = Time = 4
anim = 1610
sprpriority = 99999999999999999999999
postype = p1
pos = -70,0
bindtime = -1
ignorehitpause = 1
removetime = -2
vel = -100,0
accel = -100,0

[State 1601,Explod]
type = Explod
trigger1 = Time = 4
anim = 1605
sprpriority = 99999999999999999999999
postype = p2
pos = -2,-50
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, Projectile]
type = Projectile
trigger1 = Time = 4
projanim = 1605
projhitanim = 1605
projremovetime = 12
projhits = 1
offset = -2,-50
velocity = 0,0
postype = p2
projpriority = 99999999999999999999999
attr = S, HA
damage = 18,7
givepower = 60,60
animtype = hard
hitflag = MAF
pausetime = 2,25
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 25
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601,Explod]
type = Explod
trigger1 = Time = 6
anim = 1605
sprpriority = 99999999999999999999999
postype = p2
pos = 1,-27
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, Projectile]
type = Projectile
trigger1 = Time = 6
projanim = 1605
projhitanim = -1
projremovetime = 12
projhits = 1
offset = 1,-27
velocity = 0,0
postype = p2
projpriority = 99999999999999999999999
attr = S, HA
damage = 18,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,25
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 25
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601,Explod_2]
type = Explod
trigger1 = Time = 9
anim = 1605
sprpriority = 99999999999999999999999
postype = p2
pos = -1,-38
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, Projectile]
type = Projectile
trigger1 = Time = 9
projanim = 1605
projhitanim = -1
projremovetime = 12
projhits = 1
offset = -3,-38
velocity = 0,0
postype = p2
projpriority = 99999999999999999999999
attr = S, HA
damage = 18,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,25
sparkno = -1
hitsound   = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 25
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601,Explod_3]
type = Explod
trigger1 = Time = 12
anim = 1606
sprpriority = 99999999999999999999999
postype = p2
pos = 2,-68
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, Projectile]
type = Projectile
trigger1 = Time = 12
projanim = 1606
projhitanim = -1
projremovetime = 25
projhits = 1
offset = 2,-68
velocity = 0,0
postype = p2
projpriority = 99999999999999999999999
attr = S, HA
damage = 18,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,80
sparkno = -1
hitsound   = S490,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 80
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0


;------ここから光球

[State 1601, 01_1]
type = EnvShake
trigger1 = time = 69
time = 20
freq = 60
ampl = -4
phase = 0

[State 1601, 01_2]
type = PlaySnd
trigger1 = Time = 70
value = 1650, 0

[State 1601, 01_3]
type = Explod
trigger1 = Time = 70
anim = 1650
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 01_4]
type = Explod
trigger1 = Time = 70
anim = 1653
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 01_5]
type = Explod
trigger1 = Time = 80
anim = 1652
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 01_6]
type = Explod
trigger1 = Time = 85
anim = 1651
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 01_7]
type = Explod
trigger1 = Time = 70
anim = 7002
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 01_8]
type = Projectile
trigger1 = Time = 70
triggerall = Facing = 1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = 0,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,50
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601, 01_9]
type = Projectile
trigger1 = Time = 70
triggerall = Facing = -1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = -320,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,50
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601, 02_1]
type = EnvShake
trigger1 = time = 99
time = 20
freq = 60
ampl = -4
phase = 0

[State 1601, 02_2]
type = PlaySnd
trigger1 = Time = 100
value = 1650, 0

[State 1601, 02_3]
type = Explod
trigger1 = Time = 100
anim = 1651
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 02_4]
type = Explod
trigger1 = Time = 100
anim = 1652
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 02_5]
type = Explod
trigger1 = Time = 110
anim = 1653
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 02_6]
type = Explod
trigger1 = Time = 115
anim = 1650
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 02_7]
type = Explod
trigger1 = Time = 100
anim = 7002
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 02_8]
type = Projectile
trigger1 = Time = 100
triggerall = Facing = 1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = 0,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,50
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601, 02_9]
type = Projectile
trigger1 = Time = 100
triggerall = Facing = -1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = -320,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,50
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601, 03_1]
type = EnvShake
trigger1 = time = 129
time = 20
freq = 60
ampl = -4
phase = 0

[State 1601, 03_2]
type = PlaySnd
trigger1 = Time = 130
value = 1650, 0

[State 1601, 03_3]
type = Explod
trigger1 = Time = 130
anim = 1652
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 03_4]
type = Explod
trigger1 = Time = 130
anim = 1651
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 03_5]
type = Explod
trigger1 = Time = 140
anim = 1653
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 03_6]
type = Explod
trigger1 = Time = 145
anim = 1650
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2


[State 1601, 03_7]
type = Explod
trigger1 = Time = 130
anim = 7002
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 03_8]
type = Projectile
trigger1 = Time = 130
triggerall = Facing = 1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = 0,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,50
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601, 03_9]
type = Projectile
trigger1 = Time = 130
triggerall = Facing = -1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = -320,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = hard
hitflag = MAF
guardflag = M
pausetime = 2,50
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0
kill = 0

[State 1601, 04_1]
type = EnvShake
trigger1 = time = 159
time = 40
freq = 60
ampl = -4
phase = 0

[State 1601, 04_2]
type = PlaySnd
trigger1 = Time = 160
value = 1650, 0

[State 1601, 04_3]
type = Explod
trigger1 = Time = 160
anim = 1653
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 04_4]
type = Explod
trigger1 = Time = 160
anim = 1650
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 04_5]
type = Explod
trigger1 = Time = 170
anim = 1651
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 04_6]
type = Explod
trigger1 = Time = 175
anim = 1652
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
scale = 0.5, 0.5
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 04_7]
type = Explod
trigger1 = Time = 160
anim = 7003
sprpriority = 99999999999999999999999
postype = left
pos = 200,80
random = 500, 100
bindtime = -1
ignorehitpause = 1
removetime = -2

[State 1601, 04_8]
type = Projectile
trigger1 = Time = 160
triggerall = Facing = 1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = 0,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = diagup
hitflag = MAF
guardflag = M
pausetime = 2,12
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0

[State 1601, 04_9]
type = Projectile
trigger1 = Time = 160
triggerall = Facing = -1
projanim = 1607
projhitanim = -1
projremovetime = 1
projhits = 1
offset = -320,-240
velocity = 0,0
postype = left
projpriority = 99999999999999999999999
attr = S, HA
damage = 78,7
givepower = 60,60
animtype = diagup
hitflag = MAF
guardflag = M
pausetime = 2,12
sparkno = -1
hitsound = S410,0
;hitsound.volume = -50
guard.sparkno = -1
guardsound = S122, 0
ground.type = low
ground.slidetime = 25
ground.hittime  = 50
ground.Velocity = -6,-8
guard.velocity = -4.5
air.Velocity = -6,-8
fall = 1
fall.recover = 0

[State 1601, changestate]
type = changestate
trigger1 = Time = 170
value = 1602
ctrl = 0

;---------------------------------------------------------------------------
; 夢想封印_瞬 終わり
[Statedef 1602]
type    = A
movetype= A
physics = N
velset = 0,0
juggle = 8
poweradd= 0
anim = 1602
ctrl = 0
sprpriority = 2

[State 1602,changestate]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
; 夢想天生
[Statedef 2000]
type     = S
movetype = A
physics  = S
juggle   = 4
velset   = 0,0
anim     = 2000
poweradd= -3000
ctrl     = 0
sprpriority = 3

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = time >= 31 && time <=82
value = SCA

[State 2000, 2]
type = SuperPause
trigger1 = time = 31
time = 40
movetime = 40
anim = -1

[State 2000, 5]
type = Explod
trigger1 = time = 31
anim = 6000
sprpriority = -1
postype = p1
pos = 25,-70
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 2000, 5]
type = Explod
trigger1 = Time = 31
anim = 6001
sprpriority = 3
postype = p1
pos = 25,-70
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 2000, 7]
type = EnvColor
trigger1 = time = 31
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 2000, 7]
type = EnvColor
trigger1 = time = 34
persistent = 0
ignorehitpause = 31
time = 29;29
value = 0,0,0
under = 2

[State 2000, 6]
type = PlaySnd
trigger1 = Time = 31
value = 1800,0

[state 2000, 陰陽玉消去用スイッチ];
type = varset
trigger1 = Time = 0
var(40) = 0

[state 2000, ヘルパー_陰陽玉1];
type = Helper
trigger1 = Time = 31
id = 2006
name = "onmyo_1"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2006
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉1用スイッチ];
type = varset
trigger1 = Time = 0
var(41) = 0

[state 2000, ヘルパー_陰陽玉2];
type = Helper
trigger1 = Time = 31
id = 2011
name = "onmyo_2"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2011
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉2用スイッチ];
type = varset
trigger1 = Time = 0
var(42) = 0

[state 2000, ヘルパー_陰陽玉3];
type = Helper
trigger1 = Time = 31
id = 2016
name = "onmyo_3"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2016
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉3用スイッチ];
type = varset
trigger1 = Time = 0
var(43) = 0

[state 2000, ヘルパー_陰陽玉4];
type = Helper
trigger1 = Time = 31
id = 2021
name = "onmyo_4"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2021
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉4用スイッチ];
type = varset
trigger1 = Time = 0
var(44) = 0

[state 2000, ヘルパー_陰陽玉5];
type = Helper
trigger1 = Time = 31
id = 2026
name = "onmyo_5"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2026
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉5用スイッチ];
type = varset
trigger1 = Time = 0
var(45) = 0

[state 2000, ヘルパー_陰陽玉6];
type = Helper
trigger1 = Time = 31
id = 2031
name = "onmyo_6"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2031
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉6用スイッチ];
type = varset
trigger1 = Time = 0
var(46) = 0

[state 2000, ヘルパー_陰陽玉7];
type = Helper
trigger1 = Time = 31
id = 2036
name = "onmyo_7"
sprpriority = 4
pos = 0,0
postype = p1
stateno = 2036
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2000,陰陽玉7用スイッチ];
type = varset
trigger1 = Time = 0
var(47) = 0

[State 2000, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(23) >= 0 && AnimElemtime(30) < 0
x = 7

[State 2000, 軸位置移動]
type = VelSet
trigger1 = AnimElem = 32
x = 0

[State 2000, 残像]
type = AfterImage
trigger1 = AnimElem = 23
time = 45
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2000]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 15,17
sparkno = s7003
sparkxy = -20,-50
hitsound = S410, 0
guardsound = S121, 0
guard.sparkno = s7011
guard.velocity = -3
ground.type = High
ground.slidetime = 23
ground.hittime = 24
ground.velocity = 0,0
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
p2facing = 1
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2000,陰陽玉1用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(23) >= 0 && AnimElemtime(30) < 0
trigger1 = !var(59)
trigger1 = command = "x"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(41) = 1

[State 2000,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(23) >= 0 && AnimElemtime(30) < 0
trigger1 = !var(59)
trigger1 = command = "x"
trigger2 = var(59)
trigger2 = var(41) = 1
value = 2005

[state 2000, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2000, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_一打目

[Statedef 2005]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 206
ctrl     = 0
sprpriority = 3

[State 2005, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[State 2005, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(4) < 0
x = 3

[State 2005, 残像]
type = AfterImage
trigger1 = time = 0
time = 14
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2005]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = s7000
sparkxy = -20,-65
hitsound = S430, 0 
guardsound = S120, 0
guard.sparkno = s7010
guard.velocity = -3
ground.type = Low
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2005,陰陽玉2用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(5) < 0
trigger1 = !var(59)
trigger1 = command = "x"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(42) = 1

[State 2005,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(5) < 0
trigger1 = !var(59)
trigger1 = command = "x"
trigger2 = var(59)
trigger2 = var(42) = 1
value = 2010

[state 2005, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2005, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_二打目

[Statedef 2010]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 201
ctrl     = 0
sprpriority = 3

[State 2010, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[State 2010, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(4) < 0
x = 3

[State 2010, 軸位置移動]
type = VelSet
trigger1 = AnimElem = 4
x = 0

[State 2010, 残像]
type = AfterImage
trigger1 = time = 0
time = 14
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2010]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = s7000
sparkxy = -20,-65
hitsound = S430, 0 
guardsound = S120, 0
guard.sparkno = s7010
guard.velocity = -3
ground.type = High
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2010,陰陽玉3用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(5) < 0
trigger1 = !var(59)
trigger1 = command = "a"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(43) = 1

[State 2010,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(5) < 0
trigger1 = !var(59)
trigger1 = command = "a"
trigger2 = var(59)
trigger2 = var(43) = 1
value = 2015

[state 2010, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2010, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_三打目

[Statedef 2015]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 236
ctrl     = 0
sprpriority = 3

[State 2015, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[state 2015,Posadd_1]
type = Posadd
trigger1 = AnimElem = 1
x = 5

[state 2015,Posadd_2]
type = Posadd
trigger1 = AnimElem = 2
x = 10

[State 2015, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(3) < 0
x = 2

[State 2015, 軸位置移動]
type = VelSet
trigger1 = AnimElem = 3
x = 0

[State 2015, 残像]
type = AfterImage
trigger1 = time = 0
time = 13
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2015]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = s7000
sparkxy = -20,-65
hitsound = S430, 0 
guardsound = S120, 0
guard.sparkno = s7010
guard.velocity = -3
ground.type = Low
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2015,陰陽玉4用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(3) < 0
trigger1 = !var(59)
trigger1 = command = "a"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(44) = 1

[State 2015,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(3) < 0
trigger1 = !var(59)
trigger1 = command = "a"
trigger2 = var(59)
trigger2 = var(44) = 1
value = 2020

[state 2015, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2015, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_四打目

[Statedef 2020]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 246
ctrl     = 0
sprpriority = 3

[State 2020, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[state 2020,Posadd_1]
type = Posadd
trigger1 = AnimElem = 2
trigger2 = AnimElem = 3
x = 10

[state 2020,Posadd_2]
type = Posadd
trigger1 = AnimElem = 3
trigger2 = Animtime = 0
x = -10

[State 2020, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(3) < 0
x = 3

[State 2020, 軸位置移動]
type = VelSet
trigger1 = AnimElem = 3
x = 0

[State 2020, 残像]
type = AfterImage
trigger1 = time = 0
time = 17
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2020]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = S7001
sparkxy = -20,-50
hitsound   = S440,0
guardsound = S120,0
guard.sparkno = S7010
guard.velocity = -3
ground.type = Low
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2020,陰陽玉5用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(3) < 0
trigger1 = !var(59)
trigger1 = command = "y"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(45) = 1

[State 2020,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(3) < 0
trigger1 = !var(59)
trigger1 = command = "y"
trigger2 = var(59)
trigger2 = var(45) = 1
value = 2025

[state 2020, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2020, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_五打目

[Statedef 2025]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 2025
ctrl     = 0
sprpriority = 3

[State 2025, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[state 2025,Posadd_1]
type = Posadd
trigger1 = AnimElem = 2
x = -10

[state 2025,Posadd_2]
type = Posadd
trigger1 = AnimElem = 5
x = 10

[State 2025, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(5) < 0
x = 3

[State 2025, 軸位置移動]
type = VelSet
trigger1 = AnimElem = 5
x = 0

[State 2025, 残像]
type = AfterImage
trigger1 = time = 0
time = 16
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2025]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = S7000
sparkxy = -10,-75
hitsound   = S400,0
guardsound = S120,0
guard.sparkno = S7010
guard.velocity = -3
ground.type = High
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2025,陰陽玉6用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(2) >= 0 && AnimElemtime(5) < 0
trigger1 = !var(59)
trigger1 = command = "y"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(46) = 1

[State 2025,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(2) >= 0 && AnimElemtime(5) < 0
trigger1 = !var(59)
trigger1 = command = "y"
trigger2 = var(59)
trigger2 = var(46) = 1
value = 2030

[state 2025, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2025, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_六打目

[Statedef 2030]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 2030
ctrl     = 0
sprpriority = 3

[State 2030, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[state 2030, Posadd_1]
type = Posadd
trigger1 = AnimElem = 2
trigger2 = AnimElem = 3
trigger3 = AnimElem = 4
x = 10

[state 2030, Posadd_2]
type = Posadd
trigger1 = AnimElem = 8
trigger2 = AnimElem = 9
trigger3 = AnimElem = 10
x = -10

[State 2030, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(6) < 0
x = 3

[State 2030, 残像]
type = AfterImage
trigger1 = time = 0
time = 29
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2030]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = S7000
sparkxy = -20,-90
hitsound   = S400,0
guardsound = S120,0
guard.sparkno = S7010
guard.velocity = -3
ground.type = High
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3
air.velocity = -4,-4
air.fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[state 2030,陰陽玉7用スイッチ];
type = varset
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(4) < 0
trigger1 = !var(59)
trigger1 = command = "b"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
var(47) = 1

[State 2030,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(4) < 0
trigger1 = !var(59)
trigger1 = command = "b"
trigger2 = var(59)
trigger2 = var(47) = 1
value = 2035

[state 2030, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2030, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;夢想天生_七打目

[Statedef 2035]
type     = S
movetype = A
physics  = S
juggle   = 0
velset   = 0,0
anim     = 2035
ctrl     = 0
sprpriority = 3

[State 2035, 物理的なキャラの幅]
type = Width
trigger1 = 1
edge = 30,0

[State 2035, 軸位置移動]
type = Velset
trigger1 = AnimElemtime(1) >= 0 && AnimElemtime(8) < 0
x = 3

[State 2035, 軸位置移動]
type = VelSet
trigger1 = AnimElem = 8
x = 0

[State 2035, 残像]
type = AfterImage
trigger1 = time = 0
time = 15
trans = add1
timegap = 4
framegap = 1
length = 3
palbright = 100,0,0
palcontrast = 0,0,0
paladd = 100,-50,-50

[State 2035]
type = HitDef
trigger1 = Time = 0
attr = S,HA
getpower = 0
damage = 30,3
animtype = Hard
hitflag = MAF
guardflag = M
priority = 5
pausetime = 14,14
sparkno = s7002
sparkxy = -13,-80
hitsound = s490,0
guardsound = s122,0
guard.sparkno = s7011
guard.velocity = -3
ground.type = High
ground.slidetime = 23
ground.hittime = 24
ground.velocity = -3,-10
air.velocity = -4,-4
air.fall = 1
fall = 1
fall.recover = 0
envshake.time = 10
envshake.ampl = 2
envshake.freq = 90

[State 2035,ステート変更]
type = ChangeState
triggerall = MoveContact
triggerall = AnimElemtime(1) >= 0 && AnimElemtime(8) < 0
trigger1 = !var(59)
trigger1 = command = "夢想封印_強"
trigger2 = var(59)
trigger2 = Random <= var(59)*60 || var(59) > 9
value = 2040

[state 2035, 陰陽玉消去];
type = varset
trigger1 = AnimTime = 0
var(40) = 1

[State 2035, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;トドメ

[Statedef 2040]
type     = S
movetype = A
physics  = S
juggle   = 4
velset   = 0,0
anim     = 3000
ctrl     = 0
sprpriority = 2

;---------------------[超必殺技演出]
[State 1];無敵の状態を作る
type = NotHitBy 
trigger1 = animelem = 7,<=0
value = SCA

[State 2040, 2]
type = SuperPause
trigger1 = time = 5
time = 40
movetime = 40
anim = -1

[State 2040, 5]
type = Explod
trigger1 = time = 1
anim = 6010
sprpriority = -1
postype = p1
pos = 4,-102
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 2040, 5]
type = Explod
trigger1 = Time = 6
anim = 6011
sprpriority = 3
postype = p1
pos = 4,-102
bindtime = 1
supermove = 1
under = 0
ownpal = 1

[State 2040, 7]
type = EnvColor
trigger1 = time = 1
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 2040, 7]
type = EnvColor
trigger1 = time = 4
persistent = 0
ignorehitpause = 1
time = 29;29
value = 0,0,0
under = 2

[State 2040, 6]
type = PlaySnd
trigger1 = Time = 1
value = 3000,1

[State 2040, 6]
type = PlaySnd
trigger1 = Time = 20
value = 3000,2

--------------------------
[State 2040, 7, 状態変更]
Type = StateTypeSet
Trigger1 = Time = 300
MoveType = I

[State 2040, 8, 重力]
Type = Gravity
Trigger1 = Time > 304

[State 2040, 無敵]
Type = NotHitBy
Trigger1 = Time = 0
Value = SCA
Time = 50

[State 2040, アニメ]
Type = ChangeAnim
Trigger1 = Time >= 300
Value = 1501
Persistent = 0

[State 2040, 状態変更]
Type = StateTypeSet
Trigger1 = Time = 300
MoveType = I

[State 2040, 重力]
Type = Gravity
Trigger1 = Time > 304

[State 2040, 5]
type = Explod
trigger1 = AnimElem = 7
trigger2 = Time = 300
anim = 3100
sprpriority = 10
postype = p1
pos = 0,0
bindtime = 1
scale = 1.5,1.5
ownpal = 1

[State 2040, 音]
type = PlaySnd
trigger1 = AnimElem = 9
value = 2500, 0

[State 2040, 速度セット]
type = Velset
trigger1 = AnimElem = 9
y = -0.1

[State 2040, 速度セット]
type = Velset
trigger1 = Time = 200
y = 0.1

[state 2040, ヘルパー_演出用枠];
type = Helper
trigger1 = AnimElem = 9
id = 2055
name = "enwaku"
sprpriority = 9999
pos = 0,-60
postype = p1
stateno = 2055
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 2040, 陰陽玉チェンジ];
type = varset
trigger1 = AnimElem = 9
var(40) = 2

[state 2040, 陰陽玉消去];
type = varset
trigger1 = time = 300
var(40) = 1

[State 2040, ステート変更]
type = changestate
Trigger1 = (Anim = 1501)
Trigger1 = (Pos Y >= 0) && (Vel Y > 0)
value = 13

;---------------------------------------------------------------------------
;(HELPER)演出用枠
[Statedef 2055]
type = A
movetype = I
physics = N
anim = 2055
velset = 0,0
ctrl = 0
sprpriority = 7

[State 2055, VarSet]
Type = VarSet
Trigger1 = Time = 0
fvar(5) = 0

[State 2055, VarSet]
Type = VarSet
Trigger1 = Time = 0
fvar(6) = 0

[State 2055, VarSet]
Type = VarSet
Trigger1 = Time = 50
Trigger2 = Time = 100
Trigger3 = Time = 150
Trigger4 = Time = 200
Trigger5 = Time = 250
fvar(5) = 0

[State 2055, VarSet]
Type = VarSet
Trigger1 = Time = 50
Trigger2 = Time = 100
Trigger3 = Time = 150
Trigger4 = Time = 200
Trigger5 = Time = 250
fvar(6) = 0

[State 2055, 2]
type = VarAdd
trigger1 = Time > 0
fvar(5) = .5

[State 2055, 2]
type = VarAdd
trigger1 = Time > 0
fvar(6) = .5

[State 2055, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = fvar(5), fvar(6)

[State 2055, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 2055, 消去]
type = destroyself
trigger1 = Time = 270
;---------------------------------------------------------------------------
;(HELPER)陰陽玉1個目
[Statedef 2006]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -40,-60

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(41) = 1
value = 2007

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉1個目_hit後
[Statedef 2007]
type = A
movetype = I
physics = N
anim = 2051
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 80, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -40,-60

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2008

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉1個目_ラスト
[Statedef 2008]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -40,-60

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉2個目
[Statedef 2011]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 40,-60

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(42) = 1
value = 2012

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉2個目_hit後
[Statedef 2012]
type = A
movetype = I
physics = N
anim = 2051
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 80, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 40,-60

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2013

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉2個目_ラスト
[Statedef 2013]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 40,-60

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉3個目
[Statedef 2016]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 20,-100

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(43) = 1
value = 2017

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉3個目_hit後
[Statedef 2017]
type = A
movetype = I
physics = N
anim = 2051
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 80, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 20,-100

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2018

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉3個目_ラスト
[Statedef 2018]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 20,-100

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉4個目
[Statedef 2021]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -20,-100

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(44) = 1
value = 2022

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉4個目_hit後
[Statedef 2022]
type = A
movetype = I
physics = N
anim = 2051
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 80, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -20,-100

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2023

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉4個目_ラスト
[Statedef 2023]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -20,-100

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉5個目
[Statedef 2026]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -20,-20

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(45) = 1
value = 2027

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉5個目_hit後
[Statedef 2027]
type = A
movetype = I
physics = N
anim = 2051
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 80, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -20,-20

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2028

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉5個目_ラスト
[Statedef 2028]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = -20,-20

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉6個目
[Statedef 2031]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 20,-20

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(46) = 1
value = 2032

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉6個目_hit後
[Statedef 2032]
type = A
movetype = I
physics = N
anim = 2051
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 80, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 20,-20

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2033

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉6個目_ラスト
[Statedef 2033]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 20,-20

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉7個目
[Statedef 2036]
type = A
movetype = I
physics = N
anim = 2050
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.3,0.3

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 0,-60

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(47) = 1
value = 2037

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉7個目_hit後
[Statedef 2037]
type = A
movetype = I
physics = N
anim = 2052
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1700, 7]
type = EnvColor
trigger1 = time = 5
persistent = 0
ignorehitpause = 1
time = 3
value = 255,255,255
under = 2

[State 1005, 音]
type = PlaySnd
trigger1 = time = 0
value = 3000, 2

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5,0.5

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 0,-60

[State 3000, ステート変更]
type = ChangeState
trigger1 = root,var(40) = 2
value = 2038

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;---------------------------------------------------------------------------
;(HELPER)陰陽玉7個目_ラスト
[Statedef 2038]
type = A
movetype = I
physics = N
anim = 2100
velset = 0,0
ctrl = 0
sprpriority = 7

[State 1550, 透明度]
Type = Trans
Trigger1 = 1
Trans = Add

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 5

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1

;身体の中心を軸にして回転
[State 1500, 3]
type = BindToParent
trigger1 = 1
pos = 0,-60

[State 1000, 札カウント用セット]
type = VarSet
trigger1 = AnimElem = 10
fvar(11) = 0

[State 1000, 札カウント用セット]
type = VarSet
trigger1 = AnimElem = 10
fvar(10) = 0

[State 1000, 札カウント用]
type = VarAdd
trigger1 = Time >= 0
fvar(11) = 1

[State 1000, 札カウント用]
type = VarAdd
trigger1 = Time >= 0
fvar(10) = 1

[State 1000, 札カウントリセット]
type = VarSet
trigger1 = fvar(11) = 10
trigger2 = fvar(11) = 20
trigger3 = fvar(11) = 30
trigger4 = fvar(11) = 40
trigger5 = fvar(11) = 50
trigger6 = fvar(11) = 60
trigger7 = fvar(11) = 70
trigger8 = fvar(11) = 80
trigger9 = fvar(11) = 90
trigger10 = fvar(11) = 100
trigger11 = fvar(11) = 110
trigger12 = fvar(11) = 120
trigger13 = fvar(11) = 130
trigger14 = fvar(11) = 140
trigger15 = fvar(11) = 150
trigger16 = fvar(11) = 160
trigger17 = fvar(11) = 170
trigger18 = fvar(11) = 180
trigger19 = fvar(11) = 190
trigger20 = fvar(11) = 200
trigger21 = fvar(11) = 210
trigger22 = fvar(11) = 220
trigger23 = fvar(11) = 230
trigger24 = fvar(11) = 240
trigger25 = fvar(11) = 250
trigger26 = fvar(11) = 260
trigger27 = fvar(11) = 270
trigger28 = fvar(11) = 280
trigger29 = fvar(11) = 290
fvar(10) = 0

;--------------[前上側ここから]
[state 1000, ヘルパー_札1_1];
type = Helper
trigger1 = fvar(10) = 0
id = 2150
name = "huda1_1"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2150
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_2];
type = Helper
trigger1 = fvar(10) = 1
id = 2151
name = "huda1_2"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2151
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_3];
type = Helper
trigger1 = fvar(10) = 2
id = 2152
name = "huda1_3"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2152
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_4];
type = Helper
trigger1 = fvar(10) = 3
id = 2153
name = "huda1_4"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2153
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_5];
type = Helper
trigger1 = fvar(10) = 4
id = 2154
name = "huda1_5"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2154
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_6];
type = Helper
trigger1 = fvar(10) = 5
id = 2155
name = "huda1_6"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2155
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_7];
type = Helper
trigger1 = fvar(10) = 6
id = 2156
name = "huda1_7"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2156
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_8];
type = Helper
trigger1 = fvar(10) = 7
id = 2157
name = "huda1_8"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2157
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_9];
type = Helper
trigger1 = fvar(10) = 8
id = 2158
name = "huda1_9"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2158
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札1_10];
type = Helper
trigger1 = fvar(10) = 9
id = 2159
name = "huda1_10"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2159
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1
;--------------[前上側ここまで]
;--------------[前下側ここから]
[state 1000, ヘルパー_札2_1];
type = Helper
trigger1 = fvar(10) = 9
id = 2160
name = "huda2_1"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2160
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_2];
type = Helper
trigger1 = fvar(10) = 8
id = 2161
name = "huda2_2"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2161
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_3];
type = Helper
trigger1 = fvar(10) = 7
id = 2162
name = "huda2_3"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2162
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_4];
type = Helper
trigger1 = fvar(10) = 6
id = 2163
name = "huda2_4"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2163
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_5];
type = Helper
trigger1 = fvar(10) = 5
id = 2164
name = "huda2_5"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2164
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_6];
type = Helper
trigger1 = fvar(10) = 4
id = 2165
name = "huda2_7"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2165
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_7];
type = Helper
trigger1 = fvar(10) = 3
id = 2166
name = "huda2_7"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2166
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_8];
type = Helper
trigger1 = fvar(10) = 2
id = 2167
name = "huda2_8"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2167
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_9];
type = Helper
trigger1 = fvar(10) = 1
id = 2168
name = "huda2_9"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2168
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札2_10];
type = Helper
trigger1 = fvar(10) = 0
id = 2169
name = "huda2_10"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2169
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1
;--------------[前下側ここまで]
;--------------[後上側ここから]
[state 1000, ヘルパー_札3_1];
type = Helper
trigger1 = fvar(10) = 9
id = 2170
name = "huda3_1"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2170
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_2];
type = Helper
trigger1 = fvar(10) = 8
id = 2171
name = "huda3_2"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2171
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_3];
type = Helper
trigger1 = fvar(10) = 7
id = 2172
name = "huda3_3"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2172
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_4];
type = Helper
trigger1 = fvar(10) = 6
id = 2173
name = "huda3_4"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2173
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_5];
type = Helper
trigger1 = fvar(10) = 5
id = 2174
name = "huda3_5"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2174
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_6];
type = Helper
trigger1 = fvar(10) = 4
id = 2175
name = "huda3_6"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2175
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_7];
type = Helper
trigger1 = fvar(10) = 3
id = 2176
name = "huda3_7"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2176
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_8];
type = Helper
trigger1 = fvar(10) = 2
id = 2177
name = "huda3_8"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2177
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_9];
type = Helper
trigger1 = fvar(10) = 1
id = 2178
name = "huda3_9"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2178
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札3_10];
type = Helper
trigger1 = fvar(10) = 0
id = 2179
name = "huda3_10"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2179
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1
;--------------[後上側ここまで]
;--------------[後下側ここから]
[state 1000, ヘルパー_札4_1];
type = Helper
trigger1 = fvar(10) = 0
id = 2180
name = "huda4_1"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2180
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_2];
type = Helper
trigger1 = fvar(10) = 1
id = 2181
name = "huda4_2"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2181
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_3];
type = Helper
trigger1 = fvar(10) = 2
id = 2182
name = "huda4_3"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2182
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_4];
type = Helper
trigger1 = fvar(10) = 3
id = 2183
name = "huda4_4"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2183
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_5];
type = Helper
trigger1 = fvar(10) = 4
id = 2184
name = "huda4_5"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2184
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_6];
type = Helper
trigger1 = fvar(10) = 5
id = 2185
name = "huda4_6"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2185
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_7];
type = Helper
trigger1 = fvar(10) = 6
id = 2186
name = "huda4_7"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2186
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_8];
type = Helper
trigger1 = fvar(10) = 7
id = 2187
name = "huda4_8"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2187
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_9];
type = Helper
trigger1 = fvar(10) = 8
id = 2188
name = "huda4_9"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2188
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, ヘルパー_札4_10];
type = Helper
trigger1 = fvar(10) = 9
id = 2189
name = "huda4_10"
sprpriority = 9999
pos = 0,0
postype = p1
stateno = 2189
size.xscale = .5
size.yscale = .5
helpertype = normal
keyctrl = 0 
ownpal = 1
;--------------[後下側ここまで]

[State 1007, 消去]
type = destroyself
trigger1 = root,movetype = H

[State 1500, 消去]
type = destroyself
trigger1 = root,var(40) = 1

;-------------------------------------------------------------札ヘルパー
;-------------------[前上側ここから]
;(HELPER)札1_1
[Statedef 2150]
type = A
movetype = A
physics = N
anim = 2150
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 40
y = -2

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2150
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2150
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2150
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_2
[Statedef 2151]
type = A
movetype = A
physics = N
anim = 2151
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 20
y = -7

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2151
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2151
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2151
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_3
[Statedef 2152]
type = A
movetype = A
physics = N
anim = 2152
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 30
y = -10

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2152
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2152
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2152
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_4
[Statedef 2153]
type = A
movetype = A
physics = N
anim = 2153
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 30
y = -10

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2153
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2153
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2153
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_5
[Statedef 2154]
type = A
movetype = A
physics = N
anim = 2154
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 30
y = -15

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2154
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2154
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2154
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_6
[Statedef 2155]
type = A
movetype = A
physics = N
anim = 2155
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 20
y = -25

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2155
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2155
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2155
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_7
[Statedef 2156]
type = A
movetype = A
physics = N
anim = 2156
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 20
y = -35

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2156
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2156
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2156
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_8
[Statedef 2157]
type = A
movetype = A
physics = N
anim = 2157
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 10
y = -40

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2157
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2157
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2157
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_9
[Statedef 2158]
type = A
movetype = A
physics = N
anim = 2158
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 10
y = -50

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2158
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2158
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2158
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札1_10
[Statedef 2159]
type = A
movetype = A
physics = N
anim = 2159
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 0
y = -70

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2159
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2159
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2159
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;-------------------[前上側ここまで]
;-------------------[前下側ここから]
;(HELPER)札2_1
[Statedef 2160]
type = A
movetype = A
physics = N
anim = 2160
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 40
y = 2

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2160
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2160
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2160
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_2
[Statedef 2161]
type = A
movetype = A
physics = N
anim = 2161
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 20
y = 5

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2161
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2161
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2161
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_3
[Statedef 2162]
type = A
movetype = A
physics = N
anim = 2162
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 30
y = 7

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2162
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2162
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2162
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_4
[Statedef 2163]
type = A
movetype = A
physics = N
anim = 2163
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 30
y = 10

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2163
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2163
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2163
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_5
[Statedef 2164]
type = A
movetype = A
physics = N
anim = 2164
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 30
y = 25

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2164
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2164
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2164
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_6
[Statedef 2165]
type = A
movetype = A
physics = N
anim = 2165
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 20
y = 50

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2165
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2165
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2165
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_7
[Statedef 2166]
type = A
movetype = A
physics = N
anim = 2166
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 20
y = 50

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2166
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2166
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2166
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_8
[Statedef 2167]
type = A
movetype = A
physics = N
anim = 2167
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 10
y = 60

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2167
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2167
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2167
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_9
[Statedef 2168]
type = A
movetype = A
physics = N
anim = 2168
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 10
y = 60

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2168
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2168
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2168
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札2_10
[Statedef 2169]
type = A
movetype = A
physics = N
anim = 2169
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 0
y = 70

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2169
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2169
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2169
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;-------------------[前下側ここまで]
;-------------------[後上側ここから]
;(HELPER)札3_1
[Statedef 2170]
type = A
movetype = A
physics = N
anim = 2170
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -40
y = -2

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2170
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2170
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2170
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_2
[Statedef 2171]
type = A
movetype = A
physics = N
anim = 2171
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -20
y = -7

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2171
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2171
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2171
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_3
[Statedef 2172]
type = A
movetype = A
physics = N
anim = 2172
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -30
y = -10

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2172
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2172
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2172
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_4
[Statedef 2173]
type = A
movetype = A
physics = N
anim = 2173
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -30
y = -10

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2173
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2173
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2173
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_5
[Statedef 2174]
type = A
movetype = A
physics = N
anim = 2174
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -30
y = -15

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2174
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2174
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2174
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_6
[Statedef 2175]
type = A
movetype = A
physics = N
anim = 2175
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -20
y = -25

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2175
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2175
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2175
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_7
[Statedef 2176]
type = A
movetype = A
physics = N
anim = 2176
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -20
y = -35

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2176
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2176
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2176
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_8
[Statedef 2177]
type = A
movetype = A
physics = N
anim = 2177
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -10
y = -40

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2177
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2177
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2177
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_9
[Statedef 2178]
type = A
movetype = A
physics = N
anim = 2158
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -10
y = -50

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2178
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2178
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2178
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札3_10
[Statedef 2179]
type = A
movetype = A
physics = N
anim = 2179
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 0
y = -70

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2179
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2179
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2179
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;-------------------[後上側ここまで]
;-------------------[後下側ここから]
;(HELPER)札4_1
[Statedef 2180]
type = A
movetype = A
physics = N
anim = 2180
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -40
y = 2

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2180
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2180
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2180
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_2
[Statedef 2181]
type = A
movetype = A
physics = N
anim = 2181
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -20
y = 5

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2181
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2181
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2181
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_3
[Statedef 2182]
type = A
movetype = A
physics = N
anim = 2182
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -30
y = 7

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2182
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2182
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2182
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_4
[Statedef 2183]
type = A
movetype = A
physics = N
anim = 2183
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -30
y = 10

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2183
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2183
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2183
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_5
[Statedef 2184]
type = A
movetype = A
physics = N
anim = 2184
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -30
y = 25

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2184
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2184
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2184
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_6
[Statedef 2185]
type = A
movetype = A
physics = N
anim = 2185
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -20
y = 50

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2185
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2185
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2185
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_7
[Statedef 2186]
type = A
movetype = A
physics = N
anim = 2186
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -20
y = 50

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2186
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2186
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2186
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_8
[Statedef 2187]
type = A
movetype = A
physics = N
anim = 2187
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -10
y = 60

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2187
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2187
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2187
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_9
[Statedef 2188]
type = A
movetype = A
physics = N
anim = 2188
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = -10
y = 60

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,0
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2188
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2188
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2188
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;---------------------------------------------------------------------------
;(HELPER)札4_10
[Statedef 2189]
type = A
movetype = A
physics = N
anim = 2189
velset = 0,0
ctrl = 0
sprpriority = 7

[State 6265, VelSet]
Type = VelSet
Trigger1 = Time = 0
x = 0
y = 70

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, HP
damage    = 8,1
priority = 5, Hit
animtype  = hard
hitflag = MAFD
guardflag = MA
pausetime = 0,2
getpower = 1,10
sparkno = S7002
sparkxy = 0,0
hitsound   = S410,0
guard.sparkno = S7012
guardsound = S120,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -1
air.velocity = -1,-1
fall = 1
air.fall = 1
fall.recover = 0
ID = 410

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = S,AP,AA,AT
stateno = 2189
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = C,AP,AA,AT
stateno = 2189
time = -1

[State 1006, HitOverride]
type = HitOverride
trigger1 = 1
attr = A,AP,AA,AT
stateno = 2189
time = -1

[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1500, 消去]
type = destroyself
trigger1 = Time = 10
;-------------------[後下側ここまで]
;-------------------[ここから黄昏モード]
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想妙珠＆夢想封印　開始
;--------------------------------------------------
[StateDef 13020]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 13020
SprPriority = 1

;--------------------霊力制御
[State 13020, VarAdd];霊力消費
Type = VarAdd
Trigger1 = AnimElem = 3
V = 40
Value = -500

[State 13020, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = AnimElem = 3
V = 42
Value = 60

;--------------------パワー消費
[State 13020, PowerAdd]
Type = PowerAdd
Trigger1 = AnimElem = 3
Value = -1000

;--------------------速度設定
[State 13020, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 13020, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------超必殺効果
[State 13020, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 3
Time = 40
MoveTime = 40
Darken = 0
Pos = 0,-50
Anim = -1

[State 13020, Helper];壱符・弐符エフェクト
Type = Helper
Trigger1 = AnimElem = 3
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -50
ID = 30200
StateNo = 30200+(100*Var(51))
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13020, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S1800, 0
Channel = 6

;[State 13020, Helper];カットイン
;Type = Helper
;Trigger1 = AnimElem = 3
;Persistent = 0
;OwnPal = 1
;PosType = P1
;Pos = -Floor(BackEdgeDist+210), Floor(170-ScreenPos Y)
;ID = 6920
;StateNo = 6920
;PauseMoveTime = 999999
;SuperMoveTime = 999999
;Name = " "

[State 13020, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 13020, PlayerPush]
Type = PlayerPush
Trigger1 = AnimElem = 3, >=0
Value = 0

;--------------------次へ（壱符・弐符分岐）
[State 13020, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 11
Value = IfElse(Var(51)=0, 13021, 13031)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想妙珠　弾射出
;--------------------------------------------------
[StateDef 13021]
Type = S
MoveType = A
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 13021, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 13021, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 10119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想妙珠＆夢想封印　終了
;--------------------------------------------------
[StateDef 13022]
Type = S
MoveType = I
Physics = S
Ctrl = 0
Anim = 13021
SprPriority = 1

;--------------------終了
[State 13022, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想妙珠＆夢想封印（空中）　開始
;--------------------------------------------------
[StateDef 13025]
Type = A
MoveType = A
Physics = N
Ctrl = 0
Anim = 13025
PowerAdd = -1000
SprPriority = 1

;--------------------霊力制御
[State 13025, VarAdd];霊力消費
Type = VarAdd
Trigger1 = AnimElem = 3
V = 40
Value = -500

[State 13025, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = AnimElem = 3
V = 42
Value = 60

;--------------------速度設定
[State 13025, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------超必殺効果
[State 13025, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 3
Time = 40
MoveTime = 40
Darken = 0
Pos = 0,-50
Anim = -1

[State 13025, Helper];壱符・弐符エフェクト
Type = Helper
Trigger1 = AnimElem = 3
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -50
ID = 30200
StateNo = 30200+(100*Var(51))
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13025, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S1800, 0
Channel = 6

;[State 13025, Helper];カットイン
;Type = Helper
;Trigger1 = AnimElem = 3
;Persistent = 0
;OwnPal = 1
;PosType = P1
;Pos = -Floor(BackEdgeDist+210), Floor(170-ScreenPos Y)
;ID = 6920
;StateNo = 6920
;PauseMoveTime = 999999
;SuperMoveTime = 999999
;Name = " "

[State 13025, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 13025, PlayerPush]
Type = PlayerPush
Trigger1 = AnimElem = 3, >=0
Value = 0

;--------------------次へ（壱符・弐符分岐）
[State 13025, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 11
Value = IfElse(Var(51)=0, 13026, 13036)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想妙珠（空中）　弾射出
;--------------------------------------------------
[StateDef 13026]
Type = A
MoveType = A
Physics = N
Ctrl = 0
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 13026, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 13026, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 10119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想妙珠＆夢想封印（空中）　終了
;--------------------------------------------------
[StateDef 13027]
Type = A
MoveType = I
Physics = N
Ctrl = 0
Anim = 13026
SprPriority = 1

[State 13027, VelAdd]
Type = VelAdd
Trigger1 = Anim = 13026
Trigger1 = AnimElem = 2, >=0
Y = Const(Movement.YAccel)

[State 13027, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 13026
Trigger1 = Vel Y > 0
Trigger1 = Pos Y >= 0
Value = 13027

[State 13027, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 13027
StateType = S
Physics = S

[State 13027, VelSet]
Type = VelSet
Trigger1 = Anim = 13027
X = 0
Y = 0

[State 13027, PosSet]
Type = PosSet
Trigger1 = Anim = 13027
Y = 0

;--------------------終了
[State 13027, ChangeState]
Type = ChangeState
Trigger1 = Anim = 13027
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想封印　弾射出
;--------------------------------------------------
[StateDef 13031]
Type = A
MoveType = A
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 13031, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 13031, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 10119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]夢想封印（空中）　弾射出
;--------------------------------------------------
[StateDef 13036]
Type = A
MoveType = A
Physics = N
Ctrl = 0
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 13036, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 13036, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 10119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]封魔陣＆八方鬼縛陣　開始
;--------------------------------------------------
[StateDef 13040]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 13040
SprPriority = 1

;--------------------速度設定
[State 13040, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 13040, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------パワー消費
[State 13040, PowerAdd]
Type = PowerAdd
Trigger1 = AnimElem = 7
Value = -1000

;--------------------超必殺効果
[State 13040, SuperPause]
Type = SuperPause
Trigger1 = AnimElem = 7, =2
Time = 40
MoveTime = 40
Darken = 0
Pos = 0,-110
Anim = -1

[State 13040, Helper];壱符・弐符エフェクト
Type = Helper
Trigger1 = AnimElem = 7, =2
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -110
ID = 30200
StateNo = 30200+(100*Var(51))
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13040, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 7, =2
Value = S1800, 0
Channel = 6

;[State 13040, Helper];カットイン
;Type = Helper
;Trigger1 = AnimElem = 7, =2
;Persistent = 0
;OwnPal = 1
;PosType = P1
;Pos = -Floor(BackEdgeDist+210), Floor(170-ScreenPos Y)
;ID = 6920
;StateNo = 6920
;PauseMoveTime = 999999
;SuperMoveTime = 999999
;Name = " "

[State 13040, NotHitBy]
Type = NotHitBy
Trigger1 = 1;AnimElem = 7, >=2
Value = SCA
Time = 3

[State 13040, PlayerPush]
Type = PlayerPush
Trigger1 = AnimElem = 7, >=2
Value = 0

;--------------------次へ（壱符・弐符分岐）
[State 13040, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 10
Value = IfElse(Var(51)=0, 13041, 13051)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]封魔陣　布陣
;--------------------------------------------------
[StateDef 13041]
Type = C
MoveType = A
Physics = C
Ctrl = 0
SprPriority = 1

;--------------------諸数値初期化
[State 13041, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

;--------------------諸数値変化
[State 13041, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(20) > 0
V = 20
Value = -1

;--------------------霊力制御
[State 13041, VarAdd];霊力消費
Type = VarAdd
Trigger1 = Time >= 8
V = 40
Value = -5

[State 13041, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Time >= 8
V = 42
Value = 60

;--------------------射撃音
[State 13041, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 2
Value = S10200, 7
Channel = 2

[State 13041, Helper]
Type = Helper
Trigger1 = Time = 2
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16440
StateNo = 16440
Name = "Huumajin"

;--------------------ヒット後処理
[State 13041, VarSet];ダメージ補正
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
FV = 10
Value = FVar(10) * 0.99

[State 13041, VarSet];ヒット音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
V = 17
Value = 5

[State 13041, VarSet];ガード音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
V = 18
Value = 1

[State 13041, Helper];ヒットエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(P2Dist X), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13041, Helper];ガードエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(P2Dist X), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13041, TargetState]
Type = TargetState
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
IgnoreHitPause = 1

;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = Var(20) = 0
;Trigger1 = MoveContact

[State 13041, VarSet]
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
V = 20
Value = 2

[State 13041, MoveHitReset]
Type = MoveHitReset
Trigger1 = Var(20) = 1
Trigger1 = MoveContact

;--------------------無敵化
[State 13041, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause = 1

[State 13041, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA, AA, AP, AT
StateNo = StateNo
Time = 1
IgnoreHitPause = 1

[State 13041, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------攻撃設定
[State 13041, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Var(20) = 0
Trigger1 = Time = [8, 115]
Attr = S, HP
HitFlag = MAFD
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = Floor(FVar(10)*5), 1
PauseTime = 0, 10
Guard.PauseTime = 0, 0
Ground.Type = Low
Ground.SlideTime = 60
Ground.HitTime = 80
Guard.HitTime = 26
Air.HitTime  = 80
Guard.CtrlTime = 26
Guard.Dist = 100
Ground.Velocity = 0, -12
Guard.Velocity = -6
Air.Velocity = 0,-12
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 26
P1SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------次へ
[State 13041, ChangeState]
Type = ChangeState
Trigger1 = Time > 115
Trigger2 = Var(41) = 1
Value = 13042

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]封魔陣＆八方鬼縛陣　終了
;--------------------------------------------------
[StateDef 13042]
Type = C
MoveType = A
Physics = C
Ctrl = 0
SprPriority = 1

;--------------------無敵化
[State 13042, NotHitBy]
Type = NotHitBy
Trigger1 = Time < 55
Value = SCA
Time = 1
IgnoreHitPause = 1

[State 13042, PlayerPush]
Type = PlayerPush
Trigger1 = Time < 55
Value = 0

;--------------------終了へ
[State 13042, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 60
Value = 13041

[State 13042, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 60
StateType = C
MoveType = I

;--------------------終了
[State 13042, ChangeState]
Type = ChangeState
Trigger1 = Anim = 13041
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]八方鬼縛陣　布陣
;--------------------------------------------------
[StateDef 13051]
Type = C
MoveType = A
Physics = C
Ctrl = 0
SprPriority = 1

[State 13051, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 13050
Elem = 10

;--------------------諸数値初期化
[State 13051, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

;--------------------諸数値変化
[State 13051, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(20) > 0
V = 20
Value = -1

;--------------------霊力制御
[State 13051, VarAdd];霊力消費
Type = VarAdd
Trigger1 = Time >= 8
V = 40
Value = -5

[State 13051, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Time >= 8
V = 42
Value = 60

;--------------------射撃音
[State 13051, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S10200, 11
Channel = 2

[State 13051, Helper]
Type = Helper
Trigger1 = Time = 2
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16450
StateNo = 16450
Name = "Kibakujin"

;--------------------ヒット後処理
[State 13051, VarSet];ダメージ補正
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
FV = 10
Value = FVar(10) * 0.995

[State 13051, VarSet];ヒット音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
V = 17
Value = 5

[State 13051, VarSet];ガード音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
V = 18
Value = 1

[State 13051, Helper];ヒットエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(P2Dist X), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13051, Helper];ガードエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(P2Dist X), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13051, TargetState]
Type = TargetState
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
IgnoreHitPause = 1

;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = Var(20) = 0
;Trigger1 = MoveContact

[State 13051, VarSet]
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
V = 20
Value = 2

[State 13051, MoveHitReset]
Type = MoveHitReset
Trigger1 = Var(20) = 1
Trigger1 = MoveContact

;--------------------無敵化
[State 13051, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1
IgnoreHitPause = 1

[State 13051, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA, AA, AP, AT
StateNo = StateNo
Time = 1
IgnoreHitPause = 1

[State 13051, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------攻撃設定
[State 13051, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Var(20) = 0
Trigger1 = Time = [8, 115]
Attr = S, HP
HitFlag = MAFD
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = Floor(FVar(10)*8), 1
PauseTime = 0, 10
Guard.PauseTime = 0, 0
Ground.Type = Low
Ground.SlideTime = 60
Ground.HitTime = 80
Guard.HitTime = 26
Air.HitTime  = 80
Guard.CtrlTime = 26
Guard.Dist = 150
Ground.Velocity = 0, -12
Guard.Velocity = -6
Air.Velocity = 0,-12
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 26
P1SprPriority = 1
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------次へ
[State 13051, ChangeState]
Type = ChangeState
Trigger1 = Time > 115
Trigger2 = Var(41) = 1
Value = 13042

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]陰陽宝玉＆陰陽鬼神玉　開始
;--------------------------------------------------
[StateDef 13060]
Type = S
MoveType = A
Physics = S
Ctrl = 0
Anim = 13060
SprPriority = 1

;--------------------速度設定
[State 13060, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 13060, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------霊力制御
[State 13060, VarAdd];霊力消費
Type = VarAdd
Trigger1 = Var(51) = 0
Trigger1 = Time = 0
V = 40
Value = -500

[State 13060, VarSet];霊力回復停止時間
Type = VarSet
Trigger1 = Var(51) = 0
Trigger1 = Time = 0
V = 42
Value = 60

;--------------------パワー消費
[State 13060, PowerAdd]
Type = PowerAdd
Trigger1 = Time = 0
Value = -1000

;--------------------超必殺効果
[State 13060, SuperPause]
Type = SuperPause
Trigger1 = Time = 0
Time = 40
MoveTime = 40
Darken = 0
Pos = 0,-70
Anim = -1

[State 13060, Helper];壱符・弐符エフェクト
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -70
ID = 30200
StateNo = 30200+(100*Var(51))
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 13060, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S1800, 0
Channel = 6

;[State 13060, Helper];カットイン
;Type = Helper
;Trigger1 = Time = 0
;Persistent = 0
;OwnPal = 1
;PosType = P1
;Pos = -Floor(BackEdgeDist+210), Floor(170-ScreenPos Y)
;ID = 6920
;StateNo = 6920
;PauseMoveTime = 999999
;SuperMoveTime = 999999
;Name = " "

[State 13060, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 3

[State 13060, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------諸数値初期化
[State 13060, VarSet];終了フラグ
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

;--------------------次へ（壱符・弐符分岐）
[State 13060, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 8
Value = IfElse(Var(51)=0, 13061, 13071)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]陰陽宝玉　弾射出
;--------------------------------------------------
[StateDef 13061]
Type = S
MoveType = A
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------射撃音
[State 13061, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S10200, 8
Channel = 2

[State 13061, Helper]
Type = Helper
Trigger1 = Time = 0
OwnPal = 1
PosType = P1
Pos = 115, -47
ID = 16460
StateNo = 16460
Name = "Onmyou"

[State 13061, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------次へ
[State 13061, ChangeState]
Type = ChangeState
Trigger1 = Var(20) = 1
;Trigger1 = Time = 94
Value = 13062

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]陰陽宝玉＆陰陽鬼神玉　終了
;--------------------------------------------------
[StateDef 13062]
Type = S
MoveType = I
Physics = S
Ctrl = 0
SprPriority = 1

[State 13026, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 20
Value = 13061

;--------------------終了
[State 3026, ChangeState]
Type = ChangeState
Trigger1 = Anim = 13061
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]陰陽鬼神玉　弾射出
;--------------------------------------------------
[StateDef 13071]
Type = S
MoveType = A
Physics = S
Ctrl = 0
SprPriority = 1

;--------------------射撃音
[State 13071, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S10200, 9
Channel = 2

[State 13071, Helper]
Type = Helper
Trigger1 = Time = 0
OwnPal = 1
PosType = P1
Pos = 115, -47
ID = 16470
StateNo = 16470
Name = "Onmyou"

[State 13071, PlayerPush]
Type = PlayerPush
Trigger1 = 1
Value = 0

;--------------------次へ
[State 13071, ChangeState]
Type = ChangeState
Trigger1 = Time = 94
Value = 13062

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　初期設定
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16420]
Type = A
MoveType = A
Physics = N
Anim = 16420
SprPriority = 10

;--------------------諸数値初期化
[State 16420, VarSet];発射角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = Root,Var(20)

[State 16420, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 16420+((Var(1)/45)%3)
;Value = 16425+((Var(1)/45)%3)

[State 16420, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16420, VarSet];ヒット判定
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 0

[State 16420, VarSet];相手吹き飛び方向
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = IfElse((Root,P2Dist X <0), -1, 1)

[State 16420, VarSet];拡大率
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1
;Value = 0.15

;--------------------速度設定
[State 16420, VelSet] 
Type = VelSet
Trigger1 = Time = 0
X = 7.5*Cos(-Pi*(1.0*Var(1)/180))
Y = 7.5*Sin(-Pi*(1.0*Var(1)/180))
;X = 10*Cos(-Pi*(1.0*Var(1)/180))
;Y = 10*Sin(-Pi*(1.0*Var(1)/180))

;--------------------回転の設定
[State 16420, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0

;--------------------次へ
[State 16420, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16421

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　展開　攻撃
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16421]
MoveType = A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16421, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16421, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16421, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16421, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16421, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16423
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16421, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16421, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16421, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16423

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16421, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = Var(4) = 0
Trigger1 = !MoveContact
Persistent = 0
Attr = A, HP
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 6, Hit
Damage = Floor(Parent,FVar(10)*10), 1
PauseTime = 0, 10
Ground.Type = High
Ground.SlideTime = 60
Ground.HitTime = 80
Guard.HitTime = 22
Air.HitTime  = 80
Guard.CtrlTime = 22
Guard.Dist = 50
Ground.Velocity = -2*Var(7), -8
Guard.Velocity = -6*Var(7)
Air.Velocity = -2*Var(7),-8
AirGuard.Velocity = -3*Var(7),-4
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 80
Guard.Kill = 1
HitOnce = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16421, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.96

[State 16421, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 4

[State 16421, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16421, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16421, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16421, TargetState]
Type = TargetState
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16421, VarSet];ヒット判定
Type = VarSet
Trigger1 = MoveType = A
Trigger1 = MoveContact
V = 4
Value = 1

[State 16421, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16423

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16421, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16429

;--------------------ホーミングへ
[State 16421, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 25
Value = 16424

;--------------------速度変化
[State 16421, VelMul] 
Type = VelMul
Trigger1 = Var(2) <= 10
X = 0.96
Y = 0.96

[State 16421, VelMul] 
Type = VelMul
Trigger1 = Var(2) > 10
X = 0.88
Y = 0.88

;--------------------回転の変化
[State 16421, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16421, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16421, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16421, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

;--------------------拡大率増加
[State 16421, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < 0.50
FV = 1
Value = 0.05

;--------------------時間経過
[State 16421, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　展開　無力状態
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16423]
MoveType = I

;--------------------消滅条件
[State 16423, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16429

;--------------------ホーミングへ
[State 16423, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 25
Value = 16424

;--------------------復帰
[State 16423, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Trigger1 = Var(4) = 0
Value = 16421

;--------------------速度変化
[State 16423, VelMul] 
Type = VelMul
Trigger1 = Var(2) <= 10
X = 0.96
Y = 0.96

[State 16423, VelMul] 
Type = VelMul
Trigger1 = Var(2) > 10
X = 0.88
Y = 0.88

;--------------------回転の変化
[State 16423, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16423, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16423, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16423, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------拡大率増加
[State 16423, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < 0.50
FV = 1
Value = 0.05

;--------------------時間経過
[State 16423, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

[State 16423, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　ホーミング　初期設定
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16424]
MoveType = A
VelSet = 0, 0

;--------------------消滅条件
[State 16424, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16429

;--------------------速度設定
[State 16424, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.0

;--------------------時間初期化
[State 16424, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

;--------------------ヒット回数初期化
[State 16424, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 0
;Value = 3

;--------------------相手がいる場合：相手の位置を取得
[State 16424, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 3
Value = P2Dist X

[State 16424, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 4
Value = (P2Dist Y)+(EnemyNear,Const(Size.Mid.Pos.Y))

;--------------------相手がいる場合：相手への角度を計算
[State 16424, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(3)) > Abs(FVar(4))
FV = 5
Value = Atan(FVar(4)/FVar(3))*180/Pi

[State 16424, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(3)) <= Abs(FVar(4))
FV = 5
Value = IfElse(FVar(4)>0, 90, -90)

[State 16424, VarAdd]
Type = VarAdd
TriggerAll = NumEnemy > 0
Trigger1 = FVar(3) < 0
FV = 5
Value = 180

;--------------------相手がいない場合：そのままの角度を保つ
[State 16424, VarSet]
Type = VarSet
Trigger1 = NumEnemy = 0
Trigger2 = NumEnemy = 1
Trigger2 = P2StateNo = 0
Trigger2 = P2Life = 0
FV = 5
Value = -1.0*Var(1)

;--------------------相手吹き飛び方向設定
[State 16424, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = IfElse((Root,P2Dist X <0), -1, 1)

;--------------------次へ
[State 16424, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16425

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　ホーミング　攻撃
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16425]
MoveType = A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16425, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16425, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16425, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16425, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16425, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6427
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16425, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16425, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16425, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16427

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16425, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = !MoveContact
Persistent = 0
Attr = A, HP
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 6, Hit
Damage = Floor(Parent,FVar(10)*20), 2
PauseTime = 0, 10
Ground.Type = High
Ground.SlideTime = 60
Ground.HitTime = 80
Guard.HitTime = 22
Air.HitTime  = 80
Guard.CtrlTime = 22
Guard.Dist = 50
Ground.Velocity = -9*Var(7), -8
Guard.Velocity = -6*Var(7)
Air.Velocity = -9*Var(7),-8
AirGuard.Velocity = -3*Var(7),-4
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 80
Guard.Kill = 1
HitOnce = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16425, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.95

[State 16425, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 4

[State 16425, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16425, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16425, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16425, TargetState]
Type = TargetState
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16425, VarAdd];ヒット回数減少
Type = VarAdd
Trigger1 = MoveType = A
Trigger1 = MoveContact
Persistent = 0
IgnoreHitPause = 1
V = 6
Value = -1

;--------------------繰り返し
[State 16425, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = Var(6) > 0
Trigger1 = MoveContact
Value = 16425

;--------------------次へ
[State 16425, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16428

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16425, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 60
Trigger2 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16429

;--------------------速度設定
[State 16425, VelSet] 
Type = VelSet
Trigger1 = 1
X = FVar(2)*Cos(Pi*(1.0*FVar(5)/180))
Y = FVar(2)*Sin(Pi*(1.0*FVar(5)/180))

;--------------------回転の変化
[State 16425, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.50, 0.50

[State 16425, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16425, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16425, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

;--------------------速度上昇
[State 16425, VarAdd]
Type = VarAdd
Trigger1 = FVar(2) < 20.0
FV = 2
Value = 0.5

;--------------------時間経過
[State 16425, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　ホーミング　無力状態
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16427]
MoveType = I

;--------------------復帰
[State 16427, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Trigger1 = Var(4) = 0
Value = 16425

;--------------------消滅条件
[State 16427, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 60
Trigger2 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16429

;--------------------速度設定
[State 16427, VelSet] 
Type = VelSet
Trigger1 = 1
X = FVar(2)*Cos(Pi*(1.0*FVar(5)/180))
Y = FVar(2)*Sin(Pi*(1.0*FVar(5)/180))

;--------------------回転の変化
[State 16427, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.50, 0.50

[State 16427, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16427, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16427, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------速度上昇
[State 16427, VarAdd]
Type = VarAdd
Trigger1 = FVar(2) < 20.0
FV = 2
Value = 0.5

;--------------------時間経過
[State 16427, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

[State 16427, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　ホーミング　ヒット消滅
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16428]
MoveType = I

[State 16428, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 100
Ampl = 3

;--------------------明度初期化
[State 16428, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

;--------------------拡大率設定
[State 16428, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 2.00

;--------------------消滅条件
[State 16428, DestroySelf]
Type = DestroySelf
Trigger1 = Var(3) < 13

;--------------------速度減少
[State 16428, VelMul] 
Type = VelMul
Trigger1 = 1
X = 0.85
Y = 0.85

;--------------------回転の変化
[State 16428, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16428, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16428, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16428, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度
[State 16428, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

;--------------------明度減少
[State 16428, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -13

;--------------------拡大率減少
[State 16428, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 0.01
FV = 1
Value = -0.1

[State 16428, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想妙珠　消滅
;--------------------------------------------------
;各Varについて（St6420～6429独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16429]
MoveType = I

;--------------------消滅条件
[State 16429, DestroySelf]
Type = DestroySelf
Trigger1 = FVar(1) <= 0.01

;--------------------回転の変化
[State 16429, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16429, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16429, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16429, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------拡大率減少
[State 16429, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 0.01
FV = 1
Value = -0.025

;[State 16429, VarAdd]
;Type = VarAdd
;Trigger1 = FVar(1) > 0.01
;FV = 1
;Value = -0.0375

[State 16429, VarSet]
Type = VarSet
Trigger1 = FVar(1) <= 0.01
FV = 1
Value = 0

[State 16429, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　初期設定
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16430]
Type = A
MoveType = A
Physics = N
Anim = 16425
SprPriority = 10

;--------------------諸数値初期化
[State 16430, VarSet];発射角度
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = Root,Var(20)

[State 16430, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = 16425+((Var(1)/45)%3)

[State 16430, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16430, VarSet];ヒット判定
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 0

[State 16430, VarSet];相手吹き飛び方向
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = IfElse((Root,P2Dist X <0), -1, 1)

[State 16430, VarSet];拡大率
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.15

;--------------------速度設定
[State 16430, VelSet] 
Type = VelSet
Trigger1 = Time = 0
X = 10*Cos(-Pi*(1.0*Var(1)/180))
Y = 10*Sin(-Pi*(1.0*Var(1)/180))

;--------------------回転の設定
[State 16430, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0

;--------------------次へ
[State 16430, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16431

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　展開　攻撃
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16431]
MoveType = A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16431, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16431, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16431, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16431, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16431, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16433
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16431, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16431, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16431, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16433

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16431, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = Var(4) = 0
Trigger1 = !MoveContact
Persistent = 0
Attr = A, HP
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 6, Hit
Damage = Floor(Parent,FVar(10)*10), 1
PauseTime = 0, 10
Ground.Type = High
Ground.SlideTime = 60
Ground.HitTime = 80
Guard.HitTime = 22
Air.HitTime  = 80
Guard.CtrlTime = 22
Guard.Dist = 50
Ground.Velocity = -2*Var(7), -8
Guard.Velocity = -6*Var(7)
Air.Velocity = -2*Var(7),-8
AirGuard.Velocity = -3*Var(7),-4
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 80
Guard.Kill = 1
HitOnce = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16431, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.96

[State 16431, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 4

[State 16431, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16431, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16431, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16431, TargetState]
Type = TargetState
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16431, VarSet];ヒット判定
Type = VarSet
Trigger1 = MoveType = A
Trigger1 = MoveContact
V = 4
Value = 1

[State 16431, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16433

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16431, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16439

;--------------------ホーミングへ
[State 16431, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 25
Value = 16434

;--------------------速度変化
[State 16431, VelMul] 
Type = VelMul
Trigger1 = Var(2) <= 10
X = 0.96
Y = 0.96

[State 16431, VelMul] 
Type = VelMul
Trigger1 = Var(2) > 10
X = 0.88
Y = 0.88

;--------------------回転の変化
[State 16431, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16431, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16431, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16431, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

;--------------------拡大率増加
[State 16431, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < 0.75
FV = 1
Value = 0.10

;--------------------時間経過
[State 16431, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　展開　無力状態
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16433]
MoveType = I

;--------------------消滅条件
[State 16433, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16439

;--------------------ホーミングへ
[State 16433, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 25
Value = 16434

;--------------------復帰
[State 16433, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Trigger1 = Var(4) = 0
Value = 16431

;--------------------速度変化
[State 16433, VelMul] 
Type = VelMul
Trigger1 = Var(2) <= 10
X = 0.96
Y = 0.96

[State 16433, VelMul] 
Type = VelMul
Trigger1 = Var(2) > 10
X = 0.88
Y = 0.88

;--------------------回転の変化
[State 16433, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16433, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16433, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16433, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------拡大率増加
[State 16433, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < 0.75
FV = 1
Value = 0.10

;--------------------時間経過
[State 16433, VarAdd];Time
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

[State 16433, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　ホーミング　初期設定
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16434]
MoveType = A
VelSet = 0, 0

;--------------------消滅条件
[State 16434, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16439

;--------------------速度設定
[State 16434, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.0

;--------------------時間初期化
[State 16434, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

;--------------------ヒット回数初期化
[State 16434, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 3

;--------------------相手がいる場合：相手の位置を取得
[State 16434, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 3
Value = P2Dist X

[State 16434, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 4
Value = (P2Dist Y)+(EnemyNear,Const(Size.Mid.Pos.Y))

;--------------------相手がいる場合：相手への角度を計算
[State 16434, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(3)) > Abs(FVar(4))
FV = 5
Value = Atan(FVar(4)/FVar(3))*180/Pi

[State 16434, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(3)) <= Abs(FVar(4))
FV = 5
Value = IfElse(FVar(4)>0, 90, -90)

[State 16434, VarAdd]
Type = VarAdd
TriggerAll = NumEnemy > 0
Trigger1 = FVar(3) < 0
FV = 5
Value = 180

;--------------------相手がいない場合：そのままの角度を保つ
[State 16434, VarSet]
Type = VarSet
Trigger1 = NumEnemy = 0
Trigger2 = NumEnemy = 1
Trigger2 = P2StateNo = 0
Trigger2 = P2Life = 0
FV = 5
Value = -1.0*Var(1)

;--------------------相手吹き飛び方向設定
[State 16434, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = IfElse((Root,P2Dist X <0), -1, 1)

;--------------------次へ
[State 16434, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16435

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　ホーミング　攻撃
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16435]
MoveType = A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16435, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16435, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16435, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16435, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16435, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16437
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16435, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16435, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16435, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-15-(EnemyNear,Const(Size.Ground.Front)), 15+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-15, 15-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16437

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16435, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = !MoveContact
Persistent = 0
Attr = A, HP
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 6, Hit
Damage = Floor(Parent,FVar(10)*12), 2
PauseTime = 10, 10
Ground.Type = High
Ground.SlideTime = 60
Ground.HitTime = 80
Guard.HitTime = 22
Air.HitTime  = 80
Guard.CtrlTime = 22
Guard.Dist = 50
Ground.Velocity = -2*Var(7), -8
Guard.Velocity = -6*Var(7)
Air.Velocity = -2*Var(7),-8
AirGuard.Velocity = -3*Var(7),-4
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 80
Guard.Kill = 1
HitOnce = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16435, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.985

[State 16435, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 4

[State 16435, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16435, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16435, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16435, TargetState]
Type = TargetState
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16435, VarAdd];ヒット回数減少
Type = VarAdd
Trigger1 = MoveType = A
Trigger1 = MoveContact
Persistent = 0
IgnoreHitPause = 1
V = 6
Value = -1

;--------------------繰り返し
[State 16435, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = Var(6) > 0
Trigger1 = MoveContact
Value = 16435

;--------------------次へ
[State 16435, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16438

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16435, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 60
Trigger2 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16439

;--------------------速度設定
[State 16435, VelSet] 
Type = VelSet
Trigger1 = 1
X = FVar(2)*Cos(Pi*(1.0*FVar(5)/180))
Y = FVar(2)*Sin(Pi*(1.0*FVar(5)/180))

;--------------------回転の変化
[State 16435, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.75, 0.75

[State 16435, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16435, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16435, Trans]
Type = Trans
Trigger1 = 1
IgnoreHitPause = 1
Trans = Add

;--------------------速度上昇
[State 16435, VarAdd]
Type = VarAdd
Trigger1 = FVar(2) < 20.0
FV = 2
Value = 0.5

;--------------------時間経過
[State 16435, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　ホーミング　無力状態
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16437]
MoveType = I

;--------------------復帰
[State 16437, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Trigger1 = Var(4) = 0
Value = 16435

;--------------------消滅条件
[State 16437, ChangeState]
Type = ChangeState
Trigger1 = Var(2) = 60
Trigger2 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 16439

;--------------------速度設定
[State 16437, VelSet] 
Type = VelSet
Trigger1 = 1
X = FVar(2)*Cos(Pi*(1.0*FVar(5)/180))
Y = FVar(2)*Sin(Pi*(1.0*FVar(5)/180))

;--------------------回転の変化
[State 16437, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.75, 0.75

[State 16437, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16437, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16437, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------速度上昇
[State 16437, VarAdd]
Type = VarAdd
Trigger1 = FVar(2) < 20.0
FV = 2
Value = 0.5

;--------------------時間経過
[State 16437, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

[State 16437, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
IgnoreHitPause = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　ホーミング　ヒット消滅
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16438]
MoveType = I

[State 16438, EnvShake]
Type = EnvShake
Trigger1 = Time = 0
Time = 12
Freq = 100
Ampl = 3

;--------------------明度初期化
[State 16438, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

;--------------------拡大率設定
[State 16438, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 2.00

;--------------------消滅条件
[State 16438, DestroySelf]
Type = DestroySelf
Trigger1 = Var(3) < 13

;--------------------速度減少
[State 16438, VelMul] 
Type = VelMul
Trigger1 = 1
X = 0.85
Y = 0.85

;--------------------回転の変化
[State 16438, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16438, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16438, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16438, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度
[State 16438, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

;--------------------明度減少
[State 16438, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -13

;--------------------拡大率減少
[State 16438, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 0.01
FV = 1
Value = -0.1

[State 16438, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]夢想封印　消滅
;--------------------------------------------------
;各Varについて（St6430～6439独自）
;  Var(1)	発射角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット判定
;  Var(6)	ヒット回数
;  Var(7)	相手吹き飛び方向
;
; FVar(1)	拡大率
; FVar(2)	速度
; FVar(3)	相手距離X
; FVar(4)	相手距離Y
; FVar(5)	ホーミング角度
;
;------------------------------
[StateDef 16439]
MoveType = I

;--------------------消滅条件
[State 16439, DestroySelf]
Type = DestroySelf
Trigger1 = FVar(1) <= 0.01

;--------------------回転の変化
[State 16439, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

[State 16439, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -10

;--------------------透過設定
[State 16439, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16439, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------拡大率減少
[State 16439, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 0.01
FV = 1
Value = -0.0375

[State 16439, VarSet]
Type = VarSet
Trigger1 = FVar(1) <= 0.01
FV = 1
Value = 0

[State 16439, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]封魔陣
;--------------------------------------------------
;各Varについて（St6440独自）
;  Var(1)	状態遷移フラグ
;  Var(2)	明度
;
;------------------------------
[StateDef 16440]
Type = S
MoveType = I
Physics = N
Anim = 16440
SprPriority = 10

;--------------------諸数値初期化
[State 16440, VarSet];状態遷移フラグ
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16440, VarSet];明度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

;--------------------消滅条件
[State 16440, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) < 5
Trigger2 = Root,StateNo != [13040,13059]

;--------------------透過設定
[State 16440, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16440, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 2.0, 2.0

[State 16440, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度
[State 16440, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------諸数値変化
[State 16440, VarSet];状態遷移フラグ
Type = VarSet
Trigger1 = Var(1) = 0
Trigger1 = Root,StateNo != 13041
V = 1
Value = 1

[State 16440, VarAdd];明度減少
Type = VarAdd
Trigger1 = Var(1) = 1
V = 2
Value = -5

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]八方鬼縛陣
;--------------------------------------------------
;各Varについて（St6450独自）
;  Var(1)	状態遷移フラグ
;  Var(2)	明度
;
;------------------------------
[StateDef 16450]
Type = S
MoveType = I
Physics = N
Anim = 16450
SprPriority = 10

;--------------------諸数値初期化
[State 16450, VarSet];状態遷移フラグ
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16450, VarSet];明度
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

;--------------------消滅条件
[State 16450, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) < 5
Trigger2 = Root,StateNo != [13040,13059]

;--------------------透過設定
[State 16450, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16450, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 3.0, 3.0

[State 16450, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度
[State 16450, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------諸数値変化
[State 16450, VarSet];状態遷移フラグ
Type = VarSet
Trigger1 = Var(1) = 0
Trigger1 = Root,StateNo != 13051
V = 1
Value = 1

[State 16450, VarAdd];明度減少
Type = VarAdd
Trigger1 = Var(1) = 1
V = 2
Value = -5

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽宝玉　初期設定
;--------------------------------------------------
;各Varについて（St6460～6468独自）
;  Var(1)	Time
;  Var(2)	明度
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16460]
Type = A
MoveType = A
Physics = N
Anim = 16460
SprPriority = 10

;--------------------諸数値初期化
[State 16460, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16460, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 0

;--------------------次へ
[State 16460, ChangeState]
Type = ChangeState
Trigger1 = Var(1) >= 11
Value = 16465

;--------------------回転の設定
[State 16460, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0

[State 16460, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = 2

[State 16460, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 2.0, 2.0

;--------------------透過設定
[State 16460, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16460, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------時間経過
[State 16460, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 16460, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽宝玉　攻撃
;--------------------------------------------------
;各Varについて（St6460～6468独自）
;  Var(1)	Time
;  Var(2)	明度
;  Var(3)	ヒット間隔
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16465]
MoveType = A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16465, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16465, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16465, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------諸数値変化
[State 16465, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(3) > 0
V = 3
Value = -1

;--------------------相殺処理
[State 16465, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16465, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16465
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16465, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = Var(3) = 0
Trigger1 = Var(1) > 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-50-(EnemyNear,Const(Size.Ground.Front)), 50+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-50, 50-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16465, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = Var(3) = 0
Trigger1 = Var(1) > 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-50-(EnemyNear,Const(Size.Ground.Front)), 50+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-50, 50-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16465, VarSet]
Type = VarSet
Trigger1 = MoveType = I
Trigger1 = Var(3) = 0
Trigger1 = Var(1) > 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-50-(EnemyNear,Const(Size.Ground.Front)), 50+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-50, 50-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 3
Value = 5

;========== 攻撃時の処理 ==========

;--------------------ヒット後処理
[State 16465, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveHit
FV = 10
Value = Parent,FVar(10) * 0.98

[State 16465, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveHit
V = 17
Value = 5

[State 16465, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveGuarded
V = 18
Value = 1

[State 16465, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16465, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = MoveType = A
;Trigger1 = Var(3) = 0
;Trigger1 = MoveContact

[State 16465, VarSet]
Type = VarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveContact
V = 3
Value = 5

[State 16465, MoveHitReset]
Type = MoveHitReset
Trigger1 = MoveType = A
Trigger1 = Var(3) = 1
Trigger1 = MoveContact

;--------------------攻撃設定
[State 16465, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 6, Hit
Damage = Floor(Parent,FVar(10)*15), 2
PauseTime = 0, 10
Ground.Type = High
Ground.SlideTime = 50
Ground.HitTime = 70
Guard.HitTime = 22
Air.HitTime  = 70
Guard.CtrlTime = 22
Guard.Dist = 80
Ground.Velocity = -6, -2
Guard.Velocity = -6
Air.Velocity = -6, -2
AirGuard.Velocity = -3, -4
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 70
Guard.Kill = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16465, ChangeState]
Type = ChangeState
Trigger1 = Root,MoveType = H && Root,StateNo != [120,159]
Trigger2 = Root,StateNo != 13061
Value = 16468

;--------------------回転の設定
[State 16465, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = 2

[State 16465, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 2.0, 2.0

;--------------------透過設定
[State 16465, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16465, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

;--------------------時間経過
[State 16465, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;--------------------終了フラグ
[State 16465, ParentVarSet]
Type = ParentVarSet
Trigger1 = Var(1) >= 94
;Trigger2 = Root,Var(41) = 1
V = 20
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽宝玉　消滅
;--------------------------------------------------
;各Varについて（St6460～6468独自）
;  Var(1)	Time
;  Var(2)	明度
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16468]
MoveType = I
Anim = 16461

[State 16468, Helper]
Type = Helper
Trigger1 = Time = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16469
StateNo = 16469
Name = "Onmyou"

;--------------------諸数値初期化
[State 16468, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 16468, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 3.00

;--------------------消滅条件
[State 16468, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) = 0

;--------------------透過設定
[State 16468, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(1)

[State 16468, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16468, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

[State 16468, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------諸数値変化
[State 16468, VarSet] 
Type = VarSet
Trigger1 = Time = 11
V = 2
Value = 240

[State 16468, VarAdd] 
Type = VarAdd
Trigger1 = Time > 11
V = 2
Value = -20

[State 16468, VarSet] 
Type = VarSet
Trigger1 = 1
FV = 1
Value = FVar(1)*0.8

[State 16468, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽宝玉　輪消滅
;--------------------------------------------------
;各Varについて（St6469独自）
;  Var(1)	明度
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16469]
Type = A
MoveType = I
Physics = N
Anim = 16462
SprPriority = 10

;--------------------諸数値初期化
[State 16469, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 256

[State 16469, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.70

;--------------------消滅条件
[State 16469, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;--------------------透過設定
[State 16469, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(1)

[State 16469, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16469, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 16469, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;--------------------諸数値変化
[State 16469, VarSet] 
Type = VarSet
Trigger1 = Time = 4
V = 1
Value = 240

[State 16469, VarAdd] 
Type = VarAdd
Trigger1 = Time > 4
V = 1
Value = -20

[State 16469, VarAdd] 
Type = VarAdd
Trigger1 = 1
FV = 1
Value = 0.10

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽鬼神玉　初期設定
;--------------------------------------------------
;各Varについて（St6470～6478独自）
;  Var(1)	Time
;  Var(2)	明度
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16470]
Type = A
MoveType = A
Physics = N
Anim = 16470
SprPriority = 10

;--------------------諸数値初期化
[State 16470, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16470, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 0

;--------------------次へ
[State 16470, ChangeState]
Type = ChangeState
Trigger1 = Var(1) >= 11
Value = 16475

;--------------------回転の設定
[State 16470, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 0

[State 16470, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = 2

[State 16470, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 3.0, 3.0

;--------------------透過設定
[State 16470, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16470, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------時間経過
[State 16470, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

[State 16470, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽鬼神玉　攻撃
;--------------------------------------------------
;各Varについて（St6470～6478独自）
;  Var(1)	Time
;  Var(2)	明度
;  Var(3)	ヒット間隔
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16475]
MoveType = A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16475, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16475, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16475, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------諸数値変化
[State 16475, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(3) > 0
V = 3
Value = -1

;--------------------相殺処理
[State 16475, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16475, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16475
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16475, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = Var(3) = 0
Trigger1 = Var(1) > 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-75-(EnemyNear,Const(Size.Ground.Front)), 75+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-75, 75-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16475, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = Var(3) = 0
Trigger1 = Var(1) > 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-75-(EnemyNear,Const(Size.Ground.Front)), 75+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-75, 75-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16475, VarSet]
Type = VarSet
Trigger1 = MoveType = I
Trigger1 = Var(3) = 0
Trigger1 = Var(1) > 10
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-75-(EnemyNear,Const(Size.Ground.Front)), 75+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-75, 75-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 3
Value = 5

;========== 攻撃時の処理 ==========

;--------------------ヒット後処理
[State 16475, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveHit
FV = 10
Value = Parent,FVar(10) * 0.98

[State 16475, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveHit
V = 17
Value = 5

[State 16475, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveGuarded
V = 18
Value = 1

[State 16475, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16475, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
OwnPal = 1
PosType = P1
Pos = Floor(0.5*P2Dist X), Floor(0.5*(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y)))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------速度減少
[State 16475, VelAdd]
Type = VelAdd
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveContact
Trigger1 = Vel X > 0.25
X = -0.05

;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = MoveType = A
;Trigger1 = Var(3) = 0
;Trigger1 = MoveContact

[State 16475, VarSet]
Type = VarSet
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Trigger1 = MoveContact
V = 3
Value = 5

[State 16475, MoveHitReset]
Type = MoveHitReset
Trigger1 = MoveType = A
Trigger1 = Var(3) = 1
Trigger1 = MoveContact

;--------------------攻撃設定
[State 16475, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = Var(3) = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 6, Hit
Damage = Floor(Parent,FVar(10)*15), 5; Floor(Parent,FVar(10)*10), 2
PauseTime = 0, 10
Guard.PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 50
Ground.HitTime = 70
Guard.HitTime = 22
Air.HitTime  = 70
Guard.CtrlTime = 22
Guard.Dist = 80
Ground.Velocity = -6, -4
Guard.Velocity = -3
Air.Velocity = -6, -4
AirGuard.Velocity = -3, -4
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = 70
Guard.Kill = 1
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16475, ChangeState]
Type = ChangeState
Trigger1 = Parent,Var(40) <= 10
Trigger2 = FrontEdgeDist < -160
Value = 16478

;--------------------回転の設定
[State 16475, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = 2

[State 16475, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 3.0, 3.0

;--------------------透過設定
[State 16475, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16475, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

;--------------------霊力制御
[State 16475, ParentVarAdd];霊力消費
Type = ParentVarAdd
Trigger1 = Parent,Var(40) > 10
V = 40
Value = -4;-5

[State 16475, ParentVarSet];霊力回復停止時間
Type = ParentVarSet
Trigger1 = Parent,Var(40) > 10
V = 42
Value = 60

;--------------------速度上昇
[State 16475, VelAdd]
Type = VelAdd
Trigger1 = Vel X < 5
X = 0.03

;--------------------時間経過
[State 16475, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 1
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]陰陽鬼神玉　消滅
;--------------------------------------------------
;各Varについて（St6470～6478独自）
;  Var(1)	Time
;  Var(2)	明度
;
; FVar(1)	拡大率
;
;------------------------------
[StateDef 16478]
MoveType = I

;--------------------諸数値初期化
[State 16478, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

;--------------------消滅条件
[State 16478, DestroySelf]
Type = DestroySelf
Trigger1 = Var(2) = 0

;--------------------回転の設定
[State 16478, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = 2

[State 16478, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 3.0, 3.0

;--------------------透過設定
[State 16478, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16478, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

[State 16478, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(2)

;--------------------諸数値変化
[State 16478, VarSet] 
Type = VarSet
Trigger1 = Time = 1
V = 2
Value = 250

[State 16478, VarAdd] 
Type = VarAdd
Trigger1 = Time > 1
V = 2
Value = -10

[State 16478, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
;-| Helper States |-------------------------------------------------------

;-------------------------------------------------------------------------
;HELPER : 立ち強エフェクトヘルパー
;-------------------------------------------------------------------------
[Statedef 221]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6250
SprPriority = 3

[State 221, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,HitPauseTime
Trigger1 = Root,AnimElemNo(0) = [3,4]
Value = Anim
Elem = 3
IgNoreHitPause = 1

[State 221, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,HitPauseTime
Trigger1 = Root,AnimElemNo(0) = [5,6]
Value = Anim
Elem = 4
IgNoreHitPause = 1

[State 221, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,HitPauseTime
Trigger1 = Root,AnimElemNo(0) = [7,8]
Value = Anim
Elem = 5
IgNoreHitPause = 1

[State 221, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,HitPauseTime
Trigger1 = Root,AnimElemNo(0) = 9
Value = Anim
Elem = 6
IgNoreHitPause = 1

[State 221, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 221, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 221, 消失へ]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 10000
Time = 1
ForceAir = 0
Persistent = 1
IgNoreHitPause = 1

[State 221, 本体に固定]
Type = BindToRoot
Trigger1 = IsHelper
Facing = 1
Pos = 0,0
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 221, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H
Trigger3 = Root,StateNo != 220

;-------------------------------------------------------------------------
;HELPER : 飛行エフェクトヘルパー
;-------------------------------------------------------------------------
[Statedef 505]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000
SprPriority = 3

[State 505, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 505, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 505, 本体に固定]
Type = BindToRoot
Trigger1 = IsHelper
Facing = 1
Pos = 0,0
IgNoreHitPause = 1

;---------------------[エフェクト]
[State 505, Effect]
Type = Explod
Trigger1 = Time % 20 = 0
Anim = 6284
ID = 6284
Pos = 0, 0
PosType = P1
BindTime = -1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 0.35, 0.35
SprPriority = 3
IgNoreHitPause = 1

[State 505, Effect]
Type = Explod
Trigger1 = Time % 20 = 0
Anim = 6285
ID = 6285
Pos = 0, 0
PosType = P1
BindTime = -1
ReMoveTime = -2
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Scale = 1, 1
SprPriority = 3
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 505, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger2 = Root,StateType != A
Trigger3 = Root,Var(23) <= 0

;-------------------------------------------------------------------------
;HELPER : 空中スペシャルアタックエフェクトヘルパー
;-------------------------------------------------------------------------
[Statedef 651]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6251
SprPriority = 3

[State 651, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Root,HitPauseTime
Value = Anim
Elem = AnimElemNo(0)
IgNoreHitPause = 1

[State 651, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 651, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 651, 消失へ]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 10000
Time = 1
ForceAir = 0
Persistent = 1
IgNoreHitPause = 1

[State 651, 角度]
Type = AngleDraw
Trigger1 = 1
Value = -20
IgNoreHitPause = 1

[State 651, 透過]
Type = Trans
Trigger1 = 1
Trans = Add
Persistent = 1
IgNoreHitPause = 1

[State 651, 本体に固定]
Type = BindToRoot
Trigger1 = IsHelper
Facing = 1
Pos = 76,-22
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 651, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H
Trigger3 = Root,StateNo != 650

;-------------------------------------------------------------------------
;HELPER : ソウルフィストエフェクトヘルパー
;-------------------------------------------------------------------------
[Statedef 1004]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6252
SprPriority = 3

[State 1004, ChangeAnim]
Type = ChangeAnim
TriggerAll = IsHelper
TriggerAll = Time = 0
Trigger1 = Root,Anim = 1020 || Root,Anim = 101020 || Root,Anim = 201020 || Root,Anim = 301020
Value = 6253

[State 1004, ChangeAnim]
Type = ChangeAnim
TriggerAll = IsHelper
TriggerAll = Root,StateType = A
Trigger1 = Time = 0
Value = 6254

[State 1004, ChangeAnim]
Type = ChangeAnim
TriggerAll = IsHelper
TriggerAll = Root,StateType = A
TriggerAll = Time = 0
Trigger1 = Root,Anim = 1021 || Root,Anim = 101021 || Root,Anim = 201021 || Root,Anim = 301021
Value = 6255

[State 1004, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 1004, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 1004, 消失へ]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = 10000
Time = 1
ForceAir = 0
Persistent = 1
IgNoreHitPause = 1

[State 1004, 本体に固定]
Type = BindToRoot
Trigger1 = IsHelper
Facing = 1
Pos = 0,0
IgNoreHitPause = 1

[State 1004, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Anim = 6252 || Anim = 6253
Trigger1 = Root,AnimElemNo(0) = [1,6]
Trigger2 = Anim = 6254
Trigger2 = Root,AnimElemNo(0) = [1,5]
Value = Anim
Elem = Root,AnimElemNo(0)
IgNoreHitPause = 1

[State 1004, HitPause]
Type = ChangeAnim
TriggerAll = IsHelper
Trigger1 = Anim = 6252 || Anim = 6253
Trigger1 = Root,AnimElemTime(7) = 0
Trigger2 = Anim = 6254
Trigger2 = Root,AnimElemTime(6) = 0
Value = Anim
Elem = Root,AnimElemNo(0)
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 1004, 消失]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H
Trigger3 = Root,StateNo != 1001
Trigger3 = Root,StateNo != 1050

;-------------------------------------------------------------------------
;HELPER : FINISHING SHOWER DUST
;-------------------------------------------------------------------------
[Statedef 3003]
physics=N
anim=6010
sprpriority=2
[State 3003, Trans]
type=trans
trigger1= 1
trans=addalpha
alpha=256,256
ignorehitpause=1
[State 3003, Turn]
type=turn
trigger1= facing=(root,facing)
[State 3003, Bind]
type=posset
trigger1= 1
x=ceil(root,pos x)
y=0
[State 3003, End]
type=destroyself
trigger1= root,stateno!=3000 || root,anim!=3000
Trigger2 = Root,Pos Y < 0

;-------------------------------------------------------------------------
;HELPER : walk dust
;-------------------------------------------------------------------------
[Statedef 6010]
physics=N
velset=0,0
anim=6010
sprpriority=2
[State 6010, Trans]
type=trans
trigger1= 1
trans=addalpha
alpha=256,256
ignorehitpause=1
[State 6010, Pos]
type=bindtoroot
trigger1= 1
[State 6010, facing]
type=turn
TriggerAll = IsHelper
trigger1= facing!=root,facing
[State 6010, Anim]
type=changeanim
TriggerAll = IsHelper
Trigger1 = anim!=6010
Trigger1 = Root,Anim = 20 || Root,Anim = 100020 || Root,Anim = 200020 || Root,Anim = 300020
value=6010
[State 6010, Anim]
type=changeanim
TriggerAll = IsHelper
Trigger1 = anim!=6011
Trigger1 = Root,Anim = 21 || Root,Anim = 100021 || Root,Anim = 200021 || Root,Anim = 300021
value=6011
[State 6010, End]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 20
Trigger1 = Root,StateNo != [18,19]
Trigger1 = Root,StateNo != 130 || !(Root,Var(40) & 1)

;-------------------------------------------------------------------------
;HELPER : jets
;-------------------------------------------------------------------------
[Statedef 6020]
physics=N
velset=0,0
anim=6020
sprpriority=2

[State 6020, Trans]
type=trans
trigger1= 1
trans=addalpha
alpha=256,256
ignorehitpause=1

[State 6020, 本体に固定]
Type = BindToRoot
Trigger1 = IsHelper
Facing = 1
Pos = 0,0

[State 6020, SE : ダッシュ音]
Type = PlaySnd
Trigger1 = Time = 0
Value = 100, 0
Channel = 0

[State 6020, sndpos]
type=sndpan
trigger1= 1
channel=0
pan=0
ignorehitpause=1

[State 6020, Anim]
Type = ChangeAnim
TriggerAll = Anim != 6020
Trigger1 = Root,Anim = 100 || Root,Anim = 100100 || Root,Anim = 200100 || Root,Anim = 300100
Trigger2 = Root,Anim = 110
Value = 6020

[State 6020, Anim]
Type = ChangeAnim
TriggerAll = Anim != 6021
Trigger1 = Root,Anim = 105 || Root,Anim = 100105 || Root,Anim = 200105 || Root,Anim = 300105
Value = 6021

[State 6020, Anim]
Type = ChangeAnim
Trigger1= Anim != 6022
Trigger1= Root,Anim = 3510
Value = 6022

[State 6020, Anim]
type=changeanim
TriggerAll= anim!=6029
Trigger1 = root,anim=115
value=6029

[State 6020, image]
type=afterimage
trigger1= !time
time=999
timegap=1
framegap=1
length=12
palcontrast=128,256,128
paladd=0,0,0
palmul=.75,.75,.75
trans=add

[State 6020, stopsnd]
Type = StopSnd
TriggerAll = IsHelper
Trigger1 = Root,StateNo != [100,105]
Trigger1 = Root,StateNo != [110,115]
Trigger1 = Root,StateNo != [3500,3510]
Trigger2 = Root,Anim != 100 && Root,Anim != 100100 && Root,Anim != 200100 && Root,Anim != 300100
Trigger2 = Root,Anim != 105 && Root,Anim != 100105 && Root,Anim != 200105 && Root,Anim != 300105
Trigger2 = Root,Anim != 110 && Root,Anim != 115
Trigger2 = Root,Anim != [3500,3510]
Trigger3 = Root,StateNo = 110
Trigger3 = Root,Anim = 110
Trigger3 = Root,Time >= 20
Trigger4 = Root,Anim = 3510
Trigger4 = Root,AnimElemTime(50) < 0
Trigger5 = Root,Anim = 3504
Trigger6 = Root,Anim = 3505
Channel = 0

[State 6020, End]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,StateNo != [100,105]
Trigger1 = Root,StateNo != [110,115]
Trigger1 = Root,StateNo != [3500,3510]
Trigger2 = Root,Anim != 100 && Root,Anim != 100100 && Root,Anim != 200100 && Root,Anim != 300100
Trigger2 = Root,Anim != 105 && Root,Anim != 100105 && Root,Anim != 200105 && Root,Anim != 300105
Trigger2 = Root,Anim != 110 && Root,Anim != 115
Trigger2 = Root,Anim != [3500,3510]
Trigger3 = Root,StateNo = 110
Trigger3 = Root,Anim = 110
Trigger3 = Root,Time >= 20
Trigger4 = Root,Anim = 3510
Trigger4 = Root,AnimElemTime(50) < 0
Trigger5 = Root,Anim = 3504
Trigger6 = Root,Anim = 3505

;-------------------------------------------------------------------------
;HELPER : jets
;-------------------------------------------------------------------------
[Statedef 6026]
physics=N
velset=0,0
anim=6026
sprpriority=2

[State 6026, Trans]
type=trans
trigger1= 1
trans=addalpha
alpha=256,256
ignorehitpause=1

[State 6026, Pos]
type=bindtoroot
trigger1= 1

[State 6026, Snd]
type=playsnd
trigger1= !time
value=100,1
channel=0

[State 6026, sndpos]
type=sndpan
trigger1= 1
channel=0
pan=0

[State 6026, Anim]
type=changeanim
triggerAll= anim!=6026
Trigger1 = Root,Anim = 830
Trigger2 = Root,Anim = 1212
value=6026

[State 6026, Anim]
type=changeanim
triggerAll= anim!=6027
Trigger1 = Root,Anim = 831
Trigger2 = Root,Anim = 1213
value=6027

[State 6026, image]
type=afterimage
trigger1= !time
time=999
timegap=1
framegap=1
length=12
palcontrast=128,256,128
paladd=0,0,0
palmul=.75,.75,.75
trans=add

[State 6026, stopsnd]
type=stopsnd
trigger1= (root,stateno!=[830,831]) || (root,anim!=[830,832])
trigger1= (root,stateno!=[1212,1213]) || (root,anim!=[1212,1213])
channel=0

[State 6026, End]
type=destroyself
trigger1= (root,stateno!=[830,831]) || (root,anim!=[830,832])
trigger1= (root,stateno!=[1212,1213]) || (root,anim!=[1212,1213])

;-------------------------------------------------------------------------
;HELPER : bat
;-------------------------------------------------------------------------
[Statedef 6100]
Physics = N
Ctrl = 0
Anim = 6100
SprPriority = 0

[State 6100, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 6100, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

[State 6100, Vel];to trigger sprpriority only
type=velset
trigger1= 1
x=ifelse((sin(time/5.0)<0),-.001,.001)

[State 6100, Bind]
type=bindtoroot
Trigger1 = IsHelper(6100)
pos=-5+25*cos(time/5.0),-50+35*cos(time/17.5)

[State 6100, Bind]
type=bindtoroot
Trigger1 = IsHelper(6101)
pos=-5-25*cos(time/5.0),-50-35*cos(time/17.5)

[State 6100, spr]
type=sprpriority
Trigger1 = IsHelper(6100)
value=ifelse(vel x>=0,2,-1)

[State 6100, spr]
type=sprpriority
Trigger1 = IsHelper(6101)
value=ifelse(vel x<=0,2,-2)

;---------------------[ステート移行]
[State 6100, End]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 20 || Root,MoveType = H
Trigger1 = Root,StateNo != [18,19]
Trigger1 = Root,StateNo != 130 || !(Root,Var(40) & 1)

;-------------------------------------------------------------------------
;HELPER : こうもり親
;-------------------------------------------------------------------------
[Statedef 6101]
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 10000

;---------------------[初期処理]
[State 6101, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

[State 6101, SE]
Type = PlaySnd
Trigger1 = Time % 2 = 0
Trigger1 = Time < 10
Value = 180, 0 + (Random % 3)

;---------------------[無敵]
[State 6101, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1
IgNoreHitPause = 1

[State 6101, 不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
Flag2 = Invisible
IgNoreHitPause = 1

;---------------------[ヘルパー]
[State 6101, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "bat"
ID = 6100
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6102
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 6101, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "bat"
ID = 6101
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6102
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 6101, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "bat"
ID = 6102
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6102
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 6101, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "bat"
ID = 6103
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6102
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 6101, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "bat"
ID = 6104
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6102
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 6101, ヘルパー呼出]
Type = Helper
Trigger1 = Time = 0
HelperType = Normal
Name = "bat"
ID = 6105
Pos = 0, 0
PosType = P1
Facing = 1
StateNo = 6102
KeyCtrl = 0
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647
Size.XScale = 1
Size.YScale = 1

[State 6101]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Root,StateNo != 1900
Trigger1 = Root,StateNo != 3100
Trigger2 = Root,MoveType = H
Trigger2 = Root,StateNo != [120,159]
Value = 10000

;-------------------------------------------------------------------------
;HELPER : bat
;-------------------------------------------------------------------------
[Statedef 6102]
Physics = N
Ctrl = 0
Anim = 6100
SprPriority = 0

[State 6102, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 6102, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

[State 6102, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper(6100)
Time = 1
Facing = 1
Pos = 50 - 50 * (0.85 ** (1 + Time)), -60

[State 6102, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper(6101)
Time = 1
Facing = 1
Pos = -50 + 50 * (0.85 ** (1 + Time)), -60

[State 6102, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper(6102)
Time = 1
Facing = 1
Pos = 30 - 30 * (0.85 ** (1 + Time)), -80 + 20 * (0.85 ** (1 + Time))

[State 6102, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper(6103)
Time = 1
Facing = 1
Pos = -30 + 30 * (0.85 ** (1 + Time)), -80 + 20 * (0.85 ** (1 + Time))

[State 6102, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper(6104)
Time = 1
Facing = 1
Pos = 30 - 30 * (0.85 ** (1 + Time)), -40 - 20 * (0.85 ** (1 + Time))

[State 6102, 本体に追従]
Type = BindToRoot
Trigger1 = IsHelper(6105)
Time = 1
Facing = 1
Pos = -30 + 30 * (0.85 ** (1 + Time)), -40 - 20 * (0.85 ** (1 + Time))

[State 6102, End]
Type = ChangeState
TriggerAll = IsHelper
Trigger1 = Root,MoveType = H
Trigger2 = Root,StateNo != 1900
Trigger2 = Root,StateNo != 3100
Trigger3 = Root,AnimElemTime(8) >= 0
Value = 6103

;-------------------------------------------------------------------------
[Statedef 6103]
Physics = N
Ctrl = 0
SprPriority = 0

[State 6103, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = -1

[State 6103, 再起動]
Type = HitOverRide
Trigger1 = IsHelper
Attr = SCA,AA,AP,AT
Slot = 0
StateNo = StateNo
Time = 1
ForceAir = 0

[State 6103, PosAdd]
Type = PosAdd
Trigger1 = 1
X = RootDist X - RootDist X * (0.85 ** (1 + Time))
Y = (RootDist Y - 60) - (RootDist Y - 60) * (0.85 ** (1 + Time))
IgNoreHitPause = 1

;---------------------[ステート移行]
[State 6103, ヘルパー消滅]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = Time = 10
Trigger2 = RootDist X * (0.85 ** (1 + Time)) = [-0.5,0.5]
Trigger2 = (RootDist Y - 60) * (0.85 ** (1 + Time)) = [-0.5,0.5]

;-------------------------------------------------------------------------
;HELPER : LOSE by TIME
;-------------------------------------------------------------------------
[Statedef 6104]
physics=N
anim=6100
sprpriority=2
ctrl=0
[State 6104, ID]
type=varset
trigger1= !time
var(0)=root,var(5)
[State 6104, Vel]
type=velset
trigger1= 1
x=ifelse(var(0)=1,-.25,.25)
y=-.5
[State 6104, End]
type=destroyself
trigger1= root,stateno!=170

;-------------------------------------------------------------------------
;HELPER : LIE DOWN
;-------------------------------------------------------------------------
[Statedef 6105]
physics=N
anim=6101
velset=0,0
sprpriority=2
ctrl=0

[State 6105, Turn]
type=turn
trigger1= IsHelper(6101) && facing!=root,facing

[State 6105, varx]
type=varset
trigger1= root,stateno!=5120
fvar(1)=0
[State 6105, vary]
type=varset
trigger1= root,stateno!=5120
fvar(2)=0

[State 6105, varx]
type=varadd
trigger1= IsHelper(6100) && root,stateno=5120
fvar(1)=-1.47
[State 6105, vary]
type=varadd
trigger1= IsHelper(6100) && root,stateno=5120
fvar(2)=-1.16

[State 6105, varx]
type=varadd
trigger1= IsHelper(6101) && root,stateno=5120
fvar(1)=5
[State 6105, vary]
type=varadd
trigger1= IsHelper(6101) && root,stateno=5120
fvar(2)=-6.33

[State 6105, varx]
type=varadd
trigger1= IsHelper(6102) && root,stateno=5120
fvar(1)=.4
[State 6105, vary]
type=varadd
trigger1= IsHelper(6102) && root,stateno=5120
fvar(2)=-0.5

[State 6100, varx]
type=varadd
trigger1= IsHelper(6103) && root,stateno=5120
fvar(1)=-.6
[State 6100, vary]
type=varadd
trigger1= IsHelper(6103) && root,stateno=5120
fvar(2)=-0.73

[State 6105, Bind]
type=bindtoroot
trigger1= IsHelper(6100)
pos=2+fvar(1),-16+fvar(2)
[State 6105, Bind]
type=bindtoroot
trigger1= IsHelper(6101)
pos=-64+fvar(1),-18+fvar(2)
[State 6105, Bind]
type=bindtoroot
trigger1= IsHelper(6102)
pos=-24+fvar(1),-36+fvar(2)
[State 6105, Bind]
type=bindtoroot
trigger1= IsHelper(6103)
pos=-7+fvar(1),-43+fvar(2)

[State 6105, End]
type=destroyself
trigger1= root,stateno!=5110 && root,stateno!=5120 && root,stateno!=5150
trigger2= IsHelper(6101) && root,stateno=5120 && root,animelemtime(5)>=0

;-------------------------------------------------------------------------
;HELPER : Astral Vision
;-------------------------------------------------------------------------
[Statedef 6288]
MoveType= I
Physics = N
VelSet = 0,0
Ctrl = 0
Anim = 6288
SprPriority = 5

;Var(5)  = 親ID

[State 6288, 親ID]
Type = VarSet
TriggerAll = IsHelper
Trigger1 = Time = 0
V = 5
Value = Parent,ID

[State 6288, ヘルパー消去]
Type = DestroySelf
TriggerAll = IsHelper
Trigger1 = PlayerIDExist(Var(5)) = 0
Trigger2 = Parent,StateNo != 3206
IgNoreHitPause = 1

[State 6288, 無敵]
Type = NotHitBy
Trigger1 = IsHelper
Value = SCA,AA,AP,AT
Time = 1
IgNoreHitPause = 1

[State 6288, 影を不可視化]
Type = AssertSpecial
Trigger1 = IsHelper
Flag = NoShadow
IgNoreHitPause = 1

[State 6288, 不可視化]
Type = AssertSpecial
TriggerAll = IsHelper
Trigger1 = Root,StateNo = [810,819]
Trigger2 = Root,StateNo = [830,839]
Trigger3 = Root,StateNo = [1211,1219]
Flag = NoShadow
Flag2 = Invisible
IgNoreHitPause = 1

[State 6288, 親に追従]
Type = BindToParent
Trigger1 = IsHelper
Time = 1
Facing = 1
Pos = 0, 0
IgNoreHitPause = 1

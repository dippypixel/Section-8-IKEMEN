;-----------------------------------------------------

; Counter "Message"
[Statedef 995]
type    = S
movetype = I
physics = N
ctrl = 0
anim = 995+random%2
sprpriority = -444

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nobardisplay
flag2 = noBG
flag3 = noFG
ignorehitpause = 1
[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = nowalk
flag2 = timerfreeze
;flag3 = nokoslow
ignorehitpause = 1
[State counter BONK]
type = PlaySnd
trigger1 = time = 0
value = S0,22
volume = 255
channel = 0
;freqmul = 1.5
abspan = 0
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
[State 0, PosSet]
type = PosSet
trigger1 = 1
x = 0
y = 0-ceil(screenpos y - pos y)+(gameheight/2)
[State 0, VarAdd]
type = VarAdd
trigger1 = time != 0
fvar(1) = 0.01
[State 0, AngleDraw]
type = AngleDraw
trigger1 = 1
scale = 1+fvar(1),1+fvar(1)
value = time
[State 0, StopSnd]
type = StopSnd
trigger1 = time >= 6
trigger1 = parent,movehit!=1
channel = 0
[State 0, DestroySelf]
type = DestroySelf
trigger1 = time >= 6
trigger1 = parent,movehit!=1

;---------------------------------------------------------------------------
; KO Voice
[Statedef 179]
type = S
ctrl = 0
anim = 9741
velset = 0,0


[State WHAM Timer]
type = VarSet
trigger1 = 1
var(30) = parent,var(32)
ignorehitpause = 1
[State WHAM Timer]
type = VarSet
trigger1 = (parent,var(33)=0)
v = 32
value = 0
ignorehitpause = 1
[State WHAM Timer]
type = VarAdd
trigger1 = (parent,var(33)=1)
v = 32
value = 1
ignorehitpause = 1
[State WHAM]
type = PlaySnd
;trigger1 = parent,numtarget
;trigger1 = var(30)
;trigger1 = playerID(var(30)),stateno = 227
;trigger1 = playerID(var(30)),time = 1
;trigger1 = playerID(var(30)),movetype = H
trigger1 = var(32) = 1
value = S0,21
freqmul = 1.0
ignorehitpause = 1

[State PERFECT]
type = PlaySnd
trigger1 = winko
trigger1 = roundstate = 3
trigger1 = parent,life = lifemax
value = S0,24
volume = 255
abspan = 0
ignorehitpause = 1
persistent = 0
[State HOLY SHIT]
type = PlaySnd
trigger1 = winko
trigger1 = roundstate = 3
trigger1 = parent,life = [1,80]
value = S0,25
volume = 255
abspan = 0
ignorehitpause = 1
persistent = 0


[State 0, DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "30 = %d 32 = %d"
params = var(30),var(32)

[State 0, VarSet]
type = VarAdd
trigger1 = var(12) > 0
trigger1 = numexplod(947)
var(12) = -1
[State 0, VarSet]
type = VarSet
trigger1 = fvar(13) != 0
trigger1 = !numexplod(947)
fvar(13) = 0
[State 0, VarSet]
type = VarAdd
trigger1 = var(12) > 0
trigger1 = fvar(13) < 1
trigger1 = numexplod(947)
fvar(13) = 0.05
[State 0, VarSet]
type = VarAdd
trigger1 = fvar(13) > 0
trigger1 = numexplod(947)
trigger1 = var(12) <= 0
fvar(13) = -0.05
[State 0, VarSet]
type = VarSet
trigger1 = fvar(13) > 1
trigger1 = var(12) > 0
trigger1 = numexplod(947)
fvar(13) = 1

[State 0, VarSet]
type = VarSet
trigger1 = !numexplod(947)
trigger1 = (p2movetype != H && p2stateno != [5000,5110]) || roundstate = 4
trigger1 = p2life - var(13) <= -400
var(12) = 150
[State SOVIET DAMAGE]
type = Explod
trigger1 = !numexplod(947)
trigger1 =(p2movetype != H && p2stateno != [5000,5110]) || roundstate = 4
trigger1 = p2life - var(13) <= -400
anim = 947
ID = 947
pos = 160,floor(gameheight-20)
postype = left
bindtime = -1
;removetime = 150
removetime = -1
supermovetime = 65535
pausemovetime = 65535
scale = 1,fvar(13)
sprpriority = 666
ontop = 1
ownpal = 1
ignorehitpause = 1
[State MAO]
type = ModifyExplod
trigger1 = numexplod(947)
ID = 947
pos = 160,floor(gameheight-20)
supermovetime = 65535
pausemovetime = 65535
scale = 1,fvar(13)
sprpriority = 666
ontop = 1
ownpal = 1
ignorehitpause = 1
[State REM]
type = RemoveExplod
trigger1 = numexplod(947)
trigger1 = fvar(13) <= 0
trigger1 = var(12) <= 0
id = 947
ignorehitpause = 1

[State remember p2 life]
type = VarSet
trigger1 = (p2movetype != H && p2stateno != [5000,5110]) || roundstate = 4
var(13) = p2life
ignorehitpause = 1

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = parent,numexplod(3906)
flag = nobardisplay
ignorehitpause = 1

[State 0, VarSet]
type = VarSet
trigger1 = enemy,HitDefAttr = SCA,NA,NP
var(0) = 1
[State 0, VarSet]
type = VarSet
trigger1 = enemy,HitDefAttr = SCA,SA,SP,ST,NT
var(0) = 2
[State 0, VarSet]
type = VarSet
trigger1 = time = 0
trigger2 = enemy,HitDefAttr = SCA,HA,HP,HT
var(0) = 3

[State 0, PlaySnd]
type = PlaySnd
trigger1 = !(parent,alive)
value = S11,var(0)
channel = 0
persistent = 0
volume = 255
abspan = 0


;------------------
; Hit by Fast Kung Fu Palm - flying through the air
; (a custom gethit state)
[Statedef 226]
type    = A
movetype= H
physics = N

[State 1026, Velocity]
type = HitVelSet
trigger1 = Time = 0
x = 1
y = 1

[State 1026, Gravity]
type = VelAdd
trigger1 = 1
y = .45

[State 1026, No scroll]
type = ScreenBound
triggerall = Pos y < -15
trigger1 = BackEdgeBodyDist < 65
trigger2 = FrontEdgeBodyDist < 65
value = 1
movecamera = 0,1

[State 1026, Hit wall]
type = ChangeState
triggerall = Pos y < -15
trigger1 = BackEdgeBodyDist <= 20
trigger2 = FrontEdgeBodyDist <= 20
value = 227

[State 1026, Hit ground]
type = SelfState
trigger1 = vel y + pos y >= const(movement.air.gethit.groundlevel)
value = 5100

;------------------
; Hit by Fast Kung Fu Palm - bounce off wall
; (a custom gethit state)
[Statedef 228]
type    = A
movetype= H
physics = N

;[State 1028, 1]
;type = NotHitBy
;trigger1 = 1
;value = , NA, NP

[State 1028, Vel Y]
type = VelSet
trigger1 = Time = 0
y = -6

[State 1028, Vel X]
type = VelSet
trigger1 = Time = 0
x = 1.6

[State 1028, Turn]
type = Turn
trigger1 = (Time = 0) && (BackEdgeDist < 30)

[State 1028, Gravity]
type = VelAdd
trigger1 = 1
y = .35

[State 1028, Anim 5050] ;Self falling animation
type = ChangeAnim
trigger1 = Time = 0
trigger1 = !SelfAnimExist(5052)
value = 5050

[State 1028, Anim 5052] ;Self falling animation (diagup type)
type = ChangeAnim
trigger1 = Time = 0
trigger1 = SelfAnimExist(5052)
value = 5052

[State 1028, Anim 5060] ;Coming down - normal
type = ChangeAnim
trigger1 = Vel Y > -2
trigger1 = Anim = 5050
trigger1 = SelfAnimExist(5060)
persistent = 0
value = 5060

[State 1028, Anim 5062] ;Coming down - diagup type
type = ChangeAnim
trigger1 = Vel Y > -2
trigger1 = Anim = 5052
trigger1 = SelfAnimExist(5062)
persistent = 0
value = 5062

[State 1028, Hit ground]
type = SelfState
trigger1 = vel y + pos y >= const(movement.air.gethit.groundlevel)
value = 5100


[Statedef 821]
type    = A
movetype= H
physics = N
velset = 4,-4
poweradd = 60
ctrl = 0

[State 0, ForceFeedback]
type = ForceFeedback
trigger1 = time = 0
waveform = "sine"
time = 8
freq = 128,0,0,0
ampl = 128,0,0,0
self = 1

[State 820, 1]
type = ChangeAnim
Trigger1 = time < 8
value = 5070
[State 0, PosFreeze]
type = PosFreeze
trigger1 = time < 8
value = 1

[State 821, 1] ;Gravity
type = VelAdd
trigger1 = time > 8
y = .55

[State 821, 2] ; Recover near ground (use ChangeState)
type = ChangeState
triggerall = time > 8
triggerall = Vel Y > 0
triggerall = Pos Y >= -20
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5200 ;HITFALL_RECOVER

[State 821, 3] ; Recover in mid air (use SelfState)
type = SelfState
triggerall = time > 8
triggerall = Vel Y > 0
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5210 ;HITFALL_AIRRECOVER

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 851]
type    = A
movetype= H
physics = N
velset = -6.6,-4.6
poweradd = 60
ctrl = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0

[State 0, ForceFeedback]
type = ForceFeedback
trigger1 = time = 0
waveform = "sine"
time = 8
freq = 128,0,0,0
ampl = 128,0,0,0
self = 1

[State 821, 1] ;Gravity
type = VelAdd
trigger1 = time > 8
y = .63

[State 821, 2] ; Recover near ground (use ChangeState)
type = ChangeState
triggerall = time > 8
triggerall = Vel Y > 0
triggerall = Pos Y >= -20
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5200 ;HITFALL_RECOVER

[State 821, 3] ; Recover in mid air (use SelfState)
type = SelfState
triggerall = time > 8
triggerall = Vel Y > 0
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5210 ;HITFALL_AIRRECOVER

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 851]
type    = A
movetype= H
physics = N
velset = -6.6,-4.6
poweradd = 60
ctrl = 0

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0

[State 0, ForceFeedback]
type = ForceFeedback
trigger1 = time = 0
waveform = "sine"
time = 8
freq = 128,0,0,0
ampl = 128,0,0,0
self = 1

[State 821, 1] ;Gravity
type = VelAdd
trigger1 = time > 8
y = .63

[State 821, 2] ; Recover near ground (use ChangeState)
type = ChangeState
triggerall = time > 8
triggerall = Vel Y > 0
triggerall = Pos Y >= -20
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5200 ;HITFALL_RECOVER

[State 821, 3] ; Recover in mid air (use SelfState)
type = SelfState
triggerall = time > 8
triggerall = Vel Y > 0
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5210 ;HITFALL_AIRRECOVER

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 881]
type    = A
movetype= H
physics = N
velset = -7.2,15
poweradd = 60

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0

[State 821, 1] ;Gravity
type = VelAdd
trigger1 = time > 8
y = .61

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 1153]
type = A
movetype = H
physics = N
velset = 0,-1

[State 1170, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 1153

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0
ignorehitpause = 1

[State 1171, 1] ;Gravity
type = VelAdd
Trigger1 = 1
y = .4

[State 1171, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 1155]
type = A
movetype = H
physics = N
velset = 0,-1

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0
ignorehitpause = 1

[State 1170, 1]
type = ChangeAnim2
Trigger1 = Time = 0
value = 1155

[State 1171, 1] ;Gravity
type = VelAdd
Trigger1 = 1
y = .4

[State 1171, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground


;----------------------------------------------------------------------
[Statedef 1158]
type = A
movetype = H
physics = N
velset = -1.5,-14.4
poweradd = 40

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0
ignorehitpause = 1

[State LOL ABK]
type = VelMul
trigger1 = 1
x = 0.98
[State 821, 1] ;Gravity
type = VelAdd
Trigger1 = 1
y = .713

[State FALL DAMAGE]
type = LifeAdd
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value = -25
kill = 1

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 1162]
type = A
movetype = H
physics = N
velset = -20,-3.3
poweradd = 40

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0
[State 0, PlayerPush]
type = PlayerPush
trigger1 = 1
value = 0

[State 821, 1] ;Gravity
type = VelAdd
Trigger1 = 1
y = .44

[State 1026, Hit wall]
type = ChangeState
triggerall = Pos y < -15
trigger1 = BackEdgeBodyDist <= 10
trigger2 = FrontEdgeBodyDist <= 10
value = 227

[State 821, 4] ;Hit ground
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 5100 ;Hit ground

[Statedef 1165]
type = A
movetype = H
physics = N
velset = -7.2,15
poweradd = 40

;[State 0, HitFallSet]
;type = HitFallSet
;trigger1 = 1
;value = 1
;xvel = -1.2
;yvel = -15

[State 0, ScreenBound]
type = ScreenBound
trigger1 = 1
value = 1
movecamera = 1,0

[State 821, 1] ;Gravity
type = VelAdd
Trigger1 = 1
y = .61

[State 821, 4] ;Hit ground
type = ChangeState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= const(movement.air.gethit.groundlevel)
value = 1166 ;Hit ground


[StateDef -2]

[State ME AM USING WINMUGEN]
type = VarSet
trigger1 = var(49) != 1
var(49) = 1
ignorehitpause = 1

[State 0, VarSet]
type = VarSet
trigger1 = sysvar(0)
trigger1 = stateno = 5120
sysvar(0) = 0

[State -2, Movehitoner]
type = VarSet
trigger1 = 1
var(21) = ifelse(movehit=1,var(21)+1,0)
ignorehitpause = 1

[State indentifier]
type = VarSet
trigger1 = p2name = "Segalow"
trigger2 = p2name = "Rugal Bernstein"
trigger3 = p2name = "Rugal"
trigger4 = p2name = "CVSRugal"
trigger5 = p2name = "Rugal_E"
trigger6 = p2name = "Rugal94"
trigger7 = p2name = "Rugal B"
trigger8 = p2name = "Z4_Rugal"
trigger9 = p2name = "A-Rugal"
trigger10 = p2name = "Sayuri"
trigger11 = p2name = "Sayuri Kurala"
trigger12 = p2name = "Sayuri Kurata"
var(40) = 1
ignorehitpause = 1
[State indentifier]
type = VarSet
trigger1 = p2name = "Haruhi Suzumiya"
trigger2 = p2name = "Haruhi"
trigger3 = p2name = "The Scout"
trigger4 = p2name = "Scout"
trigger5 = p2name = "Ness"
var(40) = 2
ignorehitpause = 1

[State -2, Neo-Juggle-System-Reset]
type = VarSet
triggerall = var(41)
trigger1 = !numtarget
trigger2 = numtarget
trigger2 = (target,statetype != A) && (target,statetype != L)
var(41) = 0
ignorehitpause = 1
[State -2, Neo-Juggle-System-Reset]
type = VarSet
triggerall = var(42)
trigger1 = !numtarget
trigger2 = numtarget
trigger2 = (target,statetype != A) && (target,statetype != L)
var(42) = 0
ignorehitpause = 1
[State -2, Neo-Juggle-System-Reset]
type = VarSet
triggerall = var(43)
trigger1 = !numtarget
trigger2 = numtarget
trigger2 = (target,statetype != A) && (target,statetype != L)
var(43) = 0
ignorehitpause = 1


[State 0, HitFallSet]
type = HitFallSet
trigger1 = ishelper
trigger1 = statetype = A
trigger1 = movetype = H
value = 1
ignorehitpause = 1
[State 0, 4] ;Are you dead?
type = SelfState
trigger1 = ishelper
trigger1 = stateno = 0
value = 3202
ctrl = 0
[State 0, 4] ;force getup
type = SelfState
trigger1 = ishelper
trigger1 = stateno = 11
value = 12
ctrl = 0
[State 5110, 11] ;If just died
type = SelfState
triggerall = ishelper
triggerall = stateno = 5110
trigger1 = AnimTime = 0
trigger2 = SysVar(0) ;SysVar(0) = 1 avoids hit ground frame
trigger3 = Anim = [5110,5119]
value = 3203
ctrl = 0
[State 5110, 11] ;Now Now
type = SelfState
triggerall = ishelper
trigger1 = stateno = 5150
value = 3203
ctrl = 0
[State 0, NotHitBy]
type = NotHitBy
triggerall = !ishelper
triggerall = numhelper(3200)
trigger1 = helper(3200),stateno=3201
trigger2 = var(23) > 254
trigger2 = movetype != A
trigger2 = movetype != H
value = SCA,AA,AP,AT
time = 3
ignorehitpause = 1
[State 0, LifeAdd]
type = LifeAdd
triggerall = var(23) = -7
triggerall = !ishelper
triggerall = stateno != 3205
trigger1 = numhelper(3200)
trigger1 = helper(3200),gethitvar(damage)
value = 0 - floor(helper(3200),gethitvar(damage) * 0.1)
kill = 0
absolute = 0
ignorehitpause = 1
persistent = 0
[State 0, ChangeState]
type = SelfState
triggerall = var(23) = -7
triggerall = !ishelper
triggerall = stateno != 3205
trigger1 = numhelper(3200)
trigger1 = helper(3200),stateno!=3201
trigger1 = helper(3200),stateno!=3202
trigger1 = helper(3200),stateno!=3203
trigger1 = helper(3200),movetype = H
trigger1 = helper(3200),time <= 1
trigger2 = !numhelper(3200)
value = 3205
ctrl = 0
ignorehitpause = 1
[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = var(23) > 255
trigger1 = !ishelper
flag = invisible
ignorehitpause = 1
[State 0, Trans]
type = Trans
trigger1 = !ishelper
trigger1 = var(23) = [1,255]
trans = addalpha
alpha = 256-var(23),var(23)
ignorehitpause = 1
[State 0, VarAdd]
type = VarAdd
triggerall = !ishelper
triggerall = var(23) > 0
trigger1 = numhelper(3200)
trigger1 = helper(3200),stateno=3202
trigger2 = numhelper(3200)
trigger2 = helper(3200),stateno=3203
trigger3 = var(23) > 257
trigger4 = !numhelper(3200)
var(23) = -2
ignorehitpause = 1

[State -2, 3]
type = ChangeState
trigger1 = !Alive
trigger1 = PrevStateNo = 130 || PrevStateNo = 131 || PrevStateNo = [150,153]
trigger1 = Stateno = [5000,5050]
value = 5130
;[State -2,KO]
;type = Varset
;triggerall = StateNo = [120,159]
;trigger1 = StateType = S
;ignorehitpause = 1
;fvar(1) = 0
;[State -2,KO]
;type = Varset
;triggerall = StateNo = [120,159]
;trigger1 = StateType = C
;ignorehitpause = 1
;fvar(1) = 1
;[State -2,KO]
;type = Varset
;triggerall = StateNo = [120,159]
;trigger1 = StateType = A
;ignorehitpause = 1
;fvar(1) = 2

;[State UnTarID]
;type = VarSet
;trigger1 = !numtarget
;trigger2 = numtarget
;trigger2 = target,ishelper
;var(32) = 0
;ignorehitpause = 1
;[State TarID]
;type = VarSet
;trigger1 = numtarget
;trigger1 = !target,ishelper
;var(32) = target,ID
;ignorehitpause = 1
[State P2Soundcode nope]
type = VarSet
trigger1 = 1
v = 33
value = 0
ignorehitpause = 1
[State P2Soundcode WHAM]
type = VarSet
trigger1 = (numtarget)
trigger1 = (target,stateno = 227)
trigger1 = (target,time = 1)
trigger1 = (target,movetype = H)
v = 33
value = 1
ignorehitpause = 1

[State GHAARGH]
type = PlaySnd
trigger1 = anim = 170
trigger1 = animelem = 2
trigger1 = stateno != 170
value = S11,3
channel = 0

[State 0, VarSet]
type = VarSet
triggerall = var(47) = 0
trigger1 = roundstate = 4
trigger1 = win
trigger2 = enemynear,teammode = turns
var(47) = 1

[State Limiter]
type = VarSet
trigger1 = stateno = 40
trigger2 = statetype = A
trigger2 = movecontact
trigger3 = p2stateno = [120,169]
var(8) = 12

[State Limiter]
type = VarAdd
trigger1 = var(8) > 0
var(8) = -1

[State 0, Helper]
type = Helper
trigger1 = roundstate < 2
trigger1 = !numhelper(444)
helpertype = normal
name = "CONFIG"
ID = 444
stateno = 444
pos = 444,444
postype = p1
facing = 1
ownpal = 1
supermovetime = 65535
pausemovetime = 65535
ignorehitpause = 1

[State ANTI-MINDGAME-GUARD]
type = VarAdd
triggerall = var(50) < 120
trigger1 = p2movetype = A
trigger1 = stateno = [120,169]
var(50) = 1
ignorehitpause = 1
[State ANTI-MINDGAME-GUARD]
type = VarSet
triggerall = var(50) > 0
trigger1 = stateno = [150,155]
trigger1 = time = 1
var(50) = ceil(var(50)*0.8)
ignorehitpause = 1
[State ANTI-MINDGAME-GUARD]
type = VarAdd
triggerall = var(50) > 0
triggerall = (gametime%3)=0
trigger1 = p2movetype != A
trigger2 = stateno != [120,169]
var(50) = -1
ignorehitpause = 1
[State ANTI-MINDGAME-TH]
type = VarSet
trigger1 = var(55)
var(51) = (enemynear,HitDefAttr = SCA,AT) || (var(50) > 20) || ((abs(enemynear,animtime) <= enemynear,movecontact )) || (statetype=A)
ignorehitpause = 1

[State counter]
type = VarSet
trigger1 = movehit != 1
trigger2 = movetype = H
trigger3 = stateno = [1000,1019]
var(18) = 0
ignorehitpause = 1
[State counter]
type = VarAdd
trigger1 = movehit = 1
trigger1 = movetype != H
trigger1 = stateno != [1000,1019]
var(18) = 1
ignorehitpause = 1
[State 0, BGPalFX]
type = BGPalFX
trigger1 = var(19)
trigger1 = var(18) = 1
time = 3
mul = 128,0,0
color = 200
ignorehitpause = 1
[State BONKIN' ON DAT ONE]
type = Helper
triggerall = stateno != [800,899]
triggerall = var(19)
triggerall = var(18) = 1
trigger1 = random < (1000*fvar(30))
trigger2 = command = "holdstart"
trigger3 = enemynear, command = "holdstart"
helpertype = normal
name = "BONK"
ID = 995
stateno = 995
pos = 0,0
postype = left
ownpal = 1
supermovetime = 65535
pausemovetime = 65535
ignorehitpause = 1
[State counter]
type = VarSet
triggerall = movehit != 1
trigger1 = p2movetype != A
trigger1 = (enemynear, time) >= 1
trigger1 = (gametime%2)=0
var(19) = 0
ignorehitpause = 1
[State counter]
type = VarSet
triggerall = p2movetype = A
trigger1 = (enemynear, time) >= 1
trigger2 = (gametime%2)=0
var(19) = 1
ignorehitpause = 1


[State Ouch]
type = PlaySnd
triggerall = alive
trigger1 = gethitvar(animtype) = 0
trigger1 = stateno = 5000 || stateno = 5010 || stateno = 5020 || stateno = 5070
trigger1 = time = 0
value = S5000,0+random%3
channel = 0
ignorehitpause = 1
[State OW]
type = PlaySnd
triggerall = alive
trigger1 = gethitvar(animtype) = 1
trigger1 = stateno = 5000 || stateno = 5010 || stateno = 5020 || stateno = 5070
trigger1 = time = 0
value = S5000,3+random%3
channel = 0
ignorehitpause = 1
[State AARGH]
type = PlaySnd
triggerall = alive
trigger1 = gethitvar(animtype) >= 2
trigger1 = stateno = 5000 || stateno = 5010 || stateno = 5020 || stateno = 5070
trigger1 = time = 0
value = S5000,6+random%4
channel = 0
ignorehitpause = 1

;[State LTrack]
;type = VarSet
;trigger1 = 1
;var(30) = life

[State StepSounds]
type = PlaySnd
trigger1 = anim = 20 || anim = 21
trigger1 = animelem = 4 || animelem = 10
trigger2 = anim = 100
trigger2 = animelem = 5 || animelem = 9
trigger3 = anim = 40
trigger3 = animtime = 0
trigger4 = stateno = 52 || stateno = 106
trigger4 = time = 1
trigger5 = anim = 240 || anim = 250
trigger5 = animelem = 11
value = S0,9+random%4

[State 0, Helper]
type = Helper
trigger1 = !numhelper(179)
helpertype = normal
name = "Seg's Misc Stuff"
ID = 179
stateno = 179
pos = 0,0
postype = p1
ownpal = 1
supermovetime = 65535
pausemovetime = 65535
ignorehitpause = 1

[State 0, ]
type = VarSet
trigger1 = p2movetype != H
trigger2 = p2stateno = 5120
var(25) = 0
ignorehitpause = 1
[State Prevent the prorator from going too low]
type = VarSet
trigger1 = fvar(13) < 0.15
fvar(13) = 0.15
ignorehitpause = 1
[State Prorator Reset]
type = VarSet
trigger1 = !numenemy
trigger2 = p2movetype != H || (!enemynear,gethitvar(hitcount))
trigger2 = !movehit || movereversed
trigger3 = p2stateno = 5120
fvar(13) = 1
ignorehitpause = 1
[State 0, AttackMulSet]
type = AttackMulSet
trigger1 = 1
time = 2
;value = ifelse(p2movetype!=H,ifelse(var(20)=1,1.25,1),1 - ifelse(fvar(15)>.75,.75,fvar(15)))
value = ( ifelse((stateno=[3000,3900]), 0.25+(fvar(13)*0.75) ,fvar(13))  )
ignorehitpause = 1


; Within StateDef -2, none of your own AI-related code should be placed
; above these next two controllers.

[State -2, StopAI]
type = VarSet
triggerall = var(58) > 0 && !IsHelper
trigger1 = RoundState != 2
trigger2 = !Alive
var(58) = -2
IgnoreHitPause = 1

; This controller is optional.  It allows you treat the AI flag as a boolean
; value rather than an integer value, letting you trigger your AI directives
; with "var(0)" instead of "var(58)>0", and letting you make moves usable only
; by humans by using "!var(0)" instead of "var(58)<1", thus slightly improving
; the size and efficiency of your code.
; Another benefit is that it makes it much easier for users to disable your AI,
; if they so choose.
[State -2, Simplifier]
type = VarSet
triggerall = !IsHelper
;trigger1 = var(58) = 1
;trigger2 = var(55):=0
trigger1 = 1
var(55) = ifelse(roundstate<=2,ailevel,0)	; Another option is to replace 1 with something like MatchNo, if
		; you want to design your AI to have varying levels of difficulty.
IgnoreHitPause = 1

[State -2, DTC]
type = DisplayToClipboard
trigger1 = 1
text = "var(58) = %d, var(47) = %d, movecontact = %d, dr = %d"
params = var(58), var(47), movecontact, var(23)
IgnoreHitPause = 1

[State -2, ATC]
type = AppendToClipboard
trigger1 = 1
text = "\nTactic = %d, var(51) = %d, var(49) = %d"
params = var(54), var(51), var(49)
IgnoreHitPause = 1


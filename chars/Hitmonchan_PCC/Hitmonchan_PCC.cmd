[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1


;-| Super Motions |--------------------------------------------------------

[Command]
name = "HCF_y"
command = ~B, DB, $D, DF, F, y
time = 20

[Command]
name = "HCF_y"
command = ~B, $D, F, y
time = 20

[Command]
name = "HCB_y"
command = ~F, DF, $D, DB, B, y
time = 20

[Command]
name = "HCB_y"
command = ~F, $D, B, y
time = 20

[Command]
name = "DP_y"
command = ~F, $D, DF, y
time = 20

[Command]
name = "DP_y"
command = ~F, $D, F, y
time = 20

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = x+y
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "F"
command = /F
time = 1

[Command]
name = "B"
command = /B
time = 1

[Command]
name = "start"
command = s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd";Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback";Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown";Required (do not remove)
command = /$D
time = 1


[Statedef -1]

;---------------------------------------------------------------------------
;Screwdriver Blow
[State -1, Screwdriver Blow]
type = ChangeState
value = 1300
triggerall = !var(59)
triggerall = command = "HCF_y"
triggerall = power >= 2000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 1105 && movecontact
trigger5 = stateno = 1205 && movecontact

;---------------------------------------------------------------------------
;Fire Punch
[State -1, Fire Punch]
type = ChangeState
value = 1400
triggerall = !var(59)
triggerall = command = "DP_y"
triggerall = power >= 1000
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact && power <= 2000

;---------------------------------------------------------------------------
;Ice Punch
[State -1, Ice Punch]
type = ChangeState
value = 1500
triggerall = !var(59)
triggerall = command = "HCB_y"
triggerall = power >= 1000
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 220 && movecontact

;---------------------------------------------------------------------------
;Thunder Punch
[State -1, Thunder Punch]
type = ChangeState
value = 1600
triggerall = !var(59)
triggerall = stateno = 1100
triggerall = power >= 1000
triggerall = command = "y"
trigger1 = animelemtime(2) >= 0
trigger1 = command = "holdfwd"
trigger2 = animelemtime(2) >= 0
trigger2 = command = "F"

;===========================================================================

;---------------------------------------------------------------------------
;Jawbuster
[State -1, Jawbuster]
type = ChangeState
value = 1050
triggerall = !var(59)
triggerall = command = "holdfwd"
triggerall = command = "y"
triggerall = command != "holddown"
triggerall = command != "HCF_y"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 215 && movecontact
trigger4 = stateno = 1500 && animelemtime(5) > 0

;---------------------------------------------------------------------------
;Showboater
[State -1, Showboater]
type = ChangeState
value = 1000
triggerall = !var(59)
triggerall = command = "y"
triggerall = statetype = S
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command != "holdback"
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 215 && movecontact
trigger4 = stateno = 1500 && animelemtime(5) > 0

;---------------------------------------------------------------------------
;Backpedal Blow
[State -1, Backpedal Blow]
type = ChangeState
value = 1100
triggerall = !var(59)
triggerall = command = "holddown"
triggerall = command = "y"
triggerall = command != "holdfwd"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 215 && movecontact
trigger4 = stateno = 1500 && animelemtime(5) > 0

;---------------------------------------------------------------------------
;Tauros Rush
[State -1, Tauros Rush]
type = ChangeState
value = 1200
triggerall = !var(59)
triggerall = command = "y"
triggerall = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600 && movecontact

;---------------------------------------------------------------------------
;Guard Burst
[State -1, Guard Burst]
type = ChangeState
value = 950
triggerall = !var(59)
triggerall = command = "a"
triggerall = power >= 1000
trigger1 = (stateno = 150)
trigger2 = (stateno = 152)

;---------------------------------------------------------------------------
;Parry
[State -1, Parry]
type = ChangeState
value = 900
triggerall = !var(59)
triggerall = command = "z"
triggerall = statetype = S
triggerall = command != "holdfwd"
triggerall = command != "holddown"
triggerall = command != "holdback"
trigger1 = ctrl

;===========================================================================
;---------------------------------------------------------------------------
;Hop Fwd
[State -1, Hop Fwd]
type = ChangeState
value = 100
triggerall = !var(59)
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Hop Back
[State -1, Hop Back]
type = ChangeState
value = 105
triggerall = !var(59)
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;getup_roll
[State -1, getup_roll]
type = ChangeState
value = 125
triggerall = !var(59)
trigger1 = command = "holdback"
trigger1 = p2dist x > 0
trigger1 = stateno = 5110
trigger1 = time >= 8 && time <= 12
trigger2 = command = "holdfwd"
trigger2 = p2dist x < 0
trigger2 = stateno = 5110
trigger2 = time >= 8 && time <= 12

;---------------------------------------------------------------------------
;Forward Throw
[State -1, Forward Throw]
type = ChangeState
value = 800
triggerall = !var(59)
triggerall = command = "z"
triggerall = command = "holdfwd"
triggerall = statetype = S
triggerall = p2bodydist X <= 150
trigger1 = ctrl

;---------------------------------------------------------------------------
;Backward Throw
[State -1, Backward Throw]
type = ChangeState
value = 830
triggerall = !var(59)
triggerall = command = "z"
triggerall = command = "holdback"
triggerall = statetype = S
triggerall = p2bodydist X <= 150
trigger1 = ctrl


;===========================================================================
;---------------------------------------------------------------------------
;Forward Punch
[State -1, Forward Punch]
type = ChangeState
value = 210
triggerall = !var(59)
triggerall = command = "x"
triggerall = command = "holdfwd"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact

;---------------------------------------------------------------------------
;Back Punch
[State -1, Back Punch]
type = ChangeState
value = 215
triggerall = !var(59)
triggerall = command = "x"
triggerall = command = "holdback"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact

;---------------------------------------------------------------------------
;Back Punch Followup
[State -1, Back Punch Followup]
type = ChangeState
value = 220
triggerall = !var(59)
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = stateno = 215 && animelemtime(5) >=0
trigger2 = stateno = 215 && movecontact

;---------------------------------------------------------------------------
;Stand Punch
[State -1, Stand Punch]
type = ChangeState
value = 200
triggerall = !var(59)
triggerall = command = "x"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 200 && animelemtime(2) > 0
trigger4 = stateno = 1000
trigger4 = time <= 27

;---------------------------------------------------------------------------
;Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 410
triggerall = !var(59)
triggerall = command = "x"
triggerall = command = "holddown"
triggerall = command = "holdfwd"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
;Crouching Punch
[State -1, Crouching Punch]
type = ChangeState
value = 400
triggerall = !var(59)
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl

;---------------------------------------------------------------------------
;Jump Upper Punch
[State -1, Jump Upper Punch]
type = ChangeState
value = 610
triggerall = !var(59)
triggerall = command = "x"
triggerall = command = "holdup"
trigger1 = statetype = A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Jump Punch
[State -1, Jump Punch]
type = ChangeState
value = 600
triggerall = !var(59)
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl











;---------------------------------------------------------------------------
;                                   AI
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
[state -1]
type = varset
var(59) = 1
trigger1 = AILevel
ignorehitpause = 1

[state -1]
type = varset
var(59) = 0
trigger1 = !AILevel
ignorehitpause = 1

[State -1, AI DMM-like Guarding System]
type=helper
trigger1=!NumHelper(9742)
trigger1=roundstate=2
trigger1=alive&&!ishelper
trigger1=var(59)
helpertype=normal
name="AI Guarding Helper"
stateno=9742
ID=9742
pos=9999,9999
keyctrl=0
supermovetime = 2147483647
pausemovetime = 2147483647
ignorehitpause = 1

[State -1, Disable Default Guarding]
type = AssertSpecial
trigger1 = var(59) = 1 && !ishelper && alive && RoundState = 2
flag = NoStandGuard
flag2 = NoCrouchGuard
flag3 = NoAirGuard
ignorehitpause = 1

[State -1, Disable Default Walking]
type = AssertSpecial
trigger1 = var(59) = 1 && !ishelper && alive && RoundState = 2
flag = NoWalk
ignorehitpause = 1

[State -1, DMM Guarding Check (OFF)]
type = VarSet
triggerall = var(59) && numenemy
triggerall = numhelper(9742)
trigger1 = enemynear(!enemynear,alive), statetype != A
trigger1 = enemynear(!enemynear,alive), stateno != helper(9742),var(59) || enemynear(!enemynear,alive), stateno = 0
var(33) = 0
ignorehitpause = 1

[State -1, DMM Guarding Check (ON)]
type = VarSet
triggerall = var(59) && numenemy
trigger1 = enemynear(!enemynear,alive), statetype = A
trigger2 = numhelper(9742)
trigger2 = enemynear(!enemynear,alive), stateno != 0
trigger2 = enemynear(!enemynear,alive), stateno = helper(9742),var(59)
var(33) = 1
ignorehitpause = 1
;---------------------------------------------------------------------------
;Parry
[State -1, Parry]
type = ChangeState
value = 900
triggerall = var(59)=1 && RoundState = 2
triggerall = statetype != A
trigger1 = ctrl || stateno = [120,140]
trigger1 = P2BodyDist X < 50
trigger1 = P2MoveType = A && P2StateType != L
[State -1, AI Guard]
type = ChangeState
value = 120
ctrl = 0
triggerall = var(59) && !ishelper && alive && roundstate < 3
triggerall = ctrl || (stateno = [21,22]) || stateno = 100
triggerall = stateno != 195 && stateno != [120,155]
triggerall = !(enemynear(!enemynear,alive),hitdefattr = SCA,AT)
trigger1 = inguarddist
trigger2 = inguarddist
trigger2 = enemynear,movetype = A
trigger3 = p2movetype = A
trigger3 = inguarddist
;Screwdriver Blow
[State -1, Screwdriver Blow]
type = ChangeState
value = 1300
triggerall = var(59)=1 && RoundState = 2
triggerall = power >= 2000
triggerall = P2Statetype != L
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = P2BodyDist X > 80
trigger1 = P2StateType != A
trigger2 = stateno = 220 && movehit = 1
trigger3 = stateno = 400 && movehit = 1
trigger4 = stateno = 1105 && movehit = 1
trigger5 = stateno = 1205 && movehit = 1
triggerall = enemynear,movetype != A
;---------------------------------------------------------------------------
;Fire Punch
[State -1, Fire Punch]
type = ChangeState
value = 1400
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
triggerall = power >= 1000
trigger1 = ctrl
trigger1 = P2BodyDist X < 100
trigger1 = p2movetype != H
trigger1 = Random < -P2BodyDist Y
trigger2 = stateno = 220 && movehit = 1
;---------------------------------------------------------------------------
;Ice Punch
[State -1, Ice Punch]
type = ChangeState
value = 1500
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
triggerall = power >= 1000
triggerall = statetype != A
trigger1 = ctrl
trigger1 = (P2BodyDist X = [40,200])
trigger1 = P2StateType = S || P2StateType = C
trigger1 = !(Random%10)
trigger2 = stateno = 220 && movehit = 1 && power>=2000

;---------------------------------------------------------------------------
;Thunder Punch
[State -1, Thunder Punch]
type = ChangeState
value = 1600
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
triggerall = statetype != A
triggerall = power >= 1000
trigger1 = stateno = 1100
trigger1 = animelemtime(2) >= 0
trigger1 = random>700
trigger2 = ctrl
trigger2 = P2BodyDist X > 80
trigger2 = random>700
trigger2 = enemynear,movetype != A
trigger2 = enemynear,statetype != A
;===========================================================================

;---------------------------------------------------------------------------
;Jawbuster

[State 0, VarSet]
type = VarSet
trigger1 = stateno = 1050 && movehit
var(51) = 1
[State 0, VarSet]
type = VarSet
trigger1 = enemynear,stateno = 5120
var(51) = 0
[State -1, Jawbuster]
type = ChangeState
value = ifelse(power>=1000,1400,1050)
triggerall = var(59)=1 && RoundState = 2
triggerall = enemynear,Statetype != L
triggerall = !var(51)
triggerall = statetype != A
triggerall = enemynear,stateno != [800,852]
trigger1 = ctrl
trigger1 = P2BodyDist X < 100 && P2BodyDist Y < -20
trigger2 = P2BodyDist X < 100 && ctrl
trigger2 = P2BodyDist X > 40 && P2BodyDist Y < -20
trigger2 = (enemynear(!enemynear,alive),stateno != [0,199]) && enemynear(!enemynear,alive),ctrl = 0 && enemynear(!enemynear,alive),animtime <= -4 && enemynear(!enemynear,alive),movetype != H
;---------------------------------------------------------------------------
;Showboater
[State -1, Showboater]
type = null
value = 1000
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
triggerall = statetype != A
trigger1 = ctrl
trigger1 = (P2BodyDist X = [80,160])
trigger1 = P2StateType != L 
trigger1 = random>800

;---------------------------------------------------------------------------
;Backpedal Blow
[State -1, Backpedal Blow]
type = ChangeState
value = 1100
triggerall = var(59)=1 && RoundState = 2
triggerall = statetype != A
triggerall = P2Statetype != L
trigger1 = ctrl
trigger1 = (P2BodyDist X = [80,140])
trigger1 = P2StateType = S || P2StateType = C
trigger1 = !(Random%5)
trigger2 = stateno = 215 && moveguarded
trigger3 = stateno = 1500 && animelemtime(5) > 0

;---------------------------------------------------------------------------
;Tauros Rush
[State -1, Tauros Rush]
type = ChangeState
value = 1200
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
triggerall = statetype = A
trigger1 = enemynear,numproj = 0
trigger1 = ctrl
trigger1 = P2BodyDist X > 30 && P2BodyDist Y > 0
trigger1 = enemynear,statetype != A
trigger2 = stateno = 600 && movecontact

;---------------------------------------------------------------------------
;Guard Burst
[State -1, Guard Burst]
type = ChangeState
value = 950
triggerall = var(59)=1 && RoundState = 2
triggerall = power >= 2000
trigger1 = (stateno = 150) || (stateno = 152)
trigger1 = BackEdgeDist < 20

;---------------------------------------------------------------------------
;Cancel Back
[State -1, Cancel Back]
type = ChangeState
value = 162
triggerall = !var(59)
triggerall = command = "z"
triggerall = command = "holdback"
triggerall = power >= 2000
trigger1 = stateno = 400 && movecontact
trigger2 = stateno = 1050 && movecontact
trigger2 = statetype = S
trigger3 = stateno = 1205 && movecontact
trigger4 = stateno = 1210
trigger5 = stateno = 1400 && movecontact
trigger5 = statetype = S

;---------------------------------------------------------------------------
;Cancel
[State -1, Cancel]
type = ChangeState
value = 160
triggerall = !var(59)
triggerall = command = "z"
triggerall = command != "holdback"
triggerall = power >= 2000
trigger1 = stateno = 400 && movecontact
trigger2 = stateno = 1050 && movecontact
trigger2 = statetype = S
trigger3 = stateno = 1205 && movecontact
trigger4 = stateno = 1210
trigger5 = stateno = 1400 && movecontact
trigger5 = statetype = S

;---------------------------------------------------------------------------
;Cancel
[State -1, Cancel]
type = ChangeState
value = 160
triggerall = var(59)
triggerall = power >= 2000
trigger1 = stateno = 400 && movecontact
trigger2 = stateno = 1050 && movecontact
trigger2 = statetype = S
trigger3 = stateno = 1205 && movecontact
trigger4 = stateno = 1210
trigger5 = stateno = 1400 && movecontact
trigger5 = statetype = S

;===========================================================================
;---------------------------------------------------------------------------
;Guard
[State -1, Guard]
type = ChangeState
value = 120
triggerall = var(59)=1
trigger1 = InGuardDist
trigger1 = ctrl

;---------------------------------------------------------------------------
;getup_roll
[State -1, getup_roll]
type = ChangeState
value = 125
triggerall = var(59)=1 && RoundState = 2
trigger1 = p2dist x > 0
trigger1 = stateno = 5110
trigger1 = time >= 8 && time <= 12
trigger1 = !(Random%4)

;---------------------------------------------------------------------------
;Forward Throw
[State -1, 5X]
type = ChangeState
value = 800 + 30*(!(Random%4) || BackEdgeDist < 50)
triggerall = var(59) = 1 && !ishelper && alive && roundstate = 2
triggerall = statetype != A && enemynear(!enemynear,alive),stateno != [5050,5120]
triggerall = prevstateno != 5120
triggerall = ctrl
triggerall = P2Dist Y = [0,50]
triggerall = enemynear,vel y >= 0
triggerall = stateno != 102
triggerall = p2statetype != A
triggerall = enemynear(!enemynear,alive),movetype != H
triggerall = enemynear(!enemynear,alive),statetype != L
triggerall = p2bodydist X < 40 || prevstateno = 200 && p2bodydist X < 50
triggerall = prevstateno != 160
trigger1 = (!inguarddist || facing = enemynear(!enemynear,alive), facing)
trigger1 = enemynear(!enemynear,alive),movetype != A
;---------------------------------------------------------------------------
;Hop Back
[State -1, Hop Back]
type = null
value = 105
triggerall = var(59)=1 && RoundState = 2
trigger1 = P2BodyDist X < 80
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = P2StateType = L
trigger1 = random > 800

;---------------------------------------------------------------------------
;Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 410
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
trigger1 = statetype != A
trigger1 = ctrl &&  Random >= 100
trigger1 = P2BodyDist X = [100,150]
trigger1 = P2StateType = S || P2StateType = C

[State -1, 5X]
type = ChangeState
value = 410
triggerall = var(59) = 1 && !ishelper && alive && roundstate = 2
triggerall = statetype != A && enemynear(!enemynear,alive),statetype != L && enemynear(!enemynear,alive),stateno != [5200,5210]
triggerall = enemynear(!enemynear,alive),prevstateno != 5120
triggerall = P2Dist X >= 0 && P2BodyDist X = [100,150]
triggerall = P2Dist Y = [-40,20]
triggerall = enemynear(!enemynear,alive),vel y >= 0
triggerall = ctrl || (stateno = [21,22]) || stateno = 100 || stateno = [120,140]
trigger1 = enemynear(!enemynear,alive),movetype != H
trigger1 = (!inguarddist || facing = enemynear(!enemynear,alive), facing)
;===========================================================================
;---------------------------------------------------------------------------
;Stand Punch

[State 0, VarSet]
type = VarAdd
trigger1 = stateno = 200 && movecontact
var(30) = 1
[State 0, VarSet]
type = VarSet
trigger1 = stateno != 200
var(30) = 0
persistent = 0
[State -1, Stand Punch]
type = ChangeState
value = 200
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
trigger1 = stateno = 200 && movecontact && var(30) <= 2
trigger2 = stateno = 1000
trigger2 = time <= 27
trigger2 = P2BodyDist X < 40
[State -1, 5X]
type = ChangeState
value = 200
triggerall = var(59) = 1 && !ishelper && alive && roundstate = 2
triggerall = statetype != A && enemynear(!enemynear,alive),statetype != L && enemynear(!enemynear,alive),stateno != [5200,5210]
triggerall = enemynear(!enemynear,alive),prevstateno != 5120
triggerall = P2Dist X >= 0 && p2bodydist x <= 70
triggerall = P2Dist Y = [-40,20]
triggerall = enemynear(!enemynear,alive),vel y >= 0
triggerall = ctrl || (stateno = [21,22]) || stateno = 100 || stateno = [120,140]
trigger1 = (!inguarddist || facing = enemynear(!enemynear,alive), facing)
trigger2 = (enemynear(!enemynear,alive),stateno != [0,199]) && enemynear(!enemynear,alive),ctrl = 0 && enemynear(!enemynear,alive),animtime <= -4 && enemynear(!enemynear,alive),movetype != H
trigger3 = !enemynear(!enemynear,alive),hitfall
trigger3 = enemynear(!enemynear,alive),gethitvar(hittime) >= 3
trigger4 = prevstateno = [810,850]
trigger5 = prevstateno = 160
;---------------------------------------------------------------------------
;Forward Punch
[State -1, Forward Punch]
type = ChangeState
value = 210
triggerall = var(59)=1 && RoundState = 2
triggerall = var(30) >= 2
trigger1 = stateno = 200 && movecontact
trigger1 = P2BodyDist X > 60

;---------------------------------------------------------------------------
;Back Punch
[State -1, Back Punch]
type = ChangeState
value = 215
triggerall = var(59)=1 && RoundState = 2
triggerall = var(30) >= 2
trigger1 = stateno = 200 && movecontact

;---------------------------------------------------------------------------
;Back Punch Followup
[State -1, Back Punch Followup]
type = ChangeState
value = 220
triggerall = var(59)=1 && RoundState = 2
trigger1 = stateno = 215 && movecontact && power>=1000

[State -1, Jawbuster]
type = ChangeState
value = 1050
triggerall = var(59)=1 && RoundState = 2
triggerall = enemynear,Statetype != L
triggerall = statetype != A
triggerall = power<=1000
triggerall = enemynear,stateno != [800,852]
trigger1 = stateno = 215 && movecontact
trigger2 = stateno = 1500 && animelemtime(5) > 0
trigger2 = enemynear,movetype = H
;---------------------------------------------------------------------------
;Crouching Punch
[State -1, Crouching Punch]
type = null
value = 400
triggerall = var(59)=1 && RoundState = 2
triggerall = P2Statetype != L
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = P2BodyDist X = [80,150]

;---------------------------------------------------------------------------
;Jump Upper Punch
[State -1, Jump Upper Punch]
type = ChangeState
value = 610
triggerall = var(59)=1 && RoundState = 2
trigger1 = statetype = A
trigger1 = ctrl && Random%2
trigger1 = P2BodyDist X < 60 && P2BodyDist Y < -20

;---------------------------------------------------------------------------
;Jump Punch
[State -1, Jump Punch]
type = ChangeState
value = 600
triggerall = var(59)=1 && RoundState = 2
trigger1 = statetype = A
trigger1 = ctrl && Random%2
trigger1 = P2BodyDist X < 30 && P2BodyDist Y > -50

;---------------------------------------------------------------------------
;Hop Fwd
[State -1, Hop Fwd]
type = ChangeState
value = 100
triggerall = var(59)=1 && RoundState = 2
trigger1 = P2BodyDist X > 80
trigger1 = statetype != A
trigger1 = ctrl



[State 0, DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "Dist X=%d,Dist Y=%d"
params = P2BodyDist X, P2BodyDist Y
;ignorehitpause = 
;persistent = 

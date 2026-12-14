

;-| Button Remapping |-----------------------------------------------------
; This section lets you remap the player's buttons (to easily change the
; button configuration). The format is:
;   old_button = new_button
; If new_button is left blank, the button cannot be pressed.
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
command.time = 15
command.buffer.time = 1

;-| Super Motions |--------------------------------------------------------

[Command]
name = "upper_xy"
command = ~F, D, DF, x+y
time = 45
buffer.time = 10

[Command]
name = "upper_xy"
command = ~F, D, DF, x+z
time = 45
buffer.time = 10

[Command]
name = "upper_xy"
command = ~F, D, DF, z+y
time = 45
buffer.time = 10

[Command]
name = "QCF_xy"
command = ~D, DF, F, x+y
time = 45
buffer.time = 10

[Command]
name = "QCF_xy"
command = ~D, DF, F, x+z
time = 45
buffer.time = 10

[Command]
name = "QCF_xy"
command = ~D, DF, F, z+y
time = 45
buffer.time = 10

[Command]
name = "QCB_xy"
command = ~D, DB, B, x+y
time = 45
buffer.time = 10

[Command]
name = "QCB_xy"
command = ~D, DB, B, x+z
time = 45
buffer.time = 10

[Command]
name = "QCB_xy"
command = ~D, DB, B, z+y
time = 45
buffer.time = 10

[Command]
name = "QCF_ab"
command = ~D, DF, F, a+b
time = 45
buffer.time = 10

[Command]
name = "QCF_ab"
command = ~D, DF, F, a+c
time = 45
buffer.time = 10

[Command]
name = "QCF_ab"
command = ~D, DF, F, c+b
time = 45
buffer.time = 10

[Command]
name = "itemS"
command = ~D,D,x+y
time = 45
buffer.time = 10

[Command]
name = "itemS"
command = ~D,D,z+y
time = 45
buffer.time = 10

[Command]
name = "itemS"
command = ~D,D,x+z
time = 45
buffer.time = 10

;-| Special Motions |------------------------------------------------------

[Command]
name = "item"
command = ~D,D,x
buffer.time = 10

[Command]
name = "item"
command = ~D,D,y
buffer.time = 10

[Command]
name = "item"
command = ~D,D,z
buffer.time = 10

[Command]
name = "upper_x"
command = ~F, D, DF, x
buffer.time = 10

[Command]
name = "upper_y"
command = ~F, D, DF, y
buffer.time = 10

[Command]
name = "upper_z"
command = ~F, D, DF, z
buffer.time = 10

[Command]
name = "QCF_x"
command = ~D, DF, F, x
buffer.time = 10

[Command]
name = "QCF_y"
command = ~D, DF, F, y
buffer.time = 10

[Command]
name = "QCF_z"
command = ~D, DF, F, z
buffer.time = 10

[Command]
name = "QCB_x"
command = ~D, DB, B, x
buffer.time = 10

[Command]
name = "QCB_y"
command = ~D, DB, B, y
buffer.time = 10

[Command]
name = "QCF_a"
command = ~D, DF, F, a
buffer.time = 10

[Command]
name = "QCF_b"
command = ~D, DF, F, b
buffer.time = 10

[Command]
name = "QCF_c"
command = ~D, DF, F, c
buffer.time = 10

[Command]
name = "FF_ab"
command = F, F, a+b
buffer.time = 10

[Command]
name = "FF_a"
command = F, F, a
buffer.time = 10

[Command]
name = "FF_b"
command = F, F, b
buffer.time = 10

[Command]
name = "lighta"
command = ~D,DB,B,a
buffer.time = 10

[Command]
name = "lightb"
command = ~D,DB,B,b
buffer.time = 10

[Command]
name = "lightc"
command = ~D,DB,B,c
buffer.time = 10

;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 15

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 15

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
name = "s"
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

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holda";Required (do not remove)
command = /a
time = 1

[Command]
name = "holdb";Required (do not remove)
command = /b
time = 1

[Command]
name = "holdc" ;Required (do not remove)
command = /c
time = 1

[Command]
name = "holdx";Required (do not remove)
command = /x
time = 1

[Command]
name = "holdx" ;Required (do not remove)
command = /x
time = 1

[Command]
name = "holdz";Required (do not remove)
command = /z
time = 1

;-| super jump |-----------------------------------------------------------
[Command]
name = "du"
command =  $D, $U
time = 8

[command]
name = "abc"
command = a+b+c
time = 8

[Command]
name = "xyz"
command = x+y+z
time = 8

[Command]
name = "xyz"
command = y+z+x
time = 8

[Command]
name = "xyz"
command = z+y+x
time = 8
;-| Single Counter Motions |-------------------------------------------

[Command]
name = "Counter"
command = /F, x+a
time = 8

[Command]
name = "Counter"
command = /F, y+b
time = 8

[Command]
name = "Counter"
command = /F, z+c
time = 8
;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.


; Don't remove the following line. It's required by the CMD standard.
[Statedef -1]
;===========================================================================
;Artificial Intelligence
;===========================================================================
;var(59) = AI variable
;var(50) = Difficulty variable

[State -1, AI Neu jump over enemy projectile] ;by Inktrebuchet
type = changestate
value = 40 ;This value is based on default MUGEN common1.cns "Jump Start" state.
triggerall = ailevel
triggerall = ctrl
triggerall = stateno != 40
triggerall = statetype = S || statetype = C
trigger1 = PlayerIDExist(helper(33333333),var(3)) ; enemy projectile exist?
trigger1 = PlayerID(helper(33333333),var(3)), pos y > -100 ; Avoid jumping over projectiles that are to high. 100 = char height
trigger1 = PlayerID(helper(33333333),var(3)), vel x != 0 ; Avoid "Division by Zero" debug overflow.
;distance/speed = time
trigger1 = ceil(((PlayerID(helper(33333333),var(3)), pos x - pos x )* facing) / PlayerID(helper(33333333),var(3)), vel x ) = floor(abs(const(velocity.jump.y)) / const(movement.yaccel))

[State -1, random taunt]
type = changestate
value = 195
triggerall = AiLevel && roundstate =2
triggerall = statetype != A
triggerall = ctrl
triggerall = P2BodyDist X >= 50
triggerall = (random <= 10 * (AIlevel ** 2 / 64.0))
triggerall = life >= p2life+350
trigger1 = p2stateno = 5050
trigger2 = p2stateno = [5100,5101]
trigger3 = p2stateno = 5110 || p2stateno = 5020 || p2stateno = 5030

[State -1, Super Jump]
type = ChangeState
value = 260
triggerall = AiLevel && roundstate =2; Applied if AI is activated
trigger1 = statetype != A ; AI level is based on level 1 - 8 - AiLevel is multipled by 10 meaning at AiLevel = 8 it has a 80% change of this move happening with 80% of the triggers that is activated.
trigger1 = movehit >= 2
trigger1 = stateno = 450 

[State -1,AI run fwd]
type = ChangeState
value = 100
triggerall = AiLevel
triggerall = statetype != A
trigger1 = ctrl
trigger1 = stateno != 100
trigger1 = (random <= 100 * (AIlevel ** 2 / 64.0))
trigger1 = (P2bodydist X >= 110)

[State -1,AI Air Dash]
type = ChangeState
value = 102
triggerall = AiLevel
triggerall = statetype != S
trigger1 = ctrl
trigger1 = stateno != 100
trigger1 = (random <= 100 * (AIlevel ** 2 / 64.0))
trigger1 = (P2bodydist X >= 110)

; Roll backward
[State -1, Roll back]
type = ChangeState
value = 105
triggerall = AiLevel&& roundstate =2
triggerall = StateNo != 105
triggerall = StateType = S || StateType = C
trigger1 = ctrl
trigger1 = P2BodyDist X <= 10
trigger1 = (random <= 80 * (AIlevel ** 2 / 64.0))

[State -1, AI Throw]
type = ChangeState
value = 800
triggerall = AiLevel && roundstate =2
triggerall = statetype != A
triggerall = p2statetype != A && p2statetype != L && p2movetype != H
trigger1 = ctrl && random < (100 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist X < 3

[State -1: Alpha Counter]
type = ChangeState
value = 910
triggerall = AiLevel
triggerall = power >= 1000
trigger1 = statetype = S || statetype = C
trigger1 = (stateno = [150,155]) && (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = (p2bodydist x=[0,80]) && !(enemy,ctrl) && (p2bodydist y=[-20,5])

;===========================================================================

;Recover
[State -1]
type = ChangeState
value = 5210
triggerall = canrecover = 1 && roundstate =2
triggerall = AiLevel
triggerall = (random <= 499 * (AIlevel ** 2 / 64.0))
triggerall = alive
triggerall = time > 20
trigger1 = stateno = 5050

[State -1: Recovery Roll]
type = ChangeState
triggerall = Alive && Life > 0
triggerall = (StateNo = [5100, 5110]) && prevstateno !=3010
triggerall = Pos Y >= -5
triggerall = time > 10
triggerall = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = AiLevel
value = 895

[State -1]
Type=Changestate
Triggerall= inguarddist
Triggerall= AiLevel
Triggerall= ctrl
Trigger1 = (random <= 799 * (AIlevel ** 2 / 64.0))
value=120
 
[State -1] 
Type=Assertspecial
Triggerall= StateNo!=[120,160]
Trigger1= AiLevel
flag= noairguard
flag2= nocrouchguard
flag3= nostandguard

; Stand Still--If you win, STOP MOVING!!!
[State -1]
type = ChangeState
value = 0
triggerall = AiLevel
triggerall = roundstate = 3
trigger1 = statetype != A
trigger1 = ctrl

;===========================================================================
; AI Guard
;===========================================================================

;---------------------------------------------------------------------------
;AI Guard (Standing)
[State -1, AI Guard (Standing)]
type = ChangeState
value = 130
triggerall = AiLevel
triggerall = roundstate =2
triggerall = enemy,NumProj = 1
triggerall = (ctrl && statetype != A) || (stateno = 100) || (stateno = 105)
triggerall = p2statetype != C
triggerall = (random <= 799 * (AIlevel ** 2 / 64.0))
trigger1 =Enemynear,statetype = A && Enemynear,movetype = A
trigger1 = inguarddist

;---------------------------------------------------------------------------
;AI Guard (Crouching)
[State -1, AI Guard (Crouching)]
type = ChangeState
value = 131
triggerall = AiLevel
triggerall = roundstate =2
triggerall = enemy,NumProj = 1
triggerall = (ctrl && statetype != A) || (stateno = 100) || (stateno = 105)
triggerall = p2statetype = C
triggerall = (random <= 799 * (AIlevel ** 2 / 64.0))
trigger1 =Enemynear,statetype = A && Enemynear,movetype = A
trigger1 = inguarddist

;---------------------------------------------------------------------------
;AI Guard (Air)
[State -1, AI Guard (Air)]
type = ChangeState
value = 132
triggerall = AiLevel
triggerall = roundstate =2
triggerall = enemy,NumProj = 1
triggerall = statetype = A
triggerall = (random <= 799 * (AIlevel ** 2 / 64.0))
triggerall = ctrl
trigger1 = inguarddist
trigger1 =Enemynear,statetype = A && Enemynear,movetype = A

;---------------------------------------------------------------------------
;AI Guard Push (Air)
[State -1, Guard Push (Air)]
type = ChangeState
value = 570
triggerall = AiLevel
triggerall = roundstate =2
triggerall = stateno = 154
triggerall = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = statetype = A
ignorehitpause = 1

;---------------------------------------------------------------------------
;AI Guard Push (Stand)
[State -1, Guard Push (Stand)]
type = ChangeState
value = 550
triggerall = AiLevel
triggerall = roundstate =2
triggerall = stateno = 150
triggerall = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = statetype = S
ignorehitpause = 1

;---------------------------------------------------------------------------
;AI Guard Push (Crouch)
[State -1, Guard Push (Crouch)]
type = ChangeState
value = 560
triggerall = AiLevel
triggerall = roundstate =2
triggerall = stateno = 152
triggerall = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = statetype = C
ignorehitpause = 1

;==============================|-AI Combos-|============================================

;COMBO 1

;AI Standing Light Punch
[State -1,1]
type = ChangeState
value = 200
triggerall = AiLevel 
triggerall = statetype = S 
triggerall = ctrl && roundstate =2
trigger1 = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist X <= 20

[State -1,3]
type = ChangeState
value = 210
triggerall = AiLevel 
triggerall = statetype = S && roundstate =2
trigger1 = stateno = 200
trigger1 = movecontact 

[State -1,3]
type = ChangeState
value = 240
triggerall = AiLevel 
triggerall = statetype = S && roundstate =2
trigger1 = stateno = 210
trigger1 = movecontact 

;[State -1,3]
;type = ChangeState
;value = 220
;triggerall = AiLevel 
;triggerall = statetype = S && roundstate =2
;triggerall = AnimElemTime(6) >= 0
;trigger1 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger1 = stateno = 200
;trigger1 = movecontact
;trigger2 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger2 = stateno = 210
;trigger2 = movecontact
;trigger3 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger3 = stateno = 230
;trigger3 = movecontact
;trigger4 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger4 = stateno = 240
;trigger4 = movecontact
;trigger5 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger5 = stateno = 410
;trigger5 = movecontact
;trigger6 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger6 = stateno = 400
;trigger6 = movecontact
;trigger7 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger7 = stateno = 410
;trigger7 = movecontact
;trigger8 =(random <= 499 * (AIlevel ** 2 / 64.0))
;trigger8 = stateno = 440
;trigger8 = movecontact


[State -1,3]
type = ChangeState
value = 450
triggerall = AiLevel 
triggerall = statetype = S && roundstate =2
trigger1 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = stateno = 210
trigger1 = movehit
trigger2 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 440
trigger2 = movehit
trigger3 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger3 = stateno = 240
trigger3 = movehit
trigger4 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger4 = stateno = 410
trigger4 = movehit
trigger5 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger5 = stateno = 440
trigger5 = movehit

[State -1,3]
type = ChangeState
value = 430
triggerall = AiLevel 
triggerall = statetype = C 
triggerall = ctrl && roundstate =2
trigger1 = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist X <= 20
trigger2 = p2statetype = L
trigger2 = p2bodydist X <= 20

[State -1,3]
type = ChangeState
value = 440
triggerall = AiLevel 
triggerall = statetype = C && roundstate =2
trigger1 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = stateno = 430
trigger1 = movecontact 
trigger2 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 1010
trigger2 = moveguarded

[State -1,3]
type = ChangeState
value = 420
triggerall = AiLevel 
triggerall = statetype = C && roundstate =2
trigger1 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = stateno = 440
trigger1 = movecontact 
trigger2 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger2 = stateno = 1010
trigger2 = moveguarded
trigger3 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger3 = stateno = 1000
trigger3 = movecontact
trigger4 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger4 = stateno = 430
trigger4 = movecontact 

[State -1,3]
type = ChangeState
value = 1110
triggerall = AiLevel && roundstate =2
triggerall = statetype != A
triggerall = ctrl 
trigger1 = (random <= 50 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist x = [20,100]
trigger2 = (random <= 120 * (AIlevel ** 2 / 64.0))
trigger2 = p2statetype = L

[State -1,3]
type = ChangeState
value = 1300
triggerall = AiLevel && roundstate =2
triggerall = statetype != A
triggerall = ctrl 
trigger1 = (random <= 50 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist x = [20,100]
trigger2 = (random <= 120 * (AIlevel ** 2 / 64.0))
trigger2 = p2statetype = L

[State -1,3]
type = ChangeState
value = 1310
triggerall = AiLevel && roundstate =2
triggerall = statetype != A
triggerall = ctrl 
trigger1 = (random <= 50 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist x = [200,300]
trigger2 = (random <= 120 * (AIlevel ** 2 / 64.0))
trigger2 = p2statetype = L
trigger3 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger3 = stateno = 220
trigger3 = movecontact 
trigger4 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger4 = stateno = 250
trigger4 = movecontact 
trigger5 =(random <= 499 * (AIlevel ** 2 / 64.0))
trigger5 = stateno = 450
trigger5 = movehit 

[State -1, item]
type = ChangeState
value = 990
triggerall = AiLevel
triggerall = roundstate = 2 && ctrl
triggerall = var(23) = 0
triggerall = StateType = S
trigger1 =(random <= 499 * (AIlevel ** 2 / 64.0))

;[State -1,3]
;type = ChangeState
;value = 3000
;triggerall = AiLevel 
;triggerall = statetype = S && roundstate =2
;triggerall = movetype != H 
;triggerall = power >= 1000  
;triggerall =(random <= 799 * (AIlevel ** 2 / 64.0))
;trigger1 = stateno = 1110
;trigger1 = movehit
;trigger2 = stateno = 1310
;trigger2 = movehit
;trigger3 = stateno = 1000
;trigger3 = movehit
;trigger4 = stateno = 250
;trigger4 = movehit
;trigger5 = stateno = 220
;trigger5 = movehit
;trigger6 = stateno = 450
;trigger6 = movehit

[State -1, item]
type = ChangeState
value = 991
triggerall = AiLevel
triggerall = roundstate = 2 && ctrl
triggerall = var(23) = 0
triggerall = power >= 2000 
triggerall = StateType = S
triggerall = movetype != H 
trigger1 =(random <= 199 * (AIlevel ** 2 / 64.0))

;================================AI AIR COMBO=============================================

[State -1]
type = ChangeState
value = 600
triggerall = AiLevel && roundstate =2
triggerall = statetype = A
triggerall = (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = p2bodydist x <= 65 && p2bodydist y = [-70,65]
trigger1 = vel y > 0 && p2statetype != A||p2statetype = A
trigger1 = ctrl 

[State -1]
type = ChangeState
value = 630
triggerall = AiLevel && roundstate =2
trigger1 = stateno = 600
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 610
triggerall = AiLevel && roundstate =2
trigger1 = stateno = 630
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 640
triggerall = AiLevel&& roundstate =2
trigger1 = stateno = 610 
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 620
triggerall = AiLevel && roundstate =2
triggerall = numhelper(70100)= 0
triggerall = numhelper(70070)= 0
triggerall = numhelper(70080)= 0
triggerall = numhelper(70090)= 0
trigger1 = stateno = 640 && (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 650
triggerall = AiLevel  && roundstate =2
trigger1 = stateno = 640 && (random <= 499 * (AIlevel ** 2 / 64.0))
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 1700
triggerall = AiLevel && roundstate =2
triggerall = numhelper(70100)!= 0
trigger1 = stateno = 640 && (AIlevel ** 2 / 64.0)
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 1710
triggerall = AiLevel && roundstate =2
triggerall = numhelper(70080)!= 0
trigger1 = stateno = 650 && (AIlevel ** 2 / 64.0)
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 1720
triggerall = AiLevel && roundstate =2
triggerall = numhelper(70070)!= 0
trigger1 = stateno = 640 && (AIlevel ** 2 / 64.0)
trigger1 = movecontact >= 2

[State -1]
type = ChangeState
value = 1725
triggerall = AiLevel && roundstate =2
triggerall = numhelper(70090)!= 0
trigger1 = stateno = 640 && (AIlevel ** 2 / 64.0)
trigger1 = movecontact >= 2


;=========================================================================

[State -1,3]
type = ChangeState
value = 3200
triggerall = AiLevel 
triggerall = statetype = A && roundstate =2
triggerall = movetype != H 
triggerall = power >= 1000  
triggerall =(random <= 799 * (AIlevel ** 2 / 64.0))
trigger1 = stateno = 1700
trigger1 = movehit

[State -1,3]
type = ChangeState
value = 3500
triggerall = AiLevel 
triggerall = statetype = A && roundstate =2
triggerall = movetype != H 
triggerall = power >= 1000  
triggerall =(random <= 799 * (AIlevel ** 2 / 64.0))
trigger1 = stateno = 1710
trigger1 = movehit

[State -1,3]
type = ChangeState
value = 3610
triggerall = AiLevel 
triggerall = statetype = A && roundstate =2
triggerall = movetype != H 
triggerall = power >= 1000  
triggerall =(random <= 799 * (AIlevel ** 2 / 64.0))
trigger1 = stateno = 1725
trigger1 = movehit

;===========================================================================

[State -1, item]
type = ChangeState
value = 991
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "itemS"
triggerall = var(23) = 0
triggerall = power >= 2000 
triggerall = StateType = S
trigger1 = ctrl 
trigger2= stateno=[200,499]

[State -1, Sonic Burst Air ver]
type = ChangeState
value = 3610
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = statetype !=S
triggerall = power >= 1000 
triggerall = numhelper(70090) != 0
trigger1= ctrl 
trigger2=stateno= [600,699] 
trigger3=stateno=[1000,1999]

[State -1, Sonic Burst]
type = ChangeState
value = 3600
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = statetype !=A
triggerall = power >= 1000 
triggerall = numhelper(70090) != 0
trigger1= ctrl
trigger2=stateno= (200,499) 
trigger3=stateno=[1000,1999]

[State -1, Air Ball Climax]
type = ChangeState
value = 3500
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = statetype !=S
triggerall = power >= 1000 
triggerall = numhelper(70080) != 0
trigger1= ctrl
trigger2= stateno= (600,699) 
trigger3= stateno=[1000,1999]

[State -1, Air Ball Climax]
type = ChangeState
value = 3400
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = statetype !=A 
triggerall = power >= 1000 
triggerall = numhelper(70080) != 0
trigger1= ctrl
trigger2= stateno= (200,499) 
trigger3= stateno=[1000,1999]

[State -1, Burning Rush Ground]
type = ChangeState
value = 3300
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = statetype !=A 
triggerall = power >= 1000 
triggerall = numhelper(70100) != 0
trigger1= ctrl
trigger2= stateno=[200,499]
trigger3= stateno=[1000,1999]

[State -1, Burning Rush Air]
type = ChangeState
value = 3200
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = StateType = A
triggerall = power >= 1000 
triggerall = numhelper(70100) != 0
trigger1= ctrl
trigger2= stateno=[600,699]
trigger3= stateno=[1000,1999]

[State -1, Hyper1]
type = ChangeState
value = 3100
triggerall = !AiLevel
triggerall = command = "QCF_ab"
Triggerall = statetype = S 
triggerall = power >= 1000 
trigger1= ctrl 
trigger1= stateno!= 991
trigger1= stateno!= [1600,1607]
trigger2= stateno=[200,499]
trigger3= stateno=[1000,1999]

[State -1, Hyper1]
type = ChangeState
value = 3000
triggerall = !AiLevel
triggerall = command = "QCF_xy"
Triggerall = statetype = S 
triggerall = power >= 1000 
trigger1= ctrl 
trigger1= stateno!= 991
trigger1= stateno!= [1600,1607]
trigger2= stateno=[200,499]
trigger3= stateno=[1000,1502]

;===================================================

[State -1, Homing Attack]
type = ChangeState
value = 1500
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_a"
triggerall = (StateType = A) 
trigger1= ctrl 
trigger2= stateno=[600,699]

[State -1, Homing Attack]
type = ChangeState
value = 1501
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_b"
triggerall = (StateType = A) 
trigger1= ctrl 
trigger2= stateno=[600,699] 

[State -1, Homing Attack]
type = ChangeState
value = 1502
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_c"
triggerall = (StateType = A) 
trigger1= ctrl 
trigger2= stateno=[600,699]

[State -1, Light Kick]
type = ChangeState
value = 1400
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "holddown"
triggerall = Command = "holdz"
triggerall = (StateType = A) 
trigger1= ctrl 
trigger2= stateno=[600,699] 

[State -1, Light Kick]
type = ChangeState
value = 1300
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "lighta"
triggerall = (StateType = S) 
trigger1= ctrl
trigger2= stateno=[200,499]

[State -1, Light Kick]
type = ChangeState
value = 1310
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "lightb"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499]

[State -1, Light Kick]
type = ChangeState
value = 1320
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "lightc"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499]

[State -1, Light Kick]
type = ChangeState
value = 1000
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "upper_x"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499]

[State -1, Light Kick]
type = ChangeState
value = 1001
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "upper_y"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499] 

[State -1, Light Kick]
type = ChangeState
value = 1002
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "upper_z"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499] 


[State -1, Light Kick]
type = ChangeState
value = 1100
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_x"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499]

[State -1, Light Kick]
type = ChangeState
value = 1110
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_y"
triggerall = (StateType = S) 
trigger1= ctrl 
trigger2= stateno=[200,499] 

[State -1, Light Kick]
type = ChangeState
value = 1120
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_z"
triggerall = (StateType = S) 
trigger1= ctrl
trigger2= stateno=[200,499]

[State -1, Light Kick]
type = ChangeState
value = 1200
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_x"
trigger1 = (StateType = A) 
trigger1= ctrl
trigger2= stateno=[600,699]

[State -1, Light Kick]
type = ChangeState
value = 1210
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_y"
trigger1 = (StateType = A) 
trigger1= ctrl
trigger2= stateno=[600,699]

[State -1, Light Kick]
type = ChangeState
value = 1210
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "QCF_z"
triggerall = (StateType = A) 
trigger1= ctrl
trigger2= stateno=[600,699]

[State -1, item]
type = ChangeState
value = 990
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "item"
triggerall = var(23) = 0
triggerall = StateType = S
trigger1 = ctrl
trigger2= stateno=[200,499]

; Counter Move
[State -1, Counter Move]
type = changestate
value = 910
triggerall = (command = "Counter") && (power >= 1000)
trigger1 = stateno = [150,153]

;---------------------------------------------------------------------------
;Kung Fu Throw
[State -1, Kung Fu Throw]
type = ChangeState
value = 800
triggerall = !AiLevel
triggerall = command = "y" ||  command = "z"
triggerall = statetype = S
triggerall = ctrl
triggerall = stateno != 100
trigger1 = command = "holdfwd"
trigger1 = p2bodydist X < 3
trigger1 = (p2statetype = S) || (p2statetype = C)
trigger1 = p2movetype != H
trigger2 = command = "holdback"
trigger2 = p2bodydist X < 9
trigger2 = (p2statetype = S) || (p2statetype = C)
trigger2 = p2movetype != H

;---------------------------------------------------------------------------

[State -1, Taunt 2]
type = ChangeState
value = 196
triggerall = command = "s" && command = "holddown"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

;---------------------------------------------------------------------------
;Super Jump
[State -1, Super Jump]
type = ChangeState
value = 260 
triggerall = roundstate = 2 
triggerall =  !AiLevel
triggerall = command = "du" || command = "abc" 
trigger1 = statetype != a
trigger1 = ctrl
trigger2 = stateno = 420
trigger2 = time > 10

;===========================================================================

[State -1, Air Dash Fwd]
type = ChangeState
value = 102
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = statetype = A && Pos Y < -(const(movement.airjump.height))
triggerall = ctrl
trigger1 = command = "FF"
trigger2 =(command = "xyz") && (command != "holdback")

;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = statetype = S 
triggerall = stateno != 100
triggerall = ctrl
trigger1 = command = "FF"
trigger2 =(command = "x" && command = "y" && command = "z") && (command != "holdback")

;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = statetype = S 
triggerall =(stateno != [100, 101])
triggerall = ctrl
trigger1 = command = "BB"
trigger2 =(command = "x" && command = "y" && command = "z") && (command = "holdback")

;===========================================================================

[State -1, Fire dash]
type = ChangeState
value = 1700
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = (StateType = A) 
triggerall = numhelper(70100) != 0
trigger1= ctrl 
trigger2=(stateno=[600,699]) && movecontact 
trigger3=(stateno=[1000,1030])

[State -1, Bubble Attack]
type = ChangeState
value = 1710
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = (StateType = A) 
triggerall = numhelper(70080) != 0
trigger1= ctrl 
trigger2=(stateno=[600,699]) && movecontact 
trigger3=(stateno=[1000,1030]) 

[State -1, Lighting jump]
type = ChangeState
value = 1725
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = (StateType = A) 
triggerall = numhelper(70090) != 0
trigger1= ctrl 
trigger2=(stateno=[600,699]) && movecontact 
trigger3=(stateno=[1000,1030]) 

[State -1, (air Normals) Normal shield(no insta-shield while normal shielis active]
type = ChangeState
value = 1720
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = (StateType = A) 
triggerall = numhelper(70070) != 0
trigger1= ctrl 
trigger2=(stateno=[600,699]) && movecontact 

[State -1, Normal shield(no insta-shield while normal shielis active]
type = ChangeState
value = 1721
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = (StateType = A) 
triggerall = numhelper(70070) != 0
trigger1= ctrl 
trigger2 =(stateno=[1000,1030])

;--------------------------------------------------------------------------

[State -1, Light Kick]
type = ChangeState
value = 200
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "x"
triggerall = Command != "holddown"
trigger1 = StateType = S
trigger1 =(Ctrl)

[State -1, Medium Kick]
type = ChangeState
value = 210
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "y"
triggerall = Command != "holddown"
trigger1 = StateType = S
trigger1 = (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (stateno = 400) && movecontact
trigger5 = (stateno = 430) && movecontact

[State -1, Hard Kick]
type = ChangeState
value = 220
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "z"
triggerall = Command != "holddown"
trigger1 = StateType = S
trigger1 =  (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (StateNo = 210) && Movecontact
trigger5 = (StateNo = 240) && Movecontact
trigger6 = StateNo = 400&& MoveContact
trigger7 = StateNo = 410&& MoveContact
trigger8 = StateNo = 430&& MoveContact
trigger9 = StateNo = 440&& MoveContact

[State -1, Light Kick]
type = ChangeState
value = 230
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "a"
triggerall = Command != "holddown"
trigger1 = StateType = S
trigger1 = (Ctrl)
trigger2 = (Stateno = 200) && Movecontact

[State -1, Medium Kick]
type = ChangeState
value = 240
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "b"
triggerall = Command != "holddown"
trigger1 = StateType = S
trigger1 = (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (StateNo = 210) && Movecontact
trigger5 = (stateno = 400) && movecontact
trigger6 = (stateno = 430) && movecontact
trigger7 = (stateno = 440) && movecontact

[State -1,Hard Kick]
type = ChangeState
value = 250
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "c"
triggerall = Command != "holddown"
trigger1 = StateType = S
trigger1 =  (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (StateNo = 210) && Movecontact
trigger5 = (StateNo = 240) && Movecontact
trigger6 = (StateNo = 220) && Movecontact
trigger7 = StateNo = 400&& MoveContact
trigger8 = StateNo = 410&& MoveContact
trigger9 = StateNo = 430&& MoveContact
trigger10 = StateNo = 440&& MoveContact

;--------------------------------------------------------------------------
[State -1, Crouch Light Punch]
type = ChangeState
value = 400
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "x"
triggerall = Command = "holddown"
trigger1 = StateType = C && (Ctrl)
trigger2 = (StateNo = 230) && Movecontact

[State -1, Crouch Medium Punch]
type = ChangeState
value = 410
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "y"
triggerall = Command = "holddown"
trigger1 = StateType = C && (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (StateNo = 400) && Movecontact
trigger5 = (StateNo = 430) && Movecontact

[State -1, Crouch Hard Punch]
type = ChangeState
value = 420
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "z"
triggerall = Command = "holddown"
trigger1 = statetype != A && (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (StateNo = 400) && Movecontact
trigger5 = (StateNo = 430) && Movecontact
trigger6 = (StateNo = 210) && Movecontact
trigger7 = (StateNo = 240) && Movecontact
trigger8 = (StateNo = 410) && Movecontact
trigger9 = (StateNo = 440) && Movecontact

[State -1, Crouch Light Kick]
type = ChangeState
value = 430
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "a"
triggerall = Command = "holddown"
trigger1 = StateType = C && (Ctrl)
trigger2 = (Stateno = 200) && Movecontact
trigger3 = (Stateno = 400) && Movecontact

[State -1, Crouch Medium Kick]
type = ChangeState
value = 440
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "b"
triggerall = Command = "holddown"
trigger1 = StateType = C && (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 230) && Movecontact
trigger4 = (StateNo = 410) && Movecontact
trigger5 = (StateNo = 430) && Movecontact
trigger6 = (StateNo = 210) && Movecontact

[State -1, Crouch Hard Kick]
type = ChangeState
value = 450
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = Command = "c"
triggerall = Command = "holddown"
trigger1 = StateType = C && (Ctrl)
trigger2 = (StateNo = 200) && Movecontact
trigger3 = (StateNo = 210) && Movecontact
trigger4 = (StateNo = 400) && Movecontact
trigger5 = (StateNo = 410) && Movecontact
trigger6 = (StateNo = 430) && Movecontact
trigger7 = (StateNo = 440) && Movecontact
trigger8 = (StateNo = 230) && Movecontact
trigger9 = (StateNo = 240) && Movecontact
trigger10 = (StateNo = 220) && Movecontact
trigger11 = (StateNo = 250) && Movecontact

;--------------------------------------------------------------------------
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "x"
trigger1 = Statetype = A && ctrl

[State -1, Jump Medium Punch]
type = ChangeState
value = 610
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = roundstate = 2 
triggerall = command = "y"
trigger1 = Statetype = A && ctrl
trigger2 = (StateNo = 600) && Movecontact
trigger3 = (StateNo = 630) && Movecontact

[State -1, Jump Hard Punch]
type = ChangeState
value = 620
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = Statetype = A && ctrl
trigger2 = StateNo = 600&& Movecontact
trigger3 = StateNo = 610&& Movecontact
trigger4 = StateNo = 630&& Movecontact
trigger5 = StateNo = 640&& Movecontact
 
[State -1, insta-shield]
type = ChangeState
value = 1740
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "z"
trigger1 = (StateType = A) 
trigger1= ctrl 
trigger2=(stateno=[1000,1030])

[State -1, Jump Light Kick]
type = ChangeState
value = 630
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "a"
trigger1 = Statetype = A && ctrl
trigger2 = (StateNo = 600) && Movecontact

[State -1, Jump Medium Kick]
type = ChangeState
value = 640
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "b"
trigger1 = Statetype = A && ctrl
trigger2 = (StateNo = 600) && Movecontact
trigger3 = (StateNo = 610) && Movecontact
trigger4 = (StateNo = 630) && Movecontact

[State -1, Jump Hard Kick]
type = ChangeState
value = 650
triggerall = !AiLevel
triggerall = roundstate = 2 
triggerall = command = "c"
trigger1 = Statetype = A && ctrl
trigger2 = StateNo = 600&& Movecontact
trigger3 = StateNo = 610&& Movecontact
trigger4 = StateNo = 630&& Movecontact
trigger5 = StateNo = 640&& Movecontact

;===========================================================================
; Push Block (Stand)
[State -1]
type = ChangeState
value = 550
triggerall = roundstate = 2 
triggerall =!AiLevel
triggerall = (command = "x" && command = "y" && command = "z")
trigger1 = stateno = [150,151]

;Push Block (crouching)
[State -1]
type = ChangeState
value = 560
triggerall = roundstate = 2 
triggerall =!AiLevel
triggerall = (command = "x" && command = "y" && command = "z")
trigger1 = stateno = [152,153]

;Push Block (aerial)
[State -1]
type = ChangeState
value = 570
triggerall = roundstate = 2 
triggerall =!AiLevel
triggerall =(command = "x" && command = "y" && command = "z")
trigger1 = stateno = 154
trigger2 = stateno = 155
trigger2 = Time <= 10

[State -1, Forward Recovery Roll]
type = ChangeState
value = 890
triggerall = !AiLevel
triggerall = command = "holdfwd"
triggerall = time = 1
triggerall = life > 0
trigger1 = stateno = 5120
trigger1 = alive = 1

[State -1, Backward Recovery Roll]
type = ChangeState
value = 895
triggerall = !AiLevel
triggerall = command = "holdback"
triggerall = time = 1
triggerall = life > 0
trigger1 = stateno = 5120
trigger1 = alive = 1


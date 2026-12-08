; Jedah's command motions
; Written by Deuce (deucemugen@hotmail.com), © 2001 Deuce
; Updated with permission by Baby Bonnie Hood (bbhood217@yahoo.com)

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
name = "holdfwd"  ;Required (do not remove)
command = /$F
time = 1

[Command]
name = "holdback" ;Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdup"   ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holddown" ;Required (do not remove)
command = /$D
time = 1

;-| Hold Button |-----------------------------------------------------------
[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_b"
command = /b
time = 1

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

;-| CPU |-------------------------------------------------------------------
[Command]
name = "a2"
command = a
time = 1

[Command]
name = "b2"
command = b
time = 1

[Command]
name = "c2"
command = c
time = 1

[Command]
name = "x2"
command = x
time = 1

[Command]
name = "y2"
command = y
time = 1

[Command]
name = "z2"
command = z
time = 1

[Command]
name = "s2"
command = s
time = 1

[Command]
name = "holdfwd2"
command = /$F
time = 1

[Command]
name = "holdback2"
command = /$B
time = 1

[Command]
name = "holdup2"
command = /$U
time = 1

[Command]
name = "holddown2"
command = /$D
time = 1

[Command]
name = "hold_a2"
command = /a
time = 1

[Command]
name = "hold_b2"
command = /b
time = 1

[Command]
name = "hold_c2"
command = /c
time = 1

[Command]
name = "hold_x2"
command = /x
time = 1

[Command]
name = "hold_y2"
command = /y
time = 1

[Command]
name = "hold_z2"
command = /z
time = 1

[Command]
name = "hold_s2"
command = /s
time = 1

[Command]
name = "recovery2"
command = x+y
time = 1

[Command]
name = "recovery2"
command = y+z
time = 1

[Command]
name = "recovery2"
command = x+z
time = 1

;-| Super Motions |--------------------------------------------------------
[Command]
name = "Prova di Servo"
command = ~D, DF, F, a+b
time = 14

[Command]
name = "Prova di Servo"
command = ~D, DF, F, b+c
time = 14

[Command]
name = "Prova di Servo"
command = ~D, DF, F, a+c
time = 14

[Command]
name = "Finale Rosso"
command = ~D, D, x+y
time = 10

[Command]
name = "Finale Rosso"
command = ~D, D, y+z
time = 10

[Command]
name = "Finale Rosso"
command = ~D, D, x+z
time = 10

;-| ES Special Motions |---------------------------------------------------
[Command]
name = "ES Ira=Spinta"
command = ~D, DB, B, a+b
time = 14

[Command]
name = "ES Ira=Spinta"
command = ~D, B, b+c
time = 14

[Command]
name = "ES Ira=Spinta"
command = ~D, DB, B, a+c
time = 14

[Command]
name = "ES Dio=Sega"
command = ~D, DF, F, x+y
time = 14

[Command]
name = "ES Dio=Sega"
command = ~D, DF, F, y+z
time = 14

[Command]
name = "ES Dio=Sega"
command = ~D, DF, F, x+z
time = 14

[Command]
name = "ES Nero=Fatica"
command = ~D, B, x+y
time = 14

[Command]
name = "ES Nero=Fatica"
command = ~D, B, y+z
time = 14

[Command]
name = "ES Nero=Fatica"
command = ~D, B, x+z
time = 14

[Command]
name = "ES Spregio"
command = ~F, D, DF, x+y
time = 15

[Command]
name = "ES Spregio"
command = ~F, D, DF, y+z
time = 15

[Command]
name = "ES Spregio"
command = ~F, D, DF, x+z
time = 15

[Command]
name = "ES Pursuit"
command = U,x+y
time = 7

[Command]
name = "ES Pursuit"
command = U,y+z
time = 7

[Command]
name = "ES Pursuit"
command = U,x+z
time = 7

[Command]
name = "ES Pursuit"
command = U,a+b
time = 7

[Command]
name = "ES Pursuit"
command = U,b+c
time = 7

[Command]
name = "ES Pursuit"
command = U,a+c
time = 7

;-| Special Motions |------------------------------------------------------
[Command]
name = "Dio=Sega (WP)"
command = ~D, DF, F, x
time = 14

[Command]
name = "Dio=Sega (WP)"
command = ~D, F, ~x
time = 14

[Command]
name = "Dio=Sega (MP)"
command = ~D, DF, F, y
time = 14

[Command]
name = "Dio=Sega (MP)"
command = ~D, F, ~y
time = 14

[Command]
name = "Dio=Sega (HP)"
command = ~D, DF, F, z
time = 14

[Command]
name = "Dio=Sega (HP)"
command = ~D, F, ~z
time = 14

[Command]
name = "Ira=Spinta (WK)"
command = ~D, DB, B, a
time = 14

[Command]
name = "Ira=Spinta (WK)"
command = ~D, B, ~a
time = 14

[Command]
name = "Ira=Spinta (MK)"
command = ~D, DB, B, b
time = 14

[Command]
name = "Ira=Spinta (MK)"
command = ~D, B, ~b
time = 14

[Command]
name = "Ira=Spinta (HK)"
command = ~D, DB, B, c
time = 14

[Command]
name = "Ira=Spinta (HK)"
command = ~D, B, ~c
time = 14

[Command]
name = "Nero=Fatica (WP)"
command = ~D, DB, B, x
time = 14

[Command]
name = "Nero=Fatica (WP)"
command = ~D, B, ~x
time = 14

[Command]
name = "Nero=Fatica (MP)"
command = ~D, DB, B, y
time = 14

[Command]
name = "Nero=Fatica (MP)"
command = ~D, B, ~y
time = 14

[Command]
name = "Nero=Fatica (HP)"
command = ~D, DB, B, z
time = 14

[Command]
name = "Nero=Fatica (HP)"
command = ~D, B, ~z
time = 14

[Command]
name = "Spregio"
command = ~F, D, DF, x
time = 15

[Command]
name = "Spregio"
command = ~F, D, DF, ~x
time = 15

[Command]
name = "Spregio"
command = ~F, D, DF, y
time = 15

[Command]
name = "Spregio"
command = ~F, D, DF, ~y
time = 15

[Command]
name = "Spregio"
command = ~F, D, DF, z
time = 15

[Command]
name = "Spregio"
command = ~F, D, DF, ~z
time = 15

[Command]
name = "Sangue Passare"
command = ~D, DB, B,a
time = 15

[Command]
name = "Sangue Passare"
command = ~D, B,~a
time = 15

[Command]
name = "Sangue Passare"
command = ~D, DB, B,b
time = 15

[Command]
name = "Sangue Passare"
command = ~D, B,~b
time = 15

[Command]
name = "Sangue Passare"
command = ~D, DB, B,c
time = 15

[Command]
name = "Sangue Passare"
command = ~D, B,~c
time = 15

[Command]
name = "Flight"
command = ~D, D, a+b
time = 10

[Command]
name = "Flight"
command = ~D, D, b+c
time = 10

[Command]
name = "Flight"
command = ~D, D, c+a
time = 10

[Command]
name = "Pursuit"
command = U,x
time = 7

[Command]
name = "Pursuit"
command = U,~x
time = 7

[Command]
name = "Pursuit"
command = U,y
time = 7

[Command]
name = "Pursuit"
command = U,~y
time = 7

[Command]
name = "Pursuit"
command = U,z
time = 7

[Command]
name = "Pursuit"
command = U,~z
time = 7

[Command]
name = "Pursuit"
command = U,a
time = 7

[Command]
name = "Pursuit"
command = U,~a
time = 7

[Command]
name = "Pursuit"
command = U,b
time = 7

[Command]
name = "Pursuit"
command = U,~b
time = 7

[Command]
name = "Pursuit"
command = U,c
time = 7

[Command]
name = "Pursuit"
command = U,~c
time = 7

;-| push back |-----------------------------------------------------------
[command]
name = "guardpush"
command = x+y
time = 10

[command]
name = "guardpush"
command = x+z
time = 10

[command]
name = "guardpush"
command = z+y
time = 10


;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"       ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "AirDash"  ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"       ;Required (do not remove)
command = B, B
time = 10

[Command]
name = "DU"       ;Required (do not remove)
command = D, U
time = 10

[command]
name = "SuperJump"
command = D, U
time = 20
[command]
name = "SuperJump"
command = D, UF
time = 12
[command]
name = "SuperJump"
command = D, UB
time = 12

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery" ;Required (do not remove)
command = x+y
time = 1

[Command]
name = "recovery" ;Required (do not remove)
command = y+z
time = 1

[Command]
name = "recovery" ;Required (do not remove)
command = x+z
time = 1

[Command]
name = "Dark Force"
command = a+x
time = 1

[Command]
name = "Dark Force"
command = b+y
time = 1

[Command]
name = "Dark Force"
command = c+z
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "fwd_a"
command = /F,a
time = 1

[Command]
name = "fwd_b"
command = /F,b
time = 1

[Command]
name = "fwd_c"
command = /F,c
time = 1

[Command]
name = "fwd_x"
command = /F,x
time = 1

[Command]
name = "fwd_y"
command = /F,y
time = 1

[Command]
name = "fwd_z"
command = /F,z
time = 1

[Command]
name = "back_a"
command = /B,a
time = 1

[Command]
name = "back_b"
command = /B,b
time = 1

[Command]
name = "back_c"
command = /B,c
time = 1

[Command]
name = "back_x"
command = /B,x
time = 1

[Command]
name = "back_y"
command = /B,y
time = 1

[Command]
name = "back_z"
command = /B,z
time = 1

[Command]
name = "down_x"
command = /$D,x
time = 1

[Command]
name = "down_y"
command = /$D,y
time = 1

[Command]
name = "down_z"
command = /$D,a
time = 1

[Statedef -1]
;===========================================================================
;AI STUFF
;===========================================================================
[State -1, AI Helper Check]
type = ChangeState
trigger1 = IsHelper(9741)
value = 9741

[State -1, AI Helper Check 2]
type = ChangeState
trigger1 = IsHelper(9742)
value = 9742

;===========================================================================
;SUPER ATTACKS (Chou Hissatsu Waza)
;===========================================================================
;Prova di Servo
[State -1]
type = ChangeState
value = 3000
triggerall = command = "Prova di Servo" && Var(50) != 1 && roundstate = 2
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2  = stateno = 200 && movecontact
trigger3  = stateno = 210 && movecontact
trigger4  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger5  = stateno = 230 && movecontact
trigger6  = stateno = 240 && movecontact
trigger7  = stateno = 250 && movecontact
trigger8  = stateno = 400 && movecontact
trigger9  = stateno = 410 && movecontact
trigger10  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger11 = stateno = 430 && movecontact
trigger12 = stateno = 440 && movecontact
trigger13 = stateno = 450 && movecontact
trigger14 = stateno = 2400 && movecontact
trigger15 = stateno = 2300 && movecontact
trigger16 = stateno = 2000 && movecontact
trigger17 = stateno = 1500 && movecontact
trigger18 = stateno = 1000 && movecontact
trigger19 = stateno = 1300 && movecontact
trigger20 = stateno = 1001 && movecontact
trigger21 = stateno = 1002 && movecontact

;Finale Rosso
[State -1]
type = ChangeState
value = 3100
triggerall = command = "Finale Rosso" && Var(50) != 1 && roundstate = 2
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2  = stateno = 200 && movecontact
trigger3  = stateno = 210 && movecontact
trigger4  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger5  = stateno = 230 && movecontact
trigger6  = stateno = 240 && movecontact
trigger7  = stateno = 250 && movecontact
trigger8  = stateno = 400 && movecontact
trigger9  = stateno = 410 && movecontact
trigger10  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger11 = stateno = 430 && movecontact
trigger12 = stateno = 440 && movecontact
trigger13 = stateno = 450 && movecontact
trigger14 = stateno = 2400 && movecontact
trigger15 = stateno = 2300 && movecontact
trigger16 = stateno = 2000 && movecontact
trigger17 = stateno = 1500 && movecontact
trigger18 = stateno = 1000 && movecontact
trigger19 = stateno = 1300 && movecontact
trigger20 = stateno = 1001 && movecontact
trigger21 = stateno = 1002 && movecontact

;===========================================================================
;ES SPECIAL ATTACKS
;===========================================================================
;ES Pursuit
[State -1]
type = ChangeState
value = 2400
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "ES Pursuit"
triggerall = enemynear,alive
triggerall = enemynear,hitfall || enemynear,statetype = L
triggerall = power >= 1000
trigger1 = StateNo = 40
trigger2 = StateNo = 41 && time < 2

;ES Spregio
[State -1]
type = ChangeState
value = 2300
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "ES Spregio"
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3 = var(8) < 12 && stateno = [150,153]
trigger4  = stateno = 200 && movecontact
trigger5  = stateno = 210 && movecontact
trigger6  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger7  = stateno = 230 && movecontact
trigger8  = stateno = 240 && movecontact
trigger9  = stateno = 250 && movecontact
trigger10  = stateno = 400 && movecontact
trigger11  = stateno = 410 && movecontact
trigger12  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger13 = stateno = 430 && movecontact
trigger14 = stateno = 440 && movecontact
trigger15 = stateno = 450 && movecontact

;Dio=Sega (ground)
[State -1]
type = ChangeState
value = 2000
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "ES Dio=Sega"
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

;Dio=Sega (air)
[State -1]
type = ChangeState
value = 2050
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "ES Dio=Sega"
triggerall = power >= 1000
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;Ira=Spinta
[State -1]
type = ChangeState
value = 2100
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "ES Ira=Spinta"
triggerall = power >= 1000
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;Nero=Fatica
[State -1]
type = ChangeState
value = 2200
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "ES Nero=Fatica"
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

;===========================================================================
;SPECIAL ATTACKS (Hissatsu Waza)
;===========================================================================
;Pursuit
[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2400,1400)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Pursuit"
triggerall = enemynear,alive
triggerall = enemynear,hitfall || enemynear,statetype = L
trigger1 = StateNo = 40
trigger2 = StateNo = 41 && time < 2

;Sangue Passare
[State -1]
type = ChangeState
value = 1500
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Sangue Passare"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

;Spregio
[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2300,1300)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Spregio"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3 = var(8) < 12 && stateno = [150,153]
trigger4  = stateno = 200 && movecontact
trigger5  = stateno = 210 && movecontact
trigger6  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger7  = stateno = 230 && movecontact
trigger8  = stateno = 240 && movecontact
trigger9  = stateno = 250 && movecontact
trigger10  = stateno = 400 && movecontact
trigger11  = stateno = 410 && movecontact
trigger12  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger13 = stateno = 430 && movecontact
trigger14 = stateno = 440 && movecontact
trigger15 = stateno = 450 && movecontact

;Dio=Sega (ground)
[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2000,1000)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "Dio=Sega (WP)"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2000,1001)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "Dio=Sega (MP)"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2000,1002)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "Dio=Sega (HP)"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

;Dio=Sega (aerial)
[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2050,1050)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "Dio=Sega (WP)"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2050,1051)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "Dio=Sega (MP)"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2050,1052)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = numhelper(1000) = 0 && command = "Dio=Sega (HP)"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;Ira=Spinta
[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2100,1100)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Ira=Spinta (WK)"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2100,1101)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Ira=Spinta (MK)"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2100,1102)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Ira=Spinta (HK)"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger6 = (stateno = 650 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;Nero=Fatica
[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2200,1200)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Nero=Fatica (WP)"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2200,1201)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Nero=Fatica (MP)"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

[State -1]
type = ChangeState
value = ifelse(PalNo = 7,2200,1202)
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Nero=Fatica (HP)"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3, >0 && animelem = 5, < 0
trigger3  = stateno = 200 && movecontact
trigger4  = stateno = 210 && movecontact
trigger5  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 400 && movecontact
trigger10  = stateno = 410 && movecontact
trigger11  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact

;personal space-----------------------------------------------

[state -1, guard push]
type = changestate
value = 160
triggerall = command = "guardpush"
triggerall = statetype = s
trigger1 = stateno = [150,153] ;the guard state numbers

[state -1, guard push]
type = changestate
value = 162
triggerall = command = "guardpush"
trigger1 = stateno = [154,155] ;the guard state numbers

[state -1, guard push]
type = changestate
value = 161
triggerall = command = "guardpush"
triggerall = statetype = c
trigger1 = stateno = [151,153] ;the guard state numbers

;===========================================================================
;DASH/BACKHOP
;===========================================================================
;RunFwd
[State -1]
type = ChangeState
value = 100
triggerall = Var(50) != 1 && roundstate = 2
trigger1 = command = "FF" && statetype = S && ctrl

;RunBack
[State -1]
type = ChangeState
value = 105
triggerall = Var(50) != 1 && roundstate = 2
trigger1 = command = "BB" && statetype = S && ctrl

;Dark Force
[State -1]
type = ChangeState
value = 1330
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Flight" && (stateno != 1330) && (prevstateno != 670) && (stateno != 1330) && (stateno != 1331) && (stateno != 1332) && (stateno != 1335) && (stateno != 510)
trigger1 = ctrl

;Dark Force
[State -1]
type = ChangeState
value = 1331
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "Flight"  && (prevstateno != 670) && (stateno != 1330) && (stateno != 1331) && (stateno != 1332) && (stateno != 1335)
trigger1 = ctrl

;===========================================================================
;NORMAL THROWS (Nage)
;===========================================================================
;GROUND THROW
[State -1]
type = ChangeState
value = 800
triggerall = Var(50) != 1 && roundstate = 2
trigger1 = statetype = S && ctrl && p2bodydist X < 10 && stateno != 100
trigger1 = (command = "back_z" || command = "fwd_z")
trigger1 = (p2statetype = S || p2statetype = C) && p2movetype != H

;AIR THROW
[State -1]
type = ChangeState
value = 900
triggerall = Var(50) != 1 && roundstate = 2
trigger1 = statetype = A && ctrl && p2bodydist X < 10 ; && p2dist Y = [30,-30] ;Near P2
trigger1 = (command = "back_z" || command = "fwd_z") && p2statetype = A && p2movetype != H

;===========================================================================
;STAND NORMAL ATTACKS
;===========================================================================
;STAND JAB
[State -1]
type = ChangeState
value = 200
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "x" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 200 || stateno = 400) && animelem = 3, > 0 && animelem = 5, < 0

;STAND STRONG
[State -1]
type = ChangeState
value = 210
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "y" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 400 && movecontact
trigger5 = stateno = 430 && movecontact

;STAND FIERCE
[State -1]
type = ChangeState
value = 220
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "z" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 240 && movecontact
trigger6 = stateno = 400 && movecontact
trigger7 = stateno = 410 && movecontact
trigger8 = stateno = 430 && movecontact
trigger9 = stateno = 440 && movecontact

;STAND SHORT
[State -1]
type = ChangeState
value = 230
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "a" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 230 || stateno = 430) && animelem = 3, > 0 && animelem = 5, < 0
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 400 && movecontact

;STAND FORWARD
[State -1]
type = ChangeState
value = 240
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "b" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 400 && movecontact
trigger6 = stateno = 410 && movecontact
trigger7 = stateno = 430 && movecontact

;STAND ROUNDHOUSE
[State -1]
type = ChangeState
value = 250
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "c" && command != "holddown"
trigger1  = statetype = S && ctrl
trigger2  = stateno = 200 && movecontact
trigger3  = stateno = 210 && movecontact
trigger4  = stateno = 220 && time > 6 && var(9)>0 ;movecontact
trigger5  = stateno = 230 && movecontact
trigger6  = stateno = 240 && movecontact
trigger7  = stateno = 400 && movecontact
trigger8  = stateno = 410 && movecontact
trigger9  = stateno = 420 && time > 6 && var(9)>0 ;movecontact
trigger10 = stateno = 430 && movecontact
trigger11 = stateno = 440 && movecontact

;===========================================================================
;CROUCHING NORMAL ATTACKS
;===========================================================================
;CROUCH JAB
[State -1]
type = ChangeState
value = 400
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "x" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = (stateno = 200 || stateno = 400) && animelem = 3, > 0 && animelem = 5, < 0

;CROUCH STRONG
[State -1]
type = ChangeState
value = 410
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "y" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 430 && movecontact

;CROUCH FIERCE
[State -1]
type = ChangeState
value = 420
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "z" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 230 && movecontact
trigger7 = stateno = 430 && movecontact
trigger8 = stateno = 240 && movecontact
trigger9 = stateno = 440 && movecontact

;CROUCH SHORT
[State -1]
type = ChangeState
value = 430
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "a" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = (stateno = 230 || stateno = 430) && animelem = 3, > 0 && animelem = 5, < 0
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 400 && movecontact

;CROUCH FORWARD
[State -1]
type = ChangeState
value = 440
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "b" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 230 && movecontact
trigger7 = stateno = 430 && movecontact

;CROUCH ROUNDHOUSE
[State -1]
type = ChangeState
value = 450
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "c" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 400 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 220 && time > 8 && var(9)>0 ;movecontact
trigger7 = stateno = 420 && time > 8 && var(9)>0 ;movecontact
trigger8 = stateno = 230 && movecontact
trigger9 = stateno = 430 && movecontact
trigger10 = stateno = 240 && movecontact
trigger11 = stateno = 440 && movecontact

;===========================================================================
;JUMPING NORMAL ATTACKS
;===========================================================================
;JUMP JAB
[State -1]
type = ChangeState
value = 600
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "x"
trigger1 = statetype = A && ctrl

;JUMP STRONG
[State -1]
type = ChangeState
value = 610
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "y"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;JUMP FIERCE
[State -1]
type = ChangeState
value = 620
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "z"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;JUMP SHORT
[State -1]
type = ChangeState
value = 630
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "a"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;JUMP FORWARD
[State -1]
type = ChangeState
value = 640
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "b"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;JUMP ROUNDHOUSE
[State -1]
type = ChangeState
value = 650
triggerall = Var(50) != 1 && roundstate = 2
triggerall = command = "c"
trigger1 = statetype = A && ctrl
trigger2 = (stateno = 600 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger3 = (stateno = 610 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger4 = (stateno = 630 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)
trigger5 = (stateno = 640 && movecontact) && (prevstateno != [100,110]) && (prevstateno != 670)

;AIR DASH
[State -1]
type = ChangeState
value = 670
triggerall = Var(50) != 1 && roundstate = 2
trigger1 = command = "AirDash" && statetype = A && ctrl && stateno != 670

;===========================================================================
;MOVING GETUP STATES
;===========================================================================
;Moving Get-up (forwards)
[State -1]
type = ChangeState
value = 6000
trigger1 = command = "holdfwd"
trigger1 = stateno = 5120
trigger1 = Time = 1

;Moving Get-up (backwards)
[State -1]
type = ChangeState
value = 6001
trigger1 = command = "holdback"
trigger1 = stateno = 5120
trigger1 = Time = 1

;===========================================================================
;TAUNT
;===========================================================================
[State -1]
type = ChangeState
value = 195
trigger1 = command = "s" && statetype != A && ctrl

;===========================================================================
;SuperJump after launcher
;===========================================================================
; Launcher followup jump
[State -1, Launcher followup]
type = ChangeState
value = 255
triggerall = command = "holdup" 
trigger1 = StateNo = 440
trigger1 = Movehit 

;===========================================================================
;SuperJump
;===========================================================================
[State -1, Superjump]
type = ChangeState
value = 255
triggerall = StateType = S || StateType = C
triggerall = ctrl
trigger1 = command = "SuperJump"

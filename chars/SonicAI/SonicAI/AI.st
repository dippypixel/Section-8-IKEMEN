;=======================================================================================
; AI Blocking Helper
[Statedef 15900]
type = A
movetype = I
physics = N
anim = 9999
ctrl = 0

[State 0, BindToRoot]
type = BindToRoot
trigger1 = 1
pos = 0,root,const(size.mid.pos.y)

[State 0, Blacklist Lows]
type = Null
triggerall = enemynear,movehit = 1 
triggerall = root,prevstateno = 130 || root,prevstateno = 150 || root,prevstateno = 151 
triggerall = enemynear,statetype != C 
triggerall = ishelper(15900)
trigger1 = !var(0)
trigger1 = var(0) := enemynear,stateno
trigger2 = var(0) && !var(1)
trigger2 = enemynear,stateno != var(0) 
trigger2 = var(1) := enemynear,stateno
trigger3 = var(0) && var(1) && !var(2)
trigger3 = (enemynear,stateno != var(0) && enemynear,stateno != var(1))
trigger3 = var(2) := enemynear,stateno
trigger4 = var(0) && var(1) && var(2) && !var(3)
trigger4 = (enemynear,stateno != var(0) && enemynear,stateno != var(1) && enemynear,stateno != var(2))
trigger4 = var(3) := enemynear,stateno

[State 0, Blacklist Highs]
type = Null
triggerall = enemynear,movehit = 1 
triggerall = root,prevstateno = 131 || root,prevstateno = 152 || root,prevstateno = 153 
triggerall = enemynear,statetype = C 
triggerall = ishelper(15900)
trigger1 = !var(10)
trigger1 = var(10) := enemynear,stateno
trigger2 = var(10) 
trigger2 = !var(11)
trigger2 = enemynear,stateno != var(10) 
trigger2 = var(11) := enemynear,stateno
trigger3 = var(10) && var(11)
trigger3 = !var(12)
trigger3 = (enemynear,stateno != var(10) && enemynear,stateno != var(11))
trigger3 = var(12) := enemynear,stateno
trigger4 = var(10) && var(11) && var(12) 
trigger4 = !var(13)
trigger4 = (enemynear,stateno != var(10) && enemynear,stateno != var(11) && enemynear,stateno != var(12))
trigger4 = var(13) := enemynear,stateno
trigger5 = var(10) && var(11) && var(12) && var(13)
trigger5 = !var(14)
trigger5 = (enemynear,stateno != var(10) && enemynear,stateno != var(11) && enemynear,stateno != var(12) && enemynear,stateno != var(13))
trigger5 = var(14) := enemynear,stateno
trigger6 = var(10) && var(11) && var(12) && var(13) && var(14) 
trigger6 = !var(15)
trigger6 = (enemynear,stateno != var(10) && enemynear,stateno != var(11) && enemynear,stateno != var(12) && enemynear,stateno != var(13) && enemynear,stateno != var(14))
trigger6 = var(15) := enemynear,stateno

[State 0, Safety]
type = HitBy
trigger1 = 1
value =

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible 

;==========================================================================
;[Info]
;author = "Inktrebuchet" 
;versiondate = 12/13/2018                  
;goal = Detect enemy projectile (helper). For use with AI. ( M.U.G.E.N | IKEMEN )
;       ?????(helper)?????? AI????????
;==========================================================================
;                Notes
;==========================================================================
;notes:
;-Enemy projectile now has a PlayerID use PlayerID(helper(33333333),var(3)) as a redirect.
;
;base examples of trigger use: 
;
;;Enemy projectile helper distance from character.
;trigger1 = PlayerIDExist(helper(33333333),var(3))
;trigger1 = PlayerID(helper(33333333),var(3)), p2bodydist x 
;
;;Enemy projectile helper velocity.
;trigger1 = PlayerIDExist(helper(33333333),var(3))
;trigger1 = PlayerID(helper(33333333),var(3)), Vel X
;
;==========================================================================
;                Helper var usage.
;==========================================================================
; numhelper(33333333) Variable usage:
; This is a record of the variables that are used
;
; var(0) - highest playerid + 1
; var(3) - projectile player id while it exists
; 
;==========================================================================
;Ink's Projectile Detection
[Statedef 33333333]
type = A
movetype = I
physics = N
ctrl = 0
velset = 0, 0
 
;==========================================================================
;                Config Section
;==========================================================================
anim = 9999                   ; blank animation
 
;==========================================================================
[state 33333333, Clipboard] 
type = DisplayToClipboard
trigger1 = 1
text = "Highest Playerid = %d , Projectile helper's PlayerId = %d\nBy Inktrebuchet"
params = var(0)-1, var(4)
 
;==========================================================================
;                Detect Enemy Projectile Helper
;==========================================================================
[State 33333333, 0]
type = Null
trigger1 = var(0) = 0
trigger1 = (var(0) := id)
ignorehitpause = 1
 
[state 33333333, 1] 
type = varadd
trigger1 = PlayerIdExist(var(0)) 
trigger2 = PlayerIdExist(var(0)+1) 
trigger3 = PlayerIdExist(var(0)+2) 
trigger4 = PlayerIdExist(var(0)+3) 
trigger5 = PlayerIdExist(var(0)+4) 
trigger6 = PlayerIdExist(var(0)+5) 
trigger7 = PlayerIdExist(var(0)+6) 
trigger8 = PlayerIdExist(var(0)+7) 
trigger9 = PlayerIdExist(var(0)+8) 
trigger10 = PlayerIdExist(var(0)+9) 
trigger11 = PlayerIdExist(var(0)+10) 
trigger12 = PlayerIdExist(var(0)+11) 
trigger13 = PlayerIdExist(var(0)+12) 
trigger14 = PlayerIdExist(var(0)+13) 
trigger15 = PlayerIdExist(var(0)+14) 
trigger16 = PlayerIdExist(var(0)+15) 
trigger17 = PlayerIdExist(var(0)+16) 
trigger18 = PlayerIdExist(var(0)+17) 
trigger19 = PlayerIdExist(var(0)+18) 
trigger20 = PlayerIdExist(var(0)+19) 
trigger21 = PlayerIdExist(var(0)+20) 
trigger22 = PlayerIdExist(var(0)+21) 
trigger23 = PlayerIdExist(var(0)+22) 
trigger24 = PlayerIdExist(var(0)+23) 
trigger25 = PlayerIdExist(var(0)+24) 
trigger26 = PlayerIdExist(var(0)+25) 
v = 0
value = 1
ignorehitpause = 1
 
[State 33333333, 2]
type = Null
triggerall = PlayerIdExist(Root,ID)
trigger1 = PlayerIdExist(var(0)-1)
trigger1 = IfElse(root,teamside = 1, PlayerID(var(0)-1),teamside = 2, PlayerID(var(0)-1),teamside = 1)
trigger1 = PlayerID(var(0)-1),hitdefattr = ASC, NP, SP, HP
trigger1 = var(4) := (var(0)-1)
trigger2 = PlayerIdExist(var(0)-2)
trigger2 = IfElse(root,teamside = 1, PlayerID(var(0)-2),teamside = 2, PlayerID(var(0)-2),teamside = 1)
trigger2 = PlayerID(var(0)-2),hitdefattr = ASC, NP, SP, HP
trigger2 = var(4) := (var(0)-2)
trigger3 = PlayerIdExist(var(0)-3)
trigger3 = IfElse(root,teamside = 1, PlayerID(var(0)-3),teamside = 2, PlayerID(var(0)-3),teamside = 1)
trigger3 = PlayerID(var(0)-3),hitdefattr = ASC, NP, SP, HP
trigger3 = var(4) := (var(0)-3)
trigger4 = PlayerIdExist(var(0)-4)
trigger4 = IfElse(root,teamside = 1, PlayerID(var(0)-4),teamside = 2, PlayerID(var(0)-4),teamside = 1)
trigger4 = PlayerID(var(0)-4),hitdefattr = ASC, NP, SP, HP
trigger4 = var(4) := (var(0)-4)
trigger5 = PlayerIdExist(var(0)-5)
trigger5 = IfElse(root,teamside = 1, PlayerID(var(0)-5),teamside = 2, PlayerID(var(0)-5),teamside = 1)
trigger5 = PlayerID(var(0)-5),hitdefattr = ASC, NP, SP, HP
trigger5 = var(4) := (var(0)-5)
trigger6 = PlayerIdExist(var(0)-6)
trigger6 = IfElse(root,teamside = 1, PlayerID(var(0)-6),teamside = 2, PlayerID(var(0)-6),teamside = 1)
trigger6 = PlayerID(var(0)-6),hitdefattr = ASC, NP, SP, HP
trigger6 = var(4) := (var(0)-6)
trigger7 = PlayerIdExist(var(0)-7)
trigger7 = IfElse(root,teamside = 1, PlayerID(var(0)-7),teamside = 2, PlayerID(var(0)-7),teamside = 1)
trigger7 = PlayerID(var(0)-7),hitdefattr = ASC, NP, SP, HP
trigger7 = var(4) := (var(0)-7)
trigger8 = PlayerIdExist(var(0)-8)
trigger8 = IfElse(root,teamside = 1, PlayerID(var(0)-8),teamside = 2, PlayerID(var(0)-8),teamside = 1)
trigger8 = PlayerID(var(0)-8),hitdefattr = ASC, NP, SP, HP
trigger8 = var(4) := (var(0)-8)
trigger9 = PlayerIdExist(var(0)-9)
trigger9 = IfElse(root,teamside = 1, PlayerID(var(0)-9),teamside = 2, PlayerID(var(0)-9),teamside = 1)
trigger9 = PlayerID(var(0)-9),hitdefattr = ASC, NP, SP, HP
trigger9 = var(4) := (var(0)-9)
trigger10 = PlayerIdExist(var(0)-10)
trigger10 = IfElse(root,teamside = 1, PlayerID(var(0)-10),teamside = 2, PlayerID(var(0)-10),teamside = 1)
trigger10 = PlayerID(var(0)-10),hitdefattr = ASC, NP, SP, HP
trigger10 = var(4) := (var(0)-10)
ignorehitpause = 1
 
[State 33333333, BindToRoot]
type = BindToRoot
trigger1 = PlayerIdExist(Root,ID)
time = 1
facing = 1
pos =0,-2
ignorehitpause = 1

;---------------------------------------------------------------------------
; AI Learning 
[Statedef 18000]
type = U
movetype = I
physics = N
anim = 9999

[State 0, BindToRoot]
type = BindToRoot
trigger1 = 1
pos = 0,root,const(size.head.pos.y)

[State 0, Safety]
type = HitBy
trigger1 = 1
value =

[State 0, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
flag2 = invisible 

[State 0, Remember Frame Data]
type = Null
triggerall = enemynear,movetype = A
triggerall = enemy,teammode = single || enemy,teammode = turns 
triggerall = enemynear,movecontact || enemynear,movereversed
triggerall = enemynear,hitdefattr != SCA,HA,HP,AT
trigger1 = !var(10)
trigger1 = !var(30)
trigger1 = enemynear,stateno != var(10)
trigger1 = enemynear,stateno != var(11)
trigger1 = enemynear,stateno != var(12)
trigger1 = enemynear,stateno != var(13)
trigger1 = enemynear,stateno != var(14)
trigger1 = enemynear,stateno != var(15)
trigger1 = enemynear,stateno != var(16)
trigger1 = enemynear,stateno != var(17)
trigger1 = enemynear,stateno != var(18)
trigger1 = enemynear,stateno != var(19)
trigger1 = enemynear,stateno != var(20)
trigger1 = enemynear,stateno != var(21)
trigger1 = enemynear,stateno != var(22)
trigger1 = enemynear,stateno != var(23)
trigger1 = enemynear,stateno != var(24)
trigger1 = enemynear,stateno != var(25)
trigger1 = enemynear,stateno != var(26)
trigger1 = enemynear,stateno != var(27)
trigger1 = enemynear,stateno != var(28)
trigger1 = enemynear,stateno != var(29)
trigger1 = var(10):=enemynear,stateno
trigger1 = var(30):=enemynear,time
trigger2 = !var(11)
trigger2 = !var(31)
trigger2 = enemynear,stateno != var(10)
trigger2 = enemynear,stateno != var(11)
trigger2 = enemynear,stateno != var(12)
trigger2 = enemynear,stateno != var(13)
trigger2 = enemynear,stateno != var(14)
trigger2 = enemynear,stateno != var(15)
trigger2 = enemynear,stateno != var(16)
trigger2 = enemynear,stateno != var(17)
trigger2 = enemynear,stateno != var(18)
trigger2 = enemynear,stateno != var(19)
trigger2 = enemynear,stateno != var(20)
trigger2 = enemynear,stateno != var(21)
trigger2 = enemynear,stateno != var(22)
trigger2 = enemynear,stateno != var(23)
trigger2 = enemynear,stateno != var(24)
trigger2 = enemynear,stateno != var(25)
trigger2 = enemynear,stateno != var(26)
trigger2 = enemynear,stateno != var(27)
trigger2 = enemynear,stateno != var(28)
trigger2 = enemynear,stateno != var(29)
trigger2 = var(11):=enemynear,stateno
trigger2 = var(31):=enemynear,time
trigger3 = !var(12)
trigger3 = !var(32)
trigger3 = enemynear,stateno != var(10)
trigger3 = enemynear,stateno != var(11)
trigger3 = enemynear,stateno != var(12)
trigger3 = enemynear,stateno != var(13)
trigger3 = enemynear,stateno != var(14)
trigger3 = enemynear,stateno != var(15)
trigger3 = enemynear,stateno != var(16)
trigger3 = enemynear,stateno != var(17)
trigger3 = enemynear,stateno != var(18)
trigger3 = enemynear,stateno != var(19)
trigger3 = enemynear,stateno != var(20)
trigger3 = enemynear,stateno != var(21)
trigger3 = enemynear,stateno != var(22)
trigger3 = enemynear,stateno != var(23)
trigger3 = enemynear,stateno != var(24)
trigger3 = enemynear,stateno != var(25)
trigger3 = enemynear,stateno != var(26)
trigger3 = enemynear,stateno != var(27)
trigger3 = enemynear,stateno != var(28)
trigger3 = enemynear,stateno != var(29)
trigger3 = var(12):=enemynear,stateno
trigger3 = var(32):=enemynear,time
trigger4 = !var(13)
trigger4 = !var(33)
trigger4 = enemynear,stateno != var(10)
trigger4 = enemynear,stateno != var(11)
trigger4 = enemynear,stateno != var(12)
trigger4 = enemynear,stateno != var(13)
trigger4 = enemynear,stateno != var(14)
trigger4 = enemynear,stateno != var(15)
trigger4 = enemynear,stateno != var(16)
trigger4 = enemynear,stateno != var(17)
trigger4 = enemynear,stateno != var(18)
trigger4 = enemynear,stateno != var(19)
trigger4 = enemynear,stateno != var(20)
trigger4 = enemynear,stateno != var(21)
trigger4 = enemynear,stateno != var(22)
trigger4 = enemynear,stateno != var(23)
trigger4 = enemynear,stateno != var(24)
trigger4 = enemynear,stateno != var(25)
trigger4 = enemynear,stateno != var(26)
trigger4 = enemynear,stateno != var(27)
trigger4 = enemynear,stateno != var(28)
trigger4 = enemynear,stateno != var(29)
trigger4 = var(13):=enemynear,stateno
trigger4 = var(33):=enemynear,time
trigger5 = !var(14)
trigger5 = !var(34)
trigger5 = enemynear,stateno != var(10)
trigger5 = enemynear,stateno != var(11)
trigger5 = enemynear,stateno != var(12)
trigger5 = enemynear,stateno != var(13)
trigger5 = enemynear,stateno != var(14)
trigger5 = enemynear,stateno != var(15)
trigger5 = enemynear,stateno != var(16)
trigger5 = enemynear,stateno != var(17)
trigger5 = enemynear,stateno != var(18)
trigger5 = enemynear,stateno != var(19)
trigger5 = enemynear,stateno != var(20)
trigger5 = enemynear,stateno != var(21)
trigger5 = enemynear,stateno != var(22)
trigger5 = enemynear,stateno != var(23)
trigger5 = enemynear,stateno != var(24)
trigger5 = enemynear,stateno != var(25)
trigger5 = enemynear,stateno != var(26)
trigger5 = enemynear,stateno != var(27)
trigger5 = enemynear,stateno != var(28)
trigger5 = enemynear,stateno != var(29)
trigger5 = var(14):=enemynear,stateno
trigger5 = var(34):=enemynear,time
trigger6 = !var(15)
trigger6 = !var(35)
trigger6 = enemynear,stateno != var(10)
trigger6 = enemynear,stateno != var(11)
trigger6 = enemynear,stateno != var(12)
trigger6 = enemynear,stateno != var(13)
trigger6 = enemynear,stateno != var(14)
trigger6 = enemynear,stateno != var(15)
trigger6 = enemynear,stateno != var(16)
trigger6 = enemynear,stateno != var(17)
trigger6 = enemynear,stateno != var(18)
trigger6 = enemynear,stateno != var(19)
trigger6 = var(15):=enemynear,stateno
trigger6 = var(35):=enemynear,time
trigger7 = !var(16)
trigger7 = !var(36)
trigger7 = enemynear,stateno != var(10)
trigger7 = enemynear,stateno != var(11)
trigger7 = enemynear,stateno != var(12)
trigger7 = enemynear,stateno != var(13)
trigger7 = enemynear,stateno != var(14)
trigger7 = enemynear,stateno != var(15)
trigger7 = enemynear,stateno != var(16)
trigger7 = enemynear,stateno != var(17)
trigger7 = enemynear,stateno != var(18)
trigger7 = enemynear,stateno != var(19)
trigger7 = enemynear,stateno != var(20)
trigger7 = enemynear,stateno != var(21)
trigger7 = enemynear,stateno != var(22)
trigger7 = enemynear,stateno != var(23)
trigger7 = enemynear,stateno != var(24)
trigger7 = enemynear,stateno != var(25)
trigger7 = enemynear,stateno != var(26)
trigger7 = enemynear,stateno != var(27)
trigger7 = enemynear,stateno != var(28)
trigger7 = enemynear,stateno != var(29)
trigger7 = var(16):=enemynear,stateno
trigger7 = var(36):=enemynear,time
trigger8 = !var(17)
trigger8 = !var(40)
trigger8 = enemynear,stateno != var(10)
trigger8 = enemynear,stateno != var(11)
trigger8 = enemynear,stateno != var(12)
trigger8 = enemynear,stateno != var(13)
trigger8 = enemynear,stateno != var(14)
trigger8 = enemynear,stateno != var(15)
trigger8 = enemynear,stateno != var(16)
trigger8 = enemynear,stateno != var(17)
trigger8 = enemynear,stateno != var(18)
trigger8 = enemynear,stateno != var(19)
trigger8 = enemynear,stateno != var(20)
trigger8 = enemynear,stateno != var(21)
trigger8 = enemynear,stateno != var(22)
trigger8 = enemynear,stateno != var(23)
trigger8 = enemynear,stateno != var(24)
trigger8 = enemynear,stateno != var(25)
trigger8 = enemynear,stateno != var(26)
trigger8 = enemynear,stateno != var(27)
trigger8 = enemynear,stateno != var(28)
trigger8 = enemynear,stateno != var(29)
trigger8 = var(17):=enemynear,stateno
trigger8 = var(37):=enemynear,time
trigger9 = !var(18)
trigger9 = !var(38)
trigger9 = enemynear,stateno != var(10)
trigger9 = enemynear,stateno != var(11)
trigger9 = enemynear,stateno != var(12)
trigger9 = enemynear,stateno != var(13)
trigger9 = enemynear,stateno != var(14)
trigger9 = enemynear,stateno != var(15)
trigger9 = enemynear,stateno != var(16)
trigger9 = enemynear,stateno != var(17)
trigger9 = enemynear,stateno != var(18)
trigger9 = enemynear,stateno != var(19)
trigger9 = enemynear,stateno != var(20)
trigger9 = enemynear,stateno != var(21)
trigger9 = enemynear,stateno != var(22)
trigger9 = enemynear,stateno != var(23)
trigger9 = enemynear,stateno != var(24)
trigger9 = enemynear,stateno != var(25)
trigger9 = enemynear,stateno != var(26)
trigger9 = enemynear,stateno != var(27)
trigger9 = enemynear,stateno != var(28)
trigger9 = enemynear,stateno != var(29)
trigger9 = var(18):=enemynear,stateno
trigger9 = var(38):=enemynear,time
trigger10 = !var(19)
trigger10 = !var(39)
trigger10 = enemynear,stateno != var(10)
trigger10 = enemynear,stateno != var(11)
trigger10 = enemynear,stateno != var(12)
trigger10 = enemynear,stateno != var(13)
trigger10 = enemynear,stateno != var(14)
trigger10 = enemynear,stateno != var(15)
trigger10 = enemynear,stateno != var(16)
trigger10 = enemynear,stateno != var(17)
trigger10 = enemynear,stateno != var(18)
trigger10 = enemynear,stateno != var(19)
trigger10 = enemynear,stateno != var(20)
trigger10 = enemynear,stateno != var(21)
trigger10 = enemynear,stateno != var(22)
trigger10 = enemynear,stateno != var(23)
trigger10 = enemynear,stateno != var(24)
trigger10 = enemynear,stateno != var(25)
trigger10 = enemynear,stateno != var(26)
trigger10 = enemynear,stateno != var(27)
trigger10 = enemynear,stateno != var(28)
trigger10 = enemynear,stateno != var(29)
trigger10 = var(19):=enemynear,stateno
trigger10 = var(39):=enemynear,time
trigger11 = !var(20)
trigger11 = !var(40)
trigger11 = enemynear,stateno != var(10)
trigger11 = enemynear,stateno != var(11)
trigger11 = enemynear,stateno != var(12)
trigger11 = enemynear,stateno != var(13)
trigger11 = enemynear,stateno != var(14)
trigger11 = enemynear,stateno != var(15)
trigger11 = enemynear,stateno != var(16)
trigger11 = enemynear,stateno != var(17)
trigger11 = enemynear,stateno != var(18)
trigger11 = enemynear,stateno != var(19)
trigger11 = enemynear,stateno != var(20)
trigger11 = enemynear,stateno != var(21)
trigger11 = enemynear,stateno != var(22)
trigger11 = enemynear,stateno != var(23)
trigger11 = enemynear,stateno != var(24)
trigger11 = enemynear,stateno != var(25)
trigger11 = enemynear,stateno != var(26)
trigger11 = enemynear,stateno != var(27)
trigger11 = enemynear,stateno != var(28)
trigger11 = enemynear,stateno != var(29)
trigger11 = var(20):=enemynear,stateno
trigger11 = var(40):=enemynear,time
trigger12 = !var(21)
trigger12 = !var(41)
trigger12 = enemynear,stateno != var(10)
trigger12 = enemynear,stateno != var(11)
trigger12 = enemynear,stateno != var(12)
trigger12 = enemynear,stateno != var(13)
trigger12 = enemynear,stateno != var(14)
trigger12 = enemynear,stateno != var(15)
trigger12 = enemynear,stateno != var(16)
trigger12 = enemynear,stateno != var(17)
trigger12 = enemynear,stateno != var(18)
trigger12 = enemynear,stateno != var(19)
trigger12 = enemynear,stateno != var(20)
trigger12 = enemynear,stateno != var(21)
trigger12 = enemynear,stateno != var(22)
trigger12 = enemynear,stateno != var(23)
trigger12 = enemynear,stateno != var(24)
trigger12 = enemynear,stateno != var(25)
trigger12 = enemynear,stateno != var(26)
trigger12 = enemynear,stateno != var(27)
trigger12 = enemynear,stateno != var(28)
trigger12 = enemynear,stateno != var(29)
trigger12 = var(21):=enemynear,stateno
trigger12 = var(41):=enemynear,time
trigger13 = !var(22)
trigger13 = !var(42)
trigger13 = enemynear,stateno != var(10)
trigger13 = enemynear,stateno != var(11)
trigger13 = enemynear,stateno != var(12)
trigger13 = enemynear,stateno != var(13)
trigger13 = enemynear,stateno != var(14)
trigger13 = enemynear,stateno != var(15)
trigger13 = enemynear,stateno != var(16)
trigger13 = enemynear,stateno != var(17)
trigger13 = enemynear,stateno != var(18)
trigger13 = enemynear,stateno != var(19)
trigger13 = enemynear,stateno != var(20)
trigger13 = enemynear,stateno != var(21)
trigger13 = enemynear,stateno != var(22)
trigger13 = enemynear,stateno != var(23)
trigger13 = enemynear,stateno != var(24)
trigger13 = enemynear,stateno != var(25)
trigger13 = enemynear,stateno != var(26)
trigger13 = enemynear,stateno != var(27)
trigger13 = enemynear,stateno != var(28)
trigger13 = enemynear,stateno != var(29)
trigger13 = var(22):=enemynear,stateno
trigger13 = var(42):=enemynear,time
trigger14 = !var(23)
trigger14 = !var(43)
trigger14 = enemynear,stateno != var(10)
trigger14 = enemynear,stateno != var(11)
trigger14 = enemynear,stateno != var(12)
trigger14 = enemynear,stateno != var(13)
trigger14 = enemynear,stateno != var(14)
trigger14 = enemynear,stateno != var(15)
trigger14 = enemynear,stateno != var(16)
trigger14 = enemynear,stateno != var(17)
trigger14 = enemynear,stateno != var(18)
trigger14 = enemynear,stateno != var(19)
trigger14 = enemynear,stateno != var(20)
trigger14 = enemynear,stateno != var(21)
trigger14 = enemynear,stateno != var(22)
trigger14 = enemynear,stateno != var(23)
trigger14 = enemynear,stateno != var(24)
trigger14 = enemynear,stateno != var(25)
trigger14 = enemynear,stateno != var(26)
trigger14 = enemynear,stateno != var(27)
trigger14 = enemynear,stateno != var(28)
trigger14 = enemynear,stateno != var(29)
trigger14 = var(23):=enemynear,stateno
trigger14 = var(43):=enemynear,time
trigger15 = !var(24)
trigger15 = !var(44)
trigger15 = enemynear,stateno != var(10)
trigger15 = enemynear,stateno != var(11)
trigger15 = enemynear,stateno != var(12)
trigger15 = enemynear,stateno != var(13)
trigger15 = enemynear,stateno != var(14)
trigger15 = enemynear,stateno != var(15)
trigger15 = enemynear,stateno != var(16)
trigger15 = enemynear,stateno != var(17)
trigger15 = enemynear,stateno != var(18)
trigger15 = enemynear,stateno != var(19)
trigger15 = enemynear,stateno != var(20)
trigger15 = enemynear,stateno != var(21)
trigger15 = enemynear,stateno != var(22)
trigger15 = enemynear,stateno != var(23)
trigger15 = enemynear,stateno != var(24)
trigger15 = enemynear,stateno != var(25)
trigger15 = enemynear,stateno != var(26)
trigger15 = enemynear,stateno != var(27)
trigger15 = enemynear,stateno != var(28)
trigger15 = enemynear,stateno != var(29)
trigger15 = var(24):=enemynear,stateno
trigger15 = var(44):=enemynear,time
trigger16 = !var(25)
trigger16 = !var(45)
trigger16 = enemynear,stateno != var(10)
trigger16 = enemynear,stateno != var(11)
trigger16 = enemynear,stateno != var(12)
trigger16 = enemynear,stateno != var(13)
trigger16 = enemynear,stateno != var(14)
trigger16 = enemynear,stateno != var(15)
trigger16 = enemynear,stateno != var(16)
trigger16 = enemynear,stateno != var(17)
trigger16 = enemynear,stateno != var(18)
trigger16 = enemynear,stateno != var(19)
trigger16 = enemynear,stateno != var(20)
trigger16 = enemynear,stateno != var(21)
trigger16 = enemynear,stateno != var(22)
trigger16 = enemynear,stateno != var(23)
trigger16 = enemynear,stateno != var(24)
trigger16 = enemynear,stateno != var(25)
trigger16 = enemynear,stateno != var(26)
trigger16 = enemynear,stateno != var(27)
trigger16 = enemynear,stateno != var(28)
trigger16 = enemynear,stateno != var(29)
trigger16 = var(25):=enemynear,stateno
trigger16 = var(45):=enemynear,time
trigger17 = !var(26)
trigger17 = !var(46)
trigger17 = enemynear,stateno != var(10)
trigger17 = enemynear,stateno != var(11)
trigger17 = enemynear,stateno != var(12)
trigger17 = enemynear,stateno != var(13)
trigger17 = enemynear,stateno != var(14)
trigger17 = enemynear,stateno != var(15)
trigger17 = enemynear,stateno != var(16)
trigger17 = enemynear,stateno != var(17)
trigger17 = enemynear,stateno != var(18)
trigger17 = enemynear,stateno != var(19)
trigger17 = enemynear,stateno != var(20)
trigger17 = enemynear,stateno != var(21)
trigger17 = enemynear,stateno != var(22)
trigger17 = enemynear,stateno != var(23)
trigger17 = enemynear,stateno != var(24)
trigger17 = enemynear,stateno != var(25)
trigger17 = enemynear,stateno != var(26)
trigger17 = enemynear,stateno != var(27)
trigger17 = enemynear,stateno != var(28)
trigger17 = enemynear,stateno != var(29)
trigger17 = var(26):=enemynear,stateno
trigger17 = var(46):=enemynear,time
trigger18 = !var(27)
trigger18 = !var(47)
trigger18 = enemynear,stateno != var(10)
trigger18 = enemynear,stateno != var(11)
trigger18 = enemynear,stateno != var(12)
trigger18 = enemynear,stateno != var(13)
trigger18 = enemynear,stateno != var(14)
trigger18 = enemynear,stateno != var(15)
trigger18 = enemynear,stateno != var(16)
trigger18 = enemynear,stateno != var(17)
trigger18 = enemynear,stateno != var(18)
trigger18 = enemynear,stateno != var(19)
trigger18 = enemynear,stateno != var(20)
trigger18 = enemynear,stateno != var(21)
trigger18 = enemynear,stateno != var(22)
trigger18 = enemynear,stateno != var(23)
trigger18 = enemynear,stateno != var(24)
trigger18 = enemynear,stateno != var(25)
trigger18 = enemynear,stateno != var(26)
trigger18 = enemynear,stateno != var(27)
trigger18 = enemynear,stateno != var(28)
trigger18 = enemynear,stateno != var(29)
trigger18 = var(27):=enemynear,stateno
trigger18 = var(47):=enemynear,time
trigger19 = !var(28)
trigger19 = !var(48)
trigger19 = enemynear,stateno != var(10)
trigger19 = enemynear,stateno != var(11)
trigger19 = enemynear,stateno != var(12)
trigger19 = enemynear,stateno != var(13)
trigger19 = enemynear,stateno != var(14)
trigger19 = enemynear,stateno != var(15)
trigger19 = enemynear,stateno != var(16)
trigger19 = enemynear,stateno != var(17)
trigger19 = enemynear,stateno != var(18)
trigger19 = enemynear,stateno != var(19)
trigger19 = enemynear,stateno != var(20)
trigger19 = enemynear,stateno != var(21)
trigger19 = enemynear,stateno != var(22)
trigger19 = enemynear,stateno != var(23)
trigger19 = enemynear,stateno != var(24)
trigger19 = enemynear,stateno != var(25)
trigger19 = enemynear,stateno != var(26)
trigger19 = enemynear,stateno != var(27)
trigger19 = enemynear,stateno != var(28)
trigger19 = enemynear,stateno != var(29)
trigger19 = var(28):=enemynear,stateno
trigger19 = var(48):=enemynear,time
trigger20 = !var(29)
trigger20 = !var(49)
trigger20 = enemynear,stateno != var(10)
trigger20 = enemynear,stateno != var(11)
trigger20 = enemynear,stateno != var(12)
trigger20 = enemynear,stateno != var(13)
trigger20 = enemynear,stateno != var(14)
trigger20 = enemynear,stateno != var(15)
trigger20 = enemynear,stateno != var(16)
trigger20 = enemynear,stateno != var(17)
trigger20 = enemynear,stateno != var(18)
trigger20 = enemynear,stateno != var(19)
trigger20 = enemynear,stateno != var(20)
trigger20 = enemynear,stateno != var(21)
trigger20 = enemynear,stateno != var(22)
trigger20 = enemynear,stateno != var(23)
trigger20 = enemynear,stateno != var(24)
trigger20 = enemynear,stateno != var(25)
trigger20 = enemynear,stateno != var(26)
trigger20 = enemynear,stateno != var(27)
trigger20 = enemynear,stateno != var(28)
trigger20 = enemynear,stateno != var(29)
trigger20 = var(29):=enemynear,stateno
trigger20 = var(49):=enemynear,time
ignorehitpause = 0

[State 0, Remember Frame Data]
type = Null
trigger1 = enemynear,stateno = var(10)
trigger1 = var(58):=var(10)||1
trigger1 = var(59):=var(30)||1
trigger2 = enemynear,stateno = var(11)
trigger2 = var(58):=var(11)||1
trigger2 = var(59):=var(31)||1
trigger3 = enemynear,stateno = var(12)
trigger3 = var(58):=var(12)||1
trigger3 = var(59):=var(32)||1
trigger4 = enemynear,stateno = var(13)
trigger4 = var(58):=var(13)||1
trigger4 = var(59):=var(33)||1
trigger5 = enemynear,stateno = var(14)
trigger5 = var(58):=var(14)||1
trigger5 = var(59):=var(34)||1
trigger6 = enemynear,stateno = var(15)
trigger6 = var(58):=var(15)||1
trigger6 = var(59):=var(35)||1
trigger7 = enemynear,stateno = var(16)
trigger7 = var(58):=var(16)||1
trigger7 = var(59):=var(36)||1
trigger8 = enemynear,stateno = var(17)
trigger8 = var(58):=var(17)||1
trigger8 = var(59):=var(37)||1
trigger9 = enemynear,stateno = var(18)
trigger9 = var(58):=var(18)||1
trigger9 = var(59):=var(38)||1
trigger10 = enemynear,stateno = var(19)
trigger10 = var(58):=var(19)||1
trigger10 = var(59):=var(39)||1
trigger11 = enemynear,stateno = var(20)
trigger11 = var(58):=var(20)||1
trigger11 = var(59):=var(40)||1
trigger12 = enemynear,stateno = var(21)
trigger12 = var(58):=var(21)||1
trigger12 = var(59):=var(41)||1
trigger13 = enemynear,stateno = var(22)
trigger13 = var(58):=var(22)||1
trigger13 = var(59):=var(42)||1
trigger14 = enemynear,stateno = var(23)
trigger14 = var(58):=var(23)||1
trigger14 = var(59):=var(43)||1
trigger15 = enemynear,stateno = var(24)
trigger15 = var(58):=var(24)||1
trigger15 = var(59):=var(44)||1
trigger16 = enemynear,stateno = var(25)
trigger16 = var(58):=var(25)||1
trigger16 = var(59):=var(45)||1
trigger17 = enemynear,stateno = var(26)
trigger17 = var(58):=var(26)||1
trigger17 = var(59):=var(46)||1
trigger18 = enemynear,stateno = var(27)
trigger18 = var(58):=var(27)||1
trigger18 = var(59):=var(47)||1
trigger19 = enemynear,stateno = var(28)
trigger19 = var(58):=var(28)||1
trigger19 = var(59):=var(48)||1
trigger20 = enemynear,stateno = var(29)
trigger20 = var(58):=var(29)||1
trigger20 = var(59):=var(49)||1

[State 0, Null]
type = Null
triggerall = enemynear,movetype != A
trigger1 = var(58):=0||1
trigger1 = var(59):=0||1

;---------------------
; Jump In Success Rate

[State 0, Reset]
type = VarSet
trigger1 = !time
trigger2 = fvar(11)>=600
fvar(10) = 1
ignorehitpause = 1

[State 0, Reset]
type = VarSet
trigger1 = root,movetype = H
trigger1 = root,prevstateno = [600,1999]
trigger2 = fvar(11) >= 600
fvar(11) = 0
ignorehitpause = 1

[State 0, VarAdd]
type = VarAdd
triggerall = root,statetype = A
triggerall = root,prevstateno = [600,1999]
triggerall = root,stateno != [120,159]
triggerall = fvar(10) > 0
trigger1 = root,movetype = H
trigger1 = root,time = 1
fvar(10) = -0.25
ignorehitpause = 1

[State 0, VarSet]
type = VarAdd
trigger1 = root,movetype != H
trigger1 = fvar(10) < 1
fvar(11) = 1

;---------------------

[State 0, DisplayToClipboard]
type = DisplayToClipboard
trigger1 = 1
text = "var(58) = %d  var(59) = %d"
params = var(58),var(59)

;---------------------------------------------------------------------------
; Jump Start - Neutral
[Statedef 37]
type    = S
physics = S
anim = 40
ctrl = 0
sprpriority = 1
facep2 = 1

[State 40, 2]
type = VarSet
trigger1 = 1
sysvar(1) = 0

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, const(velocity.jump.neu.x), ifelse(sysvar(1)=1, const(velocity.jump.fwd.x), const(velocity.jump.back.x)))
y = const(velocity.jump.y)

[State 40, 5]
type = VelSet
trigger1 = AnimTime = 0
trigger1 = fvar(0) >= 100
x = const(velocity.runjump.fwd.x)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Jump Start - Fwd
[Statedef 38]
type    = S
physics = S
anim = 40
ctrl = 0
sprpriority = 1
facep2 = 1

[State 40, 2]
type = VarSet
trigger1 = 1
sysvar(1) = 1

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, const(velocity.jump.neu.x), ifelse(sysvar(1)=1, const(velocity.jump.fwd.x), const(velocity.jump.back.x)))
y = const(velocity.jump.y)

[State 40, 5]
type = VelSet
triggerall = AnimTime = 0
trigger1 = fvar(0) >= 75
trigger2 = enemynear(var(57)),vel x <= -const(velocity.jump.fwd.x)
x = const(velocity.runjump.fwd.x)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Jump Start - Back
[Statedef 39]
type    = S
physics = S
anim = 40
ctrl = 0
sprpriority = 1
facep2 = 1

[State 40, 2]
type = VarSet
trigger1 = 1
sysvar(1) = -1

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, const(velocity.jump.neu.x), ifelse(sysvar(1)=1, const(velocity.jump.fwd.x), const(velocity.jump.back.x)))
y = const(velocity.jump.y)

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; Walk
[Statedef 21]
type    = S
physics = S
sprpriority = 0

[State 0, Move Forward]
type = VarSet
triggerall = enemynear(var(57)),alive
triggerall = frontedgedist >= 10
triggerall = !inguarddist || var(3) > 0
triggerall = !(fvar(10) <= 50*(enemynear(var(57)),vel x)) || (random <= 25 + (25 * (enemynear(var(57)),vel x < 0)))
triggerall = var(56) < 1
trigger1 = !time
trigger2 = fvar(10) > 0
v = 56
value = 1

[State 0, Move Back]
type = VarSet
triggerall = enemynear(var(57)),alive
triggerall = backedgedist >= 10
triggerall = enemynear(var(57)),stateno != [120,159]
triggerall = enemynear(var(57)),movetype != H || enemynear(var(57)),statetype = L
triggerall = enemynear(var(57)),facing != facing
triggerall = !inguarddist
triggerall = fvar(10) >= 0 || enemynear(var(57)),statetype != A
triggerall = var(56) > -1
trigger1 = fvar(10) < 0 || (enemynear(var(57)),statetype = L && p2bodydist x <= 40)
trigger2 = enemynear(var(57)),vel x > 0
trigger2 = fvar(10) <= (enemynear(var(57)),vel x)*7
v = 56
value = -1

[State 20, 1]
type = VelSet
trigger1 = var(56) = 1
x = const(velocity.walk.fwd.x) 

[State 20, 2]
type = VelSet
trigger1 = var(56) = -1
x = const(velocity.walk.back.x)

[State 20, 3]
type = ChangeAnim
triggerall = vel x > 0
trigger1 = Anim != 20 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 20

[State 20, 4]
type = ChangeAnim
triggerall = vel x < 0
trigger1 = Anim != 21 && Anim != 5
trigger2 = Anim = 5 && AnimTime = 0
value = 21

[State 20, PlaySnd]
type = PlaySnd
trigger1 = anim = 20 && animelem = 4 || animelem = 10
value = S20,0+random%5
channel = -1

[State 20, PlaySnd]
type = PlaySnd
trigger1 = anim = 21 && animelem = 4 || animelem = 10
value = S20,0+random%5
channel = -1

[State 0, ChangeState]
type = ChangeState
trigger1 = !var(3)
trigger1 = inguarddist
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; Jump Start
[Statedef 41]
type    = S
physics = S
anim = 40
ctrl = 0
sprpriority = 1
facep2 = 1

[State 40, 2]
type = VarSet
trigger1 = 1
sysvar(1) = 0

[State 40, 2]
type = VarSet
triggerall = fvar(10) >= 0
triggerall = frontedgedist >= 10
trigger1 = enemynear(var(57)),vel x < 0 || enemynear(var(57)),backedgedist <= 20
trigger2 = enemynear(var(57)),vel x <= 0
trigger2 = enemynear(var(57)),movetype = H
trigger3 = backedgedist <= 20
trigger4 = fvar(10) >= 30
sysvar(1) = 1

[State 40, 2]
type = VarSet
triggerall = fvar(10) >= 0
triggerall = backedgedist >= 30
triggerall = enemynear(var(57)),vel x >= 0
triggerall = enemynear(var(57)),movetype != H
trigger1 = inguarddist
trigger2 = fvar(10) <= 60
trigger2 = enemynear(var(57)),vel x > 0
trigger2 = random <= 50+(enemynear(var(57)),vel x * 3)
trigger3 = frontedgedist <= 30
trigger3 = random <= (200 + (200 * (enemynear(var(57)),statetype = L)))
trigger4 = fvar(10) < -10
sysvar(1) = -1

[State 40, 4]
type = VelSet
trigger1 = AnimTime = 0
x = ifelse(sysvar(1)=0, const(velocity.jump.neu.x), ifelse(sysvar(1)=1, const(velocity.jump.fwd.x), const(velocity.jump.back.x)))
y = const(velocity.jump.y)

[State 40, 5]
type = VelSet
trigger1 = AnimTime = 0
trigger1 = prevstateno = 100 ;RUN_FWD
trigger1 = sysvar(1) = 1
x = const(velocity.runjump.fwd.x)

[State 0]
type = Explod
trigger1 =Time = 0
trigger1 =var(25)=0
ID = 474
anim = 6059
postype = p1
pos = 0, 0
bindtime = 1
removetime = -2
ownpal = 1
sprpriority = 2

[State 40, 6]
type = ChangeState
trigger1 = AnimTime = 0
value = 50
ctrl = 1

;---------------------------------------------------------------------------
; GUARD (start)
[Statedef 120]
type = U    ;Leave state type unchanged
physics = U ;Leave physics unchanged

[State 120, 1]
type = ChangeAnim
trigger1 = Time = 0
value = 120 + (statetype = C) + (statetype = A)*2

[State 120, 2]
type = StateTypeSet
trigger1 = Time = 0 && statetype = S
physics = S

[State 120, 3]
type = StateTypeSet
trigger1 = Time = 0 && statetype = C
physics = C

[State 120, 4]
type = StateTypeSet
trigger1 = Time = 0 && statetype = A
physics = A

[State 120, Hi to Lo]
type = StateTypeSet
triggerall = statetype = S 
trigger1 =  command = "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 1
statetype = C
physics = C

[State 120, Lo to Hi]
type = StateTypeSet
triggerall = statetype = C
trigger1 = command != "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 0
statetype = S
physics = S

[State 120, 5]
type = ChangeState
trigger1 = AnimTime = 0 || AILevel
value = 130 + (statetype = C) + (statetype = A)*2

[State 132, Stop Guarding]
type = ChangeState
trigger1 = !AILevel && command != "holdback"
trigger2 = !inguarddist
trigger3 = AIlevel && numenemy
trigger3 = enemynear(var(57)), hitdefattr = SCA,AT ;|| var(43) > 0
value = 140

;---------------------------------------------------------------------------
; Stand guard (guarding)
[Statedef 130]
type    = S
physics = S

[State 130, 1]
type = ChangeAnim
trigger1 = Anim != 130
value = 130

[State 130, Hi to Lo]
type = ChangeState
trigger1 = !AILevel
trigger1 = command = "holddown"
trigger2 = AILevel
trigger2 = var(44) = 1
value = 131

[State 132, Stop Guarding]
type = ChangeState
trigger1 = !AILevel && command != "holdback"
trigger2 = !inguarddist
trigger3 = AIlevel && numenemy
trigger3 = enemynear(var(57)), hitdefattr = SCA,AT ;|| var(43) > 0
value = 140

;---------------------------------------------------------------------------
; Crouch guard (guarding)
[Statedef 131]
type    = C
physics = C

[State 131, 1]
type = ChangeAnim
trigger1 = Anim != 131
value = 131

[State 131, Lo to Hi]
type = ChangeState
trigger1 = !AILevel
trigger1 = command != "holddown"
trigger2 = AILevel
trigger2 = var(44) = 0
value = 130

[State 132, Stop Guarding]
type = ChangeState
trigger1 = !AILevel && command != "holdback"
trigger2 = !inguarddist
trigger3 = AIlevel && numenemy
trigger3 = enemynear(var(57)), hitdefattr = SCA, AT || var(43) > 0
value = 140

;---------------------------------------------------------------------------
; Air guard (guarding)
[Statedef 132]
type    = A
physics = N

[State 132, 1]
type = ChangeAnim
trigger1 = Anim != 132
value = 132

[State 132, 2]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 132, 3]
type = VarSet
trigger1 = 1
sysvar(0) = (pos y >= 0) && (vel y > 0)

[State 132, 4]
type = VelSet
trigger1 = sysvar(0)
y = 0

[State 132, 5]
type = PosSet
trigger1 = sysvar(0)
y = 0

[State 132, 6]
type = ChangeState
trigger1 = sysvar(0)
trigger1 = (!AILevel && command = "holdback") || AILevel
trigger1 = inguarddist
value = 130

[State 132, 7]
type = ChangeState
trigger1 = sysvar(0)
value = 52

[State 132, Stop Guarding]
type = ChangeState
trigger1 = !AILevel && command != "holdback"
trigger2 = !inguarddist
trigger3 = AIlevel && numenemy
trigger3 = enemynear(var(57)), hitdefattr = SCA, AT ;|| var(43) > 0
value = 140

;---------------------------------------------------------------------------
; Guard (end)
[Statedef 140]
type = U    ;Leave state type unchanged
physics = U ;Leave physics unchanged
ctrl = 1

[State 140, 1]
type = ChangeAnim
trigger1 = Time = 0
value = 140 + (statetype = C) + (statetype = A)*2

[State 140, 2]
type = StateTypeSet
trigger1 = Time = 0 && statetype = S
physics = S

[State 140, 3]
type = StateTypeSet
trigger1 = Time = 0 && statetype = C
physics = C

[State 140, 4]
type = StateTypeSet
trigger1 = Time = 0 && statetype = A
physics = A

[State 140, Hi to Lo]
type = StateTypeSet
triggerall = statetype = S
trigger1 = command = "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 1
statetype = C
physics = C

[State 140, Lo to Hi]
type = StateTypeSet
triggerall = statetype = C 
trigger1 = command != "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 0
statetype = S
physics = S

;[State 140, 5] ;Implemented within engine
;type = ChangeState
;trigger1 = AnimTime = 0
;value = (statetype = C)*11 + (statetype = A)*51

;---------------------------------------------------------------------------
; Stand guard hit (shaking)
[Statedef 150]
type    = S
movetype= H
physics = N
velset = 0,0

[State 150, 1]
type = ChangeAnim
trigger1 = 1
value = 150

[State 150, 2]
type = ChangeState
trigger1 = HitShakeOver
value = 151 + 2*(command = "holddown"&&!AIlevel||AILevel&&var(44)>0)

[State 150, Hi to Lo]
type = StateTypeSet
triggerall = statetype = S
trigger1 = command = "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 1
statetype = C
physics = C

[State 150, Lo to Hi]
type = StateTypeSet
triggerall = statetype = C 
trigger1 = command != "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 0
statetype = S
physics = S

[State 150, 3]
type = ForceFeedback
trigger1 = time = 0
waveform = square
time = 3

;---------------------------------------------------------------------------
; Stand guard hit (knocked back)
[Statedef 151]
type    = S
movetype= H
physics = S
anim = 150

[State 151, 1]
type = HitVelSet
trigger1 = Time = 0
x = 1

[State 151, 2]
type = VelSet
trigger1 = Time = GetHitVar(slidetime)
trigger2 = HitOver
x = 0

[State 151, 3]
type = CtrlSet
trigger1 = Time = GetHitVar(ctrltime)
value = 1

[State 151, Hi to Lo]
type = StateTypeSet
triggerall = statetype = S
trigger1 = command = "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 1
statetype = C
physics = C

[State 151, Lo to Hi]
type = StateTypeSet
triggerall = statetype = C 
trigger1 = command != "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 0
statetype = S
physics = S

[State 151, 4]
type = ChangeState
trigger1 = HitOver
value = 130
ctrl = 1

;---------------------------------------------------------------------------
; Crouch guard hit (shaking)
[Statedef 152]
type    = C
movetype= H
physics = N
velset = 0,0

[State 152, 1]
type = ChangeAnim
trigger1 = 1
value = 151

[State 152, 3]
type = ChangeState
trigger1 = HitShakeOver
value = 151 + 2*(command = "holddown"&&!AIlevel||AILevel&&var(44)>0)

[State 152, Hi to Lo]
type = StateTypeSet
triggerall = statetype = S
trigger1 = command = "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 1
statetype = C
physics = C

[State 152, Lo to Hi]
type = StateTypeSet
triggerall = statetype = C 
trigger1 = command != "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 0
statetype = S
physics = S

[State 152, 4]
type = ForceFeedback
trigger1 = time = 0
waveform = square
time = 4

;---------------------------------------------------------------------------
; Crouch guard hit (knocked back)
[Statedef 153]
type    = C
movetype= H
physics = C
anim = 151

[State 153, 1]
type = HitVelSet
trigger1 = Time = 0
x = 1

[State 153, 2]
type = VelSet
trigger1 = Time = GetHitVar(slidetime)
trigger2 = HitOver
x = 0

[State 153, 3]
type = CtrlSet
trigger1 = Time = GetHitVar(ctrltime)
value = 1

[State 153, Hi to Lo]
type = StateTypeSet
triggerall = statetype = S
trigger1 = command = "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 1
statetype = C
physics = C

[State 153, Lo to Hi]
type = StateTypeSet
triggerall = statetype = C 
trigger1 = command != "holddown"
trigger1 = !AILevel 
trigger2 = AILevel
trigger2 = var(44) = 0
statetype = S
physics = S

[State 153, 4]
type = ChangeState
trigger1 = HitOver
value = 131
ctrl = 1

;---------------------------------------------------------------------------
; Air guard hit (shaking)
[Statedef 154]
type    = A
movetype= H
physics = N
velset = 0,0

[State 154, 1]
type = ChangeAnim
trigger1 = 1
value = 152

[State 154, 2]
type = ChangeState
trigger1 = HitShakeOver
value = 155 ;AGUARDHIT2

[State 154, 3]
type = ForceFeedback
trigger1 = time = 0
waveform = square
time = 4

;---------------------------------------------------------------------------
; Air guard hit (knocked away)
[Statedef 155]
type    = A
movetype= H
physics = N
anim = 152

[State 155, 1]
type = HitVelSet
trigger1 = Time = 0
x = 1
y = 1

[State 155, 2]
type = VelAdd
trigger1 = 1
y = Const(movement.yaccel)

[State 155, 3]
type = CtrlSet
trigger1 = Time = GetHitVar(ctrltime)
value = 1

[State 155, 4]
type = VarSet
trigger1 = 1
sysvar(0) = (pos y >= 0) && (vel y > 0)

[State 155, 5]
type = VelSet
trigger1 = sysvar(0)
y = 0

[State 155, 6]
type = PosSet
trigger1 = sysvar(0)
y = 0

[State 155, 6]
type = ChangeState
trigger1 = sysvar(0)
trigger1 = (!AILevel && command = "holdback") || AILevel
trigger1 = inguarddist
value = 130

[State 155, 7]
type = ChangeState
trigger1 = sysvar(0)
value = 52

;---------------------------------------------------------------------------
; Dash Cancel
[Statedef 13]
type    = C
physics = C
anim = 10

[State 10, 1]
type = VelMul
trigger1 = Time = 0
x = .75

[State 10, 2] ;Stop moving if low velocity
type = VelSet
trigger1 = abs(vel x) < Const(movement.crouch.friction.threshold)
x = 0

[State 10, 3]
type = ChangeState
trigger1 = AnimTime = 0
value = 12

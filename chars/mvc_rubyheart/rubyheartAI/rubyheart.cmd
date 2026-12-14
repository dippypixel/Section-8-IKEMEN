[Remap] 
x = x
y = y
z = z
a = a
b = b
c = c
s = s
 
[Defaults] 
command.time = 15
command.buffer.time = 3
 
; スーパーコンボ 
	 
[Command] 
name = "cx2az"
command = ~c, x, D, a, z
time = 60
 	
[Command] 
name = "236_PP"
command = ~D, DF, F, x+y
[Command]
name = "236_PP"
command = ~D, DF, F, x+z
[Command]
name = "236_PP"
command = ~D, DF, F, y+z
 
[Command] 
name = "214_KK"
command = ~D, DB, B, a+b
[Command]
name = "214_KK"
command = ~D, DB, B, a+c
[Command]
name = "214_KK"
command = ~D, DB, B, b+c
 
[Command] 
name = "236_KK"
command = ~D, DF, F, a+b
[Command]
name = "236_KK"
command = ~D, DF, F, a+c
[Command]
name = "236_KK"
command = ~D, DF, F, b+c
  
; 必殺技 





	 
[Command] 
name = "236_x"
command = ~D, DF, F, x

[Command]
name = "236_y"
command = ~D, DF, F, y

[Command]
name = "236_z"
command = ~D, DF, F, z
 
[Command] 
name = "236_a"
command = ~D, DF, F, a

[Command]
name = "236_b"
command = ~D, DF, F, b

[Command]
name = "236_c"
command = ~D, DF, F, c
 
[Command] 
name = "214_a"
command = ~D, DB, B, a

[Command]
name = "214_b"
command = ~D, DB, B, b

[Command]
name = "214_c"
command = ~D, DB, B, c
 
[Command] 
name = "63214_x"
command = ~F, $D, B, x
time = 20

[Command]
name = "63214_y"
command = ~F, $D, B, y
time = 20

[Command]
name = "63214_z"
command = ~F, $D, B, z
time = 20
 
  
;Required (do not remove) 
	 
[Command] 
name = "highjump"
command = $D, $U
time = 8

[Command]
name = "recovery"
command = x+y
time = 1
[Command]
name = "recovery"
command = y+z
time = 1
[Command]
name = "recovery"
command = y+z
time = 1

[Command]
name = "FF"
command = F, F
time = 10

[Command]
name = "BB"
command = B, B
time = 10

[Command]
name = "a"
command = a
time = 1
buffer.time = 1

[Command]
name = "b"
command = b
time = 1
buffer.time = 1

[Command]
name = "c"
command = c
time = 1
buffer.time = 1

[Command]
name = "x"
command = x
time = 1
buffer.time = 1

[Command]
name = "y"
command = y
time = 1
buffer.time = 1

[Command]
name = "z"
command = z
time = 1
buffer.time = 1

[Command]
name = "start"
command = s
time = 1
buffer.time = 1

[Command]
name = "holdfwd"
command = /$F
time = 1
buffer.time = 1

[Command]
name = "holdback"
command = /$B
time = 1
buffer.time = 1

[Command]
name = "holdup"
command = /$U
time = 1
buffer.time = 1

[Command]
name = "holddown"
command = /$D
time = 1
buffer.time = 1

[Command]
name = "hold_a"
command = /a
time = 1
buffer.time = 1

[Command]
name = "hold_b"
command = /b
time = 1
buffer.time = 1

[Command]
name = "hold_c"
command = /c
time = 1
buffer.time = 1

[Command]
name = "hold_x"
command = /x
time = 1
buffer.time = 1

[Command]
name = "hold_y"
command = /y
time = 1
buffer.time = 1

[Command]
name = "hold_z"
command = /z
time = 1
buffer.time = 1

[Command]
name = "hold_start"
command = /s
time = 1
buffer.time = 1

[Command]
name = "dash"
command = x+y
time = 1
buffer.time = 1
[Command]
name = "dash"
command = x+z
time = 1
buffer.time = 1
[Command]
name = "dash"
command = y+z
time = 1
buffer.time = 1
  
[Statedef -1] 
 





[State -2:         VarSet];■AI+立ち回り設定■
type     = Varset
triggerall = Var(59)=0 && AIlevel
triggerall=(RoundState =2)
trigger1 = alive && ctrl
v        = 59
value    =              1        ;(1以上でAIon、0でoff。レベルは1~3)



[State -2:         VarSet];■AI+コンボ設定■
type     = Varadd
triggerall = Var(59)=[1,9]
trigger1 = alive
v        = 59
value    =10*           1        ;(レベルは1~3)



[State -2:         VarSet];■移動起き上がりのオンオフ■
type     = Varadd
triggerall = Var(59)=[1,99]
trigger1 = alive
v        = 59
value    =100*          1        ;(1でon、0でoff)



[State -2:         VarSet];■ガード設定■
type     = VarSet
triggerall = alive
trigger1=var(48) !=100
trigger2=(fvar(34)>0 && fvar(33) !=enemynear(Var(36)),stateno)||(fvar(34)=0 && fvar(33) !=enemynear(Var(36)),stateno)
trigger3=enemynear(Var(36)),movetype !=A
trigger4=(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
v        = 48
value    =             9      ;(0~11、数字を上げるほど硬く。11で超反応で投げに対応)



[State -2:         VarSet];■アドガ設定■
type     = VarSet
triggerall = alive
trigger1=var(56) !=100
trigger2=(fvar(34)>0 && fvar(33) !=enemynear(Var(36)),stateno)||(fvar(34)=0 && fvar(33) !=enemynear(Var(36)),stateno)
trigger3=enemynear(Var(36)),movetype !=A
trigger4=(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
v        = 56
value    =             10       ;(0~10、アドガ設定。アドガの頻度が増える)



[State -2:         VarSet];■超反応設定■
type     = VarSet
triggerall = alive
trigger1=var(45) !=100
trigger2=(fvar(34)>0 && fvar(33) !=enemynear(Var(36)),stateno)||(fvar(34)=0 && fvar(33) !=enemynear(Var(36)),stateno)
trigger3=enemynear(Var(36)),movetype !=A
trigger4=(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
v        = 45
value    =             10       ;(0~10、超反応設定。数字が高いほど攻撃に対する反撃が厳しくなる)




































[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(52) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(54) = 0

[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(10) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(11) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(12) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(13) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =0;TeamMode = turns
var(14) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(15) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(21) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(19) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(37) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(39) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(50) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(51) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(52) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(53) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(54) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
var(55) = 0

[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(2) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(3) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(4) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(5) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(6) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(7) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(8) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(9) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(10) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(11) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(12) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(13) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(14) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(15) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(16) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(17) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(18) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(19) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(20) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(21) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(22) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(23) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(24) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(25) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(26) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(27) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(28) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(29) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(30) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(31) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(32) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(33) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(34) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(35) = 0
[State -3:         VarSet]
type     = VarSet
trigger1 = RoundState = [3,4]
trigger1 =TeamMode = turns
fvar(36) = 0







[State -2:         VarSet]
type     = VarSet
triggerall = RoundState = 2 && Alive
trigger1 = var(59)
trigger1=random>var(48)*100;((var(58)+ifelse((var(55)-((ceil(var(55)/1000)-ifelse(var(55)-(ceil(var(55)/1000)*1000)<0,1,0))*1000)=[100,299]),3,0))*100)
trigger1=p2movetype=A
trigger1 = (fvar(34)>0 && fvar(33) !=enemynear(Var(36)),stateno)||(fvar(34)=0 && fvar(33) !=enemynear(Var(36)),stateno)||(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
v        = 48
value    =100
[State -2:         VarSet]
type     = VarSet
triggerall = RoundState = 2 && Alive
trigger1 = var(59)
trigger1=random>var(45)*100;((var(58)+ifelse((var(55)-((ceil(var(55)/1000)-ifelse(var(55)-(ceil(var(55)/1000)*1000)<0,1,0))*1000)=[100,299]),3,0))*100)
trigger1=p2movetype=A
trigger1 = (fvar(34)>0 && fvar(33) !=enemynear(Var(36)),stateno)||(fvar(34)=0 && fvar(33) !=enemynear(Var(36)),stateno)||(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
v        = 45
value    =100
[State -2:         VarSet]
type     = VarSet
triggerall = RoundState = 2 && Alive
trigger1 = var(59)
trigger1=random>var(56)*100;((var(58)+ifelse((var(55)-((ceil(var(55)/1000)-ifelse(var(55)-(ceil(var(55)/1000)*1000)<0,1,0))*1000)=[100,299]),3,0))*100)
trigger1=p2movetype=A
trigger1 = (fvar(34)>0 && fvar(33) !=enemynear(Var(36)),stateno)||(fvar(34)=0 && fvar(33) !=enemynear(Var(36)),stateno)||(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
v        = 56
value    =100


[State -2:         VarSet]
type     = VarSet
trigger1=var(59)>0
trigger1=RoundState !=2
v        = 59
value    =0
[State -2:         VarSet]
type     = VarSet
trigger1=var(59)<0
trigger1=RoundState=2 && ctrl
v        = 59
value    =-var(59)


[State -2, タッグ用生死判別];
Type = VarSet
triggerall = var(59)
triggerall = RoundState = 2
trigger1 = NumEnemy = 1
trigger2 = NumEnemy = 2
trigger2 = EnemyNear,life > 0
var(36) = 0
IgnoreHitPause = 1

[State -2, タッグ用生死判別];
Type = VarSet
triggerall = var(59)
triggerall = RoundState = 2
trigger1 = NumEnemy = 2
trigger1 = EnemyNear,life <= 0
var(36) = 1
IgnoreHitPause = 1












[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
trigger1=fvar(36)<=-1
trigger1=fvar(36) !=-99999
trigger1=movetype=H||stateno=[150,159]
fv = 36
value =-fvar(36)
Ignorehitpause=1










[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(28)>0 && fvar(28)-fvar(36) !=[-999,999]
triggerall=fvar(27)>0 && fvar(27)-fvar(36) !=[-999,999]
triggerall=fvar(26)>0 && fvar(26)-fvar(36) !=[-999,999]
triggerall=fvar(25)>0 && fvar(25)-fvar(36) !=[-999,999]
triggerall=fvar(24)>0 && fvar(24)-fvar(36) !=[-999,999]
triggerall=fvar(23)>0 && fvar(23)-fvar(36) !=[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(29)>=0
trigger1=fvar(36) >0
fv = 29
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(29)<0 
fv =  29
value =-fvar(29)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(28)=0||fvar(28)-fvar(36) =[-999,999]
triggerall=fvar(27)>0 && fvar(27)-fvar(36) !=[-999,999]
triggerall=fvar(26)>0 && fvar(26)-fvar(36) !=[-999,999]
triggerall=fvar(25)>0 && fvar(25)-fvar(36) !=[-999,999]
triggerall=fvar(24)>0 && fvar(24)-fvar(36) !=[-999,999]
triggerall=fvar(23)>0 && fvar(23)-fvar(36) !=[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(28)>=0
trigger1=fvar(36) >0
fv =  28
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(28)<0 
fv =  28
value =-fvar(28)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(27)=0||fvar(27)-fvar(36) =[-999,999]
triggerall=fvar(26)>0 && fvar(26)-fvar(36) !=[-999,999]
triggerall=fvar(25)>0 && fvar(25)-fvar(36) !=[-999,999]
triggerall=fvar(24)>0 && fvar(24)-fvar(36) !=[-999,999]
triggerall=fvar(23)>0 && fvar(23)-fvar(36) !=[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(27)>=0
trigger1=fvar(36) >0
fv =  27
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(27)<0 
fv =  27
value =-fvar(27)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(26)=0||fvar(26)-fvar(36) =[-999,999]
triggerall=fvar(25)>0 && fvar(25)-fvar(36) !=[-999,999]
triggerall=fvar(24)>0 && fvar(24)-fvar(36) !=[-999,999]
triggerall=fvar(23)>0 && fvar(23)-fvar(36) !=[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(26)>=0
trigger1=fvar(36) >0
fv =  26
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(26)<0 
fv =  26
value =-fvar(26)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(25)=0||fvar(25)-fvar(36) =[-999,999]
triggerall=fvar(24)>0 && fvar(24)-fvar(36) !=[-999,999]
triggerall=fvar(23)>0 && fvar(23)-fvar(36) !=[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(25)>=0
trigger1=fvar(36) >0
fv =  25
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(25)<0 
fv =  25
value =-fvar(25)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(24)=0||fvar(24)-fvar(36) =[-999,999]
triggerall=fvar(23)>0 && fvar(23)-fvar(36) !=[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(24)>=0
trigger1=fvar(36) >0
fv =  24
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(24)<0 
fv =  24
value =-fvar(24)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(23)=0||fvar(23)-fvar(36) =[-999,999]
triggerall=fvar(22)>0 && fvar(22)-fvar(36) !=[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(23)>=0
trigger1=fvar(36) >0
fv =  23
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(23)<0 
fv =  23
value =-fvar(23)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(22)=0||fvar(22)-fvar(36) =[-999,999]
triggerall=fvar(21)>0 && fvar(21)-fvar(36) !=[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(22)>=0
trigger1=fvar(36) >0
fv =  22
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(22)<0 
fv =  22
value =-fvar(22)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(21)=0||fvar(21)-fvar(36) =[-999,999]
triggerall=fvar(20)>0 && fvar(20)-fvar(36) !=[-999,999]
trigger1=fvar(21)>=0
trigger1=fvar(36) >0
fv =  21
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(21)<0 
fv =  21
value =-fvar(21)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(20)=0||fvar(20)-fvar(36) =[-999,999]
trigger1=fvar(20)>=0
trigger1=fvar(36) >0
fv =  20
value =-fvar(36)
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2stateno !=fvar(33)
trigger1=fvar(20)<0 
fv =  20
value =-fvar(20)

[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
triggerall=fvar(17)>0 && fvar(17)-p2stateno*1000 !=[-999,999]
triggerall=fvar(16)>0 && fvar(16)-p2stateno*1000 !=[-999,999]
triggerall=fvar(19)>0 && fvar(19)-p2stateno*1000 !=[-999,999]
triggerall=fvar(14)>0 && fvar(14)-p2stateno*1000 !=[-999,999]
triggerall=fvar(13)>0 && fvar(13)-p2stateno*1000 !=[-999,999]
triggerall=fvar(12)>0 && fvar(12)-p2stateno*1000 !=[-999,999]
trigger1=fvar(18)=0 && fvar(34)<2
fv = 18
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(18)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 18
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(18)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 18
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
triggerall=fvar(16)>0 && fvar(16)-p2stateno*1000 !=[-999,999]
triggerall=fvar(19)>0 && fvar(19)-p2stateno*1000 !=[-999,999]
triggerall=fvar(14)>0 && fvar(14)-p2stateno*1000 !=[-999,999]
triggerall=fvar(13)>0 && fvar(13)-p2stateno*1000 !=[-999,999]
triggerall=fvar(12)>0 && fvar(12)-p2stateno*1000 !=[-999,999]
trigger1=fvar(17)=0  && fvar(34)<2
fv = 17
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(17)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 17
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(17)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 17
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
triggerall=fvar(19)>0 && fvar(19)-p2stateno*1000 !=[-999,999]
triggerall=fvar(14)>0 && fvar(14)-p2stateno*1000 !=[-999,999]
triggerall=fvar(13)>0 && fvar(13)-p2stateno*1000 !=[-999,999]
triggerall=fvar(12)>0 && fvar(12)-p2stateno*1000 !=[-999,999]
trigger1=fvar(16)=0  && fvar(34)<2
fv = 16
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(16)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 16
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(16)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 16
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
triggerall=fvar(14)>0 && fvar(14)-p2stateno*1000 !=[-999,999]
triggerall=fvar(13)>0 && fvar(13)-p2stateno*1000 !=[-999,999]
triggerall=fvar(12)>0 && fvar(12)-p2stateno*1000 !=[-999,999]
trigger1=fvar(19)=0  && fvar(34)<2
fv = 19
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(19)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 19
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(19)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 19
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
triggerall=fvar(13)>0 && fvar(13)-p2stateno*1000 !=[-999,999]
triggerall=fvar(12)>0 && fvar(12)-p2stateno*1000 !=[-999,999]
trigger1=fvar(14)=0  && fvar(34)<2
fv = 14
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(14)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 14
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(14)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 14
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
triggerall=fvar(12)>0 && fvar(12)-p2stateno*1000 !=[-999,999]
trigger1=fvar(13)=0  && fvar(34)<2
fv = 13
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(13)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 13
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(13)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 13
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=p2movetype=A && numenemy=1
trigger1=fvar(12)=0  && fvar(34)<2
fv = 12
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(12)=1 
trigger1=p2movetype=H
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=enemynear(Var(36)),HitDefAttr =SCA,AA
trigger4=p2movetype=A && p2stateno !=fvar(33)
fv = 12
value =0
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=fvar(12)=1 
triggerall=fvar(34)>=20||(p2bodydist x<=100 && fvar(34)>10)||inguarddist
trigger1=p2stateno !=fvar(33)
fv = 12
value =(fvar(33)*1000)+ifelse(fvar(34)>999,999,fvar(34))






[State -2:         VarSet]
type     = VarSet
triggerall = RoundState = 2 && Alive
triggerall = var(59)
trigger1=fvar(36)>0
fv = 36
value =-99999
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall=fvar(36) =-99999
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 36
value =0
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall=fvar(36) !=-99999
triggerall=((movetype =H) ||stateno !=[800,899])
trigger1=fvar(33) !=enemynear(Var(36)),stateno
trigger2=(Ctrl=0&&(StateNo !=[100,149])&& (StateNo != [0,39])&&stateno!=[700,799])
trigger3=1
fv = 36
value =0
Ignorehitpause=1
[State -2:         VarSet]
type     = VarSet
triggerall = RoundState = 2 && Alive
triggerall = var(59)
triggerall=fvar(36)<=0
triggerall=fvar(36) !=-99999
triggerall=(Ctrl||(StateNo = [100,104])||(StateNo = [0,39])||(StateNo =[120,149])||((movetype !=H) &&stateno=[700,799]))
trigger1=fvar(33)>0
trigger1=fvar(33) =enemynear(Var(36)),stateno
fv = 36 
value =-(fvar(33)*1000)-ifelse(fvar(34)>999,999,fvar(34))
Ignorehitpause=1













 

[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=[0,999999]
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)=0)||(var(55)=[1,5])||fvar(36)=-99999
fv = 11
value =fvar(11)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=[1000000,1999999]
trigger1=ctrl
fv = 11
value =fvar(11)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=[1,999]
trigger1=fvar(33)>0  &&  ((stateno=[200,499])||(stateno=[100200,10230]))
fv = 11
value =-fvar(11)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=0
trigger1=fvar(33)>0  &&  ((stateno=[200,499])||(stateno=[100200,10230]))
fv = 11
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=[-1999999,-1]
trigger1=(Ctrl)||(StateNo =[120,149])||(movehit && p2stateno=[5000,5059])
fv = 11
value =ifelse(fvar(11)<=-1000000,-fvar(11)-1000000,ifelse(fvar(11)>=-999,0,-fVar(11)-(ceil(-fVar(11)/1000)-ifelse(-fVar(11)-(ceil(-fVar(11)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])
fv = 11
value =-fvar(11)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 11
value =fvar(11)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(11)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(11)-(p2stateno*100) =[-999,999])
trigger2=(fVar(11)-(ceil(fVar(11)/1000)-ifelse(fVar(11)-(ceil(fVar(11)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 11
value =fvar(11)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=[0,999999]
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)=0)||(var(55)=[1,5])||fvar(36)=-99999
fv = 6
value =fvar(6)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=[1000000,1999999]
trigger1=ctrl
fv = 6
value =fvar(6)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=[1,999]
trigger1=fvar(33)>0  &&  ((stateno=[200,499])||(stateno=[100200,10230]))
fv = 6
value =-fvar(6)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=0 && fvar(11)>999
trigger1=fvar(33)>0  &&  ((stateno=[200,499])||(stateno=[100200,10230]))
fv = 6
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=[-1999999,-1]
trigger1=(Ctrl)||(StateNo =[120,149])||(movehit && p2stateno=[5000,5059])
fv = 6
value =ifelse(fvar(6)<=-1000000,-fvar(6)-1000000,ifelse(fvar(6)>=-999,0,-fVar(6)-(ceil(-fVar(6)/1000)-ifelse(-fVar(6)-(ceil(-fVar(6)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])
fv = 6
value =-fvar(6)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 6
value =fvar(6)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(6)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(6)-(p2stateno*100) =[-999,999])
trigger2=(fVar(6)-(ceil(fVar(6)/1000)-ifelse(fVar(6)-(ceil(fVar(6)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 6
value =fvar(6)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=[0,999999]
trigger1=(movetype!=H) && stateno=[900,999]
trigger1=(fvar(33)=0);||var(18)=10
fv = 7
value =fvar(7)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=[1000000,1999999]
trigger1=ctrl
fv = 7
value =fvar(7)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=[1,999]
trigger1=fvar(33)>0  &&  (movetype!=H) && stateno=[900,999]
fv = 7
value =-fvar(7)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=0
trigger1=fvar(33)>0  &&  (movetype!=H) && stateno=[900,999]
fv = 7
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=[-1999999,-1]
trigger1=(Ctrl)||(StateNo =[120,149])||(p2movetype=H)
fv = 7
value =ifelse(fvar(7)<=-1000000,-fvar(7)-1000000,ifelse(fvar(7)>=-999,0,-fVar(7)-(ceil(-fVar(7)/1000)-ifelse(-fVar(7)-(ceil(-fVar(7)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])
fv = 7
value =-fvar(7)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 7
value =fvar(7)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(7)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(7)-(p2stateno*100) =[-999,999])
trigger2=(fVar(7)-(ceil(fVar(7)/1000)-ifelse(fVar(7)-(ceil(fVar(7)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 7
value =fvar(7)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=[0,999999]
trigger1=(movetype!=H) && stateno=[900,999]
trigger1=(fvar(33)=0);||var(18)=10
fv = 8
value =fvar(8)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=[1000000,1999999]
trigger1=ctrl
fv = 8
value =fvar(8)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=[1,999]
trigger1=fvar(33)>0  && (movetype!=H) && stateno=[900,999]
fv = 8
value =-fvar(8)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=0 && fvar(7)>999
trigger1=fvar(33)>0  && (movetype!=H) && stateno=[900,999]
fv = 8
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=[-1999999,-1]
trigger1=(Ctrl)||(StateNo =[120,149])||(p2movetype=H)
fv = 8
value =ifelse(fvar(8)<=-1000000,-fvar(8)-1000000,ifelse(fvar(8)>=-999,0,-fVar(8)-(ceil(-fVar(8)/1000)-ifelse(-fVar(8)-(ceil(-fVar(8)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])
fv = 8
value =-fvar(8)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 8
value =fvar(8)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(8)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(8)-(p2stateno*100) =[-999,999])
trigger2=(fVar(8)-(ceil(fVar(8)/1000)-ifelse(fVar(8)-(ceil(fVar(8)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 8
value =fvar(8)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=[0,999999]
trigger1=(stateno=[3000,3999])
trigger1=(fvar(33)=0);||var(18)=10
fv = 9
value =fvar(9)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=[1000000,1999999]
trigger1=ctrl
fv = 9
value =fvar(9)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=[1,999]
trigger1=fvar(33)>0  &&  (stateno=[3000,3999])
fv = 9
value =-fvar(9)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=0
trigger1=fvar(33)>0  &&  (stateno=[3000,3999])
fv = 9
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=[-1999999,-1]
trigger1=(p2movetype=H&&p2stateno>200)
fv = 9
value =ifelse(fvar(9)<=-1000000,-fvar(9)-1000000,ifelse(fvar(9)>=-999,0,-fVar(9)-(ceil(-fVar(9)/1000)-ifelse(-fVar(9)-(ceil(-fVar(9)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])||ctrl
fv = 9
value =-fvar(9)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 9
value =fvar(9)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(9)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(9)-(p2stateno*100) =[-999,999])
trigger2=(fVar(9)-(ceil(fVar(9)/1000)-ifelse(fVar(9)-(ceil(fVar(9)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 9
value =fvar(9)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=[0,999999]
trigger1=(stateno=[3000,3999])
trigger1=(fvar(33)=0);||var(18)=10
fv = 10
value =fvar(10)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=[1000000,1999999]
trigger1=ctrl
fv = 10
value =fvar(10)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=[1,999]
trigger1=fvar(33)>0  &&  (stateno=[3000,3999])
fv = 10
value =-fvar(10)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=0 && fvar(9)>999
trigger1=fvar(33)>0  &&  (stateno=[3000,3999])
fv = 10
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=[-1999999,-1]
trigger1=(p2movetype=H && p2stateno>200)
fv = 10
value =ifelse(fvar(10)<=-1000000,-fvar(10)-1000000,ifelse(fvar(10)>=-999,0,-fVar(10)-(ceil(-fVar(10)/1000)-ifelse(-fVar(10)-(ceil(-fVar(10)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])||ctrl
fv = 10
value =-fvar(10)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 10
value =fvar(10)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(10)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(10)-(p2stateno*100) =[-999,999])
trigger2=(fVar(10)-(ceil(fVar(10)/1000)-ifelse(fVar(10)-(ceil(fVar(10)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 10
value =fvar(10)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=[0,999999]
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)=0)||((var(55)!=[1,5])&&fvar(36)!=-99999)
fv = 30
value =fvar(30)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=[1000000,1999999]
trigger1=ctrl ;&& Stateno!=[1500,1599]
fv = 30
value =fvar(30)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=[1,999]
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)>0)&&((var(55)=[1,5])||fvar(36)=-99999)
fv = 30
value =-fvar(30)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=0 
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)>0)&&((var(55)=[1,5])||fvar(36)=-99999)
fv = 30
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=[-1999999,-1]
trigger1=stateno!=[1500,1599]
trigger1=(p2movetype=H && p2stateno>=200)||(ctrl && (statetype !=A) && stateno !=10)
fv = 30
value =ifelse(fvar(30)<=-1000000,-fvar(30)-1000000,ifelse(fvar(30)>=-999,0,-fVar(30)-(ceil(-fVar(30)/1000)-ifelse(-fVar(30)-(ceil(-fVar(30)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])
fv = 30
value =-fvar(30)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 30
value =fvar(30)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(30)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(30)-(p2stateno*100) =[-999,999])
trigger2=(fVar(30)-(ceil(fVar(30)/1000)-ifelse(fVar(30)-(ceil(fVar(30)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 30
value =fvar(30)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0 
triggerall=fvar(31)=[0,999999]
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)=0)||((var(55)!=[1,5])&&fvar(36)!=-99999)
fv = 31
value =fvar(31)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(31)=[1000000,1999999]
trigger1=ctrl ;&& Stateno!=[1500,1599]
fv = 31
value =fvar(31)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(31)=[1,999]
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)>0)&&((var(55)=[1,5])||fvar(36)=-99999)
fv = 31
value =-fvar(31)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
trigger1=((stateno=[200,499])||(stateno=[100200,10230]))
trigger1=(fvar(33)>0)&&((var(55)=[1,5])||fvar(36)=-99999)
fv = 31
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(31)=[-1999999,-1]
trigger1=stateno!=[1500,1599]
trigger1=(p2movetype=H && p2stateno>=200)||(ctrl && (statetype !=A) && stateno !=10)
fv = 31
value =ifelse(fvar(31)<=-1000000,-fvar(31)-1000000,ifelse(fvar(31)>=-999,0,-fVar(31)-(ceil(-fVar(31)/1000)-ifelse(-fVar(31)-(ceil(-fVar(31)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(31)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||stateno=[5100,5150]
fv = 31
value =-fvar(31)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(31)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 31
value =fvar(31)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(31)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(31)-(p2stateno*100) =[-999,999])
trigger2=(fVar(31)-(ceil(fVar(31)/1000)-ifelse(fVar(31)-(ceil(fVar(31)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 31
value =fvar(31)+2000000

[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(44)=[1,999]
trigger1=p2movetype=A && enemynear(Var(36)),HitDefAttr =SCA,AT
v = 44
value =-var(44)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(44)=0
trigger1=p2movetype=A && enemynear(Var(36)),HitDefAttr =SCA,AT
v = 44
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(44)=[-1999999,-1]
trigger1=1
v = 44
value =-var(44)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(44)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
v = 44
value =var(44)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(44)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(var(44)-(p2stateno*100) =[-999,999])
trigger2=(Var(44)-(ceil(Var(44)/1000)-ifelse(Var(44)-(ceil(Var(44)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
v = 44
value =var(44)+2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(5)=[1,999]
trigger1=p2movetype=A && enemynear(Var(36)),HitDefAttr =SCA,AT
fv = 5
value =-fvar(5)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(5)=0 && var(44)=[1000,999999]
trigger1=p2movetype=A && enemynear(Var(36)),HitDefAttr =SCA,AT
fv = 5
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(5)=[-1999999,-1]
trigger1=1
fv = 5
value =-fvar(5)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(5)>=2000000
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 5
value =fvar(5)-2000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=fvar(5)=[1,999999]
triggerall=p2movetype=A && numenemy=1
trigger1=(fvar(5)-(p2stateno*100) =[-999,999])
trigger2=(fVar(5)-(ceil(fVar(5)/1000)-ifelse(fVar(5)-(ceil(fVar(5)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) =0
fv = 5
value =fvar(5)+2000000






[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(47)=[0,999999]
trigger1=stateno=800
trigger1=(p2stateno=[0,59])||(p2stateno=[120,159])||p2statetype=A||p2movetype=A||p2movetype=H||p2bodydist x>10;||var(18)=10
v = 47
value =var(47)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(47)=[1000000,1999999]
trigger1=ctrl
v = 47
value =var(47)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0 
triggerall=var(47)=[1,999]
trigger1=(p2movetype!=A) && stateno=800 && p2bodydist x<=10 && numpartner=0 && numenemy=1
v = 47
value =-var(47)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(47)=0
trigger1=(p2movetype!=A) && stateno=800 && p2bodydist x<=10
v = 47
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(47)=[-1999999,-1]
trigger1=(StateNo =[120,149])||(p2movetype=H)
v = 47
value =ifelse(var(47)<=-1000000,-var(47)-1000000,ifelse(var(47)>=-999,0,-Var(47)-(ceil(-Var(47)/1000)-ifelse(-Var(47)-(ceil(-Var(47)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(47)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])||ctrl
v = 47
value =-var(47)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(46)=[0,999999]
trigger1=stateno=800
trigger1=(p2stateno=[0,59])||(p2stateno=[120,159])||p2statetype=A||p2movetype=A||p2movetype=H||p2bodydist x>10;||var(18)=10
v = 46
value =var(46)+1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(46)=[1000000,1999999]
trigger1=ctrl
v = 46
value =var(46)-1000000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(46)=[1,999]
trigger1=(p2movetype!=A) && stateno=800 && p2bodydist x<=10 && numpartner=0 && numenemy=1
v = 46
value =-var(46)-((ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))*1000)
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(46)=0 && var(47)>=1000
trigger1=(p2movetype!=A) && stateno=800 && p2bodydist x<=10
v = 46
value =-(ceil(fVar(33)/10)-ifelse(fVar(33)-(ceil(fVar(33)/10)*10)<0,1,0))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(46)=[-1999999,-1]
trigger1=(StateNo =[120,149])||(p2movetype=H)
v = 46
value =ifelse(var(46)<=-1000000,-var(46)-1000000,ifelse(var(46)>=-999,0,-Var(46)-(ceil(-Var(46)/1000)-ifelse(-Var(46)-(ceil(-Var(46)/1000)*1000)<0,1,0))*1000))
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(46)=[-1999999,-1]
trigger1=(movetype=H && stateno>=200)||(stateno=[5100,5150])||ctrl
v = 46
value =-var(46)











[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(39)=[-99999,0]
triggerall=(stateno=131)||(statetype=C&&stateno=[152,153])
trigger1=fvar(33)=[1,99999]
v = 39
value =-fvar(33)
[State -2:         VarSet]
type     = VarSet
triggerall=var(39)=[-99999,-1]
trigger1=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger2=life<=0
trigger3=p2movetype !=A
trigger4=stateno=[800,899]
trigger5=movetype=A
trigger6=stateno=[2100,2199]
trigger7=stateno=140
v = 39
value =0
[State -2:         VarSet]
type     = VarSet
triggerall=var(39)=[-99999,-1]
triggerall=(movetype !=H)||(stateno=[120,159])
trigger1=statetype !=C
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=stateno !=[130,159]
trigger4=(stateno!=131)&&(stateno!=[152,153])
v = 39
value =0
[State -2:         VarSet]
type     = VarSet
triggerall=var(39)<-99999
trigger1=(stateno=[120,159])||movetype !=H
v = 39
value =0
[State -2:         VarSet]
type     = VarSet
triggerall=var(39)=[-999999,-900000]
trigger1=1
v = 39
value =-var(39)-900000
[State -2:         VarSet]
type     = VarSet
triggerall=var(39)<-99999
trigger1=(stateno !=[2100,2199])&&(stateno !=[800,899])
trigger1=(stateno=[5000,5150])||(statetype=L)||((stateno >=200) && (movetype=H))
v = 39
value =-Var(39)-100000
[State -2:         VarSet]
type     = VarSet
triggerall=var(39)=[-99999,-1]
trigger1=(stateno !=[2100,2199])&&(stateno !=[800,899])&&(prevstateno=[120,159])
trigger1=(stateno=[5000,5150])||(statetype=L)||((stateno >=200) && (movetype=H))
v = 39
value =Var(39)-100000
[State -2:         VarSet]
type     = VarSet
triggerall = var(59) !=0
triggerall=var(37)=[-99999,0]
triggerall=(stateno=131)||(statetype=C&&stateno=[152,153])
trigger1=fvar(33)=[1,99999]
v = 37
value =-fvar(33)
[State -2:         VarSet]
type     = VarSet
triggerall=var(37)=[-99999,-1]
trigger1=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger2=life<=0
trigger3=p2movetype !=A
trigger4=stateno=[800,899]
trigger5=movetype=A
trigger6=stateno=[2100,2199]
trigger7=stateno=140
trigger8=var(39)<=0||var(37)=-var(39)
v = 37
value =0
[State -2:         VarSet]
type     = VarSet
triggerall=var(37)=[-99999,-1]
triggerall=(movetype !=H)||(stateno=[120,159])
trigger1=statetype !=C
trigger2=enemynear(Var(36)),HitDefAttr =SCA,AT
trigger3=stateno !=[130,159]
trigger4=(stateno!=131)&&(stateno!=[152,153])
v = 37
value =0
[State -2:         VarSet]
type     = VarSet
triggerall=var(37)<-99999
trigger1=(stateno=[120,159])||movetype !=H
v = 37
value =0
[State -2:         VarSet]
type     = VarSet
triggerall=var(37)=[-999999,-900000]
trigger1=1
v = 37
value =-var(37)-900000
[State -2:         VarSet]
type     = VarSet
triggerall=var(37)<-99999
trigger1=(stateno !=[2100,2199])&&(stateno !=[800,899])
trigger1=(stateno=[5000,5150])||(statetype=L)||((stateno >=200) && (movetype=H))
v = 37
value =-Var(37)-100000
[State -2:         VarSet]
type     = VarSet
triggerall=var(37)=[-99999,-1]
trigger1=(stateno !=[2100,2199])&&(stateno !=[800,899])&&(prevstateno=[120,159])
trigger1=(stateno=[5000,5150])||(statetype=L)||((stateno >=200) && (movetype=H))
v = 37
value =Var(37)-100000

















[State -2:         VarSet, Damage]
type     = VarSet
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall = p2movetype=A
triggerall=numenemy=1||enemynear(0),life<=0||enemynear(1),life<=0
trigger1 =enemynear(Var(36)),HitDefAttr =SCA,HA
trigger2=var(50) - (enemynear(Var(36)),power*100)>=100000
v        = 50
value    =var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)+100
[State -2:         VarSet, Damage]
type     = VarSet
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=numenemy=1||enemynear(0),life<=0||enemynear(1),life<=0
trigger1=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
v        = 50
value    = var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)+((ceil(enemynear(Var(36)),power/10)-ifelse(enemynear(Var(36)),power-(ceil(enemynear(Var(36)),power/10)*10)<0,1,0))*1000)
[State -2:         VarSet, Damage]
type     = VarSet
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000)=[100,299]
;triggerall=numenemy=1||enemynear(0),life<=0||enemynear(1),life<=0
trigger1 = p2movetype !=A
;trigger1=inguarddist=0
;trigger2=movetype=H && stateno !=[120,159]
v        = 50
value    = var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)

[State -2:         VarSet]
type     = varset
triggerall = var(59) !=0
trigger1=stateno=131
trigger1=inguarddist=0
trigger1=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)=0
trigger2=statetype=L
trigger2=numpartner=0
trigger2=p2movetype=A
trigger2=fvar(34)<=10
trigger3=p2bodydist x<-10 && p2movetype=A && inguarddist=0
trigger3=numpartner=0 && numenemy=1
trigger4=numpartner=0 && numenemy=1
trigger4=facing*enemynear(Var(36)),facing>0 && p2bodydist x>0 && p2statetype=A && fvar(34)<=20 && p2movetype =A 
v        = 50
value    =((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)+ifelse(stateno=131&& inguarddist=0,1,10)
[State -2, Run Back]
type     = varadd
triggerall = var(59) !=0
triggerall=numpartner=0
triggerall=numenemy=1
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)=0
triggerall=p2movetype=A && inguarddist=0
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
v        = 50
value    =10
[State -2:         VarSet]
type     = varadd
triggerall = var(59) !=0
trigger1=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)=[1,98]
trigger1=movetype !=H
trigger1=statetype !=L
trigger1=stateno !=[5000,5150]
v        = 50
value    =1
[State -2:         VarSet]
type     = varset
triggerall = var(59) !=0
trigger1=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)=[3,9]
trigger2=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)>=20
trigger3=stateno=[150,159]
trigger3=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)>1||var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)>10
trigger4=stateno=[5000,5059]
;trigger5=inguarddist
v        = 50
value    =((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)





[State -2 , 1]
type = Varadd
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)=[1,998]
;trigger1=p2stateno !=5100
v = 53
value =1
[State -2 , 1]
type = Varadd
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=p2life>0
trigger1=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)=0
trigger1=p2stateno=[5100,5120]
v = 53
value =1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>=1
trigger1=p2stateno =[5000,5059]
v = 53
value =((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)=[1000,1999]
trigger1=p2stateno =[0,199]
trigger2=p2movetype=A
trigger3=p2stateno=[120,159]
v = 53
value =1000
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)=[1,999]
trigger1=p2stateno =[0,199]
trigger2=p2movetype=A
trigger3=p2stateno=[120,159]
v = 53
value =(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)=[1,999]
trigger1=(p2stateno !=[5100,5110])&&(p2stateno !=[0,199])
trigger1=enemynear(Var(36)),vel x>2 && numenemy=1 && numpartner=0
v = 53
value =1000+var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)













[State -2 , 1]
type = Varadd
trigger1=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)=30
trigger1=(p2stateno=[5100,5150])||(p2movetype=H && p2stateno=[800,899])
v = 54
value =-29
[State -2 , 1]
type = Varset
trigger1=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)=20
trigger2=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)=30
trigger2=p2movetype=A||p2stateno=[0,199]
v = 54
value =((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)
[State -2 , 1]
type = Varadd
trigger1=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)>1
trigger1=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)<=19
v = 54
value =1
[State -2 , 1]
type = Varadd
trigger1=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)=0
trigger1=(p2stateno=[5100,5150])||(p2movetype=H && p2stateno=[800,899])||(p2statetype=A && p2movetype=H && p2stateno>=1000)
v = 54
value =ifelse((p2stateno=[5100,5150])||(p2movetype=H && p2stateno=[800,899]),1,30)
[State -2 , 1]
type = Varadd
trigger1=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)=1
trigger1=p2movetype=A||p2stateno=[0,199]
v = 54
value =1
[State -2 , 1]
type = Varadd
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)=[0,99]
triggerall=inguarddist
trigger1=fvar(33)<=0 && p2movetype !=A
v = 54
value =100
[State -2 , 1]
type = Varadd
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)=[100,199]
trigger1=inguarddist=0
v = 54
value =-100
[State -2 , 1]
type = Varadd
triggerall=var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)=[0,999]
trigger1=fvar(33)<=0 && movetype =A
v = 54
value =1000
[State -2 , 1]
type = Varadd
triggerall=var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)=[1000,1999]
trigger1=ctrl
trigger2=(movetype=H && stateno>=200)||(stateno=[5100,5150])
v = 54
value =ifelse(ctrl,-1000,1000)
[State -2 , 1]
type = Varadd
triggerall=var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)=[2000,2999]
trigger1=var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>=2
trigger1=random<=10
trigger1=((stateno=[120,159])||movetype !=H)&&(stateno!=5201)&&p2bodydist x<=120
v = 54
value =-2000
[State -2 , 1]
type = Varadd
triggerall=stateno=220 && (p2statetype!=A) && p2bodydist x<=60 && numenemy=1 && numpartner=0
triggerall=(p2stateno=[150,159])||(p2stateno=[5000,5059])
trigger1=var(54)-((ceil(var(54)/100000)-ifelse(var(54)-(ceil(var(54)/100000)*100000)<0,1,0))*100000)=[0,9999]
v = 54
value =10000
[State -2 , 1]
type = Varadd
triggerall=stateno=220
triggerall=((p2stateno!=[150,159])&&(p2stateno!=[5000,5059]))||movecontact
trigger1=var(54)-((ceil(var(54)/100000)-ifelse(var(54)-(ceil(var(54)/100000)*100000)<0,1,0))*100000)=[10000,19999]
v = 54
value =10000
[State -2 , 1]
type = Varadd
triggerall=stateno=220
triggerall=time>=12
trigger1=var(54)-((ceil(var(54)/100000)-ifelse(var(54)-(ceil(var(54)/100000)*100000)<0,1,0))*100000)=[10000,19999]
v = 54
value =20000
[State -2 , 1]
type = Varadd
triggerall=stateno!=220
trigger1=var(54)-((ceil(var(54)/100000)-ifelse(var(54)-(ceil(var(54)/100000)*100000)<0,1,0))*100000)=[20000,29999]
v = 54
value =-20000
[State -2 , 1]
type = Varadd
triggerall=stateno=[5202,5203]
trigger1=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[0,99999]
v = 54
value =100000
[State -2 , 1]
type = Varadd
triggerall=stateno=[5202,5203]
trigger1=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[0,99999]
trigger1=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[200000,299999]
v = 54
value =100000
[State -2 , 1]
type = Varadd
triggerall=stateno!=[5202,5203]
triggerall=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[100000,199999]
trigger1=p2movetype=H||p2bodydist x>100||(stateno=[150,159])
trigger2=(movetype=H && stateno>200)||(stateno=[5100,5150])
v = 54
value =ifelse(p2movetype=H||p2bodydist x>100||(stateno=[150,159]),-100000,100000)
[State -2 , 1]
type = Varadd
triggerall=stateno!=[5202,5203]
trigger1=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[300000,399999]
v = 54
value =-300000
[State -2 , 1]
type = Varadd
triggerall=movetype=H
trigger1=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[100000,199999]
trigger2=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[300000,399999]
trigger3=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[500000,599999]
trigger4=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)=[700000,799999]
v = 54
value =1000000
[State -2 , 1]
type = Varadd
triggerall=stateno=[150,159]
trigger1=var(52)-((ceil(var(52)/1000)-ifelse(var(52)-(ceil(var(52)/1000)*1000)<0,1,0))*1000)=[0,998]
v = 52
value =1
[State -2 , 1]
type = Varset
triggerall=stateno !=[150,159]
trigger1=1;var(52)-((ceil(var(52)/1000)-ifelse(var(52)-(ceil(var(52)/1000)*1000)<0,1,0))*1000)=[0,998]
v = 52
value =((ceil(var(52)/1000)-ifelse(var(52)-(ceil(var(52)/1000)*1000)<0,1,0))*1000)
[State -2 , 1]
type = Varadd
triggerall=inguarddist
trigger1=var(52)-((ceil(var(52)/1000000)-ifelse(var(52)-(ceil(var(52)/1000000)*1000000)<0,1,0))*1000000)=[0,998000]
v = 52
value =1000
[State -2 , 1]
type = Varset
triggerall=inguarddist=0||movetype=H
trigger1=1;var(52)-((ceil(var(52)/1000000)-ifelse(var(52)-(ceil(var(52)/1000000)*1000000)<0,1,0))*1000000)=[0,998000]
v = 52
value =((ceil(var(52)/1000000)-ifelse(var(52)-(ceil(var(52)/1000000)*1000000)<0,1,0))*1000000)+var(52)-((ceil(var(52)/1000)-ifelse(var(52)-(ceil(var(52)/1000)*1000)<0,1,0))*1000)






[State -2 , 1]
type = Varset
trigger1=(var(55)!=[1,2])
trigger1=p2movetype=A
trigger1=stateno=[5201,5202]
v = 55
value =3
[State -2 , 1]
type = Varset
trigger1=(var(55)!=[1,2])
trigger1=p2stateno<200||p2movetype !=H
trigger1=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno!=[5100,5150]
trigger1=stateno=105||(stateno=[41,49])
v = 55
value =ifelse(fvar(33)>0,1,2)
[State -2 , 1]
type = Varset
trigger1=p2movetype=H && p2stateno>200
trigger1=(stateno=[900,999])
v = 55
value =6
[State -2 , 1]
type = Varset
trigger1=p2movetype=H && p2stateno>200 && movehit
trigger1=(stateno=620)
v = 55
value =7
[State -2 , 1]
type = Varset
trigger1=p2movetype=H && p2stateno>200 && movehit
trigger1=(stateno=[3000,3009])
v = 55
value =8
[State -2 , 1]
type = Varset
;trigger1=p2movetype=H && p2stateno>200
trigger1=(stateno=1101) 
v = 55
value =10
[State -2 , 1]
type = Varset
trigger1=p2movetype=H && p2stateno>200 && movehit
trigger1=(stateno=[1000,1009])
trigger2=var(55)=8 && p2movetype!=H
v = 55
value =11
[State -2 , 1]
type = Varset
trigger1=p2stateno =9040
trigger1=prevstateno=102||movetype=H||(stateno>1000 && p2bodydist x>=ifelse(statetype=A,120,100))
v = 55
value =12
[State -2 , 1]
type = Varset
trigger1=movecontact && (p2stateno=[150,159]) && p2statetype!=A
trigger1=stateno=[600,699]
v = 55
value =13
[State -2 , 1]
type = Varset
trigger1=p2movetype=H && p2stateno>200 && p2statetype=A && enemynear(Var(36)),vel y<=0
trigger1=(helper(6020),pos x-enemynear(Var(36)),pos x=[-60,60]) && (numhelper(6020))
v = 55
value =9
[State -2 , 1]
type = Varset
trigger1=(var(55)=[6,9])||(var(55)=[12,13])
trigger1=(p2movetype !=H)||p2life<=0||var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0||p2stateno=[5100,5150]
trigger2=var(55)=[1,5]
trigger2=p2stateno !=fvar(33)
trigger2=(statetype!=A)||p2movetype!=H
trigger3=(var(55)=[10,11]) && stateno!=[1100,1109]
trigger3=((p2statetype!=A)&&(p2movetype !=H))||stateno=[200,599]
v = 55
value =0




















[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=fvar(33) !=enemynear(Var(36)),stateno
trigger2=(enemynear(Var(36)),AnimElemTime(1)=0 && enemynear(Var(36)),stateno = fvar(33) &&fvar(34)>2 )
fv = 34
value =0
Ignorehitpause=1




[State -2 , 1]
type = Varadd
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=enemynear(Var(36)),movetype=A
trigger2=fvar(34)>0
fv = 34
value =1
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=fvar(33) !=enemynear(Var(36)),stateno
fv = 33
value =0
Ignorehitpause=1
[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=enemynear(Var(36)),movetype=A
trigger1=fvar(33)>=0
fv = 33
value =enemynear(Var(36)),stateno
Ignorehitpause=1









[State -2 , 1]
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=p2stateno!=9040
v = 27
value =0
[State -2 , 1];;36
type = Varset
triggerall = !IsHelper
triggerall = var(59) !=0
trigger1=p2stateno=9040
v = 27
value =ifelse(var(27)=0,35,ifelse(var(27)=1,-1,var(27)-1))




[State -1, ChuugekiHou]
type = ChangeState
value =ifelse(frontedgebodydist-p2bodydist x>100,5201,5202)
triggerall = !IsHelper
triggerall = var(59)>=100
triggerall = RoundState = 2 && Alive && partner,life<=0
triggerall=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<200000
trigger1 = stateno=5200||stateno=5050
trigger1=vel y>0 && pos y>=0
trigger2=(stateno=[5100,5110]);&&time=0
[State -1, ChuugekiHou]
type = ChangeState
value =ifelse(backedgebodydist>100||p2bodydist x>=100,5202,5201)
triggerall = !IsHelper
triggerall = var(59)>=100
triggerall = RoundState = 2 && Alive && partner,life<=0
triggerall=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)>=200000
trigger1 = stateno=5200||stateno=5050
trigger1=vel y>0 && pos y>=0
trigger2=(stateno=[5100,5110]);&&time=0
[State -1, ChuugekiHou]
type = ChangeState
value =ifelse(backedgebodydist<100,5201,5202)
triggerall = !IsHelper
triggerall = var(59)>=100
triggerall = RoundState = 2 && Alive && partner,life>0
;triggerall=var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)>=200000
trigger1 = stateno=5200||stateno=5050
trigger1=vel y>0 && pos y>=0
trigger2=(stateno=[5100,5110]);&&time=0
[State -1, Stand]
type = ChangeState
value =3000
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) && power>=1000 && var(6)<2
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = p2movetype=A
triggerall=(p2statetype =S)||(var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1&&p2statetype!=A)||(((p2stateno!=200)&&(p2stateno!=300)&&(p2stateno!=400))&&backedgebodydist<=100 && p2statetype!=A)
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=120
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall=fvar(10)<2000000 && fvar(9)<2000000 
triggerall = (var(55)!=[1,2])&&(var(55)!=5)
triggerall=stateno!=[105,107]
triggerall=enemynear(Var(36)),facing*facing<0||p2bodydist x<0
triggerall=(enemynear(Var(36)),HitDefAttr =SCA,AT)||(var(44)>2000000||fvar(5)>2000000)
triggerall=p2movetype=A && (numpartner=0||partner,life<=0)
triggerall=numpartner=0||partner,life<=0||(partner,movetype !=H)||(partner,stateno-p2stateno !=[-99,99])
triggerall=var(48)=11||(random<=400)
trigger1 = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])) 
[State -1, Stand]
type = ChangeState
value =900
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(55) !=37
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A)
triggerall=(enemynear(Var(36)),HitDefAttr =SCA,AT)||(var(44)>2000000||fvar(5)>2000000)
triggerall=p2movetype=A && (numpartner=0||partner,life<=0)
triggerall=numpartner=0||partner,life<=0||(partner,movetype !=H)||(partner,stateno-p2stateno !=[-99,99])
triggerall=var(48)=11||(random<=400)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)<=0
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=p2movetype !=H
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-30
triggerall=p2bodydist x < 18
triggerall=p2stateno<200||p2movetype=A||fvar(33)>0
triggerall=var(44)-((ceil(var(44)/10000)-ifelse(var(44)-(ceil(var(44)/10000)*10000)<0,1,0))*10000)!=[3000,3999]
triggerall=(var(47)-(p2stateno*100) !=[-999,999])||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=0
triggerall=((Var(47)-(ceil(Var(47)/1000)-ifelse(Var(47)-(ceil(Var(47)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) !=0)||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=999
triggerall=(var(46)-(p2stateno*100) !=[-999,999])||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=0
triggerall=((Var(46)-(ceil(Var(46)/1000)-ifelse(Var(46)-(ceil(Var(46)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) !=0)||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=999
;triggerall=(p2movetype !=A)||var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<699999
triggerall=(var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<600000)||p2movetype !=A
triggerall=(fvar(7)<2000000 && fvar(8)<2000000 )||p2movetype !=A
trigger1=fvar(34)<2
[State -1, ChuugekiHou]
type = ChangeState
value =105;1520;ifelse(p2bodydist x<=140,ifelse(p2bodydist x<=50,225,105),42)
triggerall = !IsHelper
triggerall = var(59)
triggerall = (var(55)!=[1,2])&&(var(55)!=5)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  &&statetype !=A
;triggerall=p2bodydist x=[-20,240]
triggerall=enemynear(Var(36)),facing*facing<0||p2bodydist x<0
triggerall=(enemynear(Var(36)),HitDefAttr =SCA,AT)||(var(44)>2000000||fvar(5)>2000000)
triggerall=p2movetype=A && (numpartner=0||partner,life<=0)
triggerall=numpartner=0||partner,life<=0||(partner,movetype !=H)||(partner,stateno-p2stateno !=[-99,99])
triggerall=var(48)=11||(random<=400)
trigger1 = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])) 




[State -1, ChuugekiHou]
type = ChangeState
value =ifelse(p2statetype=A,630,620)
triggerall = !IsHelper
;;triggerall = var(59)
triggerall = p2statetype=A||var(55) !=25
triggerall = RoundState = 2 && Alive  &&statetype =A && (var(55)!=12)
;triggerall=p2bodydist x=[-20,240]
triggerall=p2bodydist x<=ifelse(p2statetype=A,ifelse(p2movetype=H && p2stateno>200,20,40),60+ifelse(vel x=0,0,40))
triggerall=((vel y>0 && pos y>=ifelse(var(1),-200,-90) && p2statetype!=A)||(p2statetype=A && p2bodydist y=[ifelse(vel y<0,ifelse((prevstateno=[10190,10199]),-80,-60),-40),40]))
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
trigger1=var(55)=1||fvar(36)=-99999  ;&& ((stateno!=[450,469])||p2movetype !=H)
trigger1=fvar(30)<2000000 && fvar(31)<2000000
trigger2=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
trigger2=(p2movetype!=H)||p2statetype!=A
[State -1, Stand]
type = ChangeState
value =ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=30),400,230)
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(57) !=100
triggerall = var(55) !=6
triggerall = (p2stateno!=9040)||(p2movetype!=H)||var(27)>=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=30),4,5)
triggerall = (p2stateno!=9040)||(p2movetype!=H)||var(27)=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=30),5,6)||p2bodydist x<=10
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10  
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=50
trigger1=fvar(30)<2000000 && fvar(31)<2000000
trigger1=var(55)=1||fvar(36)=-99999||(var(55)=3&&enemynear(Var(36)),animtime=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=30),-5,-6))
trigger1=enemynear(Var(36)),animtime<=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=30),-4,-5)
trigger2=p2movetype=H && p2stateno>200
trigger3=var(55)=13
[State -1, Stand]
type = ChangeState
value =ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=50+const(velocity.run.fwd.x)*4),10230,ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=70),440,450))
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(57) !=100
triggerall = var(55) !=6
triggerall = (p2stateno!=9040)||(p2movetype!=H)||var(27)>=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=70),6,8)
triggerall = (p2stateno!=9040)||(p2movetype!=H)||var(27)=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=70),7,9)||p2bodydist x<=10
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=120
trigger1=fvar(30)<2000000 && fvar(31)<2000000
trigger1=var(55)=1||fvar(36)=-99999||(var(55)=3&&enemynear(Var(36)),animtime=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=70),-7,-9))
trigger1=enemynear(Var(36)),animtime<=ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=70),-6,-8)
trigger2=p2movetype=H && p2stateno>200
trigger2=partner,life<=0||p2bodydist x-enemynear(Var(36)),vel x*2<=70
[State -1, Stand]
type = ChangeState
value =ifelse(var(55)=8 && var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)<20,105,ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=40||frontedgebodydist<60),200,10200))
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(57) !=100
triggerall = var(55) !=6
triggerall = (p2stateno!=9040)||(p2movetype!=H);;||var(27)>
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=p2bodydist x<=20||p2stateno !=9040
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
triggerall=p2statetype =A && p2bodydist y+enemynear(Var(36)),vel y*ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=40||frontedgebodydist<60),4,5)>=-80 && p2bodydist y<=0
triggerall=p2bodydist x>=-20 
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=60||frontedgebodydist<60
trigger1=fvar(30)<2000000 && fvar(31)<2000000
trigger1=var(55)=1||fvar(36)=-99999
trigger2=p2movetype=H && p2stateno>200
[State -1, Stand]
type = ChangeState
value =ifelse(p2bodydist x<=120,1070,ifelse(p2bodydist x<=200,1080,1090))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = statetype != A
triggerall = RoundState = 2 && Alive && !numhelper(6020)
triggerall=p2bodydist x<=20||(partner,life>0 && (numenemy=1||var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1))||p2stateno !=9040
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
;triggerall=p2statetype =A && p2bodydist y+enemynear(Var(36)),vel y*20=[-100,0]
triggerall=p2bodydist x>=-10 
triggerall=(fvar(31)<2000000 && fvar(30)<2000000 );||fvar(36)=-99999
trigger1=var(55)=1||fvar(36)=-99999
trigger2=fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
trigger2=numhelper(8060) && enemynear(Var(36)),vel x<0 && frontedgebodydist-p2bodydist x>60 && p2bodydist x>100
trigger3=p2bodydist x>100 && enemynear(Var(36)),facing*facing>0 && fvar(33)>0
trigger3=partner,life<=0||p2bodydist x-enemynear(Var(36)),vel x*2<=280
trigger4=partner,life>0&&p2bodydist x-enemynear(Var(36)),vel x*2=[100,280]
[State -1, Stand]
type = ChangeState
value =3040
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = statetype != A
triggerall = RoundState = 2 && Alive ;&& !numhelper(6002)
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
;triggerall=p2statetype =A && p2bodydist y+enemynear(Var(36)),vel y*20=[-100,0]
triggerall=p2bodydist x>=-10 
triggerall=(fvar(31)<2000000 && fvar(30)<2000000 );||fvar(36)=-99999
trigger1=p2movetype=H && p2stateno>200 && power>=3000 && partner,life>0 && (enemynear(0),life<=0||enemynear(1),life<=0||p2statetype!=A)
trigger1=p2bodydist x>150 && partner,movetype=A && p2stateno !=9040
trigger2=p2movetype=H && p2stateno>200 && power>=3000
trigger2=p2stateno =9040 && var(27)>=35
[State -1, Stand]
type = ChangeState
value =3020
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = statetype != A
triggerall = RoundState = 2 && Alive  && !numhelper(6002)
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
;triggerall=p2statetype =A && p2bodydist y+enemynear(Var(36)),vel y*20=[-100,0]
triggerall=p2bodydist x>=-10 
triggerall=(fvar(31)<2000000 && fvar(30)<2000000 );||fvar(36)=-99999
trigger1=inguarddist=0 && p2movetype=H  && power>=1000
trigger1=p2bodydist x-enemynear(Var(36)),vel x*20>200 && partner,movetype=A && p2stateno !=9040
[State -1, Stand]
type = ChangeState
value =ifelse(stateno=100,10,100)
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(57) !=100
triggerall = var(55) !=6
triggerall = (p2stateno!=9040)||(p2movetype!=H)||var(27)>=6||stateno=100
triggerall = (p2stateno!=9040)||(p2movetype!=H)||var(27)<6||stateno!=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && p2stateno!=[5100,5150]
triggerall=p2statetype !=A
triggerall=p2bodydist x>10 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
trigger1=p2movetype=H && p2stateno=9040



[State -1, Stand]
type = ChangeState
value =400
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=30
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(34)<2||fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(20)<=999|| (fvar(20)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(21)<=999|| (fvar(21)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(22)<=999|| (fvar(22)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(23)<=999|| (fvar(23)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(24)<=999|| (fvar(24)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(25)<=999|| (fvar(25)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(26)<=999|| (fvar(26)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(27)<=999|| (fvar(27)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(28)<=999|| (fvar(28)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(29)<=999|| (fvar(29)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
triggerall=fvar(11)<2000000 && fvar(6)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11=fvar(34)<2 && fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12=fvar(34)<2 && fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13=fvar(34)<2 && fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14=fvar(34)<2 && fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15=fvar(34)<2 && fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16=fvar(34)<2 && fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17=fvar(34)<2 && fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=3
[State -1, Stand]
type = ChangeState
value =ifelse((p2bodydist x-enemynear(Var(36)),vel x*2<=40) && (stateno!=[100,109]),430,230)
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||((stateno = 101 || stateno = 106) && prevstateno != 810)||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=50
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(34)<2||fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(20)<=999|| (fvar(20)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(21)<=999|| (fvar(21)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(22)<=999|| (fvar(22)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(23)<=999|| (fvar(23)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(24)<=999|| (fvar(24)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(25)<=999|| (fvar(25)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(26)<=999|| (fvar(26)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(27)<=999|| (fvar(27)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(28)<=999|| (fvar(28)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(29)<=999|| (fvar(29)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
triggerall=fvar(11)<2000000 && fvar(6)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11=fvar(34)<2 && fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12=fvar(34)<2 && fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13=fvar(34)<2 && fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14=fvar(34)<2 && fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15=fvar(34)<2 && fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16=fvar(34)<2 && fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17=fvar(34)<2 && fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=4
[State -1, Stand]
type = ChangeState
value =10230
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||((stateno = 101 || stateno = 106) && prevstateno != 810)||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=50+const(velocity.run.fwd.x)*4
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(34)<2||fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(20)<=999|| (fvar(20)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(21)<=999|| (fvar(21)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(22)<=999|| (fvar(22)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(23)<=999|| (fvar(23)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(24)<=999|| (fvar(24)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(25)<=999|| (fvar(25)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(26)<=999|| (fvar(26)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(27)<=999|| (fvar(27)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(28)<=999|| (fvar(28)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(29)<=999|| (fvar(29)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
triggerall=fvar(11)<2000000 && fvar(6)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11=fvar(34)<2 && fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12=fvar(34)<2 && fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13=fvar(34)<2 && fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14=fvar(34)<2 && fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15=fvar(34)<2 && fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16=fvar(34)<2 && fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17=fvar(34)<2 && fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
[State -1, Stand]
type = ChangeState
value =440
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=70
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(34)<2||fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(20)<=999|| (fvar(20)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(21)<=999|| (fvar(21)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(22)<=999|| (fvar(22)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(23)<=999|| (fvar(23)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(24)<=999|| (fvar(24)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(25)<=999|| (fvar(25)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(26)<=999|| (fvar(26)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(27)<=999|| (fvar(27)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(28)<=999|| (fvar(28)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(29)<=999|| (fvar(29)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
triggerall=fvar(11)<2000000 && fvar(6)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11=fvar(34)<2 && fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12=fvar(34)<2 && fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13=fvar(34)<2 && fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14=fvar(34)<2 && fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15=fvar(34)<2 && fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16=fvar(34)<2 && fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17=fvar(34)<2 && fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=5
[State -1, Stand]
type = ChangeState
value =450
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=120
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(34)<2||fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(34)<2||fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(20)<=999|| (fvar(20)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(21)<=999|| (fvar(21)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(22)<=999|| (fvar(22)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(23)<=999|| (fvar(23)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(24)<=999|| (fvar(24)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(25)<=999|| (fvar(25)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(26)<=999|| (fvar(26)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(27)<=999|| (fvar(27)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(28)<=999|| (fvar(28)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(29)<=999|| (fvar(29)-(enemynear(Var(36)),stateno*1000) !=[-2,999]) || fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
triggerall=fvar(11)<2000000 && fvar(6)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11=fvar(34)<2 && fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12=fvar(34)<2 && fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13=fvar(34)<2 && fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14=fvar(34)<2 && fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15=fvar(34)<2 && fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16=fvar(34)<2 && fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17=fvar(34)<2 && fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=7
[State -1, Stand]
type = ChangeState
value =ifelse(((p2stateno!=200)&&(p2stateno!=300)&&(p2stateno!=400))&&backedgebodydist<=100&&(enemynear(Var(36)),vel x<=1)&&var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3,3030,3000)
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) && power>=1000 && var(6)<2
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=(p2statetype =S)||(var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1&&p2statetype!=A)||(((p2stateno!=200)&&(p2stateno!=300)&&(p2stateno!=400))&&backedgebodydist<=100 && p2statetype!=A)
triggerall=p2bodydist x>=-10 ;&& enemynear(Var(36)),vel x<=0
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=120
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
;triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(10)<2000000 && fvar(9)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)=[-2,2]
[State -1, Stand]
type = ChangeState
value =900
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(55) !=37
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)<=0
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=p2movetype !=H
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-30
triggerall=p2bodydist x < 18
triggerall=p2stateno<200||p2movetype=A||fvar(33)>0
triggerall=var(44)-((ceil(var(44)/10000)-ifelse(var(44)-(ceil(var(44)/10000)*10000)<0,1,0))*10000)!=[3000,3999]
triggerall=(var(47)-(p2stateno*100) !=[-999,999])||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=0
triggerall=((Var(47)-(ceil(Var(47)/1000)-ifelse(Var(47)-(ceil(Var(47)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) !=0)||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=999
triggerall=(var(46)-(p2stateno*100) !=[-999,999])||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=0
triggerall=((Var(46)-(ceil(Var(46)/1000)-ifelse(Var(46)-(ceil(Var(46)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) !=0)||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=999
;triggerall=(p2movetype !=A)||var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<699999
triggerall=(var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<600000)||p2movetype !=A
triggerall=(fvar(7)<2000000 && fvar(8)<2000000 )||p2movetype !=A
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11=fvar(34)<2 && fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12=fvar(34)<2 && fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13=fvar(34)<2 && fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14=fvar(34)<2 && fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15=fvar(34)<2 && fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16=fvar(34)<2 && fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17=fvar(34)<2 && fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=1
trigger18=random<=ifelse(var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>=3,999,ifelse(var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>=2,999,500))
trigger19=facing*enemynear(Var(18)),facing>0
[State -1, Stand]
type = ChangeState
value =920
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(55) !=37
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype =A)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(54)-((ceil(var(54)/100)-ifelse(var(54)-(ceil(var(54)/100)*100)<0,1,0))*100)<=0
triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=p2movetype !=H
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x>=-30
triggerall=p2bodydist x < 20 && abs(p2bodydist y) < 20
triggerall=p2stateno<200||p2movetype=A||fvar(33)>0
triggerall=var(52)-((ceil(var(52)/10000)-ifelse(var(52)-(ceil(var(52)/10000)*10000)<0,1,0))*10000)!=[3000,3999]
triggerall=(var(47)-(p2stateno*100) !=[-999,999])||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=0
triggerall=((Var(47)-(ceil(Var(47)/1000)-ifelse(Var(47)-(ceil(Var(47)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) !=0)||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=999
triggerall=(var(46)-(p2stateno*100) !=[-999,999])||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=0
triggerall=((Var(46)-(ceil(Var(46)/1000)-ifelse(Var(46)-(ceil(Var(46)/1000)*1000)<0,1,0))*1000)-(ceil(p2stateno/10)-ifelse(p2stateno-(ceil(p2stateno/10)*10)<0,1,0)) !=0)||p2stateno<60||p2movetype=A||var(47)>=3000000||var(47)<=999
;triggerall=(p2movetype !=A)||var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<699999
triggerall=(var(54)-((ceil(var(54)/1000000)-ifelse(var(54)-(ceil(var(54)/1000000)*1000000)<0,1,0))*1000000)<600000)||p2movetype !=A
triggerall=(fvar(7)<2000000 && fvar(8)<2000000 )||p2movetype !=A
trigger1=p2statetype=A && p2bodydist y=[-40,40]
[State -1, Stand]
type = ChangeState
value =3040
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) && power>=3000
;triggerall=var(55)=4||var(55)!=[1,5]
;triggerall=enemynear(Var(36)),facing*facing<0
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<2
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10 && enemynear(Var(36)),vel x<=1
;triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
;triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
triggerall=fvar(30)<2000000 && fvar(31)<2000000
triggerall=fvar(12)<=999 || fvar(12)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(13)<=999 || fvar(13)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(14)<=999 || fvar(14)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(15)<=999 || fvar(15)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(16)<=999 || fvar(16)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(17)<=999 || fvar(17)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(18)<=999 || fvar(18)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(19)<=999 || fvar(19)-(enemynear(Var(36)),stateno*1000) !=[-2,999]
triggerall=fvar(10)<2000000 && fvar(9)<2000000 
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=(p2statetype!=A) && fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10 
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=(p2statetype!=A) && fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=(p2statetype!=A) && fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=(p2statetype!=A) && fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=(p2statetype!=A) && fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=(p2statetype!=A) && fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=(p2statetype!=A) && fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=(p2statetype!=A) && fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=(p2statetype!=A) && fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=(p2statetype!=A) && fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
[State -1, Stand]
type = ChangeState
value =10100
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall=var(55)=4||var(55)!=[1,5]
triggerall=enemynear(Var(36)),facing*facing<0
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = p2movetype=A
;triggerall=p2statetype !=A
triggerall=p2bodydist x>=120 ;&& enemynear(Var(36)),vel x<=0
;triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
;triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
;triggerall=fvar(30)<2000000 && fvar(31)<2000000
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=(p2statetype!=A) && fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10 
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=(p2statetype!=A) && fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=(p2statetype!=A) && fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=(p2statetype!=A) && fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=(p2statetype!=A) && fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=(p2statetype!=A) && fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=(p2statetype!=A) && fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=(p2statetype!=A) && fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=(p2statetype!=A) && fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=(p2statetype!=A) && fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=10
trigger11=fvar(12)>999 && fvar(12)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger11= fvar(12)>999 && fvar(12)-((ceil(fvar(12)/1000)-ifelse(fvar(12)-(ceil(fvar(12)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
trigger12=fvar(13)>999 && fvar(13)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger12= fvar(13)>999 && fvar(13)-((ceil(fvar(13)/1000)-ifelse(fvar(13)-(ceil(fvar(13)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
trigger13=fvar(14)>999 && fvar(14)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger13= fvar(14)>999 && fvar(14)-((ceil(fvar(14)/1000)-ifelse(fvar(14)-(ceil(fvar(14)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
trigger14=fvar(16)>999 && fvar(16)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger14= fvar(16)>999 && fvar(16)-((ceil(fvar(16)/1000)-ifelse(fvar(16)-(ceil(fvar(16)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
trigger15=fvar(17)>999 && fvar(17)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger15= fvar(17)>999 && fvar(17)-((ceil(fvar(17)/1000)-ifelse(fvar(17)-(ceil(fvar(17)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
trigger16=fvar(18)>999 && fvar(18)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger16= fvar(18)>999 && fvar(18)-((ceil(fvar(18)/1000)-ifelse(fvar(18)-(ceil(fvar(18)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
trigger17=fvar(19)>999 && fvar(19)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger17= fvar(19)>999 && fvar(19)-((ceil(fvar(19)/1000)-ifelse(fvar(19)-(ceil(fvar(19)/1000)*1000)<0,1,0))*1000) - fvar(34)>=30
type = ChangeState
value =ifelse(backedgebodydist<=60,10100,105)
triggerall = !IsHelper
triggerall = var(59)
triggerall = var(45) !=100
triggerall = (var(55)!=[1,2])&&(var(55)!=5)
triggerall = RoundState = 2 && Alive && (statetype !=A) 
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno=[100,101])||(stateno = [100,102]))
triggerall = p2movetype=A
;triggerall=p2statetype !=A
triggerall=p2bodydist x>=-10
;triggerall=var(50)-((ceil(var(50)/1000)-ifelse(var(50)-(ceil(var(50)/1000)*1000)<0,1,0))*1000) !=[100,299]
;triggerall=var(54)-((ceil(var(54)/1000)-ifelse(var(54)-(ceil(var(54)/1000)*1000)<0,1,0))*1000)!=[100,199]
;triggerall=fvar(30)<2000000 && fvar(31)<2000000
triggerall=(var(39)>0 && var(39)=p2stateno)||(var(37)>0 && var(37)=p2stateno)
trigger1=fvar(20)>999 && fvar(20)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger1=(p2statetype!=A) && fvar(20)>999 && fvar(20)-((ceil(fvar(20)/1000)-ifelse(fvar(20)-(ceil(fvar(20)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6 
trigger2=fvar(21)>999 && fvar(21)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger2=(p2statetype!=A) && fvar(21)>999 && fvar(21)-((ceil(fvar(21)/1000)-ifelse(fvar(21)-(ceil(fvar(21)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger3=fvar(22)>999 && fvar(22)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger3=(p2statetype!=A) && fvar(22)>999 && fvar(22)-((ceil(fvar(22)/1000)-ifelse(fvar(22)-(ceil(fvar(22)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger4=fvar(23)>999 && fvar(23)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger4=(p2statetype!=A) && fvar(23)>999 && fvar(23)-((ceil(fvar(23)/1000)-ifelse(fvar(23)-(ceil(fvar(23)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger5=fvar(24)>999 && fvar(24)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger5=(p2statetype!=A) && fvar(24)>999 && fvar(24)-((ceil(fvar(24)/1000)-ifelse(fvar(24)-(ceil(fvar(24)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger6=fvar(25)>999 && fvar(25)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger6=(p2statetype!=A) && fvar(25)>999 && fvar(25)-((ceil(fvar(25)/1000)-ifelse(fvar(25)-(ceil(fvar(25)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger7=fvar(26)>999 && fvar(26)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger7=(p2statetype!=A) && fvar(26)>999 && fvar(26)-((ceil(fvar(26)/1000)-ifelse(fvar(26)-(ceil(fvar(26)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger8=fvar(27)>999 && fvar(27)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger8=(p2statetype!=A) && fvar(27)>999 && fvar(27)-((ceil(fvar(27)/1000)-ifelse(fvar(27)-(ceil(fvar(27)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger9=fvar(28)>999 && fvar(28)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger9=(p2statetype!=A) && fvar(28)>999 && fvar(28)-((ceil(fvar(28)/1000)-ifelse(fvar(28)-(ceil(fvar(28)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
trigger10=fvar(29)>999 && fvar(29)-(enemynear(Var(36)),stateno*1000)=[-2,999]
trigger10=(p2statetype!=A) && fvar(29)>999 && fvar(29)-((ceil(fvar(29)/1000)-ifelse(fvar(29)-(ceil(fvar(29)/1000)*1000)<0,1,0))*1000) - fvar(34)>=6
[State -1, Stand]
type = ChangeState
value =ifelse(frontedgebodydist<100,105,10100)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive && numenemy=1
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0;&&p2stateno !=[5100,5150]
triggerall=(p2bodydist x-enemynear(Var(36)),vel x*20<=50||frontedgebodydist<80) && p2bodydist x<=100;50 && frontedgebodydist>120
;triggerall=(p2statetype!=A)
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])
trigger1=backedgebodydist<40;p2stateno>200&&p2movetype=H
trigger2=enemynear(Var(36)),vel x>0 && p2stateno!=[5100,5110]
trigger3=frontedgebodydist<80
;trigger3=((enemynear(Var(36)),vel x!=0)||p2stateno!=5120) && p2stateno!=[5100,5110]
;trigger3=p2bodydist x=[-50,50]





; しゃがみ強P
[State -1]
type = ChangeState
value = 420
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive && ((frontedgebodydist>80&&frontedgebodydist-p2bodydist x>50)||power<1000||p2statetype=A)
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=(p2bodydist x<=20||(frontedgebodydist<=60 && p2statetype=A));; && p2bodydist y>=-60;(p2bodydist x<=35||(frontedgebodydist<=60 && p2statetype=A)) && p2bodydist y>=-40
triggerall=(movehit && p2movetype=H && p2stateno>200)||(p2statetype=A && p2stateno=[120,159])
trigger1 = stateno = 200 && movecontact
trigger2 = stateno = 210 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 240 && movecontact
trigger5 = stateno = 400 && movecontact
trigger6 = stateno = 410 && movecontact
trigger7 = stateno = 430 && movecontact
trigger8 = stateno = 440 && movecontact
; キャンセルジャンプ
[State -1]
type = ChangeState
value = 41;ifelse(power>=3000 && var(6)<2,3040,41)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-40 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall=p2statetype=A
triggerall=movehit && p2movetype=H && p2stateno>200 && prevstateno != 810
trigger1 = stateno = 420 && movehit
trigger2 = stateno = 250 && movehit && numtarget
trigger2 = target,statetype = A
trigger3 = stateno = 500 && movehit
; 立ち弱K
[State -1]
type = ChangeState
value = 230
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=30 && p2statetype!=A
trigger1 = stateno = 200 && movecontact
; 立ち中K
[State -1]
type = ChangeState
value = 240
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=30 && p2statetype!=A
trigger1 = stateno = 200 && movecontact
trigger2 = stateno = 210 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 400 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 430 && movecontact
; しゃがみ中K
[State -1]
type = ChangeState
value = 440
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=60 && p2statetype!=A
trigger1 = stateno = 200 && movecontact
trigger2 = stateno = 210 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 400 && movecontact
trigger5 = stateno = 410 && movecontact
trigger6 = stateno = 430 && movecontact
; 立ち強P
[State -1]
type = ChangeState
value = 220
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=50 && (p2statetype=S||var(54)-((ceil(var(54)/100000)-ifelse(var(54)-(ceil(var(54)/100000)*100000)<0,1,0))*100000)!=[30000,39999])
trigger1 = stateno = 200 && movecontact
trigger2 = stateno = 210 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 240 && movecontact
trigger5 = stateno = 400 && movecontact
trigger6 = stateno = 410 && movecontact
trigger7 = stateno = 430 && movecontact
trigger8 = stateno = 440 && movecontact
; シュバルツェール 弱 
[State -1]
type = ChangeState
value = ifelse(power>=1000&&((backedgebodydist<=100&&stateno=220)||(frontedgebodydist<=100||frontedgebodydist-p2bodydist x<=50||power>=3000)),ifelse(backedgebodydist<=80&&(p2statetype!=A),3030,3000),1000)
triggerall = var(6) < 2
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=120 && movehit && p2movetype=H && p2statetype!=A
trigger1 = stateno = 200 && animelem = 3,> 0
trigger2 = stateno = 210 && animelem = 3,> 0
trigger3 = stateno = 220 && animelem = 4,> 0
trigger4 = stateno = 230 && animelem = 3,> 0
trigger5 = stateno = 240 && animelem = 3,> 0
trigger6 = stateno = 250 && animelem = 4,> 0
trigger7 = stateno = 400 && animelem = 3,> 0
trigger8 = stateno = 410 && animelem = 3,> 0
trigger9 = stateno = 420 && movecontact
trigger10 = stateno = 430 && animelem = 2,> 0
trigger11 = stateno = 440 && animelem = 3,> 0
trigger12 = stateno = 450 && animelem = 4,> 0
[State -1]
type = ChangeState
value = 3015
triggerall = var(6) < 2 && var(30) < 5
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=(p2bodydist x=[-180,180]) && p2movetype=H;((movehit && frontedgebodydist<80)||((time>=20)&&frontedgebodydist>=80)) && p2movetype=H
trigger1 = stateno = [3001,3008]
trigger1 = animelem = 1,> 4 && animelem = 2,< 0 &&(time>=20||(frontedgebodydist<50&&movehit)||(var(30)>=2 && enemynear(Var(36)),vel y>0 && p2bodydist y>=-40)); &&(enemynear(Var(36)),vel y>0||frontedgebodydist<80);&&(enemynear(Var(36)),vel y>0||var(30)<=2||frontedgebodydist<80)
; シュバルツェール(空中) 
[State -1]
type = ChangeState
value = ifelse(power>=1000,3010,1030)
triggerall = var(6) < 2
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype = A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=120 && movehit && p2movetype=H && (p2statetype=A||vel y<0)
trigger1 = stateno = 620 && animelem = 3,> 0 ;&& frontedgebodydist>=80
trigger2 = stateno = 650 && animelem = 4,> 0
; シュバルツェール(追加入力) 
[State -1]
type = ChangeState
value = 1015
triggerall = var(6) < 2 && var(30) < 3
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
;triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=(p2bodydist x=[-120,120]) &&(( movehit && p2movetype=H)||(((p2stateno=[120,159])||p2movetype!=H)&&(p2bodydist x<-20||movecontact||time>=20)))
trigger1 = stateno = [1001,1008]
trigger1 = animelem = 1,> 4 && animelem = 2,< 0
; しゃがみ強K
[State -1]
type = ChangeState
value = ifelse(p2bodydist x<=100 && movehit,1100,450)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=110 && p2statetype!=A
trigger1 = stateno = 200 && movecontact
trigger2 = stateno = 210 && movecontact
trigger3 = stateno = 220 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 240 && movecontact
trigger6 = stateno = 400 && movecontact
trigger7 = stateno = 410 && movecontact
trigger8 = stateno = 420 && movecontact
trigger9 = stateno = 430 && movecontact
trigger10 = stateno = 440 && movecontact
; シュプリマシオン 
[State -1]
type = ChangeState
value = ifelse((p2stateno!=[150,159]),ifelse(p2bodydist x<120,1070,1080),ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)))
triggerall = var(6) < 2
triggerall = !numhelper(6020)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=220 ;&& p2statetype!=A
triggerall=movecontact
trigger1 = stateno = 200 && animelem = 3,> 0
trigger2 = stateno = 210 && animelem = 3,> 0
trigger3 = stateno = 220 && animelem = 4,> 0
trigger4 = stateno = 230 && animelem = 3,> 0
trigger5 = stateno = 240 && animelem = 3,> 0
trigger6 = stateno = 250 && animelem = 4,> 0
trigger7 = stateno = 400 && animelem = 3,> 0
trigger8 = stateno = 410 && animelem = 3,> 0
trigger9 = stateno = 420 && movecontact
trigger10 = stateno = 430 && animelem = 2,> 0
trigger11 = stateno = 440 && animelem = 3,> 0
trigger12 = stateno = 450 && animelem = 4,> 0
[State -1, Stand]
type = ChangeState
value =ifelse(var(55)=11,ifelse(p2bodydist x<=100,ifelse(p2bodydist x<=50,420,ifelse(frontedgebodydist>100,1070,ifelse(p2bodydist y>=-40,420,1070))),ifelse(p2bodydist x<=150,1080,1090)),ifelse(frontedgebodydist<100,1090,1110))
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive ;&& numhelper(6000)=0 && numhelper(6110)=0 && numhelper(6050)=0 
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)>=20
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall=(p2bodydist x-enemynear(Var(36)),vel x*20<=50||frontedgebodydist<80) && p2bodydist x<=100;50 && frontedgebodydist>120
;triggerall=(p2statetype!=A)
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])
trigger1=var(55)=[10,11]
[State -1, Stand]
type = ChangeState
value =ifelse(p2bodydist x<=110 && (p2bodydist y<=-40||p2bodydist x<=70),1120,1110)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive && numhelper(6050)=0 
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)>=20
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall=(p2bodydist x-enemynear(Var(36)),vel x*20>=60
;triggerall=(p2statetype!=A)
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])
trigger1=var(55)=9

 
; ジャンプ弱P 
[State -1]
type = ChangeState
value = ifelse(vel y>=0||var(55)=7,640,ifelse(p2bodydist y>10,630,600))
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype = A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
triggerall=var(55)=7||p2bodydist y=[ifelse(var(1),-120,-40),40]
triggerall=p2bodydist x<=60;ifelse(p2movetype=H,60,40)
trigger1=p2statetype=A
; ジャンプ中P
[State -1]
type = ChangeState
value = 610;ifelse(stateno=600,630,610)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype = A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
triggerall=1;p2bodydist y=[ifelse(vel y<0,-80,-40),40]
triggerall=p2bodydist x<=70
trigger1 = stateno = 600 && movecontact
trigger2 = stateno = 630 && movecontact
[State -1]
type = ChangeState
value = 640;ifelse(p2bodydist y>=-20,620,640)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype = A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
triggerall=1;p2bodydist y=[ifelse(vel y<0,-80,-40),40]
triggerall=p2bodydist x<=70
trigger1 = stateno = 600 && movecontact
trigger2 = stateno = 610 && movecontact
trigger3 = stateno = 630 && movecontact
; ジャンプ強P
[State -1]
type = ChangeState
value = 620
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype = A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
triggerall=1;p2bodydist y=[ifelse(vel y<0,-80,-40),40]
triggerall=p2bodydist x<=70
trigger1 = stateno = 600 && movecontact
trigger2 = stateno = 610 && movecontact
trigger3 = stateno = 630 && movecontact
trigger4 = stateno = 640 && movecontact
; ジャンプ強K
[State -1]
type = ChangeState
value = 650
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype = A
triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
;triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
triggerall=1;p2bodydist y=[ifelse(vel y<0,-80,-40),40]
triggerall=p2bodydist x<=80
trigger1 = stateno = 600 && movecontact
trigger2 = stateno = 610 && movecontact
trigger3 = stateno = 620 && movecontact
trigger4 = stateno = 630 && movecontact
trigger5 = stateno = 640 && movecontact






[State -1, Stand]
type = ChangeState
value =ifelse(random<=500,ifelse(p2bodydist x<200,1070,1080),ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)));ifelse(numhelper(6000)=0 && numhelper(6110)=0&&p2bodydist x>=150&&p2movetype=H,ifelse(p2bodydist x>=200,1050,1110),ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive && (numhelper(6020)||numhelper(6000)||numhelper(6110))  && !numhelper(6020)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=80 && p2stateno=[150,159]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=100||p2movetype=H
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=1
[State -1, Stand]
type = ChangeState
value =ifelse(p2bodydist x<=150,1070,ifelse(p2bodydist x<=250,1080,1090))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && (numhelper(6020)=0) && random<=500
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=80 && p2stateno=[120,159]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=100||p2movetype=H
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=1
[State -1, Stand]
type = ChangeState
value =ifelse(p2bodydist x>=200,1050,1110)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && (numhelper(6050)=0 && numhelper(6000)=0 && numhelper(6110)=0&&p2bodydist x>=150&&p2movetype=H)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=80 && p2stateno=[120,159]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=100||p2movetype=H
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=1
[State -1, Stand]
type = ChangeState
value =ifelse(power>=3000 && p2bodydist x>180 && life>p2life,3040,ifelse((numhelper(6000)=0 && numhelper(6110)=0)&&(numhelper(6050)||random<=500),1040,1110))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && numhelper(6020) &&  ((numhelper(6000)=0 && numhelper(6110)=0)||numhelper(6050)=0)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x>=120 && p2stateno=[120,159]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<2
[State -1, Stand]
type = ChangeState
value =ifelse(power>=2000 && numhelper(6002)=0 && p2bodydist x>180 && life>300,3020,ifelse((numhelper(6000)=0 && numhelper(6110)=0)&&(numhelper(6050)||random<=500),1040,1110))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && numhelper(6020) &&  ((numhelper(6000)=0 && numhelper(6110)=0)||numhelper(6050)=0)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x>=120 && p2stateno=[120,159]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3
[State -1, Stand]
type = ChangeState
value =ifelse((numhelper(6000)=0 && numhelper(6110)=0)&&(numhelper(6050)||random<=500),1040,1110)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && numhelper(6020) &&  ((numhelper(6000)=0 && numhelper(6110)=0)||numhelper(6050)=0)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x>=120 && p2stateno=[120,159]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>=3
[State -1, Stand]
type = ChangeState
value =ifelse(frontedgebodydist<80,105,ifelse((p2bodydist x<=120||random<=300)&&numhelper(6050)=0&&numhelper(6000)=0,ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)),ifelse(random<=650&&numhelper(6110)=0,1110,1040)))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && !numhelper(6000) && !numhelper(6110)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0;&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=80 
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>20000||p2bodydist x-enemynear(Var(36)),vel x*20>=150||numenemy>1
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>10000||numenemy>1
triggerall=enemynear(Var(36)),vel x<0||(p2stateno=[5100,5110])||(p2statetype!=A)
triggerall=var(53)>3000||(enemynear(Var(36)),vel x<0&&p2stateno!=[5100,5110])
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=1
[State -1, Stand]
type = ChangeState
value =ifelse(frontedgebodydist<100,105,ifelse((p2bodydist x<=120||random<=300)&&numhelper(6050)=0&&numhelper(6000)=0,ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)),ifelse(random<=650&&numhelper(6110)=0,1110,1040)))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive  && !numhelper(6000) && !numhelper(6110)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(55)=6
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>20000||p2bodydist x-enemynear(Var(36)),vel x*20>=150||numenemy>1||frontedgebodydist<100
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>10000||numenemy>1
triggerall=enemynear(Var(36)),vel x<0||(p2stateno=[5100,5110])||(p2statetype!=A)||frontedgebodydist<100
triggerall=var(53)>3000||(enemynear(Var(36)),vel x<0&&p2stateno!=[5100,5110])||frontedgebodydist<100
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])
trigger1=1
[State -1, Stand]
type = ChangeState
value =ifelse(frontedgebodydist<80,105,ifelse((p2bodydist x<=120||random<=300)&&numhelper(6050)=0&&numhelper(6000)=0,ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)),1110))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive && ((numhelper(6050)=0&&numhelper(6000)=0)||numhelper(6110)=0)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0;&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*20>=80 
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>20000||p2bodydist x-enemynear(Var(36)),vel x*20>=150||numenemy>1
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>10000||numenemy>1
triggerall=enemynear(Var(36)),vel x<0||(p2stateno=[5100,5110])||(p2statetype!=A)
triggerall=var(53)>3000||(enemynear(Var(36)),vel x<0&&p2stateno!=[5100,5110])
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
trigger1=1
[State -1, Stand]
type = ChangeState
value =ifelse(frontedgebodydist<100,105,ifelse((p2bodydist x<=120||random<=300)&&numhelper(6050)=0&&numhelper(6000)=0,ifelse(p2bodydist x<=100,1070,ifelse(p2bodydist x<=150,1080,1090)),1110))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive && ((numhelper(6050)=0&&numhelper(6000)=0)||numhelper(6110)=0)
triggerall = statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
;triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(55)=6
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>20000||p2bodydist x-enemynear(Var(36)),vel x*20>=150||numenemy>1||frontedgebodydist<100
triggerall=var(53)-(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000))*1000>10000||numenemy>1
triggerall=enemynear(Var(36)),vel x<0||(p2stateno=[5100,5110])||(p2statetype!=A)||frontedgebodydist<100
triggerall=var(53)>3000||(enemynear(Var(36)),vel x<0&&p2stateno!=[5100,5110])||frontedgebodydist<100
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])
trigger1=1












[State -1, Stand]
type = ChangeState
value =ifelse(random<=500&&(p2stateno!=[120,159]),105,ifelse(p2bodydist x<=50 && random<=300,ifelse(p2bodydist x<=40,ifelse(random<=150,250,240),220),ifelse(p2bodydist x<=30,ifelse(random<=600,430,240),440)))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive && var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1 && partner,life<=0
triggerall = statetype != A
triggerall = p2statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100||(partner,life>0 && facing*enemynear(Var(36)),facing>0 && p2bodydist x>0)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=70
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
triggerall=p2stateno<200||enemynear(Var(36)),vel x=0||p2movetype=H||p2movetype=A||partner,life>0
trigger1=random<=100||p2bodydist x<=40||(var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)>=20 && numhelper(6020)&&p2stateno=[120,159])
trigger1=random<=500||var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
trigger1=(var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)!=[2000,2999])||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
[State -1, Stand]
type = ChangeState
value =ifelse(p2bodydist x<=50 && random<=300,ifelse(p2bodydist x<=40,ifelse(random<=150,250,240),220),ifelse(p2bodydist x<=30,ifelse(random<=600,430,240),440))
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive && var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<=1||partner,life>0
triggerall = statetype != A
triggerall = p2statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100||(partner,life>0 && facing*enemynear(Var(36)),facing>0 && p2bodydist x>0)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2<=70
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
triggerall=p2stateno<200||enemynear(Var(36)),vel x=0||p2movetype=H||p2movetype=A||partner,life>0
trigger1=random<=100||p2bodydist x<=40||(var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)>=20 && numhelper(6020)&&p2stateno=[120,159])
trigger1=random<=500||var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
trigger1=(var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)!=[2000,2999])||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
[State -1, Stand]
type = ChangeState
value =ifelse((numhelper(6020)&&var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)<30&&random<=200&&backedgebodydist>100&&power>=2000),105,450)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive 
triggerall = statetype != A
triggerall = p2statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100||(partner,life>0 && facing*enemynear(Var(36)),facing>0 && p2bodydist x>0)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2=[61,100]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
triggerall=p2stateno<200||enemynear(Var(36)),vel x=0||p2movetype=H||p2movetype=A||partner,life>0
trigger1=random<=50||(var(59)-((ceil(var(59)/100)-ifelse(var(59)-(ceil(var(59)/100)*100)<0,1,0))*100)>=20 &&numhelper(6020)&&p2stateno=[120,159]);||p2bodydist x<=40
trigger1=random<=500||var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
trigger1=(var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)!=[2000,2999])||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
[State -1, Stand]
type = ChangeState
value =41
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive 
triggerall = statetype != A
triggerall = p2statetype != A
;triggerall=p2bodydist x>=-20 
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x-enemynear(Var(36)),vel x*2=[100,140]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
triggerall=p2stateno<200||enemynear(Var(36)),vel x=0||p2movetype=H||p2movetype=A||partner,life>0
trigger1=random<=50;||p2bodydist x<=40
trigger1=random<=250||var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
trigger1=(var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)!=[2000,2999])||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
[State -1, Stand]
type = ChangeState
value =ifelse((p2bodydist x<=30),200,250)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive 
triggerall = statetype != A
triggerall = p2statetype = A
triggerall=p2bodydist x>=0 && p2bodydist y>=-20
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=50
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
triggerall=p2stateno<200||enemynear(Var(36)),vel x=0||p2movetype=H||p2movetype=A||partner,life>0
trigger1=random<=100
trigger1=random<=500||var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<3||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
trigger1=(var(54)-((ceil(var(54)/10000)-ifelse(var(54)-(ceil(var(54)/10000)*10000)<0,1,0))*10000)!=[2000,2999])||p2movetype=H||p2movetype=A||partner,life>0||(numhelper(6020)&&p2stateno=[120,159])||(facing*enemynear(Var(36)),facing>0)
[State -1, Stand]
type = ChangeState
value =ifelse((p2statetype!=A),1000,1010)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive 
triggerall = statetype != A
triggerall = p2bodydist y>=-60||p2statetype != A
triggerall=p2bodydist x>=-20
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall=p2bodydist x=[80,120]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
triggerall=p2stateno<200||enemynear(Var(36)),vel x=0||p2movetype=H||p2movetype=A||partner,life>0
trigger1=random<=30 && var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<2 
[State -1, Stand]
type = ChangeState
value =1030
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall = RoundState = 2 && Alive 
triggerall = statetype = A
triggerall = p2statetype = A
triggerall=vel x>0 && p2bodydist x<-20
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&p2stateno !=[5100,5150]
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102]);||(stateno = [105,107])
triggerall=(p2movetype!=H)||(p2stateno=[120,159])
trigger1=1






[State -1, Stand]
type = ChangeState
value =ifelse(backedgebodydist<50,41,105)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=stateno!=[105,107]
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0
triggerall=var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0;&&p2stateno !=[5100,5150]
triggerall=p2bodydist x<=50||(backedgebodydist>50 && p2bodydist x<=120)
triggerall=( p2statetype!=A)
triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(time>=4 && stateno=[100,101])
trigger1=backedgebodydist<40;p2stateno>200&&p2movetype=H
trigger2=(enemynear(Var(36)),vel x>1||(backedgebodydist>50&&p2bodydist x<50&&p2stateno!=[5100,5150])) && p2stateno!=[5100,5110]
[State -1, Stand]
type = ChangeState
value =ifelse(p2statetype=A||frontedgebodydist-p2bodydist x>60,1500,1520)
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=p2bodydist x>=-20 
triggerall=var(52)-((ceil(var(52)/1000000)-ifelse(var(52)-(ceil(var(52)/1000000)*1000000)<0,1,0))*1000000)>360000
triggerall = 0;Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
trigger1=1
[State -1, Stand]
type = ChangeState
value =850
triggerall = !IsHelper
triggerall = var(59)
triggerall = RoundState = 2 && Alive 
triggerall = power >= 1000
triggerall = statetype != A
triggerall=p2bodydist x>=-20 && p2bodydist x<=60 
triggerall=p2movetype=A && fvar(36) !=-99999
triggerall=var(52)-((ceil(var(52)/1000)-ifelse(var(52)-(ceil(var(52)/1000)*1000)<0,1,0))*1000)>360||(var(39)>0 && var(39)=p2stateno)||(var(37)>0 && var(37)=p2stateno)||(life<50 && p2stateno>=1000)
;triggerall = Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(StateNo =[100,101])||(stateno = [100,102])||(stateno = [105,107])
trigger1 = 0;stateno = [150,152]
;trigger2 =(var(39)>0 && var(39)=p2stateno)||(var(37)>0 && var(37)=p2stateno)
;trigger2=p2stateno>=500

 

; アドバンシングガード 
[State -1]
type = VarSet
triggerall = !IsHelper
triggerall = var(59)>0
triggerall = RoundState = 2 && Alive
triggerall = !numhelper(8060)
triggerall = var(56) !=100
triggerall = stateno = 150||stateno = 152||stateno = 154
trigger1=enemynear(Var(36)),animtime>-ifelse(p2bodydist x<=30,4,ifelse(p2bodydist x<=50,5,ifelse(p2bodydist x<=70,6,8)))-GetHitVar(ctrltime)+time||p2bodydist x>120
trigger2=partner,life>0||statetype=A||p2statetype=A
trigger3=var(57)=100
var(11) = 1
ignorehitpause = 1
[State -1:          AI Guarding]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)>0
triggerall = RoundState = 2 && Alive
triggerall=Var(48) !=100
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = StateNo != [130, 139]
triggerall = (p2movetype!=H)||StateNo != [100,107]
triggerall=numenemy=1
;triggerall=statetype !=A
triggerall=inguarddist=0
trigger1=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)>=1
trigger1=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<99
value      = ifelse(statetype=A,132,ifelse((enemynear(Var(36)),stateType = A)||(var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)=[1,9]),130,131))
[State -1:          AI Guarding]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)>0
triggerall = RoundState = 2 && Alive
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = StateNo != [130, 139]
triggerall = StateNo != 102
triggerall=statetype !=A
triggerall=Var(48) !=100
triggerall=inguarddist
trigger1=enemynear(Var(36)),MoveType = A
trigger1=enemynear(Var(36)),statetype=A
trigger2=enemynear(Var(36)),MoveType = A
trigger2=(var(39)>0 && var(39)=p2stateno)||(var(37)>0 && var(37)=p2stateno)
value      = 130
[State -1:          AI Guarding]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)>0
triggerall = RoundState = 2 && Alive
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall = StateNo != [130, 139]
triggerall = StateNo != 102
triggerall=statetype!=A
triggerall=Var(48) !=100
triggerall=inguarddist 
triggerall=(enemynear(Var(36)),MoveType != A)||(var(37)<=0 || var(37) !=p2stateno)
triggerall=(enemynear(Var(36)),MoveType != A)||(var(39)<=0 || var(39) !=p2stateno)
trigger1=enemynear(Var(36)),statetype !=A
trigger1=enemynear(Var(36)),MoveType = A
trigger2=enemynear(Var(36)),movetype !=A
value      = 131
[State -1:          AI Guarding]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)>0
triggerall = RoundState = 2 && Alive
triggerall = StateNo != [120, 159]
triggerall = StateNo != 102
triggerall=inguarddist
triggerall = (Ctrl||(StateNo = [0,39])||(StateNo =[120,149])||(stateno = [100,102])||(stateno = [105,107]))
triggerall=statetype=A
triggerall=Var(48) !=100
trigger1=1
value      = 132






[State -1, Stand1]
type = ChangeState
value =ifelse((p2movetype=H && p2bodydist x>20 && var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && (p2stateno!=[120,159]))||p2bodydist x>150,100,21)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall=stateno!=[100,102]
triggerall = RoundState = 2 && Alive && var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1
triggerall = statetype != A 
triggerall=((stateno !=[100,102])&&(stateno !=[21,23]))||((time>=10) && stateno=22)||(p2movetype=H&&p2bodydist x>20&&var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&stateno!=[100,102])
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100||(partner,life>0 && facing*enemynear(Var(36)),facing>0 && p2bodydist x>=80)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0||(p2movetype=H &&p2stateno !=[120,159])
triggerall = (Ctrl||(StateNo = [0,40])||(StateNo =[120,149])||(stateno = [100,102]))
trigger1=p2bodydist x>=ifelse(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0,100,ifelse((p2movetype!=H)||p2stateno<200,60,10))
[State -1, Stand1]
type = ChangeState
value =ifelse((p2movetype=H && p2bodydist x>20 && var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0 && (p2stateno!=[120,159]))||p2bodydist x>100,100,21)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall=stateno!=[100,102]
triggerall = RoundState = 2 && Alive && var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)<=1
triggerall = statetype != A 
triggerall=((stateno !=[100,102])&&(stateno !=[21,23]))||((time>=10) && stateno=22)||(p2movetype=H&&p2bodydist x>20&&var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)<=0&&stateno!=[100,102])
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100||(partner,life>0 && facing*enemynear(Var(36)),facing>0 && p2bodydist x>=80)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0||(p2movetype=H &&p2stateno !=[120,159])
triggerall = (Ctrl||(StateNo = [0,40])||(StateNo =[120,149])||(stateno = [100,102]))
trigger1=p2bodydist x>=ifelse(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0,100,ifelse((p2movetype!=H)||p2stateno<200,60,10))
[State -1, Stand1]
type = ChangeState
value =ifelse(((p2movetype!=H)||p2stateno<200)&&(var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1||random<=300),105,22)
triggerall = !IsHelper
triggerall = var(59)
triggerall=stateno!=[105,107]
triggerall=stateno!=[100,102]
triggerall = RoundState = 2 && Alive
triggerall = statetype != A 
triggerall=((stateno !=[100,102])&&(stateno !=[21,23]))||((time>=10) && (stateno=21))
triggerall=(inguarddist=0 && (numpartner||p2movetype !=A))||Var(48)=100||(partner,life>0 && facing*enemynear(Var(36)),facing>0 && p2bodydist x>=80)
triggerall=var(50)-((ceil(var(50)/100)-ifelse(var(50)-(ceil(var(50)/100)*100)<0,1,0))*100)<=0||(p2movetype=H &&p2stateno !=[120,159])
triggerall = (Ctrl||(StateNo = [0,40])||(StateNo =[120,149])||(stateno = [100,102]))
trigger1=p2bodydist x<ifelse(var(53)-((ceil(var(53)/1000)-ifelse(var(53)-(ceil(var(53)/1000)*1000)<0,1,0))*1000)>0,100,ifelse((p2movetype!=H)||p2stateno<200,60,10))
; しゃがみ
[State 106, ChangeState]
type = ChangeState
triggerall = var(59) 
trigger1 = stateno = 102&& vel x=[-1,1]
trigger2 = stateno = 107&& vel x=[-1,1]
trigger3=stateno=[100,101]
trigger3=var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>1
trigger3=p2bodydist x<=ifelse(var(59)-((ceil(var(59)/10)-ifelse(var(59)-(ceil(var(59)/10)*10)<0,1,0))*10)>2,50,30)
trigger3=(p2movetype!=H)&&p2stateno!=9040
value = 10
ctrl = 1
[State -1, Stand]
type = ChangeState
value = 0
triggerall = !IsHelper
triggerall = (var(59) !=0)||stateno=[21,23]
;triggerall = RoundState = 2 && Alive
triggerall = statetype != A
triggerall=(time>=10 && stateno=[20,23]);||(stateno=[100,101])
trigger1 = RoundState != 2
ctrl=1


















[State -2]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)>0
triggerall=time=0
triggerall = RoundState = 2 && Alive
trigger1=stateno=[5200,5210]
trigger1=0;numpartner=0
value      =5050
[State -1]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)>0
triggerall = RoundState = 2 && Alive
trigger1=stateno=20
trigger2=stateno=40
trigger3=stateno=45
trigger4=stateno=10
value      = ifelse(stateno=45,ifelse(vel y >=0,51,50),22)
ctrl=1
[State -1]
type       = ChangeState
triggerall = !IsHelper
triggerall = var(59)!=0
triggerall=stateno=[20,23]
trigger1=roundstate !=2
trigger2=p2bodydist x<-10
value      =0
ctrl=1




















































































































[State -1]
type = ChangeState
value =3040;ifelse((stateno!= [3001,3008]),3000,3015);ifelse(statetype=A,3010,ifelse(random<=250,3000,ifelse(random<=500,3040,ifelse(random<=750,3030,3020))))
triggerall = var(59)=0
trigger1 = 0;command = "FF"
;trigger1 = statetype != A
trigger1 = ctrl
trigger2 = stateno = [3001,3008]
trigger2 = animelem = 1,> 4 && animelem = 2,< 0 
trigger2 = command = "x" 































































































; トゥール・ド・マジ 
[State -1]
type = ChangeState
value = 3040
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "cx2az"
triggerall = power >= 3000
trigger1 = statetype != A && ctrl
trigger2 = stateno = [200,600)
 
; フランメール 
[State -1]
type = ChangeState
value = 3000
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_PP"
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

[State -1]
type = ChangeState
value = 3010
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_PP"
triggerall = power >= 1000
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && animelem = 3,> 0
trigger3 = stateno = 610 && animelem = 3,> 0
trigger4 = stateno = 620 && animelem = 5,> 0
trigger5 = stateno = 630 && animelem = 3,> 0
trigger6 = stateno = 640 && animelem = 3,> 0
trigger7 = stateno = 650 && animelem = 4,> 0
trigger8 = stateno = [1001,1008]

[State -1]
type = ChangeState
value = 3015
triggerall = roundstate = 2 && !var(59) && var(6) < 2 && var(30) < 5
triggerall = command = "x" || command = "y" || command = "z"
triggerall = command = "holdfwd" || command = "holdback" || command = "holdup" || command = "holddown"
trigger1 = stateno = [3001,3008]
trigger1 = animelem = 1,> 4 && animelem = 2,< 0
 
; パルトネール 
[State -1]
type = ChangeState
value = 3030
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_KK"
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0
 
; ミルファントゥーム 
[State -1]
type = ChangeState
value = 3020
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "214_KK" && !numhelper(6002)
triggerall = power >= 1000
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0
 
; シュバルツェール 弱 
[State -1]
type = ChangeState
value = 1000
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_x"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; シュバルツェール 中
[State -1]
type = ChangeState
value = 1010
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_y"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; シュバルツェール 強
[State -1]
type = ChangeState
value = 1020
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_z"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

 
; シュバルツェール(空中) 
[State -1]
type = ChangeState
value = 1030
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_x" || command = "236_y" || command = "236_z"
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && animelem = 3,> 0
trigger3 = stateno = 610 && animelem = 3,> 0
trigger4 = stateno = 620 && animelem = 5,> 0
trigger5 = stateno = 630 && animelem = 3,> 0
trigger6 = stateno = 640 && animelem = 3,> 0
trigger7 = stateno = 650 && animelem = 4,> 0
 
; シュバルツェール(追加入力) 
[State -1]
type = ChangeState
value = 1015
triggerall = roundstate = 2 && !var(59) && var(6) < 2 && var(30) < 3
triggerall = command = "x" || command = "y" || command = "z"
triggerall = command = "holdfwd" || command = "holdback" || command = "holdup" || command = "holddown"
trigger1 = stateno = [1001,1008]
trigger1 = animelem = 1,> 4 && animelem = 2,< 0
 
; シュプリマシオン 弱 
[State -1]
type = ChangeState
value = 1070
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_a" && !numhelper(6020)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; シュプリマシオン 中
[State -1]
type = ChangeState
value = 1080
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_b" && !numhelper(6020)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; シュプリマシオン 強
[State -1]
type = ChangeState
value = 1090
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "236_c" && !numhelper(6020)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

 
; ファントゥーム 弱 
[State -1]
type = ChangeState
value = 1040
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "214_a" && !numhelper(6000) && !numhelper(6110)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; ファントゥーム 中
[State -1]
type = ChangeState
value = 1050
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "214_b" && !numhelper(6000) && !numhelper(6110)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; ファントゥーム 強
[State -1]
type = ChangeState
value = 1060
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "214_c" && !numhelper(6000) && !numhelper(6110)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

 
; ラファールカノン 弱 
[State -1]
type = ChangeState
value = 1100
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "63214_x"
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; ラファールカノン 中
[State -1]
type = ChangeState
value = 1110
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "63214_y" && !numhelper(6050)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

; ラファールカノン 強
[State -1]
type = ChangeState
value = 1120
triggerall = roundstate = 2 && !var(59) && var(6) < 2
triggerall = command = "63214_z" && !numhelper(6050)
trigger1 = statetype != A && ctrl
trigger2 = stateno = 200 && animelem = 3,> 0
trigger3 = stateno = 210 && animelem = 3,> 0
trigger4 = stateno = 220 && animelem = 4,> 0
trigger5 = stateno = 230 && animelem = 3,> 0
trigger6 = stateno = 240 && animelem = 3,> 0
trigger7 = stateno = 250 && animelem = 4,> 0
trigger8 = stateno = 400 && animelem = 3,> 0
trigger9 = stateno = 410 && animelem = 3,> 0
trigger10 = stateno = 420 && movecontact
trigger11 = stateno = 430 && animelem = 2,> 0
trigger12 = stateno = 440 && animelem = 3,> 0
trigger13 = stateno = 450 && animelem = 4,> 0

 
; 投げ1 
[State -1]
type = ChangeState
value = 900
triggerall = roundstate = 2 && !var(59)
trigger1 = command = "z" && (command = "holdfwd" || command = "holdback")
trigger1 = p2bodydist x < 18 && enemynear,movetype != H
trigger1 = statetype = S && ctrl

; 空中投げ1
[State -1]
type = ChangeState
value = 920
triggerall = roundstate = 2 && !var(59)
trigger1 = command = "z" && (command = "holdfwd" || command = "holdback")
trigger1 = p2bodydist x < 20 && abs(p2bodydist y) < 20 && enemynear,movetype != H
trigger1 = statetype = A && ctrl
 
; 3強K 
[State -1]
type = ChangeState
value = 500
triggerall = roundstate = 2 && !var(59)
triggerall = command = "c" && command = "holdfwd" && command = "holddown"
trigger1 = statetype != A && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 220 && movecontact
trigger6 = stateno = 230 && movecontact
trigger7 = stateno = 240 && movecontact
trigger8 = stateno = 400 && movecontact
trigger9 = stateno = 410 && movecontact
trigger10 = stateno = 430 && movecontact
trigger11 = stateno = 440 && movecontact
 
; 立ち弱P 
[State -1]
type = ChangeState
value = 200
triggerall = roundstate = 2 && !var(59)
triggerall = command = "x" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810

; 立ち中P
[State -1]
type = ChangeState
value = 210
triggerall = roundstate = 2 && !var(59)
triggerall = command = "y" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 400 && movecontact
trigger6 = stateno = 430 && movecontact

; 立ち強P
[State -1]
type = ChangeState
value = 220
triggerall = roundstate = 2 && !var(59)
triggerall = command = "z" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 400 && movecontact
trigger8 = stateno = 410 && movecontact
trigger9 = stateno = 430 && movecontact
trigger10 = stateno = 440 && movecontact

; 立ち弱K
[State -1]
type = ChangeState
value = 230
triggerall = roundstate = 2 && !var(59)
triggerall = command = "a" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810
trigger3 = stateno = 200 && movecontact

; 立ち中K
[State -1]
type = ChangeState
value = 240
triggerall = roundstate = 2 && !var(59)
triggerall = command = "b" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 400 && movecontact
trigger7 = stateno = 410 && movecontact
trigger8 = stateno = 430 && movecontact

; 立ち強K
[State -1]
type = ChangeState
value = 250
triggerall = roundstate = 2 && !var(59)
triggerall = command = "c" && command != "holddown"
trigger1 = statetype = S && ctrl
trigger2 = (stateno = 101 || stateno = 106) && prevstateno != 810
trigger3 = stateno = 200 && movecontact
trigger4 = stateno = 210 && movecontact
trigger5 = stateno = 220 && movecontact
trigger6 = stateno = 230 && movecontact
trigger7 = stateno = 240 && movecontact
trigger8 = stateno = 400 && movecontact
trigger9 = stateno = 410 && movecontact
trigger10 = stateno = 430 && movecontact
trigger11 = stateno = 440 && movecontact
 
; しゃがみ弱P 
[State -1]
type = ChangeState
value = 400
triggerall = roundstate = 2 && !var(59)
triggerall = command = "x" && command = "holddown"
trigger1 = statetype = C && ctrl

; しゃがみ中P
[State -1]
type = ChangeState
value = 410
triggerall = roundstate = 2 && !var(59)
triggerall = command = "y" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 230 && movecontact
trigger4 = stateno = 400 && movecontact
trigger5 = stateno = 430 && movecontact

; しゃがみ強P
[State -1]
type = ChangeState
value = 420
triggerall = roundstate = 2 && !var(59)
triggerall = command = "z" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 240 && movecontact
trigger6 = stateno = 400 && movecontact
trigger7 = stateno = 410 && movecontact
trigger8 = stateno = 430 && movecontact
trigger9 = stateno = 440 && movecontact

; しゃがみ弱K
[State -1]
type = ChangeState
value = 430
triggerall = roundstate = 2 && !var(59)
triggerall = command = "a" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 400 && movecontact

; しゃがみ中K
[State -1]
type = ChangeState
value = 440
triggerall = roundstate = 2 && !var(59)
triggerall = command = "b" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 230 && movecontact
trigger5 = stateno = 400 && movecontact
trigger6 = stateno = 410 && movecontact
trigger7 = stateno = 430 && movecontact

; しゃがみ強K
[State -1]
type = ChangeState
value = 450
triggerall = roundstate = 2 && !var(59)
triggerall = command = "c" && command = "holddown"
trigger1 = statetype = C && ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact
trigger6 = stateno = 240 && movecontact
trigger7 = stateno = 400 && movecontact
trigger8 = stateno = 410 && movecontact
trigger9 = stateno = 420 && movecontact
trigger10 = stateno = 430 && movecontact
trigger11 = stateno = 440 && movecontact
 
; ジャンプ弱P 
[State -1]
type = ChangeState
value = 600
triggerall = roundstate = 2 && !var(59)
triggerall = command = "x"
trigger1 = statetype = A && ctrl

; ジャンプ中P
[State -1]
type = ChangeState
value = 610
triggerall = roundstate = 2 && !var(59)
triggerall = command = "y"
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 630 && movecontact

; ジャンプ強P
[State -1]
type = ChangeState
value = 620
triggerall = roundstate = 2 && !var(59)
triggerall = command = "z"
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 630 && movecontact
trigger5 = stateno = 640 && movecontact

; ジャンプ弱K
[State -1]
type = ChangeState
value = 630
triggerall = roundstate = 2 && !var(59)
triggerall = command = "a"
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && movecontact

; ジャンプ中K
[State -1]
type = ChangeState
value = 640
triggerall = roundstate = 2 && !var(59)
triggerall = command = "b"
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 630 && movecontact

; ジャンプ強K
[State -1]
type = ChangeState
value = 650
triggerall = roundstate = 2 && !var(59)
triggerall = command = "c"
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && movecontact
trigger3 = stateno = 610 && movecontact
trigger4 = stateno = 620 && movecontact
trigger5 = stateno = 630 && movecontact
trigger6 = stateno = 640 && movecontact
 
; ダッシュ 
[State -1]
type = ChangeState
value = 100
triggerall = roundstate = 2 && !var(59)
trigger1 = command = "FF"
trigger1 = statetype = S && ctrl

; バックダッシュ
[State -1]
type = ChangeState
value = 105
triggerall = roundstate = 2 && !var(59)
trigger1 = command = "BB"
trigger1 = statetype = S && ctrl

; 空中ジャンプ
[State -1]
type = ChangeState
value = 45
triggerall = roundstate = 2 && !var(59)
trigger1 = command = "holdup"
trigger1 = statetype = A && ctrl
trigger1 = vel y > 0 && var(2) && !var(3)

; キャンセルジャンプ
[State -1]
type = ChangeState
value = 40
triggerall = roundstate = 2 && !var(59)
triggerall = command = "holdup" && !var(1) && prevstateno != 810
trigger1 = stateno = [100,102]
trigger2 = stateno = [105,107]
trigger3 = stateno = 420 && movehit
trigger4 = stateno = 250 && movehit && numtarget
trigger4 = target,statetype = A
trigger5 = stateno = 500 && movehit

; しゃがみ
[State 106, ChangeState]
type = ChangeState
triggerall = roundstate = 2 && !var(59)
triggerall = command = "holddown" && prevstateno != 810
trigger1 = stateno = [100,102]
trigger2 = stateno = [105,107]
value = 10
ctrl = 1
 
; アドバンシングガード 
[State -1]
type = VarSet
triggerall = roundstate = 2 && !var(59)
triggerall = !numhelper(8060)
triggerall = command = "dash"
trigger1 = stateno = 150
trigger2 = stateno = 152
trigger3 = stateno = 154
var(11) = 1
ignorehitpause = 1
 
; 挑発 
[State -1]
type = ChangeState
value = 800
triggerall = roundstate = 2 && !var(59)
triggerall = command = "start"
trigger1 = statetype != A && ctrl
trigger2 = (stateno = 101 || stateno = 106) && time > 3
 

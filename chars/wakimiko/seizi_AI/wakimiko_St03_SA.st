;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;必殺技
;---------------------------------------------------------------------------
;---------------------------------------------------------------------------
;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 符投_追尾(キャラ動作)
; 
;   これは必殺技のステートです、主な違いはattrがS, SAになっているところで
;   意味はＳ：立ち Ｓ：必殺技 Ａ：攻撃となっています。
;   これは相手のとる反応を左右するので正確にする必要があります

[Statedef 1000]
type    = S
movetype= A
physics = N
juggle  = 0
poweradd= 0
velset = 0,0
anim = 1000
sprpriority = 1
ctrl = 0

[state 1000, 変数初期化]
type = varset
trigger1 = time = 0
var(21) = 0

[state 1000, 変数セット]
type = varset
trigger1 = time = 1
var(21) = 1

[State 1000, 音]
type = PlaySnd
trigger1 = animelem = 9
value = 500, 0

[state 1000, ヘルパー];
type = Helper
trigger1 = animelem = 9
id = 1005
name = "hu"
sprpriority = 2
pos = 6,-100
postype = p1
stateno = 1005
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1000, end]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;(HELPER)符・上昇
[Statedef 1005]
type = A
ctrl = 0
anim = 1005
velset = 0,0
movetype = A
physics = N
sprpriority = 2

;-[速度計算]
[state 1005,変数セット（追尾用）]
type = velset
trigger1 = time = 0
triggerall = root,var(21) = 1
x = -2
y = -6

;-[速度加算]
[State 1005,変数セット（追尾用）]
type = veladd
trigger1 = 1
triggerall = root,var(21) = 1
y = 0.2

[state 1005, 追尾用ステートへ]
type = changestate
trigger1 = time = 30
triggerall = root,var(21) = 1
value = 1006

;-[速度計算]
[state 1005,変数セット（拡散用）]
type = velset
trigger1 = time = 0
triggerall = root,var(21) = 2
y = -3

[state 1005,変数セット（拡散用）]
type = velset
trigger1 = time = 13
triggerall = root,var(21) = 2
y = 0

;拡散用ステートへ
[state 1005, 拡散_1];
type = Helper
trigger1 = time = 25
triggerall = root,var(21) = 2
id = 1010
name = "kaku1"
sprpriority = 2
pos = 3,0
postype = p1
stateno = 1010
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1005, 拡散_2];
type = Helper
trigger1 = time = 25
triggerall = root,var(21) = 2
id = 1011
name = "kaku2"
sprpriority = 2
pos = 3,0
postype = p1
stateno = 1011
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1005, 拡散_3];
type = Helper
trigger1 = time = 25
triggerall = root,var(21) = 2
id = 1012
name = "kaku3"
sprpriority = 2
pos = -3,0
postype = p1
stateno = 1012
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1005, 拡散_4];
type = Helper
trigger1 = time = 25
triggerall = root,var(21) = 2
id = 1013
name = "kaku4"
sprpriority = 2
pos = -3,0
postype = p1
stateno = 1013
helpertype = normal
keyctrl = 0 
ownpal = 1

[State 1005, 音]
type = PlaySnd
trigger1 = time = 25
triggerall = root,var(21) = 2
value = 195, 2

[state 1005, ヘルパー消滅]
type = destroyself
trigger1 = time = 25
triggerall = root,var(21) = 2

;---------------------------------------------------------------------------
;(HELPER)符_追尾
[Statedef 1006]
type = A
ctrl = 0
anim = 1015
velset = 0,0
movetype = A
physics = N
sprpriority = 2

[State 1006, 無敵]
type = NotHitBy
trigger1 = 1
value = SCA

[State 1006, AssertSpecial]
type = AssertSpecial
trigger1 = 1
flag = noshadow
ignorehitpause = 1

[State 1006, 音];
type = PlaySnd
trigger1 = time = 0
value = 1010, 0

[State 1006, 回転の準備]
Type = AngleAdd
Trigger1 = 1
Value = 500

[State 1006, 回転発動]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5,0.5

;---[追尾設定]
[State 1006, 変数セット_1]
type = varset
trigger1 = animelem = 1
fvar(2) = p2dist x

[State 1006, 変数セット_2]
type = varset
trigger1 = animelem = 1
fvar(3) = p2dist y

[State 1006, 追尾記述]
type = varset
trigger1 = animelem = 1
fvar(4) =(enemynear,screenpos x-screenpos x)*ifelse((enemynear,screenpos x<screenpos x),-1,1)

[State 1006, 追尾記述]
type = varset
trigger1 = animelem = 1
fvar(5) =(enemynear,screenpos y-screenpos y)*ifelse((enemynear,screenpos y<screenpos y),-1,1)

[State 1006, 速度加算]
type = veladd
trigger1 = animelem = 1,>= 0
x = fvar(2)/320
y = fvar(3)/320

;-----[攻撃判定]
[State 1006, hit]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 31,10
priority = 5, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,11
getpower = 182,182
sparkno = S7040
sparkxy = -10,0
hitsound   = S1010,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

;-----[立ちステートに戻る]
[State 1006, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[state 1006, end]
type = changestate
trigger1 = vel y >0 && pos y >= -10
value = 1007

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 符投_拡散(キャラ動作)

[Statedef 1001]
type    = S
movetype= A
physics = N
juggle  = 0
poweradd= 0
velset = 0,0
anim = 1001
sprpriority = 1
ctrl = 0

[state 1001, 変数初期化]
type = varset
trigger1 = time = 0
var(21) = 0

[state 1001, 変数セット]
type = varset
trigger1 = time = 1
var(21) = 2

[State 1001, 音]
type = PlaySnd
trigger1 = animelem = 9
value = 500, 0

[state 1001, ヘルパー];
type = Helper
trigger1 = animelem = 9
id = 1005
name = "hu"
sprpriority = 2
pos = 6,-156
postype = p1
stateno = 1005
helpertype = normal
keyctrl = 0 
ownpal = 1

;---------------------[立ちステートに戻る]
[state 1000, end]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;(HELPER)符_拡散1
[Statedef 1010]
type = A
ctrl = 0
anim = 1006
velset = 0,0
movetype = A
physics = N
sprpriority = 2

[State 1010, 無敵]
type = NotHitBy
trigger1 = 1
value = SCA

[State 210, 音]
type = PlaySnd
trigger1 = time = 0
value = 500, 0

[state 1010, 速度と着地点]
type = velset
trigger1 = time = 0
x = 5
y = 15

;----[攻撃判定]
[State 1010, hit]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 21,5
priority = 5, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,11
getpower = 60,60
sparkno = S7040
sparkxy = -10,0
hitsound   = S520,0
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

;-----[立ちステートに戻る]
[State 1010, ヘルパーを消す]
type = destroyself
trigger1 = movecontact

[state 1010, end]
type = changestate
trigger1 = vel y >0 && pos y >= -10
value = 1007

;---------------------------------------------------------------------------
;(HELPER)符_拡散2
[Statedef 1011]
type = A
ctrl = 0
anim = 1006
velset = 0,0
movetype = A
physics = N
sprpriority = 2

[State 1011, 無敵]
type = NotHitBy
trigger1 = 1
value = SCA

[State 1011, 音]
type = PlaySnd
trigger1 = time = 0
value = 500, 0

[state 1011, 速度と着地点]
type = velset
trigger1 = time = 0
x = 7
y = 13

;---------------------[攻撃判定]
[State 1011, hit]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 21,5
priority = 5, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,11
getpower = 60,60
sparkno = S7040
sparkxy = -10,0
hitsound   = S520,0
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

;---------------------[立ちステートに戻る]
[State 1011, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[state end]
type = changestate
trigger1 = vel y >0 && pos y >= -10
value = 1007

;---------------------------------------------------------------------------
;(HELPER)符_拡散3(反転その1)
[Statedef 1012]
type = A
ctrl = 0
anim = 1008
velset = 0,0
movetype = A
physics = N
sprpriority = 2

[State 1012, 無敵]
type = NotHitBy
trigger1 = 1
value = SCA

[State 1012, 音]
type = PlaySnd
trigger1 = time = 0
value = 500, 0

[state 1012, 速度と着地点]
type = velset
trigger1 = time = 0
x = -5
y = 15

;---------------------[攻撃判定]
[State 1012, hit]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 21,5
priority = 5, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,11
getpower = 60,60
sparkno = S7040
sparkxy = -10,0
hitsound   = S520,0
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

;---------------------[立ちステートに戻る]
[State 1012, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[state 1012, end]
type = changestate
trigger1 = vel y >0 && pos y >= -10
value = 1007

;---------------------------------------------------------------------------
;(HELPER)符_拡散4(反転その2)
[Statedef 1013]
type = A
ctrl = 0
anim = 1008
velset = 0,0
movetype = A
physics = N
sprpriority = 2

[State 1013, 無敵]
type = NotHitBy
trigger1 = 1
value = SCA

[State 1013, 音]
type = PlaySnd
trigger1 = time = 0
value = 500, 0

[state 1013, 速度と着地点]
type = velset
trigger1 = time = 0
x = -7
y = 13

;---------------------[攻撃判定]
[State 1013, hit]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 21,5
priority = 5, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,11
getpower = 60,60
sparkno = S7040
sparkxy = -10,0
hitsound   = S520,0
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

;---------------------[立ちステートに戻る]
[State 1013, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[state 1013, end]
type = changestate
trigger1 = vel y >0 && pos y >= -10
value = 1007

;---------------------------------------------------------------------------
;(HELPER)符_消滅
[Statedef 1007]
type = S
ctrl = 0
anim = 7030
velset = 0,0
movetype = I
physics = S
sprpriority = 2

[State 1007, 音]
type = PlaySnd
trigger1 = time = 0
value = 1500,0

[state 1007, ポジションの固定]
type = posset
trigger1 = time = 0
y = 0

[State 1007, hit]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 5,2
priority = 5, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,11
getpower = 60,60
sparkno = S7040
sparkxy = -10,0
hitsound   = S520,0
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

;-------[変数]
[state 1007 ,変数増加]
type = varadd
trigger1 = 1
var(22) = 20

[State 1007, ヘルパー消去]
type = destroyself
trigger1 = movecontact

[State 1007, ヘルパー消去]
type = destroyself
trigger1 = time >= 18

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 退魔針_弱
[Statedef 1020]
type    = S
movetype= A
physics = N
juggle  = 0
poweradd= 0
velset = 0,0
anim = 1020
sprpriority = 1
ctrl = 0

[State 1020, 音]
type = PlaySnd
trigger1 = animelem = 5
value = 191, 1

[state 1020, 飛び道具];
type = Projectile
trigger1 = animelem = 5
projID = 1023
projanim = 1023
;projhitanim = ヒット時のアニメ番号 (int)
;projremanim = 消滅時のアニメ番号 (int)
;projcancelanim = 相殺時のアニメ番号 (int)
velocity = 7, 0
projscale = .5 , .5
projsprpriority = 2
projedgebound = 20
projstagebound = 20
projhits = 1
offset = 15,-55
postype = p1
;hitDef設定
attr = S, SP
damage = 60,6
priority = 2, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,5
getpower = 98,98
sparkno = S7020
sparkxy = -10,0
hitsound   = S510,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0

;----[立ちステートに戻る]
[state 1020, end]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 退魔針_強
[Statedef 1021]
type    = S
movetype= A
physics = N
juggle  = 0
poweradd= 0
velset = 0,0
anim = 1021
sprpriority = 1
ctrl = 0

[State 1021, 音]
type = PlaySnd
trigger1 = animelem = 5
value = 191, 1

[state 1021, ヘルパー_1];
type = Helper
trigger1 = animelem = 5
id = 1022
name = "hu_t"
sprpriority = 2
pos = 15,-55
postype = p1
stateno = 1022
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1021, ヘルパー_2];
type = Helper
trigger1 = animelem = 5
id = 1023
name = "hu_t"
sprpriority = 2
pos = 15,-55
postype = p1
stateno = 1023
helpertype = normal
keyctrl = 0 
ownpal = 1

[state 1021, ヘルパー_3];
type = Helper
trigger1 = animelem = 5
id = 1024
name = "hu_t"
sprpriority = 2
pos = 15,-55
postype = p1
stateno = 1024
helpertype = normal
keyctrl = 0 
ownpal = 1

;---------------------[立ちステートに戻る]
[state 1000, end]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;(HELPER)符_1(退魔針_強用)
[Statedef 1022]
type = A
ctrl = 0
anim = 1005
velset = 0,0
movetype = A
physics = N
sprpriority = 5

;-------[射出位置]
[state 1022,速度セット]
type = velset
trigger1 = time = 0
x = 3

[state 1022,速度とめる]
type = velset
trigger1 = time = 13
x = 0

[State 1022, 符の状態時のヒット]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 11,2
priority = 1, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,6
getpower = 182,182
sparkno = S7040
sparkxy = -10,0
hitsound   = S1010,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

[state 1022, 飛び道具（退魔針にチェンジ）];
type = Projectile
trigger1 = time = 40
projID = 1023
projanim = 1023
;projhitanim = ヒット時のアニメ番号 (int)
;projremanim = 消滅時のアニメ番号 (int)
;projcancelanim = 相殺時のアニメ番号 (int)
velocity = 15, 0
projscale = .5 , .5
projsprpriority = 2
projedgebound = 20
projstagebound = 20
projhits = 1
offset = 0,0
postype = p1
;hitDef設定
attr = S, SP
damage = 25,8
priority = 2, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,10
getpower = 37,37
sparkno = S7020
sparkxy = -10,0
hitsound   = S510,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0

[state 1022, ヘルパー消去]
type = destroyself
trigger1 = movecontact
trigger2 = time = 40

;---------------------------------------------------------------------------
;(HELPER)符_2(退魔針_強用)
[Statedef 1023]
type = A
ctrl = 0
anim = 1005
velset = 0,0
movetype = A
physics = N
sprpriority = 5

;-------[射出位置]
[state 1023,速度セット]
type = velset
trigger1 = time = 0
x = 3

[state 1023,速度セット]
type = velset
trigger1 = time = 0
y = 2

[state 1023,速度とめる]
type = velset
trigger1 = time = 13
x = 0

[state 10223,速度とめる]
type = velset
trigger1 = time = 13
y = 0

[State 1022, 符の状態時のヒット]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 11,2
priority = 1, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,6
getpower = 182,182
sparkno = S7040
sparkxy = -10,0
hitsound   = S1010,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

[state 1023, 飛び道具（退魔針にチェンジ）];
type = Projectile
trigger1 = time = 40
projID = 1023
projanim = 1023
;projhitanim = ヒット時のアニメ番号 (int)
;projremanim = 消滅時のアニメ番号 (int)
;projcancelanim = 相殺時のアニメ番号 (int)
velocity = 15, 0
projscale = .5 , .5
projsprpriority = 2
projedgebound = 20
projstagebound = 20
projhits = 1
offset = 0,0
postype = p1
;hitDef設定
attr = S, SP
damage = 25,8
priority = 2, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,10
getpower = 37,37
sparkno = S7020
sparkxy = -10,0
hitsound   = S510,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0

[state 1023, ヘルパー消去]
type = destroyself
trigger1 = movecontact
trigger2 = time = 40

;---------------------------------------------------------------------------
;(HELPER)符_2(退魔針_強用)
[Statedef 1024]
type = A
ctrl = 0
anim = 1005
velset = 0,0
movetype = A
physics = N
sprpriority = 5

;-------[射出位置]
[state 1024,速度セット]
type = velset
trigger1 = time = 0
x = 3

[state 1024,速度セット]
type = velset
trigger1 = time = 0
y = -2

[state 1024,速度とめる]
type = velset
trigger1 = time = 13
x = 0

[state 1024,速度とめる]
type = velset
trigger1 = time = 13
y = 0

[State 1022, 符の状態時のヒット]
type = HitDef
trigger1 = time = 0
attr = A, SP
damage    = 11,2
priority = 1, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,6
getpower = 182,182
sparkno = S7040
sparkxy = -10,0
hitsound   = S1010,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0
ID = 410
nochainID = 1100,410

[state 1024, 飛び道具（退魔針にチェンジ）];
type = Projectile
trigger1 = time = 40
projID = 1023
projanim = 1023
;projhitanim = ヒット時のアニメ番号 (int)
;projremanim = 消滅時のアニメ番号 (int)
;projcancelanim = 相殺時のアニメ番号 (int)
velocity = 15, 0
projscale = .5 , .5
projsprpriority = 2
projedgebound = 20
projstagebound = 20
projhits = 1
offset = 0,0
postype = p1
;hitDef設定
attr = S, SP
damage = 25,8
priority = 2, Hit
animtype  = hard
hitflag = MA
guardflag = MA
pausetime = 0,10
getpower = 37,37
sparkno = S7022
sparkxy = -10,0
hitsound   = S510,1
guard.sparkno = S7012
guardsound = S122,0
ground.type = high
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -4,-6
fall = 0
air.fall = 1
fall.recover = 0

[state 1024, ヘルパー消去]
type = destroyself
trigger1 = movecontact
trigger2 = time = 40

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 昇月脚・発動・弱
; 
;     これもたいした事はしていません、ただこれは一度空中に浮く動作が入るため
;     自分の状態は地上・空中・地上とならなければならないので
;     ステートを発動・空中動作・着地動作の３つにわけた、こんなもんです。
;     これは昇龍拳などの技にも応用できます。

[Statedef 1050]
type    = S
movetype= A
physics = S
juggle  = 7
poweradd= 110
velset = 0,0
anim = 1050
ctrl = 0
sprpriority = 2

[State 1050, 音]
type = PlaySnd
trigger1 = Time = 1
value = 1000, 1

[State 1050, 速度セット]
type = VelSet
trigger1 = AnimElem = 2
X = 0
Y = -12.5

[State 1050, 速度増加]
type = VelAdd
trigger1 = AnimElem = 4
Y = 0.5

[State 1050, hit]
type = HitDef
trigger1 = Time = 0
attr = A, SA
animtype  = up
damage    = 75, 5
priority  = 5
guardflag = MA
pausetime = 11,12
sparkno = S7002
guard.sparkno = S7011
sparkxy = -10,-70
hitsound   = S410,0
guardsound = S122, 0
ground.type = Low
ground.slidetime = 18
ground.hittime  = 18
ground.velocity = -1,-6
guard.velocity = -6
air.velocity = -1,-6.5
fall = 1

[State 1050, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 1051

;------------------
; 昇月脚・空中動作・弱
; 
;     ここでひざ蹴りの上昇を滑らかにするためにtype = VelAddが使われています
;     これはまずvelset = 2,-6で「斜め前に移動」しつつVelAddステートで重力を設定し
;     設定した値に達したらチェンジステートしています
;     ここで注目してほしいのがphysicsがNになっている事です。
;     physics（物理学）を無しにする事で自分の決めた重力で動く事ができるのです。

[Statedef 1051]
type    = A
movetype= A
physics = N
juggle  = 7
velset = 1,-3
anim = 1051
hitdefpersist = 1 ;攻撃が当たった場合その動きのままにするか（１でＯＮ）

[State 1051, 重力設定] ;これがここだけの重力設定
type = VelAdd
trigger1 = 1
y = .45

[State 1051, ChangeState] ;設定した値に達したらチェンジステート
type = ChangeState
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 13

;---------------------------------------------------------------------------
; 昇月脚・発動・強
[Statedef 1055]
type    = S
movetype= A
physics = S
juggle  = 7
poweradd= 120
velset = 0,0
anim = 1050
ctrl = 0
sprpriority = 2

[State 1055, 音]
type = PlaySnd
trigger1 = Time = 1
value = 1000, 1

[State 1055, 速度セット]
type = VelSet
trigger1 = AnimElem = 2
trigger2 = AnimElem = 3
X = 0
Y = -18

[State 1055, 速度増加]
type = VelAdd
trigger1 = AnimElem = 4
Y = 0.5

[State 1055, hit]
type = HitDef
trigger1 = Time = 0
attr = A, SA
animtype  = up
damage    = 91, 8
priority  = 5
guardflag = MA
pausetime = 11,12
sparkxy = -10,-70
sparkno = S7002
guard.sparkno = S7011
hitsound   = S410,0
guardsound = S122, 0
ground.type = Low
ground.slidetime = 18
ground.hittime  = 18
ground.velocity = -2,-7.5
guard.velocity = -7
air.velocity = -1.5,-8.5
fall = 1

[State 1055, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 1056

;------------------
; 昇月脚・空中・強
[Statedef 1056]
type    = A
movetype= A
physics = N
juggle  = 7
velset = 2.5,-5.5
anim = 1055
hitdefpersist = 1 

[State 1056, 重力設定]
type = VelAdd
trigger1 = 1
y = .45

[State 10566, ChangeState]
type = ChangeState
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 13

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 当身・弱（地上、空中の全ての打撃に対して有効）
[Statedef 1070]
type    = S
movetype= I
physics = S
juggle  = 1
ctrl = 0
anim = 1070

[State 1070, 当身判定]
type = ReversalDef
triggerall = AnimElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger1 = time = 0
attr = S,AA
reversal.attr = SA,NA,SA
sparkxy = 0,0
sparkno = S7081
pausetime = 15,100
hitsound  = S800,0
p1stateno = 1071

[State 1070, end]
type = changestate
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;------------------
; 当身・発動・弱
[statedef 1071]
type    = A
movetype= I
physics = S
ctrl = 0
anim = 1072
SprPriority = 1

;--------------------音
[State 1060, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 2
Value = S200, 0

;--------------------ヘルパー
[State 1060, Helper]
Type = Helper
Trigger1 = Time = 2
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6250
StateNo = 6250
Name = "FeedOut"

;--------------------次へ
[State 1060, PosAdd]
Type = PosAdd
Trigger1 = AnimTime = 0
X = Floor(P2Dist X+25)

[State 1060, PosSet]
Type = PosSet
Trigger1 = AnimTime = 0
Y = 0

;--------------------攻撃姿勢へ移動
[State 1060, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1073

;---------------------------------------------------------------------------
;(HELPER)当身_弱_フェードアウト演出
;--------------------------------------------------
;各Varについて（St6260独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 6250]
Type = A
Movetype= I
Physics = N
Anim = 1080
SprPriority = 1

;--------------------本体に張り付く
[State 6260, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != 0
X = Floor(RootDist X)

;[State 6260, PosAdd]
;Type = PosAdd
;Trigger1 = Floor(RootDist Y) != 47
;Y = Floor(RootDist Y)-47

;--------------------拡大率の設定
[State 6260, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 1.0

[State 6260, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.0

[State 6260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = -0.1

[State 6260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.2

[State 6260, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 6260, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 6260, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 250

[State 6260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = -25

;--------------------消滅条件
[State 6260, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 6260, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;---------------------------------------------------------------------------
[statedef 1073 当身_弱 攻撃]
Type = S
MoveType= A
Physics = N
Ctrl = 0
Anim = 1073
SprPriority = 1



;--------------------素振り音
[State 1065, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = S200, 0

;--------------------ヘルパー
[State 1065, Helper]
Type = Helper
Trigger1 = Time = 1
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6255
StateNo = 6255
Name = "FeedIn"

;--------------------攻撃判定
[State 1071, hit]
trigger1 = Time = 0
type = hitdef
attr = A,SA
animtype = up
guardflag = M
sparkxy = 0,-75
pausetime = 19, 22
sparkno = S7002
guard.sparkno = S7011
ground.velocity = 0, -10
air.velocity = 0, -9
priority = 7,HIT
damage = 120
hitsound   = S410,0
guardsound = S122, 0
ground.slidetime = 60
fall = 1
fall.recover = 0
getpower = 100,100

[State 1071,ガード不可]
type = AssertSpecial
trigger1 = 1
flag = unguardable

[State 1071, end]
type = changestate
trigger1 = animtime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;(HELPER)当身_弱_フェードイン演出
;--------------------------------------------------
;各Varについて（St6265独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 6255]
Type = A
Movetype= I
Physics = N
Anim = 1081
SprPriority = 1

;--------------------本体に張り付く
[State 6265, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != -5
X = Floor(RootDist X)+5

[State 6265, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist Y) != 53
Y = Floor(RootDist Y)-53

;--------------------拡大率の設定
[State 6265, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.0

[State 6265, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 3.0

[State 6265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.1

[State 6265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = -0.2

[State 6265, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 6265, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 6265, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = 25

;--------------------消滅条件
[State 6265, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 6265, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 当身・強（しゃがみの全ての打撃に対して有効）
[Statedef 1075]
type    = C
movetype= I
physics = S
juggle  = 1
ctrl = 0
anim = 1075

[State 1075, 当身判定]
type = ReversalDef
triggerall = AnimElemTime(1) >= 0 && AnimElemTime(5) < 0
trigger1 = time = 0
attr = C,AA
reversal.attr = C,NA,SA
sparkxy = 0,0
sparkno = S7081
pausetime = 15,100
hitsound  = S800,0
p1stateno = 1076

[State 1075, changestate]
type = changestate
trigger1 = time = 30
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 当身・発動・強
[statedef 1076]
type    = A
movetype= I
physics = S
ctrl = 0
anim = 1078
SprPriority = 1

;--------------------音
[State 1060, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 2
Value = S200, 0

;--------------------ヘルパー
[State 1060, Helper]
Type = Helper
Trigger1 = Time = 2
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6260
StateNo = 6260
Name = "FeedOut"

;--------------------次へ
[State 1060, PosAdd]
Type = PosAdd
Trigger1 = AnimTime = 0
X = Floor(P2Dist X-100)

[State 1060, PosSet]
Type = PosSet
Trigger1 = AnimTime = 0
Y = 0

;--------------------攻撃姿勢へ移動
[State 1060, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 1077

;---------------------------------------------------------------------------
;(HELPER)当身_強_フェードアウト演出
;--------------------------------------------------
;各Varについて（St6260独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 6260]
Type = A
Movetype= I
Physics = N
Anim = 1085
SprPriority = 1

;--------------------本体に張り付く
[State 6260, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != 0
X = Floor(RootDist X)

;[State 6260, PosAdd]
;Type = PosAdd
;Trigger1 = Floor(RootDist Y) != 47
;Y = Floor(RootDist Y)-47

;--------------------拡大率の設定
[State 6260, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 1.0

[State 6260, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.0

[State 6260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = -0.1

[State 6260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.2

[State 6260, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 6260, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 6260, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 250

[State 6260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = -25

;--------------------消滅条件
[State 6260, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 6260, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;---------------------------------------------------------------------------
[statedef 1077 当身_強 攻撃]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 1077
SprPriority = 1

;--------------------速度設定
[State 1065, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
Y = -90

[State 1065, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 3.0
Y = -1.6

[State 1065, VelAdd]
Type = VelAdd
Trigger1 = Time < 18
Y = 0.18

[State 1065, VelSet]
Type = VelSet
Trigger1 = Time = 18
X = 2.5
Y = 8.0

[State 1065, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 29
StateType = S
MoveType = I
Physics = S

[State 1065, VelSet]
Type = VelSet
Trigger1 = Time = 29
X = 0
Y = 0

[State 1065, PosSet]
Type = PosSet
Trigger1 = Time = 29
Y = 0

;--------------------素振り音
[State 1065, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 1
Value = S200, 0

;--------------------ヘルパー
[State 1065, Helper]
Type = Helper
Trigger1 = Time = 1
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 6265
StateNo = 6265
Name = "FeedIn"

[State 1076, hit]
type = hitdef
trigger1 = 1
Trigger1 = !MoveContact
attr = A,NA
HitFlag = MAF
animtype = hard
guardflag = HA
sparkxy = 0,-75
pausetime = 10, 10
sparkno = S7002
guard.sparkno = S7011
ground.velocity = 0, 0
air.velocity = 0, -9
priority = 7,HIT
damage = 120
hitsound   = S410,0
guardsound = S122, 0
ground.slidetime = 60
fall = 1
fall.recover = 0
getpower = 100,100

[State 1076,ガード不可]
type = AssertSpecial
trigger1 = 1
flag = unguardable

[State 1076,end]
type = ChangeState
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 13

;---------------------------------------------------------------------------
;(HELPER)当身_強_フェードイン演出
;--------------------------------------------------
;各Varについて（St6265独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 6265]
Type = A
Movetype= I
Physics = N
Anim = 1086
SprPriority = 1

;--------------------本体に張り付く
[State 6265, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != -5
X = Floor(RootDist X)+5

[State 6265, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist Y) != 53
Y = Floor(RootDist Y)-53

;--------------------拡大率の設定
[State 6265, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.0

[State 6265, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 3.0

[State 6265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.1

[State 6265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = -0.2

[State 6265, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 6265, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 6265, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 6265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = 25

;--------------------消滅条件
[State 6265, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 6265, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 龍脚・発動・弱
[Statedef 1100]
type    = S
movetype= A
physics = S
juggle  = 6
poweradd= 110
velset = 0,0
anim = 1100
ctrl = 0
sprpriority = 2

[State 1100, 音]
type = PlaySnd
trigger1 = Time = 1
value = 2100, 1

[State 1100, 速度セット]
type = VelSet
trigger1 = Time = 1
X = 2
Y = -.2

[State 1100, hit]
type = HitDef
trigger1 = Time = 0
attr = A, SA
animtype  = diagup
damage    = 78, 12
priority  = 5
guardflag = MA
pausetime = 18,16
sparkxy = -10,-70
sparkno = S7002
guard.sparkno = S7011
hitsound   = S490,0
guardsound = S122, 0
ground.type = Low
ground.slidetime = 18
ground.hittime  = 18
ground.velocity = -5.5,-3.5
guard.velocity = -7
air.velocity = -3.5,-7.5
fall.xvelocity = -5
fall = 1
fall.recover = 0
p2facing = 1

[State 1055, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 1101

;------------------
; 龍脚・空中動作・弱

[Statedef 1101]
type    = A
movetype= A
physics = N
velset = 5,-6
anim = 1101
hitdefpersist = 1

[State 1101, 重力設定] 
type = VelAdd
trigger1 = 1
y = .45

[State 1101, エフェクト]
type = Explod
trigger1 = time = 0
anim = 1110
pos = 70, -75
postype = p1
bindtime = -1
supermovetime = 0
pausemovetime = 0
scale = 1, 1
ontop = 1

[State 1051, end] ;設定した値に達したらチェンジステート
type = ChangeState
trigger1 = var(59) < 11
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 15

[State 1051, end] ;LV12専用
type = ChangeState
trigger1 = var(59) >= 11
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 13

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 龍脚・発動・強
[Statedef 1105]
type    = S
movetype= A
physics = S
juggle  = 6
poweradd= 110
velset = 0,0
anim = 1100
ctrl = 0
sprpriority = 2

[State 1105, 音]
type = PlaySnd
trigger1 = Time = 1
value = 2100, 1

[State 1105, 速度セット]
type = VelSet
trigger1 = AnimElem = 1
X = 1
Y = -1.5

[State 1105, 速度増加]
type = VelAdd
trigger1 = AnimElem = 2
Y = 1

[State 1105, 4]
type = HitDef
trigger1 = Time = 0
attr = A, SA
animtype  = diagup
damage    = 91, 13
priority  = 5
guardflag = MA
pausetime = 19,16
sparkxy = -10,-70
sparkno = S7002
guard.sparkno = S7011
hitsound   = S490,0
guardsound = S122, 0
ground.type = Low
ground.slidetime = 18
ground.hittime  = 18
ground.velocity = -8,-5.5
guard.velocity = -7
air.velocity = -3.5,-7.5
fall.xvelocity = -5
fall = 1
fall.recover = 0
p2facing = 1

[State 1105, ChangeState]
type = ChangeState
trigger1 = AnimTime = 0
value = 1102

;------------------
; 龍脚・空中動作・強

[Statedef 1102]
type    = A
movetype= A
physics = N
velset = 8,-6
anim = 1101
hitdefpersist = 1

[State 1102, 重力設定] 
type = VelAdd
trigger1 = 1
y = .45

[State 1102, 1]
type = Explod
trigger1 = time = 0
anim = 1110
pos = 70, -75
postype = p1
bindtime = -1
supermovetime = 0
pausemovetime = 0
scale = 1, 1
ontop = 1

[State 1102, 2] ;設定した値に達したらチェンジステート
type = ChangeState
trigger1 = var(59) < 11
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 14

[State 1051, end] ;LV12専用
type = ChangeState
trigger1 = var(59) >= 11
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 13

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
; 強龍脚・追加攻撃
[Statedef 1125]
type    = A
movetype= A
physics = N
juggle  = 8
poweradd= 20
velset = 0,0
anim = 1125
ctrl = 0
sprpriority = 4

[State 1125, 音]
type = PlaySnd
trigger1 = Time = 1
value = 390, 0

[State 1105, 速度セット]
type = VelSet
trigger1 = AnimElem = 1
X = 1
Y = -1.5

[State 1125, 重力設定] 
type = VelAdd
trigger1 = 1
y = .25

[State 1125, 4]
type = HitDef
trigger1 = Time = 0
attr = A, SA
animtype  = diagup
damage    = 28, 7
priority  = 5
guardflag = MA
pausetime = 19,16
sparkxy = -10,-70
sparkno = S7002
guard.sparkno = S7011
hitsound   = S490,0
guardsound = S122, 0
ground.type = Low
ground.slidetime = 18
ground.hittime  = 18
ground.velocity = -10,-3.5
guard.velocity = -7
air.velocity = -5.5,-3.5
fall.xvelocity = -5
fall = 1
fall.recover = 0
p2facing = 1

[State 1125, 2] ;設定した値に達したらチェンジステート
type = ChangeState
trigger1 = Vel Y > 0 && Pos Y >= -10
value = 14

;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]博麗アミュレットＡ
;--------------------------------------------------
[StateDef 11000]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 11000
SprPriority = 1

;--------------------射撃音
[State 11000, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 8
Value = S1010, 0
Channel = 2

;弾発生中心は 13, -63

[State 11000, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -65
ID = 16200
StateNo = 16200
Name = "Hakurei_Amulet"

[State 11000, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -61
ID = 16200
StateNo = 16201
Name = "Hakurei_Amulet"

;--------------------霊力制御
[State 11000, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 8
V = 40
Value = -100

[State 11000, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 8
V = 42
Value = 60

;--------------------攻撃状態終了
[State 11000, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I

;--------------------終了
[State 11000, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]博麗アミュレットＡ　空中
;--------------------------------------------------
[StateDef 11005]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 11005
SprPriority = 1

;--------------------速度設定
[State 11005, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.20
Y = 0.20

;--------------------射撃音
[State 11005, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S1010, 0
Channel = 2

;弾発生中心は 8, -56

[State 11005, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -58
ID = 16200
StateNo = 16200
Name = "Hakurei_Amulet"

[State 11005, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -54
ID = 16200
StateNo = 16201
Name = "Hakurei_Amulet"

;--------------------霊力制御
[State 11005, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -100

[State 11005, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------終了
[State 11005, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 11005, PosSet]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0

[State 11005, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I
Physics = A

[State 11005, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 9
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]博麗アミュレットＢ
;--------------------------------------------------
[StateDef 11010]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 11010
SprPriority = 1

;--------------------射撃音
[State 11010, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 8
Value = S1010, 0
Channel = 2

;弾発生中心は 13, -63

[State 11010, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -65
ID = 16200
StateNo = 16200
Name = "Hakurei_Amulet"

[State 11010, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -61
ID = 16200
StateNo = 16201
Name = "Hakurei_Amulet"

[State 11010, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -67
ID = 16200
StateNo = 16202
Name = "Hakurei_Amulet"

[State 11010, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -59
ID = 16200
StateNo = 16203
Name = "Hakurei_Amulet"

[State 11010, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -69
ID = 16200
StateNo = 16204
Name = "Hakurei_Amulet"

[State 11010, Helper]
Type = Helper
Trigger1 = AnimElem = 8
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 13, -57
ID = 16200
StateNo = 16205
Name = "Hakurei_Amulet"

;--------------------霊力制御
[State 11010, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 8
V = 40
Value = -250

[State 11010, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 8
V = 42
Value = 60

;--------------------攻撃状態終了
[State 11010, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I

;--------------------終了
[State 11010, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]博麗アミュレットＢ　空中
;--------------------------------------------------
[StateDef 11015]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 11015
SprPriority = 1

;--------------------速度設定
[State 11015, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.20
Y = 0.20

;--------------------射撃音
[State 11015, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S1010, 0
Channel = 2

;弾発生中心は 8, -56

[State 11015, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -58
ID = 16200
StateNo = 16200
Name = "Hakurei_Amulet"

[State 11015, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -54
ID = 16200
StateNo = 16201
Name = "Hakurei_Amulet"

[State 11015, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -60
ID = 16200
StateNo = 16202
Name = "Hakurei_Amulet"

[State 11015, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -52
ID = 16200
StateNo = 16203
Name = "Hakurei_Amulet"

[State 11015, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -62
ID = 16200
StateNo = 16204
Name = "Hakurei_Amulet"

[State 11015, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 8, -50
ID = 16200
StateNo = 16205
Name = "Hakurei_Amulet"

;--------------------霊力制御
[State 11015, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -250

[State 11015, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------終了
[State 11015, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 11015, PosSet]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0

[State 11015, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I
Physics = A

[State 11015, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 9
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]昇天蹴Ａ
;--------------------------------------------------
[StateDef 11020]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 11020
SprPriority = 1

[State 11020, NotHitBy]
Type = NotHitBy
Trigger1 = Time < 20
Value = , AA, AT
Time = 1

;--------------------速度設定
[State 11020, VelSet]
Type = VelSet
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 6
X = 3.5
Y = -4.0

[State 11020, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 6
StateType = A
Physics = N

[State 11020, VelAdd]
Type = VelAdd
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 6, >0
Y = 0.46

[State 11020, VelMul]
Type = VelMul
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 9, >=0
X = 0.95

;--------------------素振り音
[State 11020, PlaySnd]
Type = PlaySnd
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 5
Value = S10200, 3
Channel = 1

[State 11020, Explod]
Type = Explod
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 5
Anim = 16220
ID = 16220
Pos = 0, 0
PosType = P1
BindTime = -1
SprPriority = 2
OnTop = 0
OwnPal = 1
RemoveOnGetHit = 1
IgnoreHitPause = 1

[State 11020, Explod]
Type = Explod
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 5
Anim = 16225
ID = 16225
Pos = 0, 0
PosType = P1
SprPriority = 2
OnTop = 0
OwnPal = 1
IgnoreHitPause = 1

[State 11020, Explod]
Type = Explod
Trigger1 = Anim = 11020
Trigger1 = AnimElem = 5
Anim = 16226
ID = 16226
Pos = 0, 0
PosType = P1
SprPriority = 2
OnTop = 0
OwnPal = 1
IgnoreHitPause = 1

;--------------------攻撃設定
[State 11020, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = Floor(FVar(10)*100), 10
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 22
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 22
Guard.Dist = 85
Ground.Velocity = -5-(2*Var(35)), -5-(2*Var(35))
Guard.Velocity = -6
Air.Velocity = -5-(2*Var(35)), -5-(2*Var(35))
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 11020, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 11020, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(30+(-30+P2Dist X)*0.5), Floor(-50+(50+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11020, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(30+(-30+P2Dist X)*0.5), Floor(-50+(50+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 11020, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 11020, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 11020, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 11020, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S10100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 11020, Helper]
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(30+(-30+P2Dist X)*0.5), Floor(-50+(50+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11020, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------着地後
[State 11020, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 11020
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 11021

[State 11020, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 11021
StateType = S
Physics = S

[State 11020, VelSet]
Type = VelSet
Trigger1 = Anim = 11021
X = 0
Y = 0

[State 11020, PosSet]
Type = PosSet
Trigger1 = Anim = 11021
Y = 0

;--------------------攻撃状態終了
[State 11020, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 11020
Trigger1 = MoveContact
Trigger1 = AnimElem = 7
MoveType = I

;--------------------終了
[State 11020, ChangeState]
Type = ChangeState
Trigger1 = Anim = 11021
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]昇天蹴Ｂ
;--------------------------------------------------
[StateDef 11030]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 11030
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 11030, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 11030, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 10119
;--------------------

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]昇天蹴Ｂ（多重ステから復帰）
;--------------------------------------------------
[StateDef 11031]
Type = U
MoveType= U
Physics = U
MoveHitPersist = 1

;--------------------ステート情報初期化
[State 11031, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = 0

;--------------------速度設定
[State 11031, VelAdd]
Type = VelAdd
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 6, >0
Y = 0.46

[State 11031, VelMul]
Type = VelMul
Trigger1 = Anim = 11030
Trigger1 = AnimElem = 9, >=0
X = 0.95

;--------------------着地後
[State 11031, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 11030
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 11021

[State 11031, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 11021
StateType = S
Physics = S

[State 11031, VelSet]
Type = VelSet
Trigger1 = Anim = 11021
X = 0
Y = 0

[State 11031, PosSet]
Type = PosSet
Trigger1 = Anim = 11021
Y = 0

;--------------------攻撃状態終了
[State 11031, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 11030
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 11031, ChangeState]
Type = ChangeState
Trigger1 = Anim = 11021
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]警醒陣Ａ
;--------------------------------------------------
[StateDef 11040]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 11040
SprPriority = 1

;--------------------諸数値設定
[State 11040, VarSet];符タイプ
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

;--------------------射撃音
[State 11040, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 9
Value = S10200, 4
Channel = 2

[State 11040, Helper]
Type = Helper
Trigger1 = AnimElem = 9
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 70, -46
ID = 16240
StateNo = 16240
Name = "Keiseijin"

;--------------------霊力制御
[State 11040, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 9
V = 40
Value = -250

[State 11040, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 9
V = 42
Value = 60

;--------------------攻撃状態終了
[State 11040, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 10
MoveType = I

;--------------------終了
[State 11040, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]警醒陣Ａ（空中）
;--------------------------------------------------
[StateDef 11045]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 11045
SprPriority = 1

;--------------------速度設定
[State 11045, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.20
Y = 0.20

;--------------------諸数値設定
[State 11045, VarSet];符タイプ
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

;--------------------射撃音
[State 11045, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S10200, 4
Channel = 2

[State 11045, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 19, -57
ID = 16240
StateNo = 16240
Name = "Keiseijin"

;--------------------霊力制御
[State 11045, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -250

[State 11045, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------終了
[State 11045, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 11045, PosSet]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0

[State 11045, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I
Physics = A

[State 11045, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 9
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]警醒陣Ｂ
;--------------------------------------------------
[StateDef 11050]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 11040
SprPriority = 1

;--------------------諸数値設定
[State 11050, VarSet];符タイプ
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 1

;--------------------射撃音
[State 11050, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 9
Value = S10200, 4
Channel = 2

[State 11050, Helper]
Type = Helper
Trigger1 = AnimElem = 9
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 70, -46
ID = 16240
StateNo = 16240
Name = "Keiseijin"

;--------------------霊力制御
[State 11050, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 9
V = 40
Value = -250

[State 11050, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 9
V = 42
Value = 60

;--------------------攻撃状態終了
[State 11050, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I

;--------------------終了
[State 11050, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]警醒陣Ｂ（空中）
;--------------------------------------------------
[StateDef 11055]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 11045
SprPriority = 1

;--------------------速度設定
[State 11055, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.20
Y = 0.20

;--------------------諸数値設定
[State 11055, VarSet];符タイプ
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 1

;--------------------射撃音
[State 11055, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S200, 4
Channel = 2

[State 11055, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 19, -57
ID = 16240
StateNo = 16240
Name = "Keiseijin"

;--------------------霊力制御
[State 11055, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -250

[State 11055, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------終了
[State 11055, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 11055, PosSet]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0

[State 11055, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 9
MoveType = I
Physics = A

[State 11055, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 9
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]幻想空想穴Ａ　開始
;--------------------------------------------------
[StateDef 11060]
Type = S
MoveType= I
Physics = S
Ctrl = 0
Anim = IfElse(Var(58)=0, 11060, 11160)
SprPriority = 1

;--------------------素振り音
[State 11060, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 0
Trigger1 = Time = 11
Value = S10200, 2
Channel = 1

[State 11060, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 1
Trigger1 = Time = 11
Value = S10200, 4
Channel = 1

;--------------------ヘルパー
[State 11060, Helper]
Type = Helper
Trigger1 = Time = 11
OwnPal = 1
PosType = P1
Pos = 0, -47
ID = 16260
StateNo = 16260
Name = " "

;--------------------次へ
[State 11060, PosAdd]
Type = PosAdd
Trigger1 = AnimTime = 0
X = Floor(P2Dist X-100)

[State 11060, PosSet]
Type = PosSet
Trigger1 = AnimTime = 0
Y = 0

[State 11060, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11065

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]幻想空想穴Ａ（空中）　開始
;--------------------------------------------------
[StateDef 11061]
Type = A
MoveType= I
Physics = N
Ctrl = 0
Anim = IfElse(Var(58)=0, 11061, 11161)
SprPriority = 1

;--------------------速度設定
[State 11061, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------素振り音
[State 11061, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 0
Trigger1 = Time = 11
Value = S10200, 2
Channel = 1

[State 11061, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 1
Trigger1 = Time = 11
Value = S10200, 4
Channel = 1

;--------------------ヘルパー
[State 11061, Helper]
Type = Helper
Trigger1 = Time = 11
OwnPal = 1
PosType = P1
Pos = 0, -53
ID = 16261
StateNo = 16261
Name = " "

;--------------------次へ
[State 11061, PosAdd]
Type = PosAdd
Trigger1 = AnimTime = 0
X = Floor(P2Dist X-100)

[State 11061, PosSet]
Type = PosSet
Trigger1 = AnimTime = 0
Y = 0

[State 11061, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11065

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]幻想空想穴Ａ　攻撃
;--------------------------------------------------
[StateDef 11065]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 11065
SprPriority = 1

;--------------------速度設定
[State 11065, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
Y = -90

[State 11065, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 3.0
Y = -1.6

[State 11065, VelAdd]
Type = VelAdd
Trigger1 = Time < 18
Y = 0.18

[State 11065, VelSet]
Type = VelSet
Trigger1 = Time = 18
X = 2.5
Y = 8.0

[State 11065, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 29
StateType = S
MoveType = I
Physics = S

[State 11065, VelSet]
Type = VelSet
Trigger1 = Time = 29
X = 0
Y = 0

[State 11065, PosSet]
Type = PosSet
Trigger1 = Time = 29
Y = 0

;--------------------素振り音
[State 11065, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 0
Trigger1 = Time = 1
Value = S10200, 2
Channel = 1

;--------------------ヘルパー
[State 11065, Helper]
Type = Helper
Trigger1 = Time = 1
OwnPal = 1
PosType = P1
Pos = 5, -53
ID = 16265
StateNo = 16265
Name = " "

;--------------------ヒット後処理
[State 11065, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 11065, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(20+(-20+P2Dist X)*0.5), Floor(-10+(10+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11065, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(20+(-20+P2Dist X)*0.5), Floor(-10+(10+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 11065, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 11065, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 11065, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = HA
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = Floor(FVar(10)*75), 8
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 24
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 55
Ground.Velocity = -3-(1*Var(35)), 9+(2*Var(35))
Guard.Velocity = -6
Air.Velocity = -3-(1*Var(35)), 9+(2*Var(35))
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 24
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 60, 40
GivePower = 0, 20

;--------------------カウンターヒット判定
[State 11065, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 11065, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S10100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 11065, Helper]
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(20+(-20+P2Dist X)*0.5), Floor(-10+(10+P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))*0.5)
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11065, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Value = 7045
Persistent = 0
IgnoreHitPause = 1

[State 11065, Helper]
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
PosType = P2
Pos = 0, 0
ID = 7043
StateNo = 7043
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11065, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------終了
[State 11065, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]幻想空想穴Ｂ　開始
;--------------------------------------------------
[StateDef 11070]
Type = S
MoveType= I
Physics = S
Ctrl = 0
Anim = IfElse(Var(58)=0, 11060, 11160)
SprPriority = 1

;--------------------素振り音
[State 11070, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 0
Trigger1 = Time = 11
Value = S10200, 2
Channel = 1

[State 11070, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 1
Trigger1 = Time = 11
Value = S10200, 4
Channel = 1

;--------------------ヘルパー
[State 11070, Helper]
Type = Helper
Trigger1 = Time = 11
OwnPal = 1
PosType = P1
Pos = 0, -47
ID = 16260
StateNo = 16260
Name = " "

;--------------------次へ
[State 11070, PosAdd]
Type = PosAdd
Trigger1 = AnimTime = 0
X = 50

[State 11070, PosSet]
Type = PosSet
Trigger1 = AnimTime = 0
Y = 0

[State 11070, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11075

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]幻想空想穴Ｂ（空中）　開始
;--------------------------------------------------
[StateDef 11071]
Type = A
MoveType= I
Physics = N
Ctrl = 0
Anim = IfElse(Var(58)=0, 11061, 11161)
SprPriority = 1

;--------------------速度設定
[State 11071, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

;--------------------素振り音
[State 11071, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 0
Trigger1 = Time = 11
Value = S10200, 2
Channel = 1

[State 11071, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 1
Trigger1 = Time = 11
Value = S10200, 4
Channel = 1

;--------------------ヘルパー
[State 11071, Helper]
Type = Helper
Trigger1 = Time = 11
OwnPal = 1
PosType = P1
Pos = 0, -53
ID = 16261
StateNo = 16261
Name = " "

;--------------------次へ
[State 11071, PosAdd]
Type = PosAdd
Trigger1 = AnimTime = 0
X = 50

[State 11071, PosSet]
Type = PosSet
Trigger1 = AnimTime = 0
Y = 0

[State 11071, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11075

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]幻想空想穴Ｂ　攻撃
;--------------------------------------------------
[StateDef 11075]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 11075
SprPriority = 1

;--------------------速度設定
[State 11075, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
Y = -20

[State 11075, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 6.0
Y = -4.0

[State 11075, VelAdd]
Type = VelAdd
Trigger1 = Time < 19
Y = 0.5053

[State 11075, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 19
StateType = S
Physics = N

[State 11075, VelSet]
Type = VelSet
Trigger1 = Time = 19
Y = 0

[State 11075, PosSet]
Type = PosSet
Trigger1 = Time = 19
Y = 0

[State 11075, VelMul]
Type = VelMul
Trigger1 = Time = [34,37]
X = 0.90

[State 11075, VelMul]
Type = VelMul
Trigger1 = Time > 37
X = 0.80

;--------------------素振り音
[State 11075, PlaySnd]
Type = PlaySnd
Trigger1 = Var(58) = 0
Trigger1 = Time = 1
Value = S10200, 2
Channel = 1

;--------------------ヘルパー
[State 11075, Helper]
Type = Helper
Trigger1 = Time = 1
OwnPal = 1
PosType = P1
Pos = 0, -32
ID = 16266
StateNo = 16266
Name = " "

;--------------------ヒット後処理
[State 11075, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 11075, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11075, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 11075, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 11075, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 11075, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = C, NA
HitFlag = M
GuardFlag = L
AnimType = Hard
Air.AnimType = Back
Priority = 5, Hit
Damage = Floor(FVar(10)*90), 9
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 24
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 75
Ground.Velocity = 0, -5.5-(2*Var(35))
Guard.Velocity = -6
Air.Velocity = 0,-5.5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------カウンターヒット判定
[State 11075, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 11075, PlaySnd]
Type = PlaySnd
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Value = S10100, 14
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 11075, Helper]
Type = Helper
Trigger1 = NumEnemy > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = P2MoveType = H
Trigger1 = P2StateNo = [5000,5099]
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 11075, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 11075, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 11075, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾１　初期設定
;--------------------------------------------------
;各Varについて（St6200～6219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16200]
Type = A
Movetype= A
Physics = N
Anim = 16200
SprPriority = 10

;--------------------諸数値初期化
[State 16200, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = -35

[State 16200, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16200, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 4.0

[State 16200, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16200, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = -8

[State 16200, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 10

[State 16200, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

;--------------------次へ
[State 16200, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16215

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾２　初期設定
;--------------------------------------------------
;各Varについて（St6200～6219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16201]
Type = A
Movetype= A
Physics = N
Anim = 16200
SprPriority = 10

;--------------------諸数値初期化
[State 16201, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 35

[State 16201, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16201, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 4.0

[State 16201, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16201, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = -8

[State 16201, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 10

[State 16201, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 1

;--------------------次へ
[State 16201, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16215

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾３　初期設定
;--------------------------------------------------
;各Varについて（St6200～6219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16202]
Type = A
Movetype= A
Physics = N
Anim = 16200
SprPriority = 10

;--------------------諸数値初期化
[State 16202, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = -55

[State 16202, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16202, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 4.0

[State 16202, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16202, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = -8

[State 16202, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 20

[State 16202, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

;--------------------次へ
[State 16202, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16215

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾４　初期設定
;--------------------------------------------------
;各Varについて（St6200～6219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16203]
Type = A
Movetype= A
Physics = N
Anim = 16200
SprPriority = 10

;--------------------諸数値初期化
[State 16203, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 55

[State 16203, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16203, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 4.0

[State 16203, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16203, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = -8

[State 16203, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 20

[State 16203, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 1

;--------------------次へ
[State 16203, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16215

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾５　初期設定
;--------------------------------------------------
;各Varについて（St16200～16219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16204]
Type = A
Movetype= A
Physics = N
Anim = 16200
SprPriority = 10

;--------------------諸数値初期化
[State 16204, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = -75

[State 16204, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16204, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 4.0

[State 16204, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16204, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = -8

[State 16204, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 30

[State 16204, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

;--------------------次へ
[State 16204, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16215

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾６　初期設定
;--------------------------------------------------
;各Varについて（St16200～16219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16205]
Type = A
Movetype= A
Physics = N
Anim = 16200
SprPriority = 10

;--------------------諸数値初期化
[State 16205, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 75

[State 16205, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16205, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 4.0

[State 16205, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

[State 16205, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = -8

[State 16205, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 30

[State 16205, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 1

;--------------------次へ
[State 16205, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16215

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾　攻撃
;--------------------------------------------------
;各Varについて（St16200～16219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16215]
Movetype= A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16215, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16215, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16215, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16215, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16215, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16219
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16215, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-10-(EnemyNear,Const(Size.Ground.Front)), 10+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-10, 10-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16215, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-10-(EnemyNear,Const(Size.Ground.Front)), 10+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-10, 10-(EnemyNear,Const(Size.Head.Pos.Y))]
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

[State 16215, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-10-(EnemyNear,Const(Size.Ground.Front)), 10+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-10, 10-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16216

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16215, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Persistent = 0
Attr = A, NP
HitFlag = MAF
GuardFlag = MA
AnimType = Midium
Air.AnimType = Back
;Priority = 2, Hit
Damage = Floor(Parent,FVar(10)*20), 2
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 30
Guard.CtrlTime = 16
Guard.Dist = 40
Ground.Velocity = -4.5, 0
Guard.Velocity = -4.5
Air.Velocity = -6,-4
AirGuard.Velocity = -3,-3
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(30*Parent,FVar(10))
Guard.Kill = 0
HitOnce = 1
GetPower = 40, 40
GivePower = 0, 20
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16215, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.95

[State 16215, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 16215, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16215, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 31010
StateNo = 31010
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16215, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------攻撃完了条件
[State 16215, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16219

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16215, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------相手がいる場合：相手の位置を取得
[State 16215, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 2
Value = P2Dist X

[State 16215, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 3
Value = (P2Dist Y)+(EnemyNear,Const(Size.Mid.Pos.Y))

;--------------------相手がいる場合：相手への角度を計算
[State 16215, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(2)) > Abs(FVar(3))
FV = 4
Value = Atan(FVar(3)/FVar(2))*180/Pi

[State 16215, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(2)) <= Abs(FVar(3))
FV = 4
Value = IfElse(FVar(3)>0, 90, -90)

[State 16215, VarAdd]
Type = VarAdd
TriggerAll = NumEnemy > 0
Trigger1 = FVar(2) < 0
FV = 4
Value = 180

;--------------------相手がいない場合：そのままの角度を保つ
[State 16215, VarSet]
Type = VarSet
Trigger1 = NumEnemy = 0
Trigger2 = NumEnemy = 1
Trigger2 = P2StateNo = 0
Trigger2 = P2Life = 0
FV = 4
Value = FVar(1)

;--------------------角度を-180°～180°内に保つ
[State 16215, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 180
FV = 1
Value = -360

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < -180
FV = 1
Value = 360

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = FVar(4) > 180
FV = 4
Value = -360

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = FVar(4) < -180
FV = 4
Value = 360

;--------------------方向を相手方面へ修正
[State 16215, VarAdd]
Type = VarAdd
TriggerAll = Var(4) = 0
TriggerAll = Var(2) < 30
Trigger1 = FVar(4)-FVar(1) >    10
Trigger1 = FVar(4)-FVar(1) <=  180
Trigger2 = FVar(4)-FVar(1) >  -350
Trigger2 = FVar(4)-FVar(1) <  -180
FV = 5
Value = 0.2

[State 16215, VarAdd]
Type = VarAdd
TriggerAll = Var(4) = 0
TriggerAll = Var(2) < 30
Trigger1 = FVar(4)-FVar(1) >= -180
Trigger1 = FVar(4)-FVar(1) <=  -10
Trigger2 = FVar(4)-FVar(1) >   180
Trigger2 = FVar(4)-FVar(1) <   350
FV = 5
Value = -0.2

[State 16215, VarAdd]
Type = VarAdd
TriggerAll = Var(4) = 0
TriggerAll = FVar(5) <= -0.2
Trigger1 = FVar(4)-FVar(1) = (-10, 10)
Trigger2 = FVar(4)-FVar(1) = (350, 360]
Trigger3 = FVar(4)-FVar(1) = [-360, -350)
FV = 5
Value = 0.2

[State 16215, VarAdd]
Type = VarAdd
TriggerAll = Var(4) = 0
TriggerAll = FVar(5) >= 0.2
Trigger1 = FVar(4)-FVar(1) = (-10, 10)
Trigger2 = FVar(4)-FVar(1) = (350, 360]
Trigger3 = FVar(4)-FVar(1) = [-360, -350)
FV = 5
Value = -0.2

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = Var(4) > 0
Trigger1 = Var(5) = 0
FV = 5
Value = 0.2

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = Var(4) > 0
Trigger1 = Var(5) = 1
FV = 5
Value = -0.2

[State 16215, VarSet]
Type = VarSet
Trigger1 = FVar(5) > 2.0
FV = 5
Value = 2.0

[State 16215, VarSet]
Type = VarSet
Trigger1 = FVar(5) < -2.0
FV = 5
Value = -2.0

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = Var(4) > 0
V = 4
Value = -1

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = NumEnemy > 0
FV = 1
Value = FVar(5)

;--------------------角度を-180°～180°内に保つ
[State 16215, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 180
FV = 1
Value = -360

[State 16215, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < -180
FV = 1
Value = 360

;--------------------速度及び回転の設定
[State 16215, VelSet]
Type = VelSet
Trigger1 = 1
X = FVar(6)*Cos(Pi*FVar(1)/180)
Y = FVar(6)*Sin(Pi*FVar(1)/180)

[State 16215, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 16215, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5, 0.5

;--------------------透過設定
[State 16215, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16215, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------速度上昇
[State 16215, VarAdd] 
Type = VarAdd
Trigger1 = 1
FV = 6
Value = 0.065

;--------------------時間経過
[State 16215, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾　無力状態
;--------------------------------------------------
;各Varについて（St16200～16219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16216]
Movetype= I

;--------------------復帰
[State 16216, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 16215

;--------------------消滅条件
[State 16216, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------相殺処理
[State 16216, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16216, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6219
IgnoreHitPause = 1

;--------------------速度及び回転の設定
[State 16216, VelSet]
Type = VelSet
Trigger1 = 1
X = FVar(6)*Cos(Pi*FVar(1)/180)
Y = FVar(6)*Sin(Pi*FVar(1)/180)

[State 16216, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 16216, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5, 0.5

;--------------------透過設定
[State 16216, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16216, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------速度上昇
[State 16216, VarAdd] 
Type = VarAdd
Trigger1 = 1
FV = 6
Value = 0.065

;--------------------時間経過
[State 16216, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]博麗アミュレット弾　消滅
;--------------------------------------------------
;各Varについて（St16200～16219独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ホーミング開始時間
;  Var(5)	タイプ
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16219]
Movetype= I

;--------------------消滅条件
[State 16219, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(3) < 0

;--------------------速度及び回転の設定
[State 16219, VelSet]
Type = VelSet
Trigger1 = 1
X = FVar(6)*Cos(Pi*FVar(1)/180)
Y = FVar(6)*Sin(Pi*FVar(1)/180)

[State 16219, AngleAdd]
Type = AngleAdd
Trigger1 = 1
Value = -8

[State 16219, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.5, 0.5

;--------------------透過設定
[State 16219, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16219, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度減少
[State 16219, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 16219, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -26

[State 16219, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;--------------------明度
[State 16219, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

;--------------------速度上昇
[State 16219, VarAdd] 
Type = VarAdd
Trigger1 = 1
FV = 6
Value = 0.065

[State 16219, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]警醒陣　初期設定
;--------------------------------------------------
;各Varについて（St6240～6249独自）
;  Var(1)	符タイプ
;  Var(2)	Time
;  Var(3)	明度
;
;------------------------------
[StateDef 16240]
Type = A
Movetype= I
Physics = N
Anim = 16240+5*Root,Var(20)
SprPriority = 9

;--------------------諸数値設定
[State 16240, VarSet];符タイプ設定
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 4+8*(Root,Var(20))

[State 16240, VarSet];Time
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

;--------------------速度設定
[State 16240, VelSet] 
Type = VelSet
Trigger1 = Time = 1
X = Var(1)
Y = 0

[State 16240, VelSet] 
Type = VelSet
Trigger1 = Time = 14
X = 0
Y = 0

[State 16240, Explod]
Type = Explod
Trigger1 = Time = 14
Anim = 16241
ID = 16241
Pos = 0, 0
PosType = P1
BindTime = -1
Scale = 1.0, 1.0
SprPriority = 10
OnTop = 0
OwnPal = 1
IgnoreHitPause = 1

;--------------------次へ
[State 16240, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 16245

;--------------------拡大率設定
[State 16240, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5, 0.5

;--------------------透過設定
[State 16240, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]警醒陣　攻撃
;--------------------------------------------------
;各Varについて（St6240～6249独自）
;  Var(1)	符タイプ
;  Var(2)	Time
;  Var(3)	明度
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 16245]
Movetype= A
Anim = 16242
SprPriority = 10

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16245, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16245, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16245, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16245, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16245, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16246
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16245, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-8-(EnemyNear,Const(Size.Ground.Front)), 8+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-45, 45-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16245, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-8-(EnemyNear,Const(Size.Ground.Front)), 8+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-45, 45-(EnemyNear,Const(Size.Head.Pos.Y))]
Anim = 31600+Var(20)
ID = 31600
Pos = IfElse((P2Dist X<0), -10, 10), 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16245, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-8-(EnemyNear,Const(Size.Ground.Front)), 8+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-45, 45-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16246

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16245, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Persistent = 0
Attr = A, NP
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
;Priority = 2, Hit
Damage = Floor(Parent,FVar(10)*85), 9
PauseTime = 0, 30
Guard.PauseTime = 0, 10
Ground.Type = High
Ground.SlideTime = 30
Ground.HitTime = 40
Guard.HitTime = 22
Air.HitTime  = 40
Guard.CtrlTime = 22
Guard.Dist = 40
Ground.Velocity = -1, -9
Guard.Velocity = -6
Air.Velocity = -1,-9
AirGuard.Velocity = -3,-3
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*Parent,FVar(10))
Guard.Kill = 0
HitOnce = 1
GetPower = 125, 125
GivePower = 0, 62
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16245, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.85

[State 16245, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3

[State 16245, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16245, Helper];ヒットエフェクト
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

[State 16245, Helper];ガードエフェクト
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

;========== 共通の処理 ==========

;--------------------攻撃完了条件
[State 16245, ChangeState]
Type = ChangeState
Trigger1 = MoveContact
Value = 16247

;--------------------消滅条件
[State 16245, ChangeState]
Type = ChangeState
Trigger1 = Var(2) > 120
Value = 16249

;--------------------拡大率設定
[State 16245, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 1.0, 1.0
IgnoreHitPause = 1

;--------------------透過設定
[State 16245, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow
IgnoreHitPause = 1

[State 16245, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

;--------------------時間経過
[State 16245, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]警醒陣　無力状態
;--------------------------------------------------
;各Varについて（St6240～6249独自）
;  Var(1)	符タイプ
;  Var(2)	Time
;  Var(3)	明度
;
;------------------------------
[StateDef 16246]
Movetype= I

;--------------------復帰
[State 16246, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 16245
IgnoreHitPause = 1

;--------------------消滅条件
[State 16246, ChangeState]
Type = ChangeState
Trigger1 = Var(2) > 120
Value = 16249
IgnoreHitPause = 1

;--------------------拡大率設定
[State 16246, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 1.0, 1.0

;--------------------透過設定
[State 16246, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16246, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------時間経過
[State 16246, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1
IgnoreHitPause = 1

[State 16246, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
IgnoreHitPause = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]警醒陣　ヒット硬直
;--------------------------------------------------
;各Varについて（St6240～6249独自）
;  Var(1)	符タイプ
;  Var(2)	Time
;  Var(3)	明度
;
;------------------------------
[StateDef 16247]
Movetype= I
MoveHitPersist = 1

;--------------------消滅条件
[State 16247, ChangeState]
Type = ChangeState
Trigger1 = MoveGuarded
Trigger1 = Time > 10
Trigger2 = Time > 30
Value = 16249
IgnoreHitPause = 1

;--------------------拡大率設定
[State 16247, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 1.0, 1.0

;--------------------透過設定
[State 16247, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16247, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 16247, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA
IgnoreHitPause = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]警醒陣　消滅
;--------------------------------------------------
;各Varについて（St6240～6249独自）
;  Var(1)	符タイプ
;  Var(2)	Time
;  Var(3)	明度
;
;------------------------------
[StateDef 16249]
Movetype= I

;--------------------消滅条件
[State 16249, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(3) <= 20

;--------------------拡大率設定
[State 16249, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 1.0, 1.0

;--------------------透過設定
[State 16249, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16247, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度減少
[State 16249, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 16249, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -23

[State 16249, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;--------------------明度
[State 16249, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

[State 16249, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]幻想空想穴　立ちフェードアウト
;--------------------------------------------------
;各Varについて（St16260独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 16260]
Type = A
Movetype= I
Physics = N
Anim = IfElse(Root,Var(58)=0, 16260, 16360)
SprPriority = 1

;--------------------本体に張り付く
[State 16260, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != 0
X = Floor(RootDist X)

[State 16260, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist Y) != 47
Y = Floor(RootDist Y)-47

;--------------------拡大率の設定
[State 16260, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 1.0

[State 16260, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.0

[State 16260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = -0.1

[State 16260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.2

[State 16260, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 16260, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 16260, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 250

[State 16260, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = -25

;--------------------消滅条件
[State 16260, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 16260, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]幻想空想穴　空中フェードアウト
;--------------------------------------------------
;各Varについて（St16261独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 16261]
Type = A
Movetype= I
Physics = N
Anim = IfElse(Root,Var(58)=0, 16261, 16361)
SprPriority = 1

;--------------------本体に張り付く
[State 16261, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != 0
X = Floor(RootDist X)

[State 16261, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist Y) != 53
Y = Floor(RootDist Y)-53

;--------------------拡大率の設定
[State 16261, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 1.0

[State 16261, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.0

[State 16261, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = -0.1

[State 16261, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.2

[State 16261, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 16261, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 16261, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 250

[State 16261, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = -25

;--------------------消滅条件
[State 16261, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 16261, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]幻想空想穴　Ａフェードイン
;--------------------------------------------------
;各Varについて（St6265独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 16265]
Type = A
Movetype= I
Physics = N
Anim = 16265
SprPriority = 1

;--------------------本体に張り付く
[State 16265, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != -5
X = Floor(RootDist X)+5

[State 16265, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist Y) != 53
Y = Floor(RootDist Y)-53

;--------------------拡大率の設定
[State 16265, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.0

[State 16265, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 3.0

[State 16265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.1

[State 16265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = -0.2

[State 16265, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 16265, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 16265, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16265, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = 25

;--------------------消滅条件
[State 16265, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 16265, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]幻想空想穴　Ｂフェードイン
;--------------------------------------------------
;各Varについて（St6266独自）
;  Var(1)	明度
;
; FVar(1)	X方向拡大率
; FVar(2)	Y方向拡大率
;
;------------------------------
[StateDef 16266]
Type = A
Movetype= I
Physics = N
Anim = 16265
SprPriority = 1

;--------------------本体に張り付く
[State 16266, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist X) != 0
X = Floor(RootDist X)

[State 16266, PosAdd]
Type = PosAdd
Trigger1 = Floor(RootDist Y) != 32
Y = Floor(RootDist Y)-32

;--------------------拡大率の設定
[State 16266, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.0

[State 16266, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 3.0

[State 16266, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = 0.1

[State 16266, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = -0.2

[State 16266, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = FVar(1), FVar(2)

;--------------------透過設定
[State 16266, Trans]
Type = Trans
Trigger1 = 1
Trans = Add1

;--------------------明度減少
[State 16266, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16266, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
V = 1
Value = 25

;--------------------消滅条件
[State 16266, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0
Trigger2 = Root,MoveType = H

;--------------------明度
[State 16266, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

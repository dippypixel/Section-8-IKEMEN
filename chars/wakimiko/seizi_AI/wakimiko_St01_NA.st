;---------------------------------------------------------------------------
; 立ち・弱・パンチ・の動作
[Statedef 200]
type    = S                      
movetype= A                      
physics = S                      
juggle  = 2                      
;Commonly-used controllers:
velset = 0,0                     ;このステートが始まった時に移動するか（0,0で動かない）
ctrl = 0                         ;このステート中に他のコマンドを受け付けるか(1で受け付ける)
anim = 200                       ;このステートで表示するスプライトステート番号(0で変化無し)
poweradd = 0                     ;このステートを使った時のパワー増加量(0で変化無し)
sprpriority = 0                  ;表示した絵の重なり具合(2一番前　0通常　-1奥)

[State 200, hit]
type = HitDef
trigger1 = AnimElem = 3
attr = S, NA                     ;立ち状態で、通常の攻撃(ｓは立ち、ｎは通常、aは攻撃を表す)
damage = 18, 0                   ;ダメージ量（左が当たった時、右はガードした時）
animtype = Light                 ;当てた時の相手のポーズ（light/midium/hard/back）から選択
guardflag = MA                   ;ガードできる状態（ｍaは全ての状態でガード可能）
hitflag = MAF                    ;当てる事のできる条件
priority = 3, Hit                ;攻撃の優先権（0弱い　4通常　7強い
pausetime = 8, 8                 ;攻撃が当たった時の硬直時間（左が自分、右が相手）
sparkno = S7000                  ;ヒットエフェクトのスプライトステート（無ければ0）
guard.sparkno = S7010            ;ガード時のヒットエフェクトのスプライトステート（無ければ0）
sparkxy = -10, -76               ;ヒットエフェクトを表示する場所（相手の座標で）
hitsound = S430, 0               ;ヒットした時の音（ｓ*,*にすると自分の音を使う）
guardsound = S120, 0             ;ガードした時の音（同上）
ground.type = High               ;相手のくらった場所（High：頭、体, Low：足, Trip：足払い）
ground.slidetime = 5             ;相手が後にすべる時間
ground.hittime  = 12             ;コンボが繋がる時間（高くしすぎない事）
ground.velocity = -4             ;地上で攻撃をくらった場合の相手の移動状況（ｘとｙで小数点可）
airguard.velocity = -1.9,-.8     ;空中で攻撃をくらった場合の相手の移動状況（ｘとｙで小数点可）
air.type = High                  ;空中で相手がくらった場所（上と同じ）
air.velocity = -1.4,-3           ;空中で攻撃をくらった場合の相手の移動状況（ｘとｙで小数点可）
air.hittime = 12                 ;空中でコンボが繋がる時間

[State 200, snd]
type = PlaySnd
trigger1 = Time = 1
value = 300, 0

[State 200, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 立ち・弱・パンチ・近距離・の動作
[Statedef 205]
type    = S                      
movetype= A                      
physics = S                      
juggle  = 2                      
;Commonly-used controllers:
velset = 0,0                     ;このステートが始まった時に移動するか（0,0で動かない）
ctrl = 0                         ;このステート中に他のコマンドを受け付けるか(1で受け付ける)
anim = 205                       ;このステートで表示するスプライトステート番号(0で変化無し)
poweradd = 0                     ;このステートを使った時のパワー増加量(0で変化無し)
sprpriority = 2                  ;表示した絵の重なり具合(2一番前　0通常　-1奥)

[State 205, hit]
type = HitDef
trigger1 = AnimElem = 3
attr = S, NA                     ;立ち状態で、通常の攻撃(ｓは立ち、ｎは通常、aは攻撃を表す)
damage = 18, 0                   ;ダメージ量（左が当たった時、右はガードした時）
animtype = Light                 ;当てた時の相手のポーズ（light/midium/hard/back）から選択
guardflag = MA                   ;ガードできる状態（ｍaは全ての状態でガード可能）
hitflag = MAF                    ;当てる事のできる条件
priority = 3, Hit                ;攻撃の優先権（0弱い　4通常　7強い
pausetime = 8, 8                 ;攻撃が当たった時の硬直時間（左が自分、右が相手）
sparkno = S7000                  ;ヒットエフェクトのスプライトステート（無ければ0）
guard.sparkno = S7010            ;ガード時のヒットエフェクトのスプライトステート（無ければ0）
sparkxy = -10, -76               ;ヒットエフェクトを表示する場所（相手の座標で）
hitsound = S430, 0               ;ヒットした時の音（ｓ*,*にすると自分の音を使う）
guardsound = S120, 0             ;ガードした時の音（同上）
ground.type = High               ;相手のくらった場所（High：頭、体, Low：足, Trip：足払い）
ground.slidetime = 5             ;相手が後にすべる時間
ground.hittime  = 12             ;コンボが繋がる時間（高くしすぎない事）
ground.velocity = -4             ;地上で攻撃をくらった場合の相手の移動状況（ｘとｙで小数点可）
airguard.velocity = -1.9,-.8     ;空中で攻撃をくらった場合の相手の移動状況（ｘとｙで小数点可）
air.type = High                  ;空中で相手がくらった場所（上と同じ）
air.velocity = -1.4,-3           ;空中で攻撃をくらった場合の相手の移動状況（ｘとｙで小数点可）
air.hittime = 12                 ;空中でコンボが繋がる時間

[State 205, snd]
type = PlaySnd
trigger1 = Time = 1
value = 300, 0

[State 205, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1


;---------------------------------------------------------------------------
; 立ち・強・パンチ・の動作
; 強パンチの設定は上とほぼ同じです。
; 違うのはsprpriority（表示順位）が-1になっている事です。
; これでは攻撃を出しても絵は相手の後ろに隠れてしまいます
; これはカンフーマンの強パンチを見れば分かるように奥から手前に手を振っている事を
; 表現するためです、最初は手が相手より奥、振り切った時は相手より手前になる
; 投げの場合もこういうことが必要です（掴んでいるようにみせたりするため）
[Statedef 210]
type    = S
movetype= A
physics = S
juggle  = 4
poweradd= 45
ctrl = 0
velset = 0,0
anim = 210
sprpriority = 2

[State 210, Width]
type = Width
trigger1 = (AnimElemTime (2) >= 0) && (AnimElemTime (7) < 0)
value = 15,0

[State 210, snd]
type = PlaySnd
trigger1 = Time = 0
value = 350, 0

[State 210, hit]
type = HitDef
trigger1 = AnimElem = 3
attr = S, NA
animtype  = Medium
damage    = 58
guardflag = MA
pausetime = 11,12
sparkno = S7001
guard.sparkno = S7011
sparkxy = -10,-70
hitsound   = S440,0
guardsound = S120,0
ground.type = High
ground.slidetime = 12
ground.hittime  = 17
ground.velocity = -8.5
air.velocity = -2.5,-4

[State 210, chengeAnim]
type = ChangeAnim
trigger1 = AnimElemTime(5) > 0 && AnimElemTime(6) <= 0
trigger1 = movecontact
ignorehitpause = 1
persistent = 0
value = 210
elem = 6

[State 210, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 立ち・強・パンチ・近距離・の動作
[Statedef 215]
type    = S
movetype= A
physics = S
juggle  = 4
poweradd= 45
ctrl = 0
velset = 0,0
anim = 215
sprpriority = 0

[State 215, Width]
type = Width
trigger1 = (AnimElemTime (2) >= 0) && (AnimElemTime (7) < 0)
value = 1,0

[State 215, snd]
type = PlaySnd
trigger1 = Time = 2
value = 0, 4

[State 215, hit_1]
type = HitDef
trigger1 = AnimElem = 3
attr = S, NA
animtype  = hard
damage    = 27
guardflag = MA
pausetime = 11,12
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-70
hitsound   = S400,0
guardsound = S120,0
ground.type = High
ground.slidetime = 0
ground.hittime  = 19
ground.velocity = -1.5
air.velocity = -2.5,-4

[State 215, hit_2]
type = HitDef
trigger1 = AnimElem = 4
attr = S, NA
animtype  = hard
damage    = 27
guardflag = MA
pausetime = 11,12
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-70
hitsound   = S400,0
guardsound = S120,0
ground.type = High
ground.slidetime = 2
ground.hittime  = 19
ground.velocity = -5.5
air.velocity = -2.5,-4

[State 215, changeAnim]
type = ChangeAnim
trigger1 = AnimElemTime(5) > 0 && AnimElemTime(9) <= 0
trigger1 = movecontact
ignorehitpause = 1
persistent = 0
value = 215
elem = 6

; 下のステートで表示順位を２にして相手より手前にしています。
[State 210, SprPriority]
type = SprPriority
trigger1 = AnimElem = 5
value = 2

[State 210, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 立ち・弱・キック
[Statedef 230]
type    = S
movetype= A
physics = S
juggle  = 3
poweradd= 0
ctrl = 0
velset = 0,0
anim = 230
sprpriority = -1

[State 10230, snd]
type = PlaySnd
trigger1 = Time = 2
value = 300, 0

[State 10230, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = Light
damage    = 20
guardflag = MA
pausetime = 9,9
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-37
hitsound = S430, 0 
guardsound = S120, 0  
ground.type = High
ground.slidetime = 10
ground.hittime  = 12
ground.velocity = -5
air.velocity = -2.5,-3.5

[State 10230, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 立ち・弱・近距離・キック
[Statedef 235]
type    = S
movetype= A
physics = S
juggle  = 3
poweradd= 0
ctrl = 0
velset = 0,0
anim = 235
sprpriority = 2

[State 235, snd]
type = PlaySnd
trigger1 = Time = 2
value = 300, 0

[State 235, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = Light
damage    = 20
guardflag = MA
pausetime = 9,9
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-37
hitsound = S430, 0 
guardsound = S120, 0  
ground.type = High
ground.slidetime = 10
ground.hittime  = 12
ground.velocity = -5
air.velocity = -2.5,-3.5

[State 235, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 立ち・強・キック
[Statedef 240]
type    = S
movetype= A
physics = S
juggle  = 6
poweradd= 45
ctrl = 0
velset = 0,0
anim = 240
sprpriority = 2

[State 240, snd]
type = PlaySnd
trigger1 = Time = 2
value = 390, 0

[State 240, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = Medium
damage    = 60
guardflag = MA
pausetime = 11,12
sparkno = S7001
guard.sparkno = S7010
sparkxy = -10,-60
hitsound   = S440,0
guardsound = S120,0
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -10
air.velocity = -2.2,-3.2

[State 240, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 立ち・強・近距離・キック
[Statedef 245]
type    = S
movetype= A
physics = S
juggle  = 6
poweradd= 45
ctrl = 0
velset = 0,0
anim = 245
sprpriority = 2

[State 245, snd]
type = PlaySnd
trigger1 = Time = 2
value = 340, 0

[State 245, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = Medium
damage    = 60
guardflag = MA
pausetime = 11,12
sparkno = S7001
guard.sparkno = S7010
sparkxy = -10,-60
hitsound   = S440,0
guardsound = S120,0
ground.type = Low
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -8
air.velocity = -2.2,-3.2

[State 245, PosAdd]
type = PosAdd
trigger1 = AnimElem = 7
x = 12

[State 245, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; ふっ飛ばし・地上
[Statedef 250]
type    = S
movetype= A
physics = S
juggle  = 7
poweradd= 80
ctrl = 0
velset = 0,0
anim = 250
sprpriority = 2

[State 250, snd]
type = PlaySnd
trigger1 = Time = 2
value = S330, 0

[State 250, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = diagup
damage    = 107
guardflag = MA
pausetime = 11,12
sparkno = S7003
guard.sparkno = S7011
sparkxy = -10,-60
hitsound   = S410,0
guardsound = S121, 0  
ground.type = Low
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5,-6.5
air.velocity = -5,-6.8
fall = 1
fall.recover = 0

[State 250, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; ガードキャンセルふっ飛ばし
[Statedef 251]
type    = S
movetype= A
physics = S
juggle  = 8
poweradd= -1000
ctrl = 0
velset = 0,0
anim = 250
sprpriority = 1


[State 251, NotHitBy];無敵の状態を作る
type = NotHitBy
triggerall = 1
trigger1 = 1
value = SCA

[State 251, EnvColor];画面フラッシュ
type = EnvColor
trigger1 = movehit = 1
persistent = 0
ignorehitpause = 1
time = 2
value = 255,255,255
under = 1

[State 251, snd];
type = PlaySnd
trigger1 = Time = 1
value = 800, 0


[State 251, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = diagup
damage    = 95
priority = 6, Hit
getpower = 0,0
guardflag = MA
pausetime = 11,12
sparkno = S7003
guard.sparkno = S7011
sparkxy = -15,-95
hitsound   = S410,0
guardsound = S121, 0  
ground.type = low
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -6,-6.5
air.velocity = -6,-6.8
fall = 1
fall.recover = 0
ID = 200
nochainID = 1100
kill = 0

[State 251, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; 押し出し
[Statedef 300]
type    = S
movetype= A
physics = S
juggle  = 6
poweradd= 60
ctrl = 0
velset = 0,0
anim = 300

[State 300, snd]
type = PlaySnd
trigger1 = Time = 2
value = 300, 0

[State 300, PosAdd]
type = PosAdd
trigger1 = AnimElem = 2
x = 30

[State 300, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = hard
damage    = 50
guardflag = MA
pausetime = 11,12
sparkno = S7003
guard.sparkno = S7011
sparkxy = -10,-60
hitsound   = S410,0
guardsound = S121, 0  
ground.type = Low
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5,-6.5
air.velocity = -5,-6.8
air.fall = 1
fall = 1
fall.recovertime = 41

[State 300, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
; かかと落とし
[Statedef 350]
type    = S
movetype= A
physics = S
juggle  = 5
poweradd= 60
ctrl = 0
velset = 0,0
anim = 350

[State 350, snd]
type = PlaySnd
trigger1 = Time = 10
value = 390, 0

[State 300, PosAdd]
type = PosAdd
trigger1 = AnimElem = 2
x = 20

[State 300, hit]
type = HitDef
trigger1 = Time = 0
attr = S, NA
animtype  = light
damage    = 45
guardflag = HA
pausetime = 13,14
sparkno = S7003
guard.sparkno = S7011
sparkxy = -10,-60
hitsound   = S400,0
guardsound = S121, 0  
ground.type = Low
ground.slidetime = 14
ground.hittime  = 17
ground.velocity = -7,0
air.velocity = -7,0
air.fall = 0
fall = 0

[State 300, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;屈み・弱・パンチ
;     これも通常の攻撃とはあまり変わらないが、変わった点といえばpriority（優先順位）
;     が３になっている事です。
;     これによって他の大抵の攻撃よりも優先権が下がる事になり相手と攻撃がかち合った
;     時は負けてしまいます。
[Statedef 400]
type    = C
movetype= A
physics = C
juggle  = 5
poweradd= 0
ctrl = 0
anim = 400
sprpriority = 2

[State 400, snd]
type = PlaySnd
trigger1 = Time = 1
value = 300, 0

[State 400, hit]
type = HitDef
trigger1 = Time = 0
attr = C, NA
damage    = 15
priority  = 3
animtype  = Light
hitflag = MAF
guardflag = M
pausetime = 10,11
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-42
hitsound = S430, 0 
guardsound = S120, 0 
ground.type = Low
ground.slidetime = 4
ground.hittime  = 12
ground.velocity = -4
air.velocity = -1.5,-3

[State 400, CtrlSet]
type = CtrlSet
trigger1 = Time = 6
value = 1

[State 400, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 11

;---------------------------------------------------------------------------
;屈み・強・パンチ
; CNS difficulty: easy
; 　    これはパンチが二回当たるようになっています。
;       攻撃を２回当てるには２個のHitDefを書く必要があります
;       一発目の攻撃のHitDefにはguardflagが「M」（middle＝中段ガード）
;       にセットされているので、相手は空中でガードできません。二発目
;       の攻撃のguardflagは「MA」（middle+air＝中段＋空中ガード）で、
;       地上、空中でもガードすることができます。
;       ちなみに一つに統合する事もできますが、内容を変えたい時はやはり２個書くのが
;       いいと思います
[Statedef 410]
type    = C
movetype= A
physics = C
juggle  = 6
poweradd= 45
ctrl = 0
anim = 410
sprpriority = 2

[State 410, snd]
type = PlaySnd
trigger1 = Time = 1
value = 390, 0

;一回目の攻撃ステート
[State 410, hit_1]
type = HitDef
trigger1 = AnimElem = 3
attr = C, NA
damage    = 27
animtype  = Medium
hitflag = MAF
guardflag = M
pausetime = 12,12
sparkno = S7001
guard.sparkno = S7011
sparkxy = -10,-55
hitsound   = S440,0
guardsound = S120, 0 
ground.type = Low
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -4
air.velocity = -3,-4

;二回目の攻撃ステート
[State 410, hit_2] 
type = HitDef
trigger1 = AnimElem = 4
attr = C, NA
damage    = 27
animtype  = Medium
hitflag = MAF
guardflag = MA
pausetime = 12,12
sparkno = S7001
guard.sparkno = S7011
sparkxy = -10,-83
hitsound   = S440,0
guardsound = S120, 0 
ground.type = High
ground.slidetime = 12
ground.hittime  = 15
ground.velocity = -7
air.velocity = -3,-4

[State 410, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
;屈み・弱・キック
[Statedef 430]
type    = C
movetype= A
physics = C
juggle  = 4
poweradd= 0
ctrl = 0
anim = 430
sprpriority = 2

[State 430, snd]
type = PlaySnd
trigger1 = Time = 1
value = 300, 0

[State 430, hit]
type = HitDef
trigger1 = Time = 0
attr = C, NA
damage    = 20
animtype  = Light
hitflag = MAF
guardflag = L
pausetime = 12,12
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-8
hitsound = S430, 0
guardsound = S120, 0
ground.type = Low
ground.slidetime = 6
ground.hittime  = 12
ground.velocity = -5
air.velocity = -2,-3
down.velocity = -5,0
down.hittime = 20

[State 430, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
;屈み・強・キック
;
;これは足払いの効果を出すためにground.typeがTripになっています。
;それ以外は特にありません。
[Statedef 440]
type    = C
movetype= A
physics = C
juggle  = 6
poweradd= 45
ctrl = 0
anim = 440
sprpriority = 2

[State 440, snd]
type = PlaySnd
trigger1 = Time = 2
value = 390, 0

[State 440, hit]
type = HitDef
trigger1 = Time = 0
attr = C, NA
damage    = 55
hitflag = MAF
guardflag = L
pausetime = 12,12
sparkno = S7001
guard.sparkno = S7011
sparkxy = -8,-10
hitsound   = S440,0
guardsound = S120, 0
ground.type = Trip
ground.slidetime = 10
ground.hittime  = 15
ground.velocity = -1.5,-2
air.velocity = -1.2,-3
guard.velocity = -5
fall = 1

[State 440, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 11
ctrl = 1

;---------------------------------------------------------------------------
;空中・弱・パンチ
[Statedef 600]
type    = A
movetype= A
physics = A
juggle  = 2
poweradd= 0
ctrl = 0
anim = 600
sprpriority = 2

[State 600, snd]
type = PlaySnd
trigger1 = Time = 1
value = 300, 0

[State 600, hit]
type = HitDef
trigger1 = Time = 0
attr = A, NA
damage    = 18
guardflag = HA
priority = 3
pausetime = 7,8
sparkno = S7000
guard.sparkno = S7010
sparkxy = -10,-58
hitsound = S430, 0
guardsound = S120, 0 
ground.type = High
ground.slidetime = 5
ground.hittime  = 5
ground.velocity = -4
air.velocity = -1.3,-3

;---------------------------------------------------------------------------
;空中・強・パンチ
[Statedef 610]
type    = A
movetype= A
physics = A
juggle  = 4
poweradd= 45
ctrl = 0
anim = 610
sprpriority = 2

[State 610, snd]
type = PlaySnd
trigger1 = Time = 2
value = 390, 0

[State 610, hit]
type = HitDef
trigger1 = Time = 0
attr = A, NA
damage = 55
guardflag = HA
priority = 4
pausetime = 12,12
sparkno = S7001
guard.sparkno = S7011
sparkxy = -10,-35
hitsound   = S440,0
guardsound = S120, 0
animtype = Med
ground.type = High
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -3,-4

;---------------------------------------------------------------------------
;空中・弱・キック
[Statedef 630]
type    = A
movetype= A
physics = A
juggle  = 3
poweradd= 0
ctrl = 0
anim = 630
sprpriority = 2

[State 630, snd]
type = PlaySnd
trigger1 = Time = 1
value = 300, 0

[State 630, hit]
type = HitDef
trigger1 = Time = 0
attr = A, NA
damage = 21
guardflag = HA
priority = 3
pausetime = 8,8
sparkno = S7000
guard.sparkno = S7010
sparkxy = -5,-35
hitsound = S430, 0
guardsound = S120, 0 
ground.type = High
ground.slidetime = 6
ground.hittime  = 6
ground.velocity = -4
air.velocity = -2,-3

;---------------------------------------------------------------------------
;空中・強・キック
[Statedef 640]
type    = A
movetype= A
physics = A
juggle  = 4
poweradd= 45
ctrl = 0
anim = 640
sprpriority = 2

[State 640, snd]
type = PlaySnd
trigger1 = Time = 2
value = 390, 0

[State 640, hit]
type = HitDef
trigger1 = Time = 0
attr = A, NA
damage    = 60
guardflag = HA
priority = 4
pausetime = 12,12
sparkno = S7001
guard.sparkno = S7011
sparkxy = -10,-40
hitsound   = S440,0
guardsound = S120, 0
animtype = Med
ground.type = High
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -5
air.velocity = -3,-4

;---------------------------------------------------------------------------
;空中ふっ飛ばし攻撃
[Statedef 255]
type    = A
movetype= A
physics = A
juggle  = 8
poweradd= 80
ctrl = 0
anim = 255
sprpriority = 1

[State 250, snd]
type = PlaySnd
trigger1 = Time = 2
value = S330, 0

[State 255, hit]
type = HitDef
trigger1 = Time = 0
attr = A, NA
animtype  = hard
damage    = 104
getpower = 162,162
guardflag = MA
pausetime = 11,12
sparkno = S7003
guard.sparkno = S7011
sparkxy = -5,-35
hitsound   = S410,0
guardsound = S121, 0  
ground.type = low
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -6,-6.5
air.velocity = -6,-6.8
yaccel = 0.45
fall = 1
fall.recover = 0


;---------------------------------------------------------------------------
;緊急回避前
[Statedef 900]
; type = S      S/C/A/L  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｌ：ダウン
; movetype = I    Ｉ：通常状態/Ａ：攻撃状態/Ｈ：ダメージをくらってる状態
; physics = N   S/C/A/N  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｎ：無し
poweradd= 0
ctrl = 0
anim = 900
velset = 0,0
sprpriority = -2


[State 900, poweradd]
type = poweradd
triggerall = time = 0
trigger1 = prevstateno = 150
trigger2 = prevstateno = 151
value = -1000

[State 900, NotHitBy_1];無敵の状態を作る
type = NotHitBy
triggerall = 1
trigger1 = prevstateno = 150
trigger2 = prevstateno = 151
trigger3 = var(59) > 11
value = SCA

[state 900, posset]
type = posset
trigger1 = time = 0
y = 0

[State 900, NotHitBy_2];全身無敵
type = NotHitBy
trigger1 = var(59) <= 11
trigger1 = animelem = 3,<=0
value = SCA

[State 900, HitBy];投げ以外無敵
type = HitBy
trigger1 = var(59) <= 11
trigger1 = animelem = 3,>0 && animelem = 4,<=3
value = SCA ,AT

[state 900, playerpush]
type = playerpush
trigger1 = AnimElemTime(1) > 0
value = 0

[State 900, velset_1]
type = velset
trigger1 = Time = 0
x = 0

[State 900, velset_2]
type = velset
trigger1 = animelem = 2
x = 4.3

[State 900, velset_3]
type = velset
trigger1 = animelem = 5,>=2
x = 0

[State 900,点滅]
type = palfx
triggerall = time = 0
trigger1 = prevstateno = 150
trigger2 = prevstateno = 151
time = 5
add = 230,230,230

[State 900, AfterImage];←成功したときの残像
type = AfterImage
trigger1 = time = 0
time = 33
trans = add1
timegap = 2
framegap = 2
length = 6
palbright = 12,12,12
palcontrast = 225,225,225
palpostbright = 0,0,0
paladd = 0,0,0
palmul = 1,1,1

[State 900, AILV12]
type = ChangeState
triggerall = AnimTime = 0
triggerall = var(59) > 11
trigger1 = P2BodyDist X = [-9,9]
value = 800
ctrl = 0

[State 900, AILV12]
type = ChangeState
triggerall = AnimTime = 0
triggerall = var(59) > 11
triggerall = facing != EnemyNear(var(55)),facing || P2BodyDist X > 30
trigger1 = P2BodyDist X > 10
trigger1 = InGuardDist || Helper(15000+id),InGuardDist
value = 900
ctrl = 0

[State 900, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;緊急回避後ろ
[Statedef 910]
; type = S      S/C/A/L  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｌ：ダウン
; movetype = I    Ｉ：通常状態/Ａ：攻撃状態/Ｈ：ダメージをくらってる状態
; physics = S   S/C/A/N  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｎ：無し
poweradd= 0
ctrl = 0
anim = 910
sprpriority = -2
velset = 0,0

[State 910, poweradd]
type = poweradd
triggerall = time = 0
trigger1 = prevstateno = 150
trigger2 = prevstateno = 151
value = -1000

[State 910, NotHitBy_1];無敵の状態を作る
type = NotHitBy
triggerall = 1
trigger1 = prevstateno = 150
trigger2 = prevstateno = 151
trigger3 = var(59) > 11
value = SCA

[state 910, posset]
type = posset
trigger1 = time = 0
y = 0

[State 910, NotHitBy_2];全身無敵
type = NotHitBy
trigger1 = var(59) <= 11
trigger1 = animelem = 3,<=0
value = SCA

[State 910, HitBy];投げ以外無敵
type = HitBy
trigger1 = var(59) <= 11
trigger1 = animelem = 3,>0 && animelem = 4,<=3
value = SCA ,AT

[state 910, playerpush]
type = playerpush
trigger1 = AnimElemTime(1) > 0
value = 0

[State 910, velset_1]
type = velset
trigger1 = Time = 0
x = 0

[State 910, velset_2]
type = velset
trigger1 = animelem = 2
x = -4.3

[State 910, velset_3]
type = velset
trigger1 = animelem = 5,>=2
x = 0

[State 910,点滅]
type = palfx
triggerall = time = 0
trigger1 = prevstateno = 150
trigger2 = prevstateno = 151
time = 5
add = 230,230,230

[State 910, AfterImage];←成功したときの残像
type = AfterImage
trigger1 = time = 0
time = 33
trans = add1
timegap = 2
framegap = 2
length = 6
palbright = 0,0,0
palcontrast = 225,225,225
palpostbright = 0,0,0
paladd = 0,0,0
palmul = 1,1,1

[State 910, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;ダウン回避
[Statedef 950]
; type = S      S/C/A/L  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｌ：ダウン
; movetype = I    Ｉ：通常状態/Ａ：攻撃状態/Ｈ：ダメージをくらってる状態
; physics = S   S/C/A/N  Ｓ：立ち/Ｃ：屈み/Ａ：空中/Ｎ：無し
poweradd= 0
ctrl = 0
anim = 950
sprpriority = 2
velset = 0,0

;---------------------[]

[state 950, posset]
type = posset
trigger1 = time = 0
y = 0

[State 950, NotHitBy];無敵の状態を作る
type = NotHitBy
trigger1 = 1
value = SCA

[state 950, playerpush]
type = playerpush
trigger1 = animelem = 10,<=0
value = 0

;[State 950, snd]
;type = PlaySnd
;trigger1 = Time = 1
;value = 701, 0

[State 950, velset_1]
type = velset
trigger1 = Time = 0
x = -6

[State 950, veladd]
type = veladd
trigger1 = vel x <= 0
trigger1 = gametime % 2
x = 0.4

[state 950, velset_2]
type = velset
trigger1 = vel x >= 0
x = 0


[State 950, AfterImage];←成功したときの残像
type = null;AfterImage
trigger1 = time = 0
time = 33
trans = add1
timegap = 2
framegap = 2
length = 6
palbright = 0,0,0
palcontrast = 225,225,225
palpostbright = 0,0,0
paladd = 0,0,0
palmul = 1,1,1


[State 950, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;投げ_1・発動
;     
;     投げのステートは少し複雑ですが順序良くならべればなんてことありません。
;     800：投げの発生と失敗した時
;     810：投げが成功した時の自分の動き
;     820：投げが成功した瞬間の相手の状態
;     821：投げが成功した時の相手の飛んでいく状態
;     とこんな具合です、投げは自分の他に相手の分も記述しなくてはなりません
;     でもそれだけです。

[Statedef 800]
type    = S
movetype= A
physics = S
juggle  = 0
velset = 0,0
ctrl = 0
anim = 800
sprpriority = 2

[State 10800, hit]
type = HitDef
Trigger1 = Time = 0
attr = S, NT          ;ｓ：立ち　ｎ：通常　ｔ：投げ
hitflag = M-          ;コンボの途中から投げが入らないよう設定してある
priority = 1, Miss    ;１は優先順位が低いので技がでないかミスするという設定
sparkno = -1          ;-をつければスパークエフェクトは無い
sprpriority = 1       ;２Ｐより上にが表示される
p1facing = ifelse (command = "holdfwd"|| var(59), -1, 1) ;前を押したらターンする設定
p2facing = -1          ;成功したら向きをどうするか。１にすると対面を向く
p1stateno = 810       ;投げが成功した場合の移動する１Ｐのステート
p2stateno = 820       ;投げが成功した場合の移動する２Ｐのステート
fall = 1              ;落ちる力を２Ｐにかけるか

[State 10800, AILV12]
type = ChangeState
trigger1 = AnimTime = 0
trigger1 = var(59) > 11
value = 900
ctrl = 0

[State 10800, end]
type = ChangeState
Trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;投げている自分
;     このステートでは相手を設定した場所に固定した後、相手を飛ばしています
;     ここで相手の動きを制御しているのはtype = TargetBindというステートです
;     これを一定時間事にやっていくと綺麗に投げ飛ばされているように見えます。
;     そしてここにはHitDefが無いのでダメージはtype = TargetLifeAddで
;     ダメージを減らしています

[Statedef 810]
type    = S
movetype= A
physics = N
anim = 810
poweradd = 60

[State 810, 1]
type = PlaySnd
trigger1 = Time = 0
value = 800, 0

[State 810, snd]
type = PlaySnd
trigger1 = AnimElem = 7
value = 390, 0

[State 810, Bind 1]
type = TargetBind
trigger1 = AnimElemTime(1) < 0
pos = 0,0

[State 810, Bind 2-4]
type = TargetBind
trigger1 = AnimElemTime(1) >= 0 && AnimElemTime(3) < 0
pos = 0,-20

[State 810, Bind 5]
type = TargetBind
trigger1 = AnimElemTime(3) >= 0 && AnimElemTime(4) < 0
pos = 0, -34

[State 810, Bind 6]
type = TargetBind
trigger1 = AnimElemTime(4) >= 0 && AnimElemTime(5) < 0
pos = 58, -54

[State 810, Bind 7]
type = TargetBind
trigger1 = AnimElemTime(5) >= 0 && AnimElemTime(6) < 0
pos = 74,-57

[State 810, Bind 8]
type = TargetBind
trigger1 = AnimElemTime(6) >= 0 && AnimElemTime(7) < 0
pos = 90, -85

[State 810, Bind 9]
type = TargetBind
trigger1 = AnimElemTime(7) >= 0 && AnimElemTime(9) < 0
pos = 95, -91

[State 810, Bind 10]
type = TargetBind
trigger1 = AnimElemTime(9) >= 0 && AnimElemTime(10) < 0
pos = 120, -85

[State 810, Bind 11]
type = TargetBind
trigger1 = AnimElem = 11
pos = 150, -50

[State 810, TargetLifeAdd]
type = TargetLifeAdd
trigger1 = AnimElem = 11
value = -78

[State 810, Throw]
type = TargetState
trigger1 = AnimElem = 11
value = 821

[State 810, Turn]
type = Turn
trigger1 = AnimElem = 12

[State 810, PosAdd]
type = PosAdd
trigger1 = AnimElem = 15
x = -10

[State 810, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;投げられている相手
; 
;     ここは投げられた瞬間の相手のステートです
;     たいしたことは書いてありませんがtypeがAになっている事です。
;     相手が投げれて空中にいる事を設定して次の821ステートに移動します

[Statedef 820]
type    = A
movetype= H
physics = N
velset = 0,0

[State 820, ChangeAnim2]
type = ChangeAnim2
Trigger1 = Time = 0
value = 820

[State 820, screenbound]
type=screenbound
trigger1= 1
value=1
movecamera=0,0

;---------------------------------------------------------------------------
;相手の空中の状態
;     
;     これは投げられている相手の状態ととれる行動を設定しています
;     type = SelfStateは相手のリカバー状態を設定する物でこの状態ならこれ。
;     と言うように地上近く、空中、叩きつけられた時と３つ設定しています。

[Statedef 821]
type    = A
movetype= H
physics = N
velset = 5,-9
poweradd = 40

[State 821, VelAdd] ;これは重力これは毎フレーム事に0.4の力が加わります
type = VelAdd
Trigger1 = 1
y = .4

[State 821, ChangeState] 
type = ChangeState
triggerall = Vel Y > 0
triggerall = Pos Y >= -20
triggerall = alive
triggerall = CanRecover
trigger1 = Command = "recovery"
value = 5200

[State 821, gravity]
type=gravity
trigger1= 1

;[State 821, SelfState_1] 
;type = SelfState
;triggerall = Vel Y > 0
;triggerall = alive
;triggerall = CanRecover
;trigger1 = Command = "recovery"
;value = 5210 

[State 821, SelfState_2] 
type = SelfState
trigger1 = Vel Y > 0
trigger1 = Pos Y >= 0
value = 5100 

;\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
;---------------------------------------------------------------------------
;投げ_2・発動
;打撃投げ、相手の状態は投げが入った時のみ固定

[Statedef 850]
type    = S
movetype= A
physics = S
juggle  = 0
velset = 0,0
ctrl = 0
anim = 850
sprpriority = 2

[State 800, hit]
type = HitDef
Trigger1 = Time = 0
attr = S, NT          ;ｓ：立ち　ｎ：通常　ｔ：投げ
hitflag = M-          ;コンボの途中から投げが入らないよう設定してある
priority = 1, Miss    ;１は優先順位が低いので技がでないかミスするという設定
sparkno = -1          ;-をつければスパークエフェクトは無い
sprpriority = 1       ;２Ｐより上にが表示される
p1facing = 0          ;成功したら向きをどうするか。１にすると対面を向く
p2facing = 1         ;成功したら向きをどうするか。１にすると対面を向く
p1stateno = 851       ;投げが成功した場合の移動する１Ｐのステート
p2stateno = 860       ;投げが成功した場合の移動する２Ｐのステート
fall = 1              ;落ちる力を２Ｐにかけるか

[State 800, end]
type = ChangeState
Trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;投げている自分
;     このステートでは相手を設定した場所に固定した後、相手を飛ばしています
;     ここで相手の動きを制御しているのはtype = TargetBindというステートです
;     これを一定時間事にやっていくと綺麗に投げ飛ばされているように見えます。
;     そしてここにはHitDefが無いのでダメージはtype = TargetLifeAddで
;     ダメージを減らしています

[Statedef 851]
type    = S
movetype= A
physics = N
anim = 1150
poweradd = 60

[State 851, 音]
type = PlaySnd
trigger1 = Time = 0
value = 800, 0

[State 851, Bind 1]
type = TargetBind
trigger1 = AnimElemTime(1) < 0
pos = 50,0

[State 851, Bind 2]
type = TargetBind
trigger1 = AnimElemTime(1) >= 0 && AnimElemTime(3) < 0
pos = 50,0

[State 851, エフェクト]
type = Explod
trigger1 = AnimElem = 3
anim = 1200
sprpriority = 4
postype = p1
pos = 60,-55
bindtime = -1

[State 255, hit]
type = HitDef
trigger1 = Time = 0
attr = A, NA
animtype  = hard
damage    = 55
getpower = 162,162
guardflag = MA
pausetime = 11,12
sparkno = S7002
guard.sparkno = S7010
sparkxy = -5,-35
hitsound   = S410,0
guardsound = S121, 0  
ground.type = low
ground.slidetime = 17
ground.hittime  = 17
ground.velocity = -6,-6.5
air.velocity = -6,-6.8
yaccel = 0.45
fall = 1
fall.recover = 0

[State 810, PosAdd]
type = PosAdd
trigger1 = AnimElem = 5
x = -10

[State 810, end]
type = ChangeState
trigger1 = AnimTime = 0
value = 0
ctrl = 1

;---------------------------------------------------------------------------
;投げられている相手
;ここは投げられた瞬間の相手のステートです

[Statedef 860]
type    = A
movetype= H
physics = N
velset = 0,0

[State 860, ChangeAnim2]
type = ChangeAnim2
Trigger1 = Time = 0
value = 5000

[State 860, screenbound]
type=screenbound
trigger1= 1
value=1
movecamera=0,0

;---------------------------------------------------------------------------
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■
;ここから黄昏モード
;■■■■■■■■■■■■■■■■■■■■■■■■■
;■■■■■■■■■■■■■■■■■■■■■■■■■

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳
;--------------------------------------------------
[StateDef 10205]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10205
SprPriority = 1

;--------------------素振り音
[State 10205, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S10100, 16
Channel = 1

;--------------------攻撃設定
[State 10205, HitDef]
Type = HitDef
Trigger1 = Var(34)
Persistent = 0
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Light
Air.AnimType = Back
Priority = 2, Hit
Damage = Floor(FVar(10)*20), 2
PauseTime = 10, 10
HitSound = S10100, 0
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 8
Ground.HitTime = 10
Guard.HitTime = 10
Air.HitTime  = Ceil(26*FVar(10))
Guard.CtrlTime = 10
Guard.Dist = 75
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -4,-3.5
;AirGuard.Velocity = -6,-5
;AirGuard.CtrlTime = 
;P1SprPriority = 
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(26*FVar(10))
Guard.Kill = 0
GetPower = 20, 10
GivePower = 0, 5

;--------------------ヒット後処理
[State 10205, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.98

[State 10205, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -50
ID = 31000
StateNo = 31000
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10205, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -50
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10205, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10205, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃状態終了
[State 10205, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 4
MoveType = I

;--------------------終了
[State 10205, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュ立ち拳
;--------------------------------------------------
[StateDef 10206]
Type = S
MoveType= A
Physics = N
Ctrl = 0
Anim = 10206
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 10206, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 10206, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュ立ち拳（多重ステートから復帰）
;--------------------------------------------------
[StateDef 10207]
Type = U
MoveType= U
Physics = U
MoveHitPersist = 1

;--------------------ステート情報初期化
[State 10207, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = 0

;--------------------速度設定
[State 10207, VelAdd]
Type = VelAdd
Trigger1 = Vel X >= 0.5
X = -0.5

[State 10207, VelSet]
Type = VelSet
Trigger1 = Vel X < 0
X = 0

;--------------------終了
[State 10207, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レバー拳（衝夢）
;--------------------------------------------------
[StateDef 10210]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10210
SprPriority = 1

;--------------------素振り音
[State 10210, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 5
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10210, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Floor(FVar(10)*85), 9
PauseTime = 10, 10
HitSound = S10100, 1
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime = 16+(16*Var(35))
Guard.HitTime = 16+(16*Var(35))
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 16
Guard.Dist = 150
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -5,-4
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 10210, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 10210, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(80+(-80+P2Dist X)*0.5), -50
ID = 31010
StateNo = 31010
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10210, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(80+(-80+P2Dist X)*0.5), -50
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10210, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10210, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10210, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10210, PlaySnd]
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

[State 10210, Helper]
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
Pos = Floor(80+(-80+P2Dist X)*0.5), -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10210, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 10210, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 7
MoveType = I

;--------------------終了
[State 10210, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち蹴
;--------------------------------------------------
[StateDef 10220]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10220
SprPriority = 1

;--------------------素振り音
[State 10220, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10220, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = S, NA
HitFlag = MAF
GuardFlag = M
AnimType = Medium
Air.AnimType = Back
Priority = 3, Hit
Damage = Floor(FVar(10)*60), 6
PauseTime = 10, 10
HitSound = S10100, 1
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime = 16+(16*Var(35))
Guard.HitTime = 16
Air.HitTime  = 35+(35*Var(35))
Guard.CtrlTime = 16
Guard.Dist = 75
Ground.Velocity = -4.5-(2*Var(35)), 0
Guard.Velocity = -4.5
Air.Velocity = -4-(2*Var(35)),-5.5-(2*Var(35))
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(35*FVar(10))+(35*Var(35))
Guard.Kill = 0
GetPower = 60, 40
GivePower = 0, 20

;--------------------ヒット後処理
[State 10220, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.92

[State 10220, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -40
ID = 31010
StateNo = 31010
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10220, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 30, -40
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10220, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10220, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10220, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10220, PlaySnd]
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

[State 10220, Helper]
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
Pos = 30, -40
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10220, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 10220, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 10220, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュ立ち蹴
;--------------------------------------------------
[StateDef 10225]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10230
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 10225, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 10225, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュ立ち蹴（多重ステから復帰）
;--------------------------------------------------
[StateDef 10226]
Type = U
MoveType= U
Physics = U
MoveHitPersist = 1

;--------------------ステート情報初期化
[State 10226, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = 0

;--------------------速度設定
[State 10226, VelAdd]
Type = VelAdd
Trigger1 = Anim = 10230
Y = 0.52

;--------------------着地後
[State 10226, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 10230
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 231

[State 10226, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10231
StateType = S
Physics = S

[State 10226, VelSet]
Type = VelSet
Trigger1 = Anim = 10231
X = 0
Y = 0

[State 10226, PosSet]
Type = PosSet
Trigger1 = Anim = 10231
Y = 0

;--------------------攻撃状態終了
[State 10226, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10230
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 10226, ChangeState]
Type = ChangeState
Trigger1 = Anim = 10231
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]レバー蹴（昇夢）
;--------------------------------------------------
[StateDef 10230]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10230
SprPriority = 1

;--------------------速度設定
[State 10230, VelSet]
Type = VelSet
Trigger1 = Anim = 10230
Trigger1 = Time = 10
X = 5.0
Y = -3.5

[State 10230, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10230
Trigger1 = Time = 10
StateType = A
Physics = N

[State 10230, VelMul]
Type = VelMul
Trigger1 = Anim = 10230
Trigger1 = Time > 10
X = 0.98

[State 10230, VelAdd]
Type = VelAdd
Trigger1 = Anim = 10230
Trigger1 = Time > 13
Y = 0.52

;--------------------素振り音
[State 10230, PlaySnd]
Type = PlaySnd
Trigger1 = Anim = 10230
Trigger1 = AnimElem = 6
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10230, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Anim = 10230
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = Floor(FVar(10)*85), 9
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 24
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 85
Ground.Velocity = -2-(2*Var(35)), -7-(2*Var(35))
Guard.Velocity = -5
Air.Velocity = -2-(2*Var(35)),-6.5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 10230, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 10230, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 50, -50
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10230, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 50, -50
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10230, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10230, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10230, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10230, PlaySnd]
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

[State 10230, Helper]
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
Pos = 50, -50
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10230, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------着地後
[State 10230, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 10230
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 10231

[State 10230, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10231
StateType = S
Physics = S

[State 10230, VelSet]
Type = VelSet
Trigger1 = Anim = 10231
X = 0
Y = 0

[State 10230, PosSet]
Type = PosSet
Trigger1 = Anim = 10231
Y = 0

;--------------------攻撃状態終了
[State 10230, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10230
Trigger1 = MoveContact
Trigger1 = AnimElem = 8
MoveType = I

;--------------------終了
[State 10230, ChangeState]
Type = ChangeState
Trigger1 = Anim = 10231
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]クラッシュ拳（衝霊気）
;--------------------------------------------------
[StateDef 10240]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10240
SprPriority = 1

;--------------------速度設定
[State 10240, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 18
Physics = N

[State 10240, VelSet]
Type = VelSet
Trigger1 = Time = 18
X = 6.5

[State 10240, VelAdd]
Type = VelAdd
Trigger1 = Time > 18
Trigger1 = Vel X >= 0.5
X = -0.65

[State 10240, VelSet]
Type = VelSet
Trigger1 = Vel X < 0
X = 0

;--------------------素振り音
[State 10240, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 18
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10240, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = S, NA
HitFlag = MAF
GuardFlag = H
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = 0, 10
PauseTime = 10, 10
;HitSound = S10100, 2
;GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 60+(60*Var(35))
Guard.HitTime = 24
Air.HitTime  = 60+(60*Var(35))
Guard.CtrlTime = 24
Guard.Dist = 90
Ground.Velocity = -7.5-(2*Var(35)), -3.5-(1*Var(35))
Guard.Velocity = -4
Air.Velocity = -7.5-(2*Var(35)),-3.5-(1*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(60*FVar(10))+(60*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 10240, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.75

[State 10240, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Trigger1 = Var(33) = 0; ガードクラッシュでない時
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -40
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10240, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -40
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10240, VarSet];ヒット音
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 3*(Var(33)=0)

[State 10240, VarSet];ガード音
Type = VarSet
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

;--------------------相打ち判定
[State 10240, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10240, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10240, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10240, PlaySnd]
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

[State 10240, Helper];カウンターヒットエフェクト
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
Pos = 60, -40
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10240, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------ガードクラッシュ判定
[State 10240, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = !MoveContact
Trigger1 = EnemyNear,StateType = C
Trigger1 = EnemyNear,StateNo = [120, 159]
V = 33
Value = 1
IgnoreHitPause = 1

[State 10240, PlaySnd]
Type = PlaySnd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Value = S100, 27
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 10240, Helper];ガードクラッシュエフェクト
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -40
ID = 31400
StateNo = 31400
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10240, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
Value = -Ceil(FVar(10)*100)*(1-Var(33))
Kill = 1
Absolute = 0

[State 10240, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Value = 7040-30*Var(33)
Persistent = 0
IgnoreHitPause = 1

[State 10240, Helper]
Type = Helper
TriggerAll = NumTarget > 0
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

[State 10240, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = !MoveContact
Trigger1 = !(EnemyNear,StateType = C)
Trigger2 = !(EnemyNear,StateNo = [120, 159])
V = 33
Value = 0
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 10240, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 7
MoveType = I

;--------------------終了
[State 10240, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ拳
;--------------------------------------------------
[StateDef 10400]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10400
SprPriority = 1

;--------------------素振り音
[State 10400, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Trigger2 = AnimElem = 7
Trigger3 = AnimElem = 11
Trigger4 = AnimElem = 15
Trigger5 = AnimElem = 19
Value = S10100, 16
Channel = 1

;--------------------諸数値初期化
[State 10400, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

[State 10400, VarSet];ヒット回数
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 6

;--------------------諸数値変化
[State 10400, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(20) > 0
V = 20
Value = -1

;--------------------ヒット後処理
;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = Var(20) = 0
;Trigger1 = MoveContact
;IgnoreHitPause = 1

[State 10400, VarAdd];ヒット回数減少
Type = VarAdd
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 21
Value = -1

[State 10400, VarSet];ダメージ補正
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.985

[State 10400, VarSet];ヒット音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 1

[State 10400, VarSet];ガード音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

[State 10400, Helper];ヒットエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(70+(P2dist X-70)*0.5), -5
ID = 31000
StateNo = 31000
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10400, Helper];ガードエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(70+(P2dist X-70)*0.5), -5
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10400, VarSet]
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 20
Value = 2

[State 10400, MoveHitReset]
Type = MoveHitReset
Trigger1 = Var(20) = 1
Trigger1 = MoveContact

;--------------------相打ち判定
[State 10400, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10400, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 10400, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Var(20) = 0
Trigger1 = Var(21) > 0
Trigger1 = !MoveContact
Attr = C, NA
HitFlag = MAF
GuardFlag = L
AnimType = Medium
Air.AnimType = Back
Priority = 2, Hit
Damage = Floor(FVar(10)*10), 1
PauseTime = 3, 3
Ground.Type = Low
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 20
Guard.CtrlTime = 16
Guard.Dist = 155
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -4,-2
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(20*FVar(10))
Guard.Kill = 0
GetPower = 10, 6
GivePower = 0, 3

;--------------------攻撃状態終了
[State 10400, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 12
MoveType = I

;--------------------終了
[State 10400, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュしゃがみ拳
;--------------------------------------------------
[StateDef 10405]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10400
SprPriority = 1

;--------------------素振り音
[State 10405, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Trigger2 = AnimElem = 7
Trigger3 = AnimElem = 11
Trigger4 = AnimElem = 15
Trigger5 = AnimElem = 19
Value = S10100, 16
Channel = 1

;--------------------諸数値初期化
[State 10405, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

[State 10405, VarSet];ヒット回数
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 8

;--------------------諸数値変化
[State 10405, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(20) > 0
V = 20
Value = -1

;--------------------ヒット後処理
;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = Var(20) = 0
;Trigger1 = MoveContact
;IgnoreHitPause = 1

[State 10405, VarAdd];ヒット回数減少
Type = VarAdd
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 21
Value = -1

[State 10405, VarSet];ダメージ補正
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.985

[State 10405, VarSet];ヒット音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 1

[State 10405, VarSet];ガード音
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

[State 10405, Helper];ヒットエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(70+(P2dist X-70)*0.5), -5
ID = 31000
StateNo = 31000
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10405, Helper];ガードエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(70+(P2dist X-70)*0.5), -5
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10405, VarSet]
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 20
Value = 2

[State 10405, MoveHitReset]
Type = MoveHitReset
Trigger1 = Var(20) = 1
Trigger1 = MoveContact

;--------------------相打ち判定
[State 10405, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10405, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 10405, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Var(20) = 0
Trigger1 = Var(21) > 0
Trigger1 = !MoveContact
Attr = C, NA
HitFlag = MAF
GuardFlag = L
AnimType = Medium
Air.AnimType = Back
Priority = 2, Hit
Damage = Floor(FVar(10)*10), 1
PauseTime = 3, 3
Ground.Type = Low
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 20
Guard.CtrlTime = 16
Guard.Dist = 155
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -4,-2
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(20*FVar(10))
Guard.Kill = 0
GetPower = 10, 6
GivePower = 0, 3

;--------------------攻撃状態終了
[State 10405, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 12
MoveType = I

;--------------------終了
[State 10405, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ蹴
;--------------------------------------------------
[StateDef 10420]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10420
SprPriority = 1

;--------------------速度設定
[State 10420, VelSet]
Type = VelSet
Trigger1 = Anim = 10420
Trigger1 = Time = 10
X = 2.5
Y = -6.0

[State 10420, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10420
Trigger1 = Time = 10
StateType = A
Physics = N

[State 10420, VelAdd]
Type = VelAdd
Trigger1 = Anim = 10420
Trigger1 = Time > 10
Y = 0.52

;--------------------素振り音
[State 10420, PlaySnd]
Type = PlaySnd
Trigger1 = Anim = 10420
Trigger1 = AnimElem = 5
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10420, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Anim = 10420
Trigger1 = AnimElem = 5, >=0
Trigger1 = AnimElem = 6, <0
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 3, Hit
Damage = Floor(FVar(10)*90), 9
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 20
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 20
Guard.Dist = 65
Ground.Velocity = -5-(2*Var(35)), -7.5-(2*Var(35))
Guard.Velocity = -5
Air.Velocity = -5-(2*Var(35)),-7.5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(50*FVar(10))+(50*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

[State 10420, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Anim = 10420
Trigger1 = AnimElem = 6, >=0
Trigger1 = AnimElem = 7, <0
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = M
AnimType = Hard
Air.AnimType = Back
Priority = 3, Hit
Damage = Floor(FVar(10)*60), 6
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = Low
Ground.SlideTime = 40+(40*Var(35))
Ground.HitTime = 40+(40*Var(35))
Guard.HitTime = 20
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 20
Guard.Dist = 65
Ground.Velocity = -5-(2*Var(35)), -7.5-(2*Var(35))
Guard.Velocity = -5
Air.Velocity = -5-(2*Var(35)),-7.5-(2*Var(35))
Fall = 1
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(50*FVar(10))+(50*Var(35))
Guard.Kill = 0
GetPower = 20, 14
GivePower = 0, 7

;--------------------ヒット後処理
[State 10420, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = IfElse(Time<13, (FVar(10)*0.85), (FVar(10)*0.92))

[State 10420, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 40, -60
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10420, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 40, -60
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10420, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10420, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10420, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10420, PlaySnd]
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

[State 10420, Helper]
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
Pos = 40, -60
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10420, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------着地後
[State 10420, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 10420
Trigger1 = Pos Y >= 0
Trigger1 = Vel Y > 0
Value = 10421

[State 10420, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10421
StateType = S
Physics = S

[State 10420, VelSet]
Type = VelSet
Trigger1 = Anim = 10421
X = 0
Y = 0

[State 10420, PosSet]
Type = PosSet
Trigger1 = Anim = 10421
Y = 0

;--------------------攻撃状態終了
[State 10420, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10420
Trigger1 = MoveContact
Trigger1 = AnimElem = 7
MoveType = I

;--------------------終了
[State 10420, ChangeState]
Type = ChangeState
Trigger1 = Anim = 10421
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュしゃがみ蹴
;--------------------------------------------------
[StateDef 10425]
Type = C
MoveType= A
Physics = N
Ctrl = 0
Anim = 10425
SprPriority = 1

;--------------------
;グレイズ技多重ステートへ移行
[State 10425, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = StateNo

[State 10425, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 119

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]ダッシュしゃがみ蹴（多重ステから復帰）
;--------------------------------------------------
[StateDef 10426]
Type = U
MoveType= U
Physics = U
MoveHitPersist = 1

;--------------------ステート情報初期化
[State 10426, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 12
Value = 0

;--------------------速度設定
[State 10426, VelMul]
Type = VelMul
Trigger1 = Time = [0,5]
X = 0.95

[State 10426, VelMul]
Type = VelMul
Trigger1 = Time > 5
X = 0.80

;--------------------終了
[State 426, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]クラッシュ蹴（抄霊気）
;--------------------------------------------------
[StateDef 10440]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10440
SprPriority = 1

;--------------------速度設定
[State 10440, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 5
StateType = A
Physics = N

[State 10440, VelSet]
Type = VelSet
Trigger1 = Time = 5
X = 6.0
Y = -2.5

[State 10440, VelAdd]
Type = VelAdd
Trigger1 = Time = [6,19]
Y = 0.35714

[State 10440, StateTypeSet]
Type = StateTypeSet
Trigger1 = Time = 20
StateType = C

[State 10440, PosSet]
Type = PosSet
Trigger1 = Time = 20
Y = 0.0

[State 10440, VelSet]
Type = VelSet
Trigger1 = Time = 20
X = 6.0
Y = 0.0

[State 10440, VelMul]
Type = VelMul
Trigger1 = Time = [28,35]
X = 0.95

[State 10440, VelMul]
Type = VelMul
Trigger1 = Time > 35
X = 0.80

;--------------------素振り音
[State 10440, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10440, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = C, NA
HitFlag = M
GuardFlag = L
AnimType = Hard
Air.AnimType = Back
Priority = 4, Hit
Damage = 0, 10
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

;--------------------ヒット後処理
[State 10440, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.75

[State 10440, Helper];ヒットエフェクト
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

[State 10440, Helper];ガードエフェクト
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
[State 10440, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10440, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10440, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10440, PlaySnd]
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

[State 10440, Helper]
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

[State 10440, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------ガードクラッシュ判定
[State 10440, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = !MoveContact
Trigger1 = EnemyNear,StateType = S
Trigger1 = EnemyNear,StateNo = [120, 159]
V = 33
Value = 1
IgnoreHitPause = 1

[State 10440, PlaySnd]
Type = PlaySnd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Value = S100, 27
Channel = 4
Persistent = 0
IgnoreHitPause = 1

[State 10440, Helper];ガードクラッシュエフェクト
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Trigger1 = Var(33) = 1
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(40+(-40+P2Dist X)*0.5), -10
ID = 31400
StateNo = 31400
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10440, TargetLifeAdd]
Type = TargetLifeAdd
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
Value = -Floor(FVar(10)*100)*(1-Var(33))
Kill = 1
Absolute = 0

[State 10440, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = MoveHit
Value = 7000+10*Var(33)
Persistent = 0
IgnoreHitPause = 1

[State 10440, VarSet] 
Type = VarSet
TriggerAll = NumEnemy > 0
TriggerAll = !MoveContact
Trigger1 = !(EnemyNear,StateType = S)
Trigger2 = !(EnemyNear,StateNo = [120, 159])
V = 33
Value = 0
IgnoreHitPause = 1

;--------------------攻撃状態終了
[State 10440, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 6
MoveType = I

;--------------------終了
[State 10440, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳
;--------------------------------------------------
[StateDef 10600]
Type = A
MoveType= A
Physics = A
Ctrl = 0
Anim = 10600
SprPriority = 1

;--------------------素振り音
[State 10600, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 2
Value = S10100, 16
Channel = 1

;--------------------諸数値初期化
[State 10600, VarSet];ヒット間隔
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 0

[State 10600, VarSet];ヒット回数
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 3

;--------------------諸数値変化
[State 10600, VarAdd];ヒット間隔減少
Type = VarAdd
Trigger1 = Var(20) > 0
V = 20
Value = -1

;--------------------空中拳エフェクト
[State 10600, Helper]
Type = Helper
Trigger1 = AnimElem = 3
OwnPal = 1
PosType = P1
Pos = 70,-50
ID = 16955
StateNo = 16955
Name = "Air-P-Effect"

;--------------------ヒット後処理
[State 10600, VarAdd];ヒット回数減少
Type = VarAdd
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 21
Value = -1

[State 10600, VarSet];ダメージ補正
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.96

[State 10600, Helper];ヒットエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(50+(-50+P2Dist X)*0.5), -40
ID = 31000
StateNo = 31000
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10600, Helper];ガードエフェクト
Type = Helper
Trigger1 = Var(20) = 0
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(50+(-50+P2Dist X)*0.5), -40
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;補正処理、ヒットエフェクト処理はここに挿入。
;条件は、
;Trigger1 = Var(20) = 0
;Trigger1 = MoveContact
;IgnoreHitPause = 1

[State 10600, VarSet]
Type = VarSet
Trigger1 = Var(20) = 0
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 20
Value = 7

[State 10600, MoveHitReset]
Type = MoveHitReset
Trigger1 = MoveContact
Trigger1 = Var(20) = 1

;--------------------相打ち判定
[State 10600, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10600, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------攻撃設定
[State 10600, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = Var(20) = 0
Trigger1 = Var(21) > 0
Attr = A, NA
HitFlag = MAF
GuardFlag = HA
AnimType = Light
Air.AnimType = Back
Priority = 2, Hit
Damage = Floor(FVar(10)*15), 2
PauseTime = 10, 10
HitSound = S10100, 0
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 6
Ground.HitTime = 10
Guard.HitTime = 10
Air.HitTime  = 30
Guard.CtrlTime = 10
Guard.Dist = 105
Ground.Velocity = -3.5, 0
Guard.Velocity = -3.5
Air.Velocity = -4.0,-3.5
AirGuard.Velocity = -3.0,-3.5
AirGuard.CtrlTime = 20
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(30*FVar(10))
Guard.Kill = 0
GetPower = 10, 6
GivePower = 0, 3

;--------------------攻撃状態終了
[State 10600, StateTypeSet]
Type = StateTypeSet
Trigger1 = Anim = 10600
Trigger1 = MoveContact
Trigger1 = AnimElem = 9
MoveType = I

;--------------------終了
[State 10600, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim = 10600
Trigger1 = AnimTime = 0
Value = 41
Elem = 5

[State 10600, ChangeState]
Type = ChangeState
Trigger1 = Anim = 41
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴
;--------------------------------------------------
[StateDef 10620]
Type = A
MoveType= A
Physics = A
Ctrl = 0
Anim = 10620
SprPriority = 1

;--------------------素振り音
[State 10620, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 3
Value = S10100, 17
Channel = 1

;--------------------攻撃設定
[State 10620, HitDef]
Type = HitDef
Trigger1 = Var(34)
Trigger1 = !MoveContact
Attr = A, NA
HitFlag = MAF
GuardFlag = HA
AnimType = Hard
Air.AnimType = Back
Priority = 3, Hit
Damage = Floor(FVar(10)*70), 7
PauseTime = 10, 10
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 16+(16*Var(35))
Ground.HitTime = 16+(16*Var(35))
Guard.HitTime = 16
Air.HitTime  = 40+(40*Var(35))
Guard.CtrlTime = 16
Guard.Dist = 90
Ground.Velocity = -4-(2*Var(35)), 0
Guard.Velocity = -4
Air.Velocity = -8-(2*Var(35)),-5
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 20
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(40*FVar(10))+(40*Var(35))
Guard.Kill = 0
GetPower = 80, 60
GivePower = 0, 30

;--------------------ヒット後処理
[State 10620, VarSet];ダメージ補正
Type = VarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = FVar(10) * 0.85

[State 10620, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(45+(-45+P2Dist X)*0.5), -55
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10620, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor(45+(-45+P2Dist X)*0.5), -55
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------相打ち判定
[State 10620, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 32
Value = 1

[State 10620, VarSet]
Type = VarSet
Trigger1 = MoveContact
IgnoreHitPause = 1
V = 32
Value = 0

;--------------------カウンターヒット判定
[State 10620, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType = A
V = 35
Value = 1

[State 10620, PlaySnd]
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

[State 10620, Helper]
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
Pos = Floor(45+(-45+P2Dist X)*0.5), -55
ID = 31300
StateNo = 31300
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10620, TargetState]
Type = TargetState
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = Target,StateType = A
Value = 7040
Persistent = 0
IgnoreHitPause = 1

[State 10620, Helper]
Type = Helper
TriggerAll = NumTarget > 0
Trigger1 = Var(35) = 1
Trigger1 = MoveHit
Trigger1 = Target,StateType = A
Persistent = 0
IgnoreHitPause = 1
PosType = P2
Pos = 0, 0
ID = 7043
StateNo = 7043
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 10620, VarSet] 
Type = VarSet
Trigger1 = !MoveHit
Trigger1 = P2MoveType != A
V = 35
Value = 0

;--------------------攻撃状態終了
[State 10620, StateTypeSet]
Type = StateTypeSet
Trigger1 = MoveContact
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 10620, ChangeState]
Type = ChangeState
Trigger1 = Time = 32
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]霊撃（通常）
;--------------------------------------------------
[StateDef 10800]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10800
SprPriority = 1

;--------------------速度設定
[State 10800, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 10800, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------効果音
[State 10800, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S10100, 22
Channel = 6

[State 10800, Helper];霊撃エフェクト
Type = Helper
Trigger1 = AnimElem = 6
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30100
StateNo = 30100
Name = " "

[State 10800, Helper];攻撃判定
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16040
StateNo = 16040
Name = " "

[State 10800, VarAdd];ボム消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = AnimElem = 6
Persistent = 0
V = 43
Value = -1

;--------------------無敵化
[State 10800, NotHitBy]
Type = NotHitBy
Trigger1 = Time < 13
Value = SCA
IgnoreHitPause = 1

;--------------------終了
[State 10800, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]霊撃（攻撃キャンセル）
;--------------------------------------------------
[StateDef 10801]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10801
SprPriority = 1

;--------------------速度設定
[State 10801, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 10801, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------効果音
[State 10801, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S10100, 22
Channel = 6

[State 10801, Helper];霊撃エフェクト
Type = Helper
Trigger1 = AnimElem = 6
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30100
StateNo = 30100
Name = " "

[State 10801, Helper];攻撃判定
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16040
StateNo = 16041
Name = " "

[State 10801, VarAdd];ボム消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = AnimElem = 6
Persistent = 0
V = 43
Value = -1

;--------------------無敵化
[State 10801, NotHitBy]
Type = NotHitBy
Trigger1 = Time < 13
Value = SCA
IgnoreHitPause = 1

;--------------------終了
[State 10801, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]霊撃（ガードキャンセル）
;--------------------------------------------------
[StateDef 10802]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10802
SprPriority = 1

;--------------------速度設定
[State 10802, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 10802, PosSet]
Type = PosSet
Trigger1 = Time = 0
Y = 0

;--------------------効果音
[State 10802, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 6
Value = S10100, 22
Channel = 6

[State 10802, Helper];霊撃エフェクト
Type = Helper
Trigger1 = AnimElem = 6
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, -45
ID = 30100
StateNo = 30100
Name = " "

[State 10802, Helper];攻撃判定
Type = Helper
Trigger1 = AnimElem = 6
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 16040
StateNo = 16042
Name = " "

[State 10802, VarAdd];ボム消費
Type = VarAdd
Trigger1 = PalNo != [11,12]
Trigger1 = AnimElem = 4
Persistent = 0
V = 43
Value = -1

;--------------------無敵化
[State 10802, NotHitBy]
Type = NotHitBy
Trigger1 = Time < 13
Value = SCA
IgnoreHitPause = 1

;--------------------終了
[State 10802, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊撃（通常）
;--------------------------------------------------
[StateDef 16040]
Type = S
Movetype= A
Physics = N
Anim = 16040
SprPriority = 1

;--------------------攻撃設定
[State 16040, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Persistent = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = 0, 0
PauseTime = 0, 0
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 90
Ground.HitTime = 120
Guard.HitTime = 24
Air.HitTime  = 120
Guard.CtrlTime = 24
Guard.Dist = 100
Ground.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
Guard.Velocity = IfElse((P2Dist X<0), 5, -5)
Air.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
AirGuard.Velocity = IfElse((P2Dist X<0), 3, -3), -3.5
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 0
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16040, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.80

[State 16040, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor((P2Dist X)*0.5), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16040, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor((P2Dist X)*0.5), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16040, ParentVarSet];ヒットしたら霊力回復
Type = ParentVarSet
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
V = 40
Value = 1000
Persistent = 0
IgnoreHitPause = 1

[State 16040, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16040, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊撃（攻撃キャンセル）
;--------------------------------------------------
[StateDef 16041]
Type = S
Movetype= A
Physics = N
Anim = 16040
SprPriority = 1

;--------------------攻撃設定
[State 16041, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Persistent = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = Floor(Root,FVar(10)*50), 5
PauseTime = 0, 0
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 90
Ground.HitTime = 120
Guard.HitTime = 24
Air.HitTime  = 120
Guard.CtrlTime = 24
Guard.Dist = 100
Ground.Velocity = 0, -9
Guard.Velocity = IfElse((P2Dist X<0), 5, -5)
Air.Velocity = 0, -9
AirGuard.Velocity = IfElse((P2Dist X<0), 3, -3), -3.5
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 0
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16041, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.80

[State 16041, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor((P2Dist X)*0.5), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16041, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor((P2Dist X)*0.5), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16041, ParentVarSet];ヒットしたら霊力回復
Type = ParentVarSet
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
V = 40
Value = 1000
Persistent = 0
IgnoreHitPause = 1

[State 16041, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16041, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊撃（ガードキャンセル）
;--------------------------------------------------
[StateDef 16042]
Type = S
Movetype= A
Physics = N
Anim = 16040
SprPriority = 1

;--------------------攻撃設定
[State 16042, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = !MoveContact
Persistent = 0
Attr = S, HA
HitFlag = MAF
GuardFlag = MA
AnimType = Hard
Air.AnimType = Back
Priority = 6, Hit
Damage = 0, 0
PauseTime = 0, 0
HitSound = S10100, 2
GuardSound = S10100, 9
Ground.Type = High
Ground.SlideTime = 90
Ground.HitTime = 120
Guard.HitTime = 24
Air.HitTime  = 120
Guard.CtrlTime = 24
Guard.Dist = 100
Ground.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
Guard.Velocity = IfElse((P2Dist X<0), 5, -5)
Air.Velocity = IfElse((P2Dist X<0), 7, -7), -5.5
AirGuard.Velocity = IfElse((P2Dist X<0), 3, -3), -3.5
AirGuard.CtrlTime = 20
Fall = 1
Air.Fall = 1
Fall.Recover = 0
Guard.Kill = 0
GetPower = 0, 0
GivePower = 0, 0
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16042, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.50

[State 16042, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor((P2Dist X)*0.5), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16042, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
Persistent = 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = Floor((P2Dist X)*0.5), Floor(P2Dist Y+EnemyNear,Const(Size.Mid.Pos.Y))
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16042, ParentVarSet];ヒットしたら霊力回復
Type = ParentVarSet
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
V = 40
Value = 1000
Persistent = 0
IgnoreHitPause = 1

[State 16042, TargetState]
Type = TargetState
Trigger1 = MoveHit
Trigger1 = NumTarget > 0
Value = 7030
Persistent = 0
IgnoreHitPause = 1

[State 16042, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0


[StateDef -3]

[State -3, デバッグ]
Type = DisplayToClipBoard
Trigger1 = 1
Text = "P2BodyDist X=%d,P2BodyDist Y=%d,Pos Y=%d,P2Vel X=%d,P2Vel Y=%d \n"
Params = Floor(P2BodyDist X),Ceil(P2BodyDist Y),Floor(Pos Y),Ceil(Enemy(Var(57)),Vel X),Ceil(Enemy(Var(57)),Vel Y)
IgNoreHitPause = 1

[State -3, デバッグ]
Type = AppendToClipBoard
Trigger1 = 1
Text = "%d,%f,%f,%f,%f"
Params = Var(5),FVar(3),FVar(4),FVar(37),FVar(38)
IgNoreHitPause = 1

[State -3, Sparkles]
Type = Explod
TriggerAll = StateType != A
TriggerAll = MoveType != H
Trigger1 = StateNo != 5900 && StateNo != [190,194]
Trigger1 = !(GameTime % 10) && NumExplod(6000) < 6
Anim = 6000 + (Random % 3)
ID = 6000
SprPriority = IfElse(Random < 250,-1,3)
PosType = P1
Pos = Ceil((Random / 13) - 40), -Ceil(Pos Y) + (Random % 5)
Vel = 0, -1
ReMoveTime = -2
Scale = 0.5, 0.5
OwnPal = 1

[State -3, LieDownBats1]
Type = Helper
TriggerAll = (StateNo = 5110 || StateNo = 5150)
Trigger1 = !NumHelper(6100)
HelperType = Normal
StateNo = 6105
ID = 6100
Name = "Bat"
PosType = P1
Facing = -1

[State -3, LieDownBats2]
Type = Helper
TriggerAll = (StateNo = 5110 || StateNo = 5150)
Trigger1 = !NumHelper(6101)
HelperType = Normal
StateNo = 6105
ID = 6101
Name = "Bat"
PosType = P1
Facing = -1

[State -3, LieDownBats3]
Type = Helper
TriggerAll = (StateNo = 5110 || StateNo = 5150)
Trigger1 = !NumHelper(6102)
HelperType = Normal
StateNo = 6105
ID = 6102
Name = "Bat"
PosType = P1
Facing = -1

[State -3, LieDownBats4]
Type = Helper
TriggerAll = (StateNo = 5110 || StateNo = 5150)
Trigger1 = !NumHelper(6103)
HelperType = Normal
StateNo = 6105
ID = 6103
Name = "Bat"
PosType = P1
Facing = -1

[State -3, System_Helper]
Type = Helper
TriggerAll = IsHelper = 0
TriggerAll = NumHelper(60660000 + ID) = 0
Trigger1 = Alive
Name = "System"
ID = 60660000 + ID
Pos = 0, 9999
StateNo = 99999
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647

[State -3, AI_Activate]
Type = Helper
TriggerAll = IsHelper = 0
TriggerAll = NumHelper(94444 + ID) = 0
TriggerAll = RoundState <= 2
TriggerAll = Alive
Trigger1 = Var(59) = 0
HelperType = Normal
Name = "AI"
StateNo = 99999
ID = 94444 + ID
Pos = 0,9999
KeyCtrl = 1
PauseMoveTime = 2147483647
SuperMoveTime = 2147483647

[State -3, Option_Helper]
Type = Helper
TriggerAll = IsHelper = 0
TriggerAll = NumHelper(99999 + ID) = 0
Trigger1 = !(Var(10) & 16384)
Trigger1 = 1 || Var(10) := (Var(10) | 16384)
Name = "Option"
ID = 99999 + ID
Pos = 9999, 9999
StateNo = 99999
OwnPal = 1
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647

[State -3, AI用画面端検知ヘルパー]
Type = Helper
TriggerAll = IsHelper = 0
TriggerAll = NumHelper(60000) = 0
Trigger1 = Alive
Name = "StageEdge_Search"
ID = 60000
Pos = 0,9999
PosType = P1
Facing = 1
StateNo = 60000
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647

[State -3, AI用飛び道具探知ヘルパー]
Type = Helper
TriggerAll = IsHelper = 0
TriggerAll = NumHelper(66666) = 0
Trigger1 = Alive
Name = "Proj_Search"
StateNo = 66666
ID = 66666
Pos = 9999,9999
SuperMoveTime = 2147483647
PauseMoveTime = 2147483647

[State -3, AI_ON]
Type = VarSet
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = RoundState = [1,2]
Trigger1 = Command = "CPU1" || Command = "CPU2" || Command = "CPU3"
Trigger2 = Command = "CPU4" || Command = "CPU5" || Command = "CPU6"
Trigger3 = Command = "CPU7" || Command = "CPU8" || Command = "CPU9"
Trigger4 = Command = "CPU10" || Command = "CPU11" || Command = "CPU12"
Trigger5 = Command = "CPU13" || Command = "CPU14" || Command = "CPU15"
Trigger6 = Command = "CPU16" || Command = "CPU17" || Command = "CPU18"
Trigger7 = Command = "CPU19" || Command = "CPU20" || Command = "CPU21"
Trigger8 = Command = "CPU22" || Command = "CPU23" || Command = "CPU24"
Trigger9 = Command = "CPU25" || Command = "CPU26" || Command = "CPU27"
Trigger10 = Command = "CPU28" || Command = "CPU29" || Command = "CPU30"
V = 59
Value = 1
Persistent = 1
IgNoreHitPause = 1

[State -3, AI_ON]
Type = VarSet
TriggerAll = Var(59) = 0
TriggerAll = !IsHelper
TriggerAll = RoundState = [1,2]
Trigger1 = Command = "a" ^^ Command = "a2"
Trigger2 = Command = "b" ^^ Command = "b2"
Trigger3 = Command = "c" ^^ Command = "c2"
Trigger4 = Command = "x" ^^ Command = "x2"
Trigger5 = Command = "y" ^^ Command = "y2"
Trigger6 = Command = "z" ^^ Command = "z2"
Trigger7 = Command = "start" ^^ Command = "start2"
Trigger8 = Command = "fwd" ^^ Command = "fwd2"
Trigger8 = Command = "holdfwd" ^^ Command = "holdfwd2"
Trigger9 = Command = "back" ^^ Command = "back2"
Trigger9 = Command = "holdback" ^^ Command = "holdback2"
Trigger10 = Command = "up" ^^ Command = "up2"
Trigger10 = Command = "holdup" ^^ Command = "holdup2"
Trigger11 = Command = "down" ^^ Command = "down2"
Trigger11 = Command = "holddown" ^^ Command = "holddown2"
V = 59
Value = 1
Persistent = 1
IgNoreHitPause = 1

[State -3, コマンド暴発防止]
Type = AssertSpecial
Trigger1 = Var(59) > 0
Flag = NoStandGuard
Flag2 = NoCrouchGuard
Flag3 = NoAirGuard
IgNoreHitPause = 1

[State -3, コマンド暴発防止]
Type = AssertSpecial
Trigger1 = Var(59) > 0
Flag = NoWalk
IgNoreHitPause = 1

[State -3, 固定乱数]
Type = VarRandom
TriggerAll = Var(59) > 0
Trigger1 = StateNo < 200
Trigger1 = Time % 10 = Time > 0
Trigger2 = StateNo >= 200
Trigger2 = Time = 1
V = 50
Range = 0,999
IgNoreHitPause = 1

[State -3, リダイレクト相手取得]
Type = VarSet
TriggerAll = !IsHelper
TriggerAll = RoundState = 2
Trigger1 = NumEnemy = 1
Trigger2 = NumEnemy >= 2
V = 57
Value = 0
IgNoreHitPause = 1

[State -3, リダイレクト相手取得(タッグ戦)]
Type = VarSet
TriggerAll = !IsHelper
TriggerAll = RoundState = 2
TriggerAll = NumEnemy >= 2
TriggerAll = Enemy(1),Alive
TriggerAll = Enemy(1),Life
Trigger1 = Enemy(0),Alive = 0 || Enemy(0),Life = 0
Trigger1 = NumTarget = 0
Trigger2 = NumTarget
Trigger2 = Target,ID != Enemy(0),ID
Trigger3 = NumTarget = 0
Trigger3 = (Enemy(1),Pos X - Pos X) * Facing < (Enemy(0),Pos X - Pos X) * Facing
V = 57
Value = 1
IgNoreHitPause = 1

[State -3, 前方端]
Type = VarSet
Trigger1 = NumHelper(60000)
V = 41
Value = Helper(60000),Var(54)
IgNoreHitPause = 1

[State -3, 後方端]
Type = VarSet
Trigger1 = NumHelper(60000)
V = 42
Value = Helper(60000),Var(55)
IgNoreHitPause = 1

[State -3, 相手画面端]
Type = VarSet
Trigger1 = NumHelper(60000)
V = 43
Value = Helper(60000),Var(56)
IgNoreHitPause = 1

[State -3, 飛び道具探知変数代入]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = NumHelper(66666)
V = 48
Value = Helper(66666),Var(58)
IgNoreHitPause = 1

[State -3, チーム対戦後は学習初期化]
Type = VarRangeSet
TriggerAll = TeamMode = Turns
Trigger1 = StateNo = 5900
Value = 0
First = 51
Last = 56

[State -3, 起き攻め行動乱数スイッチON]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = RoundState = 2
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
Trigger1 = Var(47) = -2
V = 47
Value = -1

[State -3, 起き攻め行動乱数決定]
Type = VarRandom
TriggerAll = Var(59) > 0
TriggerAll = RoundState = 2
Trigger1 = Var(47) = -1
V = 47
Range = 0,999

[State -3, 起き攻め行動乱数スイッチOFF]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = RoundState = 2
Trigger1 = Enemy(Var(57)),StateType != L
V = 47
Value = -2

[State -3, シャドウサーヴァント追撃判定OFF]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 1
V = 26
Value = 0

[State -3, シャドウサーヴァント追撃判定ON]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = RoundState = 2
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = (Enemy(Var(57)),StateNo = [50100,50103]) || (Enemy(Var(57)),StateNo = [50300,50303]) || (Enemy(Var(57)),StateNo = [55100,55102])
Trigger1 = Var(43) >= 80
Trigger2 = (Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= (60 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(0) * FVar(2) * FVar(1)))
Trigger3 = P2BodyDist X <= 80
Trigger3 = P2Dist X > 0
Trigger3 = Enemy(Var(57)),StateNo != 55102 || Enemy(Var(57)),Time < 15
Trigger4 = PalNo = [9,12]
V = 26
Value = 1

[State -3, 相手固め回数認識OFF]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = !IsHelper
Trigger1 = Enemy(Var(57)),StateNo != [120,159]
V = 36
Value = 0

[State -3, 相手固め回数カウント]
Type = VarAdd
TriggerAll = Var(59) > 0
TriggerAll = !IsHelper
Trigger1 = MoveGuarded = 1
V = 36
Value = 1

[State -3, 壁バウンドから相手復帰までOFF]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = Enemy(Var(57)),MoveType != H
Trigger2 = Enemy(Var(57)),StateNo = [120,159]
Trigger3 = MoveGuarded
V = 40
Value = (Var(40) | 4) - 4

[State -3, 壁バウンドから相手復帰まで]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = Enemy(Var(57)),StateNo = 50053
V = 40
Value = (Var(40) | 4)

[State -3, 当たらないOFF]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = TeamMode = Turns
Trigger1 = StateNo = 5900
V = 40
Value = (Var(40) | 8 | 16 | 32 | 64 | 128) - (8 | 16 | 32 | 64 | 128)

[State -3, 立弱当たらない記憶]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = !MoveContact && MoveType = I
Trigger1 = StateNo = 200
V = 40
Value = (Var(40) | 8)

[State -3, 立中当たらない記憶]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = !MoveContact && MoveType = I
Trigger1 = StateNo = 210
V = 40
Value = (Var(40) | 16)

[State -3, J中当たらない記憶]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(10) & 128)
TriggerAll = !MoveContact && MoveType = I
Trigger1 = StateNo = 610
V = 40
Value = (Var(40) | 32)

[State -3, J中(ディレイ)当たらない記憶]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(10) & 128)
TriggerAll = (Var(40) & 32)
TriggerAll = !MoveContact && MoveType = I
Trigger1 = StateNo = 610
V = 40
Value = (Var(40) | 64)

[State -3, J中(ディレイ2)当たらない記憶]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = (Var(10) & 128)
TriggerAll = (Var(40) & 32)
TriggerAll = (Var(40) & 64)
TriggerAll = !MoveContact && MoveType = I
Trigger1 = StateNo = 610
V = 40
Value = (Var(40) | 128)

[State -3, 1敗フラグON]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = !(TeamMode = Turns)
Trigger1 = RoundState > 2
Trigger1 = Lose
V = 40
Value = (Var(40) | 256)

[State -3, 1勝フラグON]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = !(TeamMode = Turns)
Trigger1 = RoundState > 2
Trigger1 = Win
V = 40
Value = (Var(40) | 512)

[State -3, 立強当たらない記憶]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = !MoveContact && MoveType = I
Trigger1 = StateNo = 220
V = 40
Value = (Var(40) | 1024)

[State -3, コンボ始動OFF]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = Enemy(Var(57)),MoveType != H
Trigger2 = Enemy(Var(57)),StateNo = [120,159]
Trigger3 = MoveGuarded
V = 40
Value = (Var(40) | 8192 | 131072) - (8192 | 131072)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 2048)

[State -3, 受身狩られOFF]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = TeamMode = Turns
Trigger1 = StateNo = 5900
V = 40
Value = (Var(40) | 4096) - 4096

[State -3, 受身狩られON]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = MoveType = H
TriggerAll = StateNo != [120,159]
Trigger1 = StateNo = 5210
Trigger2 = PrevStateNo = 5210
V = 40
Value = (Var(40) | 4096)

[State -3, Xファクター使用ON(シャドウサーヴァント)]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = !(Var(10) & 512)
TriggerAll = Power >= 1000
Trigger1 = Floor(1000 * Life / LifeMax) < 400
Trigger1 = (Var(40) & 256)
Trigger1 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= Floor(405 * FVar(1))
Trigger2 = (Var(40) & 512)
Trigger2 = !(Var(40) & 256)
Trigger2 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= Floor(405 * FVar(1))
Trigger3 = (Var(40) & 256) && (Var(40) & 512)
Trigger3 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= Floor(405 * FVar(1))
Trigger4 = PalNo = [11,12]
V = 40
Value = (Var(40) | 8192)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 16384)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 32768)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 65536)

[State -3, Xファクター使用ON(ダークネスイリュージョン)]
Type = VarSet
TriggerAll = Var(59) > 0
TriggerAll = !(Var(10) & 512)
TriggerAll = Power >= 3000
Trigger1 = Floor(1000 * Life / LifeMax) < 400
Trigger1 = (Var(40) & 256)
Trigger1 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= Floor(405 * FVar(1))
Trigger2 = (Var(40) & 512)
Trigger2 = !(Var(40) & 256)
Trigger2 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= Floor(405 * FVar(1))
Trigger3 = (Var(40) & 256) && (Var(40) & 512)
Trigger3 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= Floor(405 * FVar(1))
Trigger4 = PalNo = [11,12]
V = 40
Value = (Var(40) | 131072)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 262144)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 4194304)

[State -3, Null]
Type = VarSet
TriggerAll = Var(59) > 0
Trigger1 = 0
V = 40
Value = (Var(40) | 8388608)

[State -3, ゲージ温存フラグOFF]
Type = VarSet
Trigger1 = 1
V = 40
Value = (Var(40) | 16777216) - 16777216

[State -3, ゲージ温存フラグON]
Type = VarSet
TriggerAll = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= 100
Trigger1 = RoundsExisted = 0 || TeamMode = Turns
Trigger2 = (Var(40) & 256)
Trigger2 = !(Var(40) & 512)
V = 40
Value = (Var(40) | 16777216)

[State -3,処理順補正]
Type = VarSet
TriggerAll = NumEnemy
;自分非攻撃、相手攻撃
Trigger1 = MoveType != A
Trigger1 = Enemy(Var(57)),MoveType = A
;自分も相手も攻撃中、または自分も相手も非攻撃中で、相手の方が処理順が先の場合は以下の通り
;　自分teamside=1の時、自分が3Pかつ相手が2Pの場合
Trigger2 = TeamSide = 1
Trigger2 = !((MoveType = A) ^^ (Enemy(Var(57)),MoveType = A))
Trigger2 = NumPartner > 0
Trigger2 = Partner,ID < ID
Trigger2 = Enemy(Var(57)),ID - ID <= 1
;　自分teamside=2の時、自分が2Pかつ相手が1Pの場合
Trigger3 = TeamSide = 2
Trigger3 = !((MoveType = A) ^^ (Enemy(Var(57)),MoveType = A))
Trigger3 = ID - Enemy(Var(57)),ID >= 1 + Enemy(Var(57)),NumPartner
;　自分teamside=2の時、自分が4Pの場合
Trigger4 = TeamSide = 2
Trigger4 = !((MoveType = A) ^^ (Enemy(Var(57)),MoveType = A))
Trigger4 = NumPartner > 0
Trigger4 = Partner,ID < ID
Trigger5 = Var(40) := ((Var(40) | 2) - 2)
V = 40
Value = (Var(40) | 2)

[State -3, 重力加速度]
Type = Null
TriggerAll = NumEnemy
Trigger1 = Enemy(Var(57)),MoveType = H && Enemy(Var(57)),StateNo != [120,159]
Trigger1 = 1 || FVar(20) := Enemy(Var(57)),GetHitVar(YAccel)
Trigger2 = 1 || FVar(20) := Enemy(Var(57)),Const(MoveMent.YAccel)

[State -3,相手進行方向]
Type = Null
TriggerAll = NumEnemy
Trigger1 = 1 || FVar(21) := IfElse(Pos X <= Enemy(Var(57)),Pos X ^^ Enemy(Var(57)),Facing = 1,1,-1)

[State -3, 重力計算の下準備]
Type = Null
TriggerAll = NumEnemy
Trigger1 = 1 || Var(45) := (Enemy(Var(57)),GetHitVar(HitShakeTime) + Enemy(Var(57)),HitPauseTime)

[State -3, GameTime]
Type = VarSet
Trigger1 = !IsHelper
V = 28
Value = GameTime
IgNoreHitPause = 1

;------------------------------------------------------------------------
;Debug
;------------------------------------------------------------------------
[State -3, デバッグモード]
Type = VarSet
TriggerAll = Var(59) <= 0
Trigger1 = 0
FV = 39
Value = 1

[State -3, デバッグモード]
Type = VarSet
TriggerAll = FVar(39) = 1
TriggerAll = !IsHelper
Trigger1 = P2MoveType = H
Trigger2 = StateNo = 3000
Trigger3 = StateNo = 1101
V = 59
Value = 1

[State -3, デバッグモード]
Type = VarSet
TriggerAll = FVar(39) = 1
TriggerAll = !IsHelper
TriggerAll = StateNo != [200,4999]
Trigger1 = P2MoveType != H
Trigger2 = P2StateType = L
V = 59
Value = 0

[State -3, デバッグモード]
Type = VarSet
TriggerAll = Var(59) <= 0
Trigger1 = MoveHit = 1
FV = 38
Value = Vel Y

[State -3, デバッグモード]
Type = VarSet
TriggerAll = Var(59) <= 0
Trigger1 = StateNo = 50
FV = 37
Value = Time

[State -3, デバッグモード]
Type = VarSet
TriggerAll = Var(59) <= 0
Trigger1 = MoveHit = 1
FV = 36
Value = Floor(P2BodyDist Y)

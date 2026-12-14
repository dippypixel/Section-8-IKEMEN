[StateDef -1]

[State -1, Safety]
Type = SelfState
TriggerAll = IsHelper
TriggerAll = IsHelper(94444 + Root,ID)
Trigger1 = StateNo != 99999
Value = 99999
Ctrl = 0

;---------------------[先行入力処理]
[State -1, 先行入力 : 有効時間の消費]
Type = VarAdd
TriggerAll = HitPauseTime = 0
Trigger1 = Var(0) > 0
V = 0
Value = -1
IgNoreHitPause = 1

[State -1, 先行入力 : コマンドの初期化]
Type = VarSet
Trigger1 = Var(0) <= 0
V = 1
Value = 0
IgNoreHitPause = 1

[State -1, 先行入力 : コマンドの初期化]
Type = VarSet
Trigger1 = Var(0) <= 0
V = 2
Value = 0
IgNoreHitPause = 1

[State -1, 先行入力 : コマンドの初期化]
Type = VarSet
Trigger1 = Var(0) <= 0
V = 3
Value = 0
IgNoreHitPause = 1

;---------------------[]
[State -1, Darkness Illusion]
Type = ChangeState
Value = 3500
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "H2",Command = "H1") || (Var(3) & 2)
TriggerAll = Power >= 3000
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650
Trigger3 = StateNo = [1000,2999]

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "H3",Command = "H4") || (Var(3) & 4)
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = StateType != A
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650
Trigger3 = StateNo = [1000,2999]

[State -1, Finishing Shower]
Type = ChangeState
Value = 3000
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "H1",Command = "H2") || (Var(3) & 1)
TriggerAll = Power >= 1000
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650
Trigger3 = StateNo = [1000,2999]

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "H5" || (Var(3) & 16)
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650
Trigger3 = StateNo = [1000,2999]

;---------------------[]
[State -1, Vector Drain : H]
Type = ChangeState
Value = 1220
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S7-H",Command = "S8-H") || (Var(2) & 33554432)
TriggerAll = StateType != A
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Vector Drain : M]
Type = ChangeState
Value = 1210
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S7-M",Command = "S8-M") || (Var(2) & 16777216)
TriggerAll = StateType != A
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Vector Drain : L]
Type = ChangeState
Value = 1200
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S7-L",Command = "S8-L") || (Var(2) & 8388608)
TriggerAll = StateType != A
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

;---------------------[]
[State -1, Shadow Blade : H]
Type = ChangeState
Value = 1120
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S3-H",Command = "S4-H") || (Var(2) & 1024)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Shadow Blade : M]
Type = ChangeState
Value = 1110
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S3-M",Command = "S4-M") || (Var(2) & 512)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Shadow Blade : L]
Type = ChangeState
Value = 1100
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S3-L",Command = "S4-L") || (Var(2) & 256)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

;---------------------[]
[State -1, Soul Drain]
Type = ChangeState
Value = 1050
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S1-S",Command = "S2-S") || (Var(2) & 8)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Soul Fist : H]
Type = ChangeState
Value = 1020
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S1-H",Command = "S2-H") || (Var(2) & 4)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Soul Fist : M]
Type = ChangeState
Value = 1010
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S1-M",Command = "S2-M") || (Var(2) & 2)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

[State -1, Soul Fist : L]
Type = ChangeState
Value = 1000
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = IfElse(P2Dist X > 0,Command = "S1-L",Command = "S2-L") || (Var(2) & 1)
TriggerAll = Var(29) < 3
Trigger1 = Ctrl || StateNo = 40
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != 250 && StateNo != 650

;---------------------[]
[State -1, 飛行]
Type = ChangeState
Value = IfElse(Var(23) <= 0 && Var(24) < 1,500,502)
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = IfElse(P2Dist X > 0,Command = "S2-S",Command = "S1-S") || (Var(2) & 128)
Trigger1 = Ctrl
Trigger1 = (Var(23) <= 0 && Var(24) < 1) || StateNo = 501
Trigger2 = StateNo = [200,699]
Trigger2 = StateNo != [500,509]
Trigger2 = StateNo != 250 && StateNo != 650
Trigger3 = StateNo = [1000,2999]
Trigger3 = (Var(23) <= 0 && Var(24) < 1) || (StateNo != 1101)

;---------------------[]
[State -1, Xファクター]
Type = ChangeState
Value = 900
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "X-Factor" || (Var(1) & 1048576)
TriggerAll = !(Var(10) & 512)
Trigger1 = Ctrl
Trigger2 = StateNo = [120,159]
Trigger3 = StateNo = [200,699]
Trigger4 = StateNo = [1000,2999]
Trigger5 = StateNo = 3000
Trigger5 = Time != [18,88]
Trigger6 = StateNo = 3100
Trigger6 = Time != [10,80]
Trigger7 = StateNo = 3200
Trigger7 = Time != [10,80]
Trigger8 = StateNo = 3500
Trigger8 = Time != [16,86]
Trigger9 = StateNo = [3504,3505]

;---------------------[]
[State -1, ダッシュ]
Type = ChangeState
Value = 100
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Command = "SYSTEM-00" || IfElse(P2Dist X > 0,(Var(1) & 2048),(Var(1) & 4096))
TriggerAll = Command != "holdback"
TriggerAll = StateType != A
Trigger1 = Ctrl

[State -1, バックステップ]
Type = ChangeState
Value = 105
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Command = "SYSTEM-00" || IfElse(P2Dist X > 0,(Var(1) & 4096),(Var(1) & 2048))
TriggerAll = StateType != A
Trigger1 = Ctrl

[State -1, 空中ダッシュ]
Type = ChangeState
Value = 110
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Var(12) < 1 || Var(23) > 0
TriggerAll = Command = "FF" || Command = "SYSTEM-00" || (Var(1) & 2048)
TriggerAll = Command != "holdback"
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
Trigger1 = Ctrl

[State -1, 空中バックダッシュ]
Type = ChangeState
Value = 115
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Var(12) < 1 || Var(23) > 0
TriggerAll = Command = "BB" || Command = "SYSTEM-00" || (Var(1) & 4096)
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
Trigger1 = Ctrl

;---------------------[]
[State -1, 空中投げ]
Type = ChangeState
Value = 805
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "b" || (Var(1) & 2)
TriggerAll = Command = "holdfwd" || Command = "holdback"
TriggerAll = Command != "holddown"
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = P2BodyDist X <= 10
TriggerAll = P2Dist X > 0
Trigger1 = Ctrl

[State -1, 投げ]
Type = ChangeState
Value = 800
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "b" || (Var(1) & 2)
TriggerAll = Command = "holdfwd" || Command = "holdback"
TriggerAll = Command != "holddown"
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = Enemy(Var(57)),StateNo != [30,49]
TriggerAll = P2BodyDist X <= 10
TriggerAll = P2Dist X > 0
Trigger1 = Ctrl

;---------------------[]
[State -1, スペシャルアタック]
Type = ChangeState
Value = 250
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "a" || (Var(1) & 1)
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 210
Trigger3 = MoveContact
Trigger4 = StateNo = 215
Trigger4 = MoveContact
Trigger5 = StateNo = 220
Trigger5 = MoveContact
Trigger6 = StateNo = 225
Trigger6 = MoveContact
Trigger7 = StateNo = 400
Trigger7 = MoveContact
Trigger8 = StateNo = 410
Trigger8 = MoveContact
Trigger9 = StateNo = 420
Trigger9 = MoveContact

[State -1, しゃがみ強攻撃]
Type = ChangeState
Value = 420
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "b" || (Var(1) & 2)
TriggerAll = Command = "holddown"
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 210
Trigger3 = MoveContact
Trigger4 = StateNo = 220
Trigger4 = MoveContact
Trigger5 = StateNo = 400
Trigger5 = MoveContact
Trigger6 = StateNo = 410
Trigger6 = MoveContact

[State -1, しゃがみ中攻撃]
Type = ChangeState
Value = 410
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "y" || (Var(1) & 16)
TriggerAll = Command = "holddown"
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 210
Trigger3 = MoveContact
Trigger4 = StateNo = 400
Trigger4 = MoveContact

[State -1, しゃがみ弱攻撃]
Type = ChangeState
Value = 400
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "x" || (Var(1) & 8)
TriggerAll = Command = "holddown"
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = AnimElem = 4, > 0
Trigger3 = StateNo = 400
Trigger3 = AnimElem = 5, > 0

[State -1, Deep Crescendo]
Type = ChangeState
Value = 225
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "b" || (Var(1) & 2)
TriggerAll = Command = "holdfwd"
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 210
Trigger3 = MoveContact
Trigger4 = StateNo = 220
Trigger4 = MoveContact
Trigger5 = StateNo = 400
Trigger5 = MoveContact
Trigger6 = StateNo = 410
Trigger6 = MoveContact
Trigger7 = StateNo = 420
Trigger7 = MoveContact

[State -1, 立ち強攻撃]
Type = ChangeState
Value = 220
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "b" || (Var(1) & 2)
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 210
Trigger3 = MoveContact
Trigger4 = StateNo = 400
Trigger4 = MoveContact
Trigger5 = StateNo = 410
Trigger5 = MoveContact

[State -1, Splash Libido]
Type = ChangeState
Value = 215
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "y" || (Var(1) & 16)
TriggerAll = Command = "holdfwd"
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 210
Trigger3 = MoveContact
Trigger4 = StateNo = 400
Trigger4 = MoveContact

[State -1, 立ち中攻撃]
Type = ChangeState
Value = 210
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "y" || (Var(1) & 16)
TriggerAll = StateType != A
Trigger1 = Ctrl
Trigger2 = StateNo = 200
Trigger2 = MoveContact
Trigger3 = StateNo = 400
Trigger3 = MoveContact

[State -1, 立ち弱攻撃]
Type = ChangeState
Value = 200
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "x" || (Var(1) & 8)
TriggerAll = StateType != A
Trigger1 = Ctrl

[State -1, 空中スペシャルアタック]
Type = ChangeState
Value = 650
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "a" || (Var(1) & 1)
TriggerAll = StateType = A
Trigger1 = Ctrl
Trigger2 = StateNo = 600
Trigger2 = MoveContact
Trigger3 = StateNo = 610
Trigger3 = MoveContact
Trigger4 = StateNo = 620
Trigger4 = MoveContact

[State -1, 空中強攻撃]
Type = ChangeState
Value = 620
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "b" || (Var(1) & 2)
TriggerAll = StateType = A
Trigger1 = Ctrl
Trigger2 = StateNo = 600
Trigger2 = MoveContact
Trigger3 = StateNo = 610
Trigger3 = MoveContact

[State -1, 空中中攻撃]
Type = ChangeState
Value = 610
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "y" || (Var(1) & 16)
TriggerAll = StateType = A
Trigger1 = Ctrl
Trigger2 = StateNo = 600
Trigger2 = MoveContact
Trigger3 = StateNo = 610
Trigger3 = MoveContact
Trigger3 = PrevStateNo != StateNo

[State -1, 空中弱攻撃]
Type = ChangeState
Value = 600
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "x" || (Var(1) & 8)
TriggerAll = StateType = A
Trigger1 = Ctrl
Trigger2 = StateNo = 600
Trigger2 = MoveContact
Trigger2 = PrevStateNo != StateNo

[State -1, 挑発]
Type = ChangeState
Value = 195
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Command = "start" || (Var(1) & 64)
TriggerAll = StateType != A
Trigger1 = Ctrl

;---------------------[]
[State -1, ジャンプ]
Type = ChangeState
Value = 40
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = StateType != A
Trigger1 = Command = "holdup"
Trigger1 = Ctrl
Trigger2 = Command = "holdup"
Trigger2 = StateNo = 250
Trigger2 = MoveHit
Trigger3 = Var(31) > 0
Trigger3 = Command = "holda"
Trigger3 = StateNo = 250
Trigger3 = MoveHit
Trigger4 = Command = "holdup"
Trigger4 = StateNo = 225
Trigger4 = MoveContact

[State -1, ガード]
Type = ChangeState
Value = 120
TriggerAll = Var(59) <= 0
TriggerAll = !IsHelper
TriggerAll = Ctrl
TriggerAll = StateNo != 110
TriggerAll = StateNo != 115
TriggerAll = StateNo != [120,149]
TriggerAll = InGuardDist || (P2MoveType = A && (P2Dist X <= 0 || Facing = Enemy(Var(57)),Facing))
Trigger1 = Command = "holdback"




































































































































































































































































































































































































;------------------------------------------------------------------------
;AI思考
;------------------------------------------------------------------------


[State -1, 飛行]
Type = ChangeState
Value = IfElse(Var(23) <= 0 && Var(24) < 1,500,502)
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState > 2
TriggerAll = (Var(23) <= 0 && Var(24) < 1) || StateNo = 501
Trigger1 = Ctrl
Trigger1 = StateNo = 501

;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;EnemyNear,MoveType = A
;EnemyNear,HitDefAttr = SCA,AA,AP,AT
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, Darkness Illusion]
Type = ChangeState
Value = 3500
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 3500) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 3500) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 3500) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 3500) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 3500) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 3500) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 3500) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 3500) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 3500) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 3500) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 3000
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A || Enemy(Var(57)),Pos Y >= 0 || Enemy(Var(57)),Vel Y >= 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = A
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 50
TriggerAll = P2BodyDist Y = [-50,35]
TriggerAll = P2Dist X > 0
TriggerAll = (Enemy(Var(57)),AnimTime <= -17) || (Var(58) <= 8)
TriggerAll = (Var(58) >= 11) || (Enemy(Var(57)),Time >= 50)
Trigger1 = (Random + GameTime) % 3 < 1
Trigger2 = Var(20) > 0
Trigger2 = (Random + GameTime) % 3 < 2
Trigger3 = Power >= 4000
Trigger4 = PalNo = [11,12]

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 3100) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 3100) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 3100) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 3100) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 3100) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 3100) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 3100) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 3100) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 3100) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 3100) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A || Enemy(Var(57)),Pos Y >= 0 || Enemy(Var(57)),Vel Y >= 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = A
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 50
TriggerAll = P2Dist X > 0
TriggerAll = (Enemy(Var(57)),AnimTime <= -20) || (Var(58) <= 8)
TriggerAll = (Var(58) >= 11) || (Enemy(Var(57)),Time >= 50)
TriggerAll = 1 || Var(44) := 20
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y = [-60,-1]
Trigger1 = Var(20) > 0
Trigger1 = Power >= 1500
Trigger1 = (Random + GameTime) % 3 < 2
Trigger2 = Power >= 4000
Trigger3 = PalNo = [9,12]

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 3200) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 3200) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 3200) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 3200) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 3200) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 3200) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 3200) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 3200) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 3200) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 3200) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A || Enemy(Var(57)),Pos Y >= 0 || Enemy(Var(57)),Vel Y >= 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = A
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = P2BodyDist X >= 180
TriggerAll = Enemy(Var(57)),Vel X <= 0
TriggerAll = P2Dist X > 0
TriggerAll = (Var(58) >= 11) || (Enemy(Var(57)),Time >= 50)
Trigger1 = (Random + GameTime) % 3 < 2
Trigger2 = Power >= 4000

[State -1, Vector Drain : L, Vector Drain : M, Vector Drain : H]
Type = ChangeState
Value = IfElse(P2BodyDist X <= 10,1220,IfElse(P2BodyDist X <= 25,1210,1200))
TriggerAll = PalNo = [9,12]
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1201) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1201) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1201) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1201) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1201) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1201) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1201) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1201) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1201) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1201) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A || Enemy(Var(57)),Pos Y >= 0 || Enemy(Var(57)),Vel Y >= 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = A
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2Dist X > 0
TriggerAll = (Enemy(Var(57)),AnimTime <= -5) || (Var(58) <= 8)
TriggerAll = (Var(58) >= 11) || (Enemy(Var(57)),Time >= 50)
Trigger1 = (Random + GameTime) % 3 < 2

[State -1, ジャンプ];投げ回避
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
;TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 = 0
Trigger1 = Facing != Enemy(Var(57)),Facing
Trigger1 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, ジャンプ];飛び道具回避
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
;TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2BodyDist X >= 100
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 = 0
TriggerAll = PrevStateNo != [5000,5299]
TriggerAll = PrevStateNo != [150,159]
TriggerAll = PlayerIDExist(Var(48))
TriggerAll = PlayerID(Var(48)),Pos Y >= -50
Trigger1 = ((Facing * (PlayerID(Var(48)),Pos X - Pos X)) + (PlayerID(Var(48)),Facing * PlayerID(Var(48)),Vel X)) = [60,80]
Trigger1 = Facing * PlayerID(Var(48)),Facing * PlayerID(Var(48)),Vel X * -1 > 0
Trigger1 = PlayerID(Var(48)),Vel Y >= 0

;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;EnemyNear,MoveType != H
;EnemyNear,MoveType = A || EnemyNear,StateNo >= 200
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, ガード]
Type = ChangeState
Value = 120
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = Var(35) > 0
TriggerAll = (Var(35) >= 10) || (Var(50) <= Var(35) * 100 && (Random + GameTime) % 1000 <= Var(35) * 100)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = StateNo != [120,149]
TriggerAll = PrevStateNo != [120,149]
;TriggerAll = !(Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT)
TriggerAll = NumHelper(66666)
TriggerAll = InGuardDist || Helper(66666),Var(54) || Enemy(Var(57)),MoveType = A
Trigger1 = StateType != A
Trigger1 = Facing = Enemy(Var(57)),Facing

[State -1, Vector Drain : L, Vector Drain : M, Vector Drain : H]
Type = ChangeState
Value = IfElse(P2BodyDist X <= 10,1220,IfElse(P2BodyDist X <= 25,1210,1200))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1201) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1201) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1201) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1201) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1201) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1201) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1201) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1201) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1201) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1201) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = (Enemy(Var(57)),StateNo != [150,159]) || (PalNo = [7,12])
TriggerAll = (Enemy(Var(57)),StateNo != [30,49]) || (PalNo = [7,12])
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = Enemy(Var(57)),AnimTime <= 0
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Enemy(Var(57)),AnimTime > -5

[State -1, 投げ]
Type = ChangeState
Value = 800
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 800) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 800) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 800) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 800) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 800) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 800) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 800) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 800) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 800) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 800) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
TriggerAll = Enemy(Var(57)),StateNo != [30,49]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = Enemy(Var(57)),AnimTime <= 0
TriggerAll = P2BodyDist X <= 10
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Enemy(Var(57)),AnimTime > -4

[State -1, 空中投げ]
Type = ChangeState
Value = 805
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 805) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 805) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 805) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 805) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 805) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 805) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 805) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 805) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 805) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 805) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 10
TriggerAll = P2BodyDist Y = [-60,60]
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = (Random + GameTime) % 2 = 0
Trigger2 = PrevStateNo = 900
Trigger2 = Time <= 5

[State -1, しゃがみ弱攻撃]
Type = ChangeState
Value = 400
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 400) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 400) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 400) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 400) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 400) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 400) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 400) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 400) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 400) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 400) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),AnimTime <= -4
TriggerAll = P2BodyDist X <= 25
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Helper(60000),Var(7) - Var(49) >= 80
Trigger2 = !(Enemy(Var(57)),HitDefAttr = SCA,AA,AP,AT)
Trigger3 = PlayerIDExist(Var(48)) = 0
Trigger3 = Enemy(Var(57)),NumProj = 0
Trigger4 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, しゃがみ弱攻撃];後隙差し込み
Type = ChangeState
Value = 400
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 400) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 400) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 400) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 400) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 400) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 400) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 400) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 400) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 400) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 400) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 25
TriggerAll = P2Dist X > 0
Trigger1 = Enemy(Var(57)),AnimTime = -4

[State -1, 立ち弱攻撃]
Type = ChangeState
Value = 200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 200) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 200) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 200) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 200) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 200) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 200) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 200) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 200) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 200) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 200) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),AnimTime <= -4
TriggerAll = P2BodyDist X <= 35
TriggerAll = P2BodyDist Y >= -30
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Helper(60000),Var(7) - Var(49) >= 80
Trigger2 = !(Enemy(Var(57)),HitDefAttr = SCA,AA,AP,AT)
Trigger3 = PlayerIDExist(Var(48)) = 0
Trigger3 = Enemy(Var(57)),NumProj = 0
Trigger4 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, 立ち弱攻撃];後隙差し込み
Type = ChangeState
Value = 200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 200) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 200) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 200) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 200) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 200) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 200) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 200) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 200) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 200) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 200) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 35
TriggerAll = P2BodyDist Y >= -30
TriggerAll = P2Dist X > 0
Trigger1 = Enemy(Var(57)),AnimTime = [-4,-1]
Trigger2 = Enemy(Var(57)),StateType = A
Trigger2 = PrevStateNo != [5000,5299]
Trigger2 = PrevStateNo != [150,159]
Trigger3 = PrevStateNo = 900

[State -1, 立ち中攻撃]
Type = ChangeState
Value = 210
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 210) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 210) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 210) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 210) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 210) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 210) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 210) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 210) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 210) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 210) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),AnimTime <= -8
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2BodyDist Y >= -50
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Helper(60000),Var(7) - Var(49) >= 80
Trigger2 = !(Enemy(Var(57)),HitDefAttr = SCA,AA,AP,AT)
Trigger3 = PlayerIDExist(Var(48)) = 0
Trigger3 = Enemy(Var(57)),NumProj = 0
Trigger4 = Enemy(Var(57)),StateType = A
Trigger5 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, 立ち中攻撃];後隙差し込み
Type = ChangeState
Value = 210
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 210) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 210) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 210) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 210) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 210) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 210) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 210) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 210) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 210) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 210) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
Trigger1 = Enemy(Var(57)),AnimTime = -8

[State -1, 立ち強攻撃]
Type = ChangeState
Value = 220
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 220) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 220) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 220) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 220) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 220) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 220) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 220) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 220) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 220) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 220) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),AnimTime <= -10
TriggerAll = P2BodyDist X <= 55
TriggerAll = P2BodyDist Y >= -50
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Helper(60000),Var(7) - Var(49) >= 80
Trigger2 = !(Enemy(Var(57)),HitDefAttr = SCA,AA,AP,AT)
Trigger3 = PlayerIDExist(Var(48)) = 0
Trigger3 = Enemy(Var(57)),NumProj = 0
Trigger4 = Enemy(Var(57)),AnimTime = -10
Trigger5 = Enemy(Var(57)),StateType = A
Trigger6 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, Deep Crescendo]
Type = ChangeState
Value = 225
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 225) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 225) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 225) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 225) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 225) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 225) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 225) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 225) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 225) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 225) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),AnimTime <= -11
TriggerAll = P2BodyDist X <= 75
TriggerAll = P2BodyDist Y >= -50
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 = 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Helper(60000),Var(7) - Var(49) >= 80
Trigger2 = !(Enemy(Var(57)),HitDefAttr = SCA,AA,AP,AT)
Trigger3 = PlayerIDExist(Var(48)) = 0
Trigger3 = Enemy(Var(57)),NumProj = 0
Trigger4 = Enemy(Var(57)),AnimTime = -11
Trigger5 = Enemy(Var(57)),StateType = A
Trigger6 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, しゃがみ強攻撃]
Type = ChangeState
Value = 420
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 420) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 420) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 420) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 420) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 420) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 420) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 420) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 420) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 420) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 420) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),AnimTime <= -9
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Helper(60000),Var(7) - Var(49) >= 80
Trigger2 = !(Enemy(Var(57)),HitDefAttr = SCA,AA,AP,AT)
Trigger3 = PlayerIDExist(Var(48)) = 0
Trigger3 = Enemy(Var(57)),NumProj = 0
Trigger4 = StateNo = 100
Trigger5 = Enemy(Var(57)),AnimTime = -9
Trigger6 = Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 3200) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 3200) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 3200) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 3200) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 3200) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 3200) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 3200) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 3200) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 3200) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 3200) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X >= 180
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),Vel X <= 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = (Random + GameTime) % 2 = 0
Trigger1 = PlayerIDExist(Var(48)) = 0
Trigger1 = Enemy(Var(57)),NumProj = 0
Trigger2 = Power >= 4000

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = PalNo = [9,12]
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1900) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1900) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1900) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1900) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1900) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1900) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1900) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1900) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1900) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1900) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X = [80,240]
TriggerAll = P2BodyDist Y >= -80
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = ((Random + GameTime) % 2 = 0) || (Time >= 30)

[State -1, 空中スペシャルアタック]
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 650) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 650) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 650) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 650) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 650) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 650) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 650) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 650) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 650) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 650) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = 1 || Var(44) := 5
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = Vel Y >= -1 || StateNo = [100,119]
Trigger1 = P2Dist X > 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,40]
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-100,-1]
Trigger2 = P2BodyDist X = [-50,40]
Trigger2 = P2BodyDist Y = [-50,100]

[State -1, 空中中攻撃]
Type = Null;ChangeState
Value = 610
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 610) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 610) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 610) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 610) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 610) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 610) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 610) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 610) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 610) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 610) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2Dist X > 0
TriggerAll = 1 || Var(44) := 7
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,35]
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-30,-1]
TriggerAll = Vel Y > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, 空中強攻撃]
Type = Null;ChangeState
Value = 620
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 620) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 620) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 620) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 620) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 620) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 620) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 620) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 620) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 620) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 620) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = 1 || Var(44) := 10
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = P2Dist X > 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,45]
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-80,-1]
Trigger1 = Vel Y > 0
Trigger1 = (Random + GameTime) % 2 = 0
Trigger2 = P2BodyDist X = [-50,45]
Trigger2 = P2BodyDist Y = [-50,70]
Trigger2 = Vel Y > 0
Trigger2 = (Random + GameTime) % 2 = 0

[State -1, 空中中攻撃];空中相手
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 610) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 610) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 610) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 610) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 610) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 610) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 610) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 610) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 610) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 610) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2Dist X > 0
TriggerAll = 1 || Var(44) := 7
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,35]
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-60,-1]
Trigger2 = P2BodyDist X = [-40,35]
Trigger2 = P2BodyDist Y = [-50,60]

[State -1, 空中強攻撃];空中相手
Type = ChangeState
Value = 620
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 620) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 620) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 620) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 620) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 620) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 620) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 620) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 620) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 620) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 620) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Vel Y >= 0
TriggerAll = 1 || Var(44) := 10
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,45]
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-80,-1]
Trigger2 = P2BodyDist X = [-50,45]
Trigger2 = P2BodyDist Y = [-50,70]

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain]
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != [1001,1050]) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != [1001,1050]) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != [1001,1050]) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != [1001,1050]) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 80
TriggerAll = P2Dist X > 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger1 = 1

[State -1, Soul Fist : H]
Type = ChangeState
Value = 1020
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1001) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1001) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1001) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1001) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1001) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1001) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1001) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1001) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1001) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1001) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 80
TriggerAll = P2BodyDist Y = [-160,-80]
TriggerAll = P2Dist X > 0
Trigger1 = ((Random + GameTime) % 2 = 0) || (Time >= 30)

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain];空中
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != [1001,1050]) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != [1001,1050]) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != [1001,1050]) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != [1001,1050]) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 30 || P2Dist X < 0
TriggerAll = ((Random + GameTime) % 3 < 2) || (Time >= 30)
TriggerAll = Pos Y >= -180
Trigger1 = Pos Y <= -80
Trigger2 = Enemy(Var(57)),StateType != A

[State -1, Soul Fist : H];空中
Type = ChangeState
Value = 1020
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1001) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1001) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1001) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1001) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1001) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1001) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1001) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1001) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1001) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1001) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 60 || P2Dist X < 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
TriggerAll = Pos Y >= -100
Trigger1 = Enemy(Var(57)),StateType = A
Trigger2 = (Random + GameTime) % 6 = 0
Trigger3 = Pos Y >= -60

[State -1, ジャンプ]
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X >= 160
TriggerAll = (Random + GameTime) % 3 < 2
Trigger1 = Enemy(Var(57)),Time >= 50
Trigger1 = Enemy(Var(57)),Time - (Helper(60000),Var(7) - Var(49)) >= 50
Trigger2 = Time >= 80
Trigger2 = Enemy(Var(57)),Time >= 30
Trigger2 = Enemy(Var(57)),Time - (Helper(60000),Var(7) - Var(49)) >= 30

[State -1, ダッシュ]
Type = ChangeState
Value = 100
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = StateNo != 100
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = P2BodyDist X > 100
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
TriggerAll = Var(22) <= 0
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Enemy(Var(57)),Time >= 50
Trigger2 = Enemy(Var(57)),Time - (Helper(60000),Var(7) - Var(49)) >= 50
Trigger2 = Enemy(Var(57)),MoveType = I
Trigger3 = Enemy(Var(57)),MoveType = I
Trigger3 = Enemy(Var(57)),Anim = 5300

[State -1, 前進]
Type = ChangeState
Value = 18
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateType != A
TriggerAll = StateNo != 18
TriggerAll = StateNo != 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Enemy(Var(57)),StateNo != [5200,5210]
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = P2BodyDist X > 20
TriggerAll = P2Dist X > 0
TriggerAll = PrevStateNo != [5000,5299]
Trigger1 = Facing = Enemy(Var(57)),Facing
Trigger2 = Enemy(Var(57)),Time >= 50
Trigger2 = Enemy(Var(57)),Time - (Helper(60000),Var(7) - Var(49)) >= 50
Trigger2 = Enemy(Var(57)),MoveType = I
Trigger3 = Enemy(Var(57)),MoveType = I
Trigger3 = Enemy(Var(57)),Anim = 5300

[State -1, 後退]
Type = ChangeState
Value = 19
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateType != A
TriggerAll = StateNo != 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo >= 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Var(42) >= 120
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = P2BodyDist X <= 120
TriggerAll = P2Dist X > 0
Trigger1 = Enemy(Var(57)),StateNo = 5040
Trigger2 = Enemy(Var(57)),StateNo = 5210




;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;EnemyNear,StateType = L
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, バックステップ]
Type = ChangeState
Value = 105
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType = I
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Var(42) > 120
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),AnimTime = [-24,-20]
Trigger1 = (Random + GameTime) % 3 = 0
Trigger1 = P2BodyDist X <= 80
Trigger2 = -(Facing * Enemy(Var(57)),Facing * Enemy(Var(57)),Vel X) <= 0
Trigger2 = P2BodyDist X <= 20

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = Var(26) = 1
Trigger1 = P2BodyDist X <= 40
Trigger1 = Enemy(Var(57)),Time < 15
Trigger2 = P2BodyDist X <= 70
Trigger2 = Enemy(Var(57)),Time = 10

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 40
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [50100,50103]
TriggerAll = Enemy(Var(57)),StateNo != [50300,50303]
TriggerAll = Enemy(Var(57)),StateNo != [55100,55102]
Trigger1 = Var(26) = 0
Trigger2 = Power >= 4000

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain]
Type = ChangeState
Value = IfElse(Random < 800 || Var(26) = 1,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
Trigger1 = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger1 = P2BodyDist X >= 60
Trigger1 = Var(26) = 0
Trigger2 = P2BodyDist X = [60,80]
Trigger2 = Var(26) = 1

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain];空中
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = ((Random + GameTime) % 3 < 2) || (Time >= 30)
Trigger1 = Pos Y >= -180

[State -1, Xファクター]
Type = ChangeState
Value = 900
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = !(Var(10) & 512)
TriggerAll = Var(20) <= 0
TriggerAll = (Var(40) & 256) || (PalNo = [11,12])
TriggerAll = Power >= 3000
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 80
Trigger1 = PalNo = [11,12]
Trigger2 = Var(26) = 1
Trigger2 = Var(43) >= 120
Trigger2 = Power < 3000
Trigger2 = (Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= (273 * IfElse((PalNo = [9,12]),1.5,1.0) * FVar(0) * FVar(2) * FVar(1)))

[State -1, ジャンプ]
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 100
Trigger1 = Enemy(Var(57)),AnimTime >= -4

[State -1, 空中スペシャルアタック]
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = 1 || Var(44) := 5
TriggerAll = P2BodyDist X = [-55,40]
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = Enemy(Var(57)),AnimTime = -Var(44)
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-100,-1]

[State -1, 空中強攻撃]
Type = Null;ChangeState
Value = 620
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = 1 || Var(44) := 10
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = PrevStateNo = 39
Trigger1 = P2BodyDist X = [-45,45]
Trigger1 = Time >= 22
Trigger2 = Enemy(Var(57)),AnimTime = -10
Trigger2 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-50,-1]

[State -1, ダッシュ]
Type = ChangeState
Value = 100
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X >= 180
TriggerAll = Var(43) > 80
Trigger1 = Enemy(Var(57)),StateNo = [50100,50103]
Trigger2 = Enemy(Var(57)),StateNo = [50300,50303]
Trigger3 = Enemy(Var(57)),StateNo = [55100,55102]

[State -1, 前進]
Type = ChangeState
Value = 18
Ctrl = 0
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = !InGuardDist
TriggerAll = StateType != A
TriggerAll = StateNo != 18
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
Trigger1 = P2BodyDist X >= 150
Trigger1 = Var(26) = 0
Trigger2 = P2BodyDist X >= 30
Trigger2 = Var(26) = 1

[State -1, 後退]
Type = ChangeState
Value = 19
Ctrl = 0
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateType != A
TriggerAll = StateNo != 18
TriggerAll = StateNo != 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Var(42) >= 120
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = Enemy(Var(57)),PrevStateNo != [120,159]
Trigger1 = P2BodyDist X <= 120
Trigger1 = Var(26) = 0
Trigger2 = P2BodyDist X <= 10
Trigger2 = Var(26) = 1

;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;EnemyNear,MoveType = H
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, バックステップ]
Type = ChangeState
Value = 105
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = Var(43) >= 120
TriggerAll = P2Dist X > 0
Trigger1 = Var(36) >= 18
Trigger2 = Var(22) > 0
Trigger2 = Var(36) >= 8

[State -1, Darkness Illusion]
Type = ChangeState
Value = 3500
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 3000
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = StateNo != 39
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
TriggerAll = 1 || Var(44) := 17
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
Trigger1 = P2BodyDist X <= 50
Trigger1 = Enemy(Var(57)),Vel Y >= 0
Trigger1 = FVar(4) > 0.70
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y = [-50,IfElse(StateType = A,35,-1)]
Trigger2 = P2BodyDist X <= 50
Trigger2 = Enemy(Var(57)),Vel Y >= 0
Trigger2 = FVar(4) > 0.70
Trigger2 = Helper(60000),Var(5) >= Var(44)
Trigger2 = P2BodyDist Y = [-50,IfElse(StateType = A,35,-1)]
Trigger2 = Enemy(Var(57)),StateNo = 5000 || Enemy(Var(57)),StateNo = 5010 || Enemy(Var(57)),StateNo = 5020 || Enemy(Var(57)),StateNo = 5070 || Enemy(Var(57)),StateNo = 5072 || Enemy(Var(57)),HitShakeOver = 0
Trigger3 = P2BodyDist X <= 40
Trigger3 = (Var(40) & 131072)
Trigger3 = P2BodyDist Y = [-65,IfElse(StateType = A,35,-1)]

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = StateNo != 39
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
TriggerAll = 1 || Var(44) := 20
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
Trigger1 = P2BodyDist X <= 60
Trigger1 = Enemy(Var(57)),Vel Y >= 0
Trigger1 = FVar(4) > 0.70
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y = [-50,-1]
Trigger2 = P2BodyDist X <= 60
Trigger2 = Enemy(Var(57)),Vel Y >= 0
Trigger2 = FVar(4) > 0.70
Trigger2 = Helper(60000),Var(5) >= Var(44)
Trigger2 = P2BodyDist Y = [-50,35]
Trigger2 = Enemy(Var(57)),StateNo = 5000 || Enemy(Var(57)),StateNo = 5010 || Enemy(Var(57)),StateNo = 5020 || Enemy(Var(57)),StateNo = 5070 || Enemy(Var(57)),StateNo = 5072 || Enemy(Var(57)),HitShakeOver = 0
Trigger3 = P2BodyDist X <= 65
Trigger3 = (Var(40) & 8192)
Trigger3 = P2BodyDist Y = [-65,35]

[State -1, Vector Drain : L, Vector Drain : M, Vector Drain : H]
Type = ChangeState
Value = IfElse(P2BodyDist X <= 10,1220,IfElse(P2BodyDist X <= 25,1210,1200))
TriggerAll = PalNo = [9,12]
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),StateType != A || Enemy(Var(57)),Pos Y >= 0 || Enemy(Var(57)),Vel Y >= 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Ctrl = 0
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
Trigger1 = (Random + GameTime) % 3 < 2

[State -1, Shadow Blade : H]
Type = ChangeState
Value = 1120
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2BodyDist Y = [-80,60]
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
Trigger1 = StateNo = 501

[State -1, 空中スペシャルアタック];空中相手
Type = Null;ChangeState
Value = 650
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 40
TriggerAll = P2BodyDist Y = [-60,60]
TriggerAll = Enemy(Var(57)),StateNo != [120,159]
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
Trigger1 = 1

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
TriggerAll = StateNo != 39
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 180
TriggerAll = P2Dist X > 0
Trigger1 = Enemy(Var(57)),StateNo = [120,159]
Trigger2 = P2BodyDist X >= 200
Trigger2 = Power >= 4000

[State -1, ジャンプ];空中相手
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
TriggerAll = Enemy(Var(57)),Vel Y >= 0
TriggerAll = FVar(4) > 0.70
TriggerAll = 1 || Var(44) := 8
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,80]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y = [-100,-30]
Trigger1 = Enemy(Var(57)),StateNo != [50050,50053]
Trigger1 = Enemy(Var(57)),StateNo != [50100,50103]
Trigger1 = Enemy(Var(57)),Pos Y = [-120,-30]

[State -1, スペシャルアタック]
Type = ChangeState
Value = 250
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Vel Y >= 0
TriggerAll = P2BodyDist X <= 50
TriggerAll = P2Dist X > 0
TriggerAll = 1 || Var(44) := 8
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y < 0
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y >= -50
Trigger1 = (Var(40) & 8)
Trigger1 = (Var(40) & 16)
Trigger1 = (Var(40) & 1024)

[State -1, 立ち弱攻撃];空中相手
Type = ChangeState
Value = 200
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Vel Y >= 0
TriggerAll = P2BodyDist X <= 35
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
TriggerAll = 1 || Var(44) := 4
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y >= -25
Trigger1 = Enemy(Var(57)),StateNo != [50050,50053]
Trigger1 = Enemy(Var(57)),StateNo != [50100,50103]
Trigger1 = Helper(60000),Var(5) >= Var(44)
Trigger2 = Enemy(Var(57)),StateNo = 50103
Trigger2 = Enemy(Var(57)),Time >= 30
Trigger2 = FVar(4) > 0.70
Trigger3 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y >= -15
Trigger3 = !(Var(40) & 8)
Trigger3 = FVar(4) > 0.70

[State -1, 立ち弱攻撃]
Type = ChangeState
Value = 200
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2Dist X > 0
Trigger1 = 1

[State -1, しゃがみ弱攻撃]
Type = ChangeState
Value = 400
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 25
TriggerAll = P2Dist X > 0
Trigger1 = 1;Helper(60000),Var(5) >= 4

[State -1, 立ち中攻撃]
Type = ChangeState
Value = 210
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
Trigger1 = 1;Helper(60000),Var(5) >= 7

[State -1, 立ち強攻撃]
Type = ChangeState
Value = 220
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 55
TriggerAll = P2Dist X > 0
Trigger1 = Helper(60000),Var(5) >= 10

[State -1, 立ち中攻撃];空中相手
Type = ChangeState
Value = 210
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Vel Y >= 0
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
TriggerAll = 1 || Var(44) := 8
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y < 0
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y >= -50
Trigger1 = (Var(40) & 8)
Trigger1 = !(Var(40) & 16)

[State -1, 立ち強攻撃];空中相手
Type = ChangeState
Value = 220
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),Vel Y >= 0
TriggerAll = P2BodyDist X <= 55
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [820,821]
TriggerAll = 1 || Var(44) := 10
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y < 0
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y >= -50
Trigger1 = (Var(40) & 8)
Trigger1 = (Var(40) & 16)

[State -1, しゃがみ強攻撃]
Type = ChangeState
Value = 420
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
Trigger1 = Helper(60000),Var(5) >= 9

[State -1, 空中中攻撃];エリアル用(相手向き正面)
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 35
TriggerAll = P2BodyDist Y = [-80,80]
TriggerAll = 1 || Var(44) := 7
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = FVar(4) > 0.65
TriggerAll = Facing != Enemy(Var(57)),Facing
Trigger1 = Time >= 8
Trigger1 = !(Var(40) & 32)
Trigger2 = Time >= 10
Trigger2 = (Var(40) & 32)
Trigger2 = !(Var(40) & 64)
Trigger3 = Time >= 12
Trigger3 = (Var(40) & 32)
Trigger3 = (Var(40) & 64)
Trigger3 = !(Var(40) & 128)
Trigger4 = Time >= 14
Trigger4 = (Var(40) & 32)
Trigger4 = (Var(40) & 64)
Trigger4 = (Var(40) & 128)
Trigger5 = P2BodyDist Y <= -25
Trigger5 = Time >= 9
Trigger5 = !(Var(40) & 32)
Trigger6 = P2BodyDist Y <= -25
Trigger6 = Time >= 11
Trigger6 = (Var(40) & 32)
Trigger6 = !(Var(40) & 64)
Trigger7 = P2BodyDist Y <= -25
Trigger7 = Time >= 13
Trigger7 = (Var(40) & 32)
Trigger7 = (Var(40) & 64)
Trigger7 = !(Var(40) & 128)
Trigger8 = P2BodyDist Y <= -25
Trigger8 = Time >= 15
Trigger8 = (Var(40) & 32)
Trigger8 = (Var(40) & 64)
Trigger8 = (Var(40) & 128)

[State -1, 空中中攻撃];エリアル用(相手向き背面)
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 35
TriggerAll = P2BodyDist Y = [-80,80]
TriggerAll = 1 || Var(44) := 7
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = FVar(4) > 0.65
TriggerAll = Facing = Enemy(Var(57)),Facing
Trigger1 = Time >= 7
Trigger1 = !(Var(40) & 32)
Trigger2 = Time >= 9
Trigger2 = (Var(40) & 32)
Trigger2 = !(Var(40) & 64)
Trigger3 = Time >= 11
Trigger3 = (Var(40) & 32)
Trigger3 = (Var(40) & 64)
Trigger3 = !(Var(40) & 128)
Trigger4 = Time >= 13
Trigger4 = (Var(40) & 32)
Trigger4 = (Var(40) & 64)
Trigger4 = (Var(40) & 128)
Trigger5 = P2BodyDist Y <= -25
Trigger5 = Time >= 8
Trigger5 = !(Var(40) & 32)
Trigger6 = P2BodyDist Y <= -25
Trigger6 = Time >= 10
Trigger6 = (Var(40) & 32)
Trigger6 = !(Var(40) & 64)
Trigger7 = P2BodyDist Y <= -25
Trigger7 = Time >= 12
Trigger7 = (Var(40) & 32)
Trigger7 = (Var(40) & 64)
Trigger7 = !(Var(40) & 128)
Trigger8 = P2BodyDist Y <= -25
Trigger8 = Time >= 14
Trigger8 = (Var(40) & 32)
Trigger8 = (Var(40) & 64)
Trigger8 = (Var(40) & 128)

[State -1, 空中スペシャルアタック];強補正時エリアル用
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X <= 40
TriggerAll = P2BodyDist Y = [-80,80]
TriggerAll = 1 || Var(44) := 5
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = FVar(4) <= 0.65
Trigger1 = Time >= 5
Trigger1 = !(Var(40) & 32)
Trigger2 = Time >= 7
Trigger2 = (Var(40) & 32)
Trigger2 = !(Var(40) & 64)
Trigger3 = Time >= 9
Trigger3 = (Var(40) & 32)
Trigger3 = (Var(40) & 64)
Trigger3 = !(Var(40) & 128)
Trigger4 = Time >= 11
Trigger4 = (Var(40) & 32)
Trigger4 = (Var(40) & 64)
Trigger4 = (Var(40) & 128)
Trigger5 = P2BodyDist Y <= -25
Trigger5 = Time >= 7
Trigger5 = !(Var(40) & 32)
Trigger6 = P2BodyDist Y <= -25
Trigger6 = Time >= 9
Trigger6 = (Var(40) & 32)
Trigger6 = !(Var(40) & 64)
Trigger7 = P2BodyDist Y <= -25
Trigger7 = Time >= 11
Trigger7 = (Var(40) & 32)
Trigger7 = (Var(40) & 64)
Trigger7 = !(Var(40) & 128)
Trigger8 = P2BodyDist Y <= -25
Trigger8 = Time >= 13
Trigger8 = (Var(40) & 32)
Trigger8 = (Var(40) & 64)
Trigger8 = (Var(40) & 128)

[State -1, 空中弱攻撃];空中相手
Type = ChangeState
Value = 600
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = 1 || Var(44) := 4
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,40]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-40,80]
Trigger2 = P2BodyDist X = [-40,40]
Trigger2 = P2BodyDist Y = [-40,80]

[State -1, 空中中攻撃];空中相手
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = 1 || Var(44) := 7
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,35]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-60,80]
Trigger2 = P2BodyDist X = [-40,35]
Trigger2 = P2BodyDist Y = [-60,80]

[State -1, 空中スペシャルアタック]
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = 1 || Var(44) := 5
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
Trigger1 = Vel Y > 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,40]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-80,100]
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger2 = StateNo = 501
Trigger2 = P2BodyDist X = [-40,45]
Trigger2 = P2BodyDist Y = [-60,100]

[State -1, 空中強攻撃]
Type = Null;ChangeState
Value = 620
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Vel Y > 0
TriggerAll = 1 || Var(44) := 10
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,45]
TriggerAll = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-80,80]
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = 1

[State -1, 空中強攻撃];空中相手
Type = ChangeState
Value = 620
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Vel Y >= 0
TriggerAll = 1 || Var(44) := 10
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,45]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-80,80]
Trigger2 = P2BodyDist X = [-50,45]
Trigger2 = P2BodyDist Y = [-50,50]

[State -1, ジャンプ]
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X >= 60
Trigger1 = (Random + GameTime) % 3 = 0

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain]
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 80
TriggerAll = P2Dist X > 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger1 = Enemy(Var(57)),StateNo = [120,159]
Trigger2 = P2BodyDist X >= 160

[State -1, Soul Fist : H]
Type = ChangeState
Value = 1020
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
TriggerAll = P2BodyDist X >= 80
TriggerAll = P2BodyDist Y = [-120,-80]
TriggerAll = P2Dist X > 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger1 = Enemy(Var(57)),StateType = A
Trigger2 = (Random + GameTime) % 10 = 0

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain];空中
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
TriggerAll = P2BodyDist X >= 30 || P2Dist X < 0
TriggerAll = ((Random + GameTime) % 3 < 2) || (Time >= 30)
TriggerAll = Pos Y >= -180
Trigger1 = Pos Y <= -80
Trigger2 = Enemy(Var(57)),StateType != A

[State -1, Soul Fist : H];空中
Type = ChangeState
Value = 1020
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
TriggerAll = P2BodyDist X >= 60 || P2Dist X < 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
TriggerAll = Pos Y >= -100
Trigger1 = Enemy(Var(57)),StateType = A
Trigger2 = (Random + GameTime) % 6 = 0
Trigger3 = Pos Y >= -60

[State -1, 空中バックダッシュ]
Type = ChangeState
Value = 115
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Var(12) < 1 || Var(23) > 0
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = Var(42) >= 80
TriggerAll = P2Dist X > 0
Trigger1 = Pos Y <= -90
Trigger1 = P2BodyDist X <= 100
Trigger2 = Var(23) > 0
Trigger2 = P2BodyDist X <= 160

[State -1, ダッシュ]
Type = ChangeState
Value = 100
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = StateNo != 100
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X >= 180
TriggerAll = Var(22) <= 0
TriggerAll = (Random + GameTime) % 8 = 0
Trigger1 = Enemy(Var(57)),StateNo != [120,159]
Trigger1 = Enemy(Var(57)),StateType != A
Trigger2 = Enemy(Var(57)),StateType = A
Trigger2 = Enemy(Var(57)),StateNo = [5020,5079]
Trigger2 = Enemy(Var(57)),HitFall
Trigger3 = Enemy(Var(57)),StateNo = [50050,50053]
Trigger4 = Enemy(Var(57)),StateNo = [50100,50103]
Trigger5 = Enemy(Var(57)),StateNo = [50300,50303]
Trigger6 = Enemy(Var(57)),StateNo = [55100,55102]
Trigger7 = !InGuardDist
Trigger7 = Enemy(Var(57)),StateNo = [120,159]
Trigger7 = Enemy(Var(57)),StateType != A
Trigger7 = Enemy(Var(57)),HitShakeOver = 0

[State -1, 前進]
Type = ChangeState
Value = 18
Ctrl = 0
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 18
TriggerAll = StateNo != 100
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X >= 10
Trigger1 = Enemy(Var(57)),StateType != A
Trigger2 = Enemy(Var(57)),StateType = A
Trigger2 = Enemy(Var(57)),StateNo = [5020,5079]
Trigger2 = Enemy(Var(57)),HitFall
Trigger3 = P2BodyDist X >= 40
Trigger3 = Enemy(Var(57)),StateNo = [50050,50053]
Trigger4 = Enemy(Var(57)),StateNo = [50100,50103]
Trigger5 = Enemy(Var(57)),StateNo = [50300,50303]
Trigger6 = Enemy(Var(57)),StateNo = [55100,55102]

[State -1, 後退]
Type = ChangeState
Value = 19
Ctrl = 0
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Var(42) >= 120
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = P2BodyDist X <= 120
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo != [50100,50103]
Trigger1 = Enemy(Var(57)),StateNo = 5040
Trigger2 = Helper(60000),Var(5) < 4





;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;MoveContact
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, ジャンプ]
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
Trigger1 = StateNo = 250

[State -1, Darkness Illusion]
Type = ChangeState
Value = 3500
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 3000
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = (StateNo = [200,699]) || (StateNo = [1000,2999])
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
Trigger1 = StateNo = 215
Trigger2 = StateNo = 220
Trigger2 = AnimElem = 9, > 0
Trigger3 = StateNo = 225
Trigger4 = StateNo = 420
Trigger5 = StateNo = 620

[State -1, Xファクター]
Type = ChangeState
Value = 900
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = !(Var(10) & 512)
TriggerAll = (Var(40) & 256) || (PalNo = [11,12])
TriggerAll = (Floor(1000 * Life / LifeMax) < 400) || (PalNo = [11,12])
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = (Enemy(Var(57)),StateNo != [120,159]) || (PalNo = [11,12])
Trigger1 = Power >= 1000
Trigger1 = (Var(40) & 8192)
Trigger1 = StateNo = 3100 || StateNo = 1900
Trigger1 = (Time != [10,80]) || (StateNo = 1900)
Trigger1 = AnimElem = 8, > 0
Trigger2 = Power >= 3000
Trigger2 = (Var(40) & 131072)
Trigger2 = StateNo = 3100 || StateNo = 1900
Trigger2 = (Time != [10,80]) || (StateNo = 1900)
Trigger2 = AnimElem = 8, > 0
Trigger3 = StateNo = 1001
Trigger3 = AnimElem = 6, > 0
Trigger3 = Enemy(Var(57)),StateNo != [120,159]
Trigger3 = Enemy(Var(57)),StateNo = 5000 || Enemy(Var(57)),StateNo = 5010 || Enemy(Var(57)),StateNo = 5020 || Enemy(Var(57)),StateNo = 5070 || Enemy(Var(57)),StateNo = 5072 || Enemy(Var(57)),HitShakeOver = 0
Trigger4 = StateNo = 1050
Trigger4 = AnimElem = 6, > 0
Trigger4 = Enemy(Var(57)),StateNo != [120,159]
Trigger4 = Enemy(Var(57)),StateNo = 5000 || Enemy(Var(57)),StateNo = 5010 || Enemy(Var(57)),StateNo = 5020 || Enemy(Var(57)),StateNo = 5070 || Enemy(Var(57)),StateNo = 5072 || Enemy(Var(57)),HitShakeOver = 0
Trigger5 = P2BodyDist X >= 180
Trigger5 = (StateNo = [120,159]) || (StateNo = [200,699]) || (StateNo = [1000,2999])
Trigger5 = Enemy(Var(57)),StateNo = 5000 || Enemy(Var(57)),StateNo = 5010 || Enemy(Var(57)),StateNo = 5020 || Enemy(Var(57)),StateNo = 5070 || Enemy(Var(57)),StateNo = 5072 || Enemy(Var(57)),HitShakeOver = 0
Trigger5 = (Var(40) & 256) && (Var(40) & 512)
Trigger5 = Enemy(Var(57)),StateNo != [120,159]

[State -1, スペシャルアタック];空中相手
Type = ChangeState
Value = 250
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
Trigger1 = StateNo = 215
Trigger2 = StateNo = 220
Trigger2 = AnimElem = 9, > 0
Trigger3 = StateNo = 420

[State -1, スペシャルアタック]
Type = ChangeState
Value = 250
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
Trigger1 = StateNo = 215
Trigger2 = FVar(3) <= 0.7
Trigger2 = StateNo = 220
Trigger2 = AnimElem = 9, > 0

[State -1, Deep Crescendo];空中相手
Type = ChangeState
Value = 225
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit = 1
TriggerAll = (Random + GameTime) % 3 = 0
Trigger1 = StateNo = 220
Trigger1 = AnimElem = 9, > 0
Trigger2 = StateNo = 420

[State -1, Deep Crescendo]
Type = ChangeState
Value = 225
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit = 1
TriggerAll = (Random + GameTime) % 3 = 0
Trigger1 = FVar(3) <= 0.7
Trigger1 = StateNo = 220
Trigger1 = AnimElem = 9, > 0
Trigger2 = StateNo = 420

[State -1, しゃがみ弱攻撃]
Type = ChangeState
Value = 400
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2BodyDist X <= 25
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveGuarded
Trigger1 = StateNo = 200
Trigger1 = AnimElem = 4, > 0
Trigger2 = StateNo = 400
Trigger2 = AnimElem = 5, > 0

[State -1, しゃがみ中攻撃]
Type = ChangeState
Value = 410
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 400

[State -1, 立ち中攻撃]
Type = ChangeState
Value = 210
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2BodyDist Y >= -60
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 200
Trigger2 = StateNo = 400

[State -1, 立ち強攻撃]
Type = ChangeState
Value = 220
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2BodyDist Y >= -60
TriggerAll = MoveContact
Trigger1 = StateNo = 210
Trigger2 = StateNo = 410

[State -1, しゃがみ強攻撃]
Type = ChangeState
Value = 420
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = MoveContact
Trigger1 = StateNo = 210
Trigger2 = StateNo = 410

[State -1, 空中中攻撃];エリアル用
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 600
Trigger2 = StateNo = 610
Trigger2 = PrevStateNo != StateNo
Trigger2 = PrevStateNo != 600
Trigger2 = Vel Y < -1
Trigger2 = FVar(4) > 0.60
Trigger2 = !(Var(40) & 64)
Trigger2 = !(Var(40) & 128)

[State -1, 空中強攻撃];エリアル用
Type = ChangeState
Value = 620
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 610

[State -1, 空中スペシャルアタック];エリアル用
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(10) & 1024)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 620

[State -1, 空中スペシャルアタック]
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 1024)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 610
Trigger2 = StateNo = 620

[State -1, 空中強攻撃]
Type = ChangeState
Value = 620
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 610
Trigger1 = P2BodyDist Y >= 30
Trigger1 = Vel Y >= 2

[State -1, 空中中攻撃]
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 128)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 600
Trigger2 = 0;StateNo = 610
Trigger2 = PrevStateNo != StateNo

[State -1, 空中弱攻撃]
Type = ChangeState
Value = 600
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
Trigger1 = StateNo = 600
Trigger1 = PrevStateNo != StateNo

[State -1, 飛行]
Type = ChangeState
Value = IfElse(Var(23) <= 0 && Var(24) < 1,500,502)
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = (StateNo = [200,699]) || (StateNo = [1000,2999])
TriggerAll = StateNo != [500,509]
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = (Var(23) <= 0 && Var(24) < 1) || (StateNo != 1101)
TriggerAll = MoveContact
TriggerAll = MoveGuarded = 1
TriggerAll = ((Random + GameTime) % 3 < 1) || (Var(43) < 120)
Trigger1 = StateNo = 215
Trigger2 = StateNo = 220
Trigger2 = AnimElem = 9, > 0
Trigger3 = StateNo = 225
Trigger4 = StateNo = 420

[State -1, Vector Drain : L, Vector Drain : M, Vector Drain : H]
Type = ChangeState
Value = IfElse(P2BodyDist X <= 10,1220,IfElse(P2BodyDist X <= 25,1210,1200))
TriggerAll = PalNo = [9,12]
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A || Enemy(Var(57)),Pos Y >= 0 || Enemy(Var(57)),Vel Y >= 0
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = StateNo = [200,699]
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2BodyDist Y >= -30
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveGuarded = 1
Trigger1 = StateNo = 215
Trigger2 = StateNo = 220
Trigger2 = AnimElem = 9, > 0
Trigger3 = StateNo = 225
Trigger4 = StateNo = 420

[State -1, Shadow Blade : M, Shadow Blade : H]
Type = ChangeState
Value = IfElse(Random < 500,1110,1120)
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = StateNo = [200,699]
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
TriggerAll = (Random + GameTime) % 4 < 1
Trigger1 = Power < 3000
Trigger1 = StateNo = 620

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = (StateNo = [200,699]) || (StateNo = [1000,2999])
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),StateNo = [120,159]
Trigger1 = StateNo = 1001
Trigger1 = AnimElem = 6, > 0
Trigger2 = StateNo = 1050
Trigger2 = AnimElem = 6, > 0

[State -1, Finishing Shower]
Type = ChangeState
Value = 3000
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = (StateNo = [200,699]) || (StateNo = [1000,2999])
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
Trigger1 = StateNo = 1101
Trigger1 = PrevStateNo = 1110
Trigger1 = Vel Y > -7
Trigger1 = Var(5) >= 3 || AnimElemTime(5) >= 0
Trigger2 = StateNo = 1101
Trigger2 = PrevStateNo = 1120
Trigger2 = Vel Y > -9
Trigger2 = Var(5) >= 5 || AnimElemTime(5) >= 0

[State -1, Xファクター]
Type = ChangeState
Value = 900
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = !(Var(10) & 512)
TriggerAll = (Var(40) & 256) || (PalNo = [11,12])
TriggerAll = (Floor(1000 * Life / LifeMax) < 150) || (PalNo = [11,12])
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || PalNo = [11,12]
TriggerAll = Floor(1000 * Life / LifeMax) < 900 || PalNo = [11,12]
TriggerAll = Floor(1000 * Life / LifeMax) < 667 || (Var(40) & 256) || (Var(40) & 512) || PalNo = [11,12]
TriggerAll = P2BodyDist X = [-160,160]
TriggerAll = P2BodyDist Y >= -160
Trigger1 = StateType != A
Trigger1 = Enemy(Var(57)),StateType != A
Trigger1 = P2BodyDist X <= 35
Trigger1 = P2BodyDist Y >= -40
Trigger1 = P2Dist X > 0
Trigger1 = Enemy(Var(57)),AnimTime = -5
Trigger1 = StateNo = [150,159]
Trigger1 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life > 260 || (Var(40) & 512) || PalNo = [11,12]
Trigger1 = Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life > 400 || (Var(40) & 256) || (Var(40) & 512) || PalNo = [11,12]
Trigger2 = StateNo = 3000
Trigger2 = Time != [18,88]
Trigger2 = Time >= 80
Trigger2 = (Var(40) & 256) || ((Var(40) & 512) && Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= 333)
Trigger2 = Floor(1000 * Life / LifeMax) < 333 || PalNo = [11,12]
Trigger3 = StateNo = 3100 || StateNo = 1900
Trigger3 = (Time != [10,80]) || (StateNo = 1900)
Trigger3 = AnimElem = 8, > 0
Trigger3 = P2BodyDist X <= 60
Trigger3 = P2BodyDist Y >= -80
Trigger4 = StateNo = 3200
Trigger4 = Time != [10,80]
Trigger4 = Time >= 80
Trigger4 = PalNo = [11,12]
Trigger5 = StateNo = 3500
Trigger5 = Time != [16,86]
Trigger5 = Time >= 120
Trigger5 = InGuardDist
Trigger5 = (Var(40) & 256) || ((Var(40) & 512) && Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= 333)
Trigger5 = Floor(1000 * Life / LifeMax) < 333 || PalNo = [11,12]
Trigger6 = StateNo = [3504,3505]
Trigger6 = Time >= 10

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = L
TriggerAll = Enemy(Var(57)),MoveType = H
TriggerAll = (StateNo = [200,699]) || (StateNo = [1000,2999])
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = (Enemy(Var(57)),StateNo = [50100,50103]) || (Enemy(Var(57)),StateNo = [50300,50303]) || (Enemy(Var(57)),StateNo = [55100,55102])
TriggerAll = Var(26) = 1
TriggerAll = Enemy(Var(57)),StateNo != 55102 || Enemy(Var(57)),Time < 15
Trigger1 = StateNo = 1001
Trigger1 = AnimElem = 6, > 0
Trigger2 = StateNo = 1050
Trigger2 = AnimElem = 6, > 0

[State -1, 飛行]
Type = ChangeState
Value = IfElse(Var(23) <= 0 && Var(24) < 1,500,502)
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
;TriggerAll = Enemy(Var(57)),StateType != L
;TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = (StateNo = [200,699]) || (StateNo = [1000,2999])
TriggerAll = StateNo != [500,509]
TriggerAll = StateNo != 250 && StateNo != 650
TriggerAll = (Var(23) <= 0 && Var(24) < 1) || (StateNo != 1101)
Trigger1 = StateNo = 1001
Trigger1 = AnimElem = 6, > 0
Trigger2 = StateNo = 1050
Trigger2 = AnimElem = 6, > 0
Trigger3 = StateNo = 1101
Trigger3 = PrevStateNo = 1100
Trigger3 = Power < 1000 || MoveGuarded
Trigger4 = StateNo = 1101
Trigger4 = PrevStateNo = 1110
Trigger4 = MoveContact
Trigger4 = (Var(5) >= 3 && Power < 1000) || MoveGuarded
Trigger4 = AnimElemTime(4) >= 0
Trigger5 = StateNo = 1101
Trigger5 = PrevStateNo = 1120
Trigger5 = MoveContact
Trigger5 = (Var(5) >= 5 && Power < 1000) || MoveGuarded
Trigger5 = AnimElemTime(4) >= 0

[State -1, しゃがみ弱攻撃];特殊ガード対応
Type = ChangeState
Value = 400
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType = I || MoveGuarded
TriggerAll = P2BodyDist X <= 25
TriggerAll = P2Dist X > 0
Trigger1 = StateNo = 200
Trigger1 = AnimElem = 4, > 0
Trigger2 = StateNo = 400
Trigger2 = AnimElem = 5, > 0

[State -1, ジャンプ];特殊ガード対応
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0 || FVar(39) = 1
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500) || (FVar(39) = 1)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = P2Dist X > 0
TriggerAll = MoveContact
TriggerAll = MoveHit
Trigger1 = StateNo = 250


;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;EnemyNear,MoveType != H
;EnemyNear,MoveType = A || EnemyNear,StateNo < 200
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, Vector Drain : L, Vector Drain : M, Vector Drain : H]
Type = ChangeState
Value = IfElse(P2BodyDist X <= 10,1220,IfElse(P2BodyDist X <= 25,1210,1200))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1201) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1201) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1201) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1201) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1201) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1201) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1201) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1201) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1201) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1201) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = (Enemy(Var(57)),StateNo != [150,159]) || (PalNo = [7,12])
TriggerAll = (Enemy(Var(57)),StateNo != [30,49]) || (PalNo = [7,12])
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2Dist X > 0
Trigger1 = (Random + GameTime) % 2 = 0

[State -1, 投げ]
Type = ChangeState
Value = 800
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 800) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 800) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 800) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 800) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 800) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 800) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 800) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 800) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 800) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 800) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
TriggerAll = Enemy(Var(57)),StateNo != [30,49]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 10
TriggerAll = P2Dist X > 0
Trigger1 = (Random + GameTime) % 2 = 0

[State -1, 空中投げ]
Type = ChangeState
Value = 805
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 805) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 805) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 805) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 805) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 805) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 805) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 805) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 805) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 805) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 805) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Enemy(Var(57)),StateNo != [150,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 10
TriggerAll = P2BodyDist Y = [-60,60]
TriggerAll = P2Dist X > 0
Trigger1 = (Random + GameTime) % 2 = 0

[State -1, 立ち弱攻撃]
Type = ChangeState
Value = 200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 200) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 200) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 200) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 200) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 200) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 200) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 200) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 200) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 200) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 200) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 35
TriggerAll = P2Dist X > 0
Trigger1 = 1

[State -1, しゃがみ弱攻撃]
Type = ChangeState
Value = 400
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 400) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 400) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 400) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 400) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 400) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 400) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 400) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 400) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 400) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 400) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 25
TriggerAll = P2Dist X > 0
Trigger1 = (Random + GameTime) % 2 = 0

[State -1, 立ち中攻撃]
Type = ChangeState
Value = 210
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 210) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 210) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 210) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 210) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 210) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 210) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 210) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 210) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 210) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 210) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
Trigger1 = 1

[State -1, 立ち強攻撃]
Type = ChangeState
Value = 220
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 220) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 220) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 220) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 220) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 220) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 220) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 220) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 220) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 220) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 220) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 55
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, Deep Crescendo]
Type = ChangeState
Value = 225
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 225) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 225) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 225) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 225) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 225) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 225) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 225) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 225) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 225) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 225) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 75
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 = 0
Trigger1 = 1

[State -1, しゃがみ強攻撃]
Type = ChangeState
Value = 420
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 420) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 420) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 420) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 420) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 420) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 420) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 420) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 420) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 420) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 420) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 65
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, しゃがみ中攻撃]
Type = ChangeState
Value = 410
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 410) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 410) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 410) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 410) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 410) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 410) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 410) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 410) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 410) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 410) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),StateNo = [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [120,159]
TriggerAll = Time >= 30 || Enemy(Var(57)),Time >= 30 || PrevStateNo = 100 || Enemy(Var(57)),PrevStateNo != [5000,5299]
TriggerAll = P2BodyDist X <= 45
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, スペシャルアタック]
Type = Null;ChangeState
Value = 250
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) <= 6) && (Var(50) <= (7 - Var(58)) * 133 && (Random + GameTime) % 1000 <= 133)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 250) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 250) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 250) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 250) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 250) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 250) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 250) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 250) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 250) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 250) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 50
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, Astral Vision]
Type = ChangeState
Value = 3200
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 3200) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 3200) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 3200) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 3200) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 3200) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 3200) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 3200) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 3200) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 3200) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 3200) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000
TriggerAll = Var(22) <= 0
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 200
TriggerAll = Enemy(Var(57)),NumProj = 0
TriggerAll = PlayerIDExist(Var(48)) = 0
TriggerAll = P2Dist X > 0
TriggerAll = Enemy(Var(57)),Vel X <= 0
Trigger1 = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger2 = Power >= 4000

[State -1, Shadow Servant]
Type = ChangeState
Value = 3100
TriggerAll = PalNo = [9,12]
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1900) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1900) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1900) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1900) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1900) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1900) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1900) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1900) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1900) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1900) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Power >= 1000 || PalNo = [9,12]
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2BodyDist X = [80,240]
TriggerAll = P2BodyDist Y >= -80
TriggerAll = P2Dist X > 0
Trigger1 = ((Random + GameTime) % 2 = 0) || (Time >= 30)

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain]
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != [1001,1050]) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != [1001,1050]) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != [1001,1050]) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != [1001,1050]) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 80
TriggerAll = P2Dist X > 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger1 = 1

[State -1, Soul Fist : H]
Type = ChangeState
Value = 1020
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1001) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1001) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1001) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1001) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1001) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1001) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1001) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1001) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1001) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1001) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Var(29) < 3
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 80
TriggerAll = P2Dist X > 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
Trigger1 = Enemy(Var(57)),StateType = A
Trigger2 = Enemy(Var(57)),Anim = 40
Trigger3 = Enemy(Var(57)),StateNo = [30,49]
Trigger4 = (Random + GameTime) % 10 = 0

[State -1, Soul Fist : L, Soul Fist : M, Soul Drain];空中
Type = ChangeState
Value = IfElse(Random < 800,1000,IfElse(Random < 800,1010,1050))
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != [1001,1050]) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != [1001,1050]) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != [1001,1050]) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != [1001,1050]) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != [1001,1050]) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 30 || P2Dist X < 0
TriggerAll = ((Random + GameTime) % 3 < 2) || (Time >= 30)
TriggerAll = Pos Y >= -180
Trigger1 = Pos Y <= -80
Trigger2 = Enemy(Var(57)),StateType != A

[State -1, Soul Fist : H];空中
Type = ChangeState
Value = 1020
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 1001) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 1001) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 1001) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 1001) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 1001) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 1001) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 1001) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 1001) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 1001) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 1001) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2BodyDist X >= 60 || P2Dist X < 0
TriggerAll = ((Random + GameTime) % 2 = 0) || (Time >= 30)
TriggerAll = Pos Y >= -100
Trigger1 = Enemy(Var(57)),StateType = A
Trigger2 = Enemy(Var(57)),Anim = 40
Trigger3 = Enemy(Var(57)),StateNo = [30,49]
Trigger4 = (Random + GameTime) % 6 = 0
Trigger5 = Pos Y >= -60

[State -1, 空中弱攻撃]
Type = Null;ChangeState
Value = 600
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 600) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 600) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 600) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 600) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 600) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 600) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 600) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 600) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 600) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 600) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 < 2
TriggerAll = 1 || Var(44) := 4
TriggerAll = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,40]
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-30,-1]
TriggerAll = Vel Y > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, 空中弱攻撃];空中相手
Type = ChangeState
Value = 600
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 600) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 600) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 600) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 600) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 600) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 600) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 600) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 600) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 600) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 600) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 < 2
TriggerAll = 1 || Var(44) := 4
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,40]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-50,50]
Trigger2 = P2BodyDist X = [-40,20]
Trigger2 = P2BodyDist Y = [-50,50]

[State -1, 空中中攻撃]
Type = Null;ChangeState
Value = 610
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 610) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 610) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 610) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 610) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 610) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 610) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 610) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 610) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 610) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 610) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 < 2
TriggerAll = 1 || Var(44) := 7
TriggerAll = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,35]
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-30,-1]
TriggerAll = Vel Y > 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = 1

[State -1, 空中中攻撃];空中相手
Type = ChangeState
Value = 610
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 610) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 610) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 610) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 610) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 610) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 610) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 610) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 610) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 610) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 610) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 3 < 2
TriggerAll = 1 || Var(44) := 7
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
TriggerAll = (Random + GameTime) % 2 = 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-40,35]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-50,50]
Trigger2 = P2BodyDist X = [-40,35]
Trigger2 = P2BodyDist Y = [-50,60]

[State -1, 空中強攻撃]
Type = Null;ChangeState
Value = 620
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 620) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 620) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 620) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 620) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 620) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 620) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 620) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 620) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 620) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 620) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = (Random + GameTime) % 3 < 2
TriggerAll = 1 || Var(44) := 10
Trigger1 = P2Dist X > 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,45]
Trigger1 = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-80,-1]
Trigger1 = Vel Y > 0

[State -1, 空中強攻撃];空中相手
Type = ChangeState
Value = 620
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 620) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 620) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 620) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 620) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 620) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 620) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 620) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 620) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 620) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 620) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = Vel Y >= 0
TriggerAll = (Random + GameTime) % 3 < 2
TriggerAll = 1 || Var(44) := 10
TriggerAll = 1 || Var(46) := Var(44) - Var(45) - (Var(45) = 0) * IfElse((Var(40) & 2),1,0)
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 < 0
Trigger1 = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,45]
Trigger1 = Enemy(Var(57)),Pos Y + (Enemy(Var(57)),Vel Y * Var(46)) + (FVar(20) * Var(46) * (Var(46) - 1) / 2) - Pos Y - (Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * (Var(44) - 1)) = [-50,50]
Trigger2 = P2BodyDist X = [-50,45]
Trigger2 = P2BodyDist Y = [-50,50]

[State -1, 空中スペシャルアタック]
Type = ChangeState
Value = 650
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = (Var(53) - Var(53) / 100000 * 100000 != 650) || (Var(53) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(54) - Var(54) / 100000 * 100000 != 650) || (Var(54) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(55) - Var(55) / 100000 * 100000 != 650) || (Var(55) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Var(56) - Var(56) / 100000 * 100000 != 650) || (Var(56) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(13) - Helper(60000),Var(13) / 100000 * 100000 != 650) || (Helper(60000),Var(13) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(14) - Helper(60000),Var(14) / 100000 * 100000 != 650) || (Helper(60000),Var(14) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(15) - Helper(60000),Var(15) / 100000 * 100000 != 650) || (Helper(60000),Var(15) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(16) - Helper(60000),Var(16) / 100000 * 100000 != 650) || (Helper(60000),Var(16) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(17) - Helper(60000),Var(17) / 100000 * 100000 != 650) || (Helper(60000),Var(17) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = (Helper(60000),Var(18) - Helper(60000),Var(18) / 100000 * 100000 != 650) || (Helper(60000),Var(18) / 100000 != Enemy(Var(57)),StateNo)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = !InGuardDist
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = 1 || Var(44) := 5
TriggerAll = P2BodyDist X - Vel X * Var(44) * FVar(21) - Enemy(Var(57)),Vel X * Var(44) * FVar(21) = [-50,40]
TriggerAll = Pos Y + Vel Y * Var(44) + Const(MoveMent.YAccel) * Var(44) * Var(44) / 2 = [-100,-1]
TriggerAll = Vel Y >= -1 || StateNo = [100,119]
Trigger1 = 1

[State -1, Shadow Blade : L]
Type = ChangeState
Value = 1100
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = Var(29) < 3
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType = A
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 39 || (StateNo = [120,149])
TriggerAll = P2BodyDist X <= 30
TriggerAll = P2BodyDist Y >= -85
TriggerAll = P2Dist X > 0
TriggerAll = (Random + GameTime) % 6 = 0
Trigger1 = 1

[State -1, ジャンプ]
Type = ChangeState
Value = 39
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
Trigger1 = P2BodyDist X >= 80
Trigger1 = (Random + GameTime) % 5 < 1
Trigger2 = PalNo = [9,12]
Trigger2 = Power < 4000 && Power < PowerMax
Trigger2 = (Random + GameTime) % 4 < 3

[State -1, Xファクター]
Type = ChangeState
Value = 900
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !(Var(10) & 512)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19 || StateNo = 100 || (StateNo = [120,149])
TriggerAll = P2Dist X > 0
TriggerAll = Floor(1000 * Life / LifeMax) < 100
TriggerAll = (Var(40) & 256) || PalNo = [11,12]
TriggerAll = (Enemy(Var(57)),Const(Data.Defence) * 0.01 * Enemy(Var(57)),Life <= 500) || (Var(40) & 256)
Trigger1 = P2BodyDist X >= 180
Trigger1 = Enemy(Var(57)),Time >= 80




;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/
;
;ガード
;地上移動
;
;__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/__/

[State -1, ガード]
Type = ChangeState
Value = 120
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = Var(35) > 0
TriggerAll = (Var(35) >= 10) || (Var(50) <= Var(35) * 100 && (Random + GameTime) % 1000 <= Var(35) * 100)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != 110
TriggerAll = StateNo != 115
TriggerAll = StateNo != [120,149]
TriggerAll = StateNo != [500,501]
;TriggerAll = !(Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT)
TriggerAll = NumHelper(66666)
Trigger1 = InGuardDist
Trigger2 = StateType != A
Trigger2 = (P2MoveType = A && (P2Dist X <= 0 || Facing = Enemy(Var(57)),Facing)) || Helper(66666),Var(54)
Trigger3 = P2MoveType = A
Trigger3 = Facing * Enemy(Var(57)),Facing * ((Enemy(Var(57)),Pos X - Pos X) * Facing) = [0,30]

[State -1, ガード(予備)]
Type = ChangeState
Value = 120
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = Var(35) > 0
TriggerAll = (Var(35) >= 10) || (Var(50) <= Var(35) * 100 && (Random + GameTime) % 1000 <= Var(35) * 100)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 3
TriggerAll = Ctrl || StateNo = 0 || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != 110
TriggerAll = StateNo != 115
TriggerAll = StateNo != [120,149]
TriggerAll = PrevStateNo != [120,149]
TriggerAll = StateNo != [500,501]
;TriggerAll = !(Enemy(Var(57)),HitDefAttr = SCA,NT,ST,HT)
TriggerAll = NumHelper(66666)
TriggerAll = Time < 50
Trigger1 = InGuardDist
Trigger2 = StateType != A
Trigger2 = (P2MoveType = A && (P2Dist X <= 0 || Facing = Enemy(Var(57)),Facing)) || Helper(66666),Var(54)
Trigger3 = P2MoveType = A
Trigger3 = Facing * Enemy(Var(57)),Facing * ((Enemy(Var(57)),Pos X - Pos X) * Facing) = [0,30]

[State -1, バックステップ]
Type = ChangeState
Value = 105
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
Trigger1 = P2BodyDist X <= 100

[State -1, ダッシュ]
Type = ChangeState
Value = 100
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 19
TriggerAll = StateNo != 100
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12 || StateNo = 18 || StateNo = 19
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = Var(22) <= 0
Trigger1 = P2BodyDist X >= 180

[State -1, 空中バックダッシュ]
Type = ChangeState
Value = 115
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Var(12) < 1 || Var(23) > 0
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = Var(42) >= 80
TriggerAll = P2Dist X > 0
Trigger1 = P2BodyDist X <= 100
Trigger2 = Pos Y <= -90
Trigger2 = P2BodyDist X <= 120
Trigger3 = Var(23) > 0
Trigger3 = P2BodyDist X <= 160

[State -1, 空中ダッシュ]
Type = ChangeState
Value = 110
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = !(Var(10) & 65536);ジャギ(良くできた弟～!!)フラグOFFの場合
TriggerAll = Var(12) < 1 || Var(23) > 0
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType = A
TriggerAll = Pos Y <= -Const(Movement.AirJump.Height)
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || (StateNo = [120,149])
TriggerAll = FrontEdgeBodyDist > 10
Trigger1 = Var(23) <= 0
Trigger1 = P2BodyDist X >= 140
Trigger1 = Pos Y >= -90
Trigger2 = Var(23) > 0
Trigger2 = P2BodyDist X >= 180
Trigger3 = P2BodyDist X <= 40 || P2Dist X <= 0

[State -1, 前進]
Type = ChangeState
Value = 18
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 18
TriggerAll = StateNo != 19
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12
TriggerAll = FrontEdgeBodyDist > 10
TriggerAll = P2Dist X > 0
TriggerAll = P2BodyDist X >= 180
TriggerAll = (Random + GameTime) % 3 = 0
Trigger1 = Time % 10 = Time > 0

[State -1, 後退]
Type = ChangeState
Value = 19
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateNo != 18
TriggerAll = StateNo != 19
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Enemy(Var(57)),MoveType = A || Enemy(Var(57)),StateNo < 200
TriggerAll = Ctrl || StateNo = 9 || StateNo = 11 || StateNo = 12
TriggerAll = Var(42) >= 120
TriggerAll = BackEdgeBodyDist > 10
TriggerAll = Enemy(Var(57)),PrevStateNo != [120,159]
Trigger1 = P2BodyDist X <= 100

[State -1, しゃがみ]
Type = ChangeState
Value = 9
Ctrl = 0
TriggerAll = Var(59) > 0
TriggerAll = (Var(58) >= 10) || (Var(50) <= Var(58) * 100 && (Random + GameTime) % 1000 <= 500)
TriggerAll = NumHelper(60000)
TriggerAll = NumHelper(66666)
TriggerAll = !IsHelper
TriggerAll = Alive
TriggerAll = RoundState = 2
TriggerAll = StateType != A
TriggerAll = !InGuardDist
TriggerAll = !Helper(66666),Var(54)
TriggerAll = StateType != A
TriggerAll = StateNo != 9
TriggerAll = StateNo != 11
TriggerAll = StateNo != 12
TriggerAll = StateNo != 18
TriggerAll = StateNo != 19
TriggerAll = StateNo != [120,149]
TriggerAll = Enemy(Var(57)),Alive
TriggerAll = Enemy(Var(57)),Life
TriggerAll = Enemy(Var(57)),StateType != A
TriggerAll = Enemy(Var(57)),StateType != L
TriggerAll = Enemy(Var(57)),MoveType != H
TriggerAll = Ctrl
Trigger1 = 1


































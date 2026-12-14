
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット１　開始
;--------------------------------------------------
[StateDef 10300]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10300
SprPriority = 1

;--------------------諸数値初期化
[State 10300, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 5

;--------------------次へ
[State 10300, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10301

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット１　弾射出
;--------------------------------------------------
[StateDef 10301]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10301
SprPriority = 1

;--------------------諸数値変化
[State 10301, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10301, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
Value = S10200, 0
Channel = 2

[State 10301, Helper]
Type = Helper
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 55,-61
ID = 16000
StateNo = 16000
Name = "StandPShot-1"

;--------------------霊力制御
[State 10301, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 40
Value = -20

[State 10301, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 42
Value = 60

;--------------------再射撃
[State 10301, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holda"
Value = 10301

;--------------------次へ
[State 10301, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10302

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット１＆２　終了
;--------------------------------------------------
[StateDef 10302]
Type = S
MoveType= I
Physics = S
Ctrl = 0
Anim = 10302
SprPriority = 1

;--------------------終了
[State 10302, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット２　開始
;--------------------------------------------------
[StateDef 10305]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10305
SprPriority = 1

;--------------------諸数値初期化
[State 10305, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 5

;--------------------次へ
[State 10305, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10306

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち拳ショット２　弾射出
;--------------------------------------------------
[StateDef 10306]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10306
SprPriority = 1

;--------------------諸数値変化
[State 10306, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10306, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
Value = S10200, 0
Channel = 2

[State 10306, Helper]
Type = Helper
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 53,-91
ID = 16000
StateNo = 16001
Name = "StandPShot-2"

;--------------------霊力制御
[State 10306, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 40
Value = -20

[State 10306, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 42
Value = 60

;--------------------再射撃
[State 10306, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holda"
Value = 10306

;--------------------次へ
[State 10306, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10302

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち蹴ショット　開始
;--------------------------------------------------
[StateDef 10310]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10300
SprPriority = 1

;--------------------諸数値初期化
[State 10310, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 4

;--------------------次へ
[State 10310, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10311

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち蹴ショット　弾射出
;--------------------------------------------------
[StateDef 10311]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10301
SprPriority = 1

;--------------------諸数値変化
[State 10311, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10311, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
Value = S10200, 0
Channel = 2

[State 10311, Helper]
Type = Helper
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 50,-60
ID = 16010
StateNo = 16010
Name = "StandKShot"

;--------------------霊力制御
[State 10311, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 40
Value = -25

[State 10311, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 42
Value = 60

;--------------------再射撃
[State 10311, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holdb"
Value = 10311

;--------------------次へ
[State 10311, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10312

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち蹴ショット　終了
;--------------------------------------------------
[StateDef 10312]
Type = S
MoveType= I
Physics = S
Ctrl = 0
Anim = 10302
SprPriority = 1

;--------------------終了
[State 10312, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃１　開始
;--------------------------------------------------
[StateDef 10320]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10320
SprPriority = 1

;--------------------諸数値初期化
[State 10320, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 3

;--------------------次へ
[State 10320, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10321

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃１　弾射出
;--------------------------------------------------
[StateDef 10321]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10301
SprPriority = 1

;--------------------諸数値変化
[State 10321, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10321, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = S10200, 0
Channel = 2

[State 10321, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 55,-61
ID = 16020
StateNo = 16020
Name = "StandSShot-1"

[State 10321, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 55,-61
ID = 16020
StateNo = 16021
Name = "StandSShot-1"

[State 10321, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 55,-61
ID = 16020
StateNo = 16022
Name = "StandSShot-1"

[State 10321, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 55,-61
ID = 16020
StateNo = 16023
Name = "StandSShot-1"

[State 10321, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 55,-61
ID = 16020
StateNo = 16024
Name = "StandSShot-1"

;--------------------霊力制御
[State 10321, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 40
Value = -(IfElse(PrevStateNo=StateNo, 25, 100))

[State 10321, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 42
Value = 60

;--------------------再射撃
[State 10321, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holdc"
Value = 10321

;--------------------次へ
[State 10321, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10322

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃１　終了
;--------------------------------------------------
[StateDef 10322]
Type = S
MoveType= I
Physics = S
Ctrl = 0
Anim = 10302
SprPriority = 1

;--------------------終了
[State 10322, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 0
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃２　開始
;--------------------------------------------------
[StateDef 10325]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10325
SprPriority = 1

;--------------------諸数値初期化
[State 10325, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 3

;--------------------次へ
[State 10325, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10326

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]立ち射撃２　弾射出
;--------------------------------------------------
[StateDef 10326]
Type = S
MoveType= A
Physics = S
Ctrl = 0
Anim = 10306
SprPriority = 1

;--------------------諸数値変化
[State 10326, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10326, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = S10200, 0
Channel = 2

[State 10326, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 52,-86
ID = 16020
StateNo = 16020
Name = "StandSShot-2"

[State 10326, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 52,-91
ID = 16020
StateNo = 16021
Name = "StandSShot-2"

[State 10326, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 52,-86
ID = 16020
StateNo = 16022
Name = "StandSShot-2"

[State 10326, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 52,-86
ID = 16020
StateNo = 16023
Name = "StandSShot-2"

[State 10326, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 52,-86
ID = 16020
StateNo = 16024
Name = "StandSShot-2"

;--------------------霊力制御
[State 10326, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 40
Value = -(IfElse(PrevStateNo=StateNo, 25, 100))

[State 10326, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 42
Value = 60

;--------------------再射撃
[State 10326, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holdc"
Value = 10326

;--------------------次へ
[State 10326, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10322

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ拳ショット
;--------------------------------------------------
[StateDef 10500]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10500
SprPriority = 1

;--------------------射撃音
[State 10500, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S10200, 4
Channel = 2

[State 10500, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 10, 0
ID = 16030
StateNo = 16030
Name = "CrouchShot"

;--------------------霊力制御
[State 10500, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -250

[State 10500, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------攻撃状態終了
[State 10500, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 10500, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ蹴ショット
;--------------------------------------------------
[StateDef 10510]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10500
SprPriority = 1

;--------------------射撃音
[State 10510, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S10200, 4
Channel = 2

[State 10510, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 10, 0
ID = 16030
StateNo = 16030
Name = "CrouchShot"

;--------------------霊力制御
[State 10510, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -250

[State 10510, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------攻撃状態終了
[State 10510, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 10510, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]しゃがみ射撃
;--------------------------------------------------
[StateDef 10520]
Type = C
MoveType= A
Physics = C
Ctrl = 0
Anim = 10500
SprPriority = 1

;--------------------射撃音
[State 10520, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 4
Value = S200, 4
Channel = 2

[State 10520, Helper]
Type = Helper
Trigger1 = AnimElem = 4
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 10, 0
ID = 16030
StateNo = 16030
Name = "CrouchShot"

;--------------------霊力制御
[State 10520, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 40
Value = -250

[State 10520, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 4
V = 42
Value = 60

;--------------------攻撃状態終了
[State 10520, StateTypeSet]
Type = StateTypeSet
Trigger1 = AnimElem = 5
MoveType = I

;--------------------終了
[State 10520, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 11
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット１　開始
;--------------------------------------------------
[StateDef 10700]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10700
SprPriority = 1

;--------------------諸数値初期化
[State 10700, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 5

;--------------------速度設定
[State 10700, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.2
Y = 0.2

;--------------------終了
[State 10700, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 52

;--------------------次へ
[State 10700, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10701

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット１　弾射出
;--------------------------------------------------
[StateDef 10701]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10701
SprPriority = 1

;--------------------諸数値変化
[State 10701, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10701, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
Value = S10200, 0
Channel = 2

[State 10701, Helper]
Type = Helper
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 39,-76
ID = 16000
StateNo = 16000
Name = "AirPShot-1"

;--------------------霊力制御
[State 10701, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 40
Value = -20

[State 10701, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 42
Value = 60

;--------------------終了
[State 10701, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 52

;--------------------再射撃
[State 10701, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holda"
Value = 10701

;--------------------次へ
[State 10701, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10702

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット１＆２　終了
;--------------------------------------------------
[StateDef 10702]
Type = A
MoveType= I
Physics = A
Ctrl = 0
Anim = 10702
SprPriority = 1

;--------------------終了
[State 10702, ChangeState]
Type = ChangeState
Trigger1 = AnimElem = 4
Value = 51
Ctrl = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット２　開始
;--------------------------------------------------
[StateDef 10705]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10705
SprPriority = 1

;--------------------諸数値初期化
[State 10705, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 5

;--------------------速度設定
[State 10705, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.2
Y = 0.2

;--------------------終了
[State 10705, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 52

;--------------------次へ
[State 10705, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10706

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中拳ショット２　弾射出
;--------------------------------------------------
[StateDef 10706]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10706
SprPriority = 1

;--------------------諸数値変化
[State 10706, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10706, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
Value = S10200, 0
Channel = 2

[State 10706, Helper]
Type = Helper
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 32,-45
ID = 16000
StateNo = 16002
Name = "AirPShot-2"

;--------------------霊力制御
[State 10706, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 40
Value = -20

[State 10706, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 42
Value = 60

;--------------------終了
[State 10706, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 52

;--------------------再射撃
[State 10706, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holda"
Value = 10706

;--------------------次へ
[State 10706, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10702

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴ショット　開始
;--------------------------------------------------
[StateDef 10710]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10700
SprPriority = 1

;--------------------諸数値初期化
[State 10710, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 4

;--------------------速度設定
[State 10710, VelMul]
Type = VelMul
Trigger1 = Time = 0
X = 0.2
Y = 0.2

;--------------------終了
[State 10710, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 52

;--------------------次へ
[State 10710, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10711

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中蹴ショット　弾射出
;--------------------------------------------------
[StateDef 10711]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10701
SprPriority = 1

;--------------------諸数値変化
[State 10711, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10711, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
Value = S10200, 0
Channel = 2

[State 10711, Helper]
Type = Helper
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 35,-77
ID = 16010
StateNo = 16011
Name = "AirKShot"

;--------------------霊力制御
[State 10711, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 40
Value = -25

[State 10711, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
Trigger2 = AnimElem = 2
V = 42
Value = 60

;--------------------終了
[State 10711, ChangeState]
Type = ChangeState
Trigger1 = Pos Y >= 0
Value = 52

;--------------------再射撃
[State 10711, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holdb"
Value = 10711

;--------------------次へ
[State 10711, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10702

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃１　開始
;--------------------------------------------------
[StateDef 10720]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10720
SprPriority = 1

;--------------------諸数値初期化
[State 10720, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 3

;--------------------速度設定
[State 10720, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 10720, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 10720, PosSet]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0

[State 10720, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = -1.5
Y = -4.0

;--------------------次へ
[State 10720, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10721

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃１　弾射出
;--------------------------------------------------
[StateDef 10721]
Type = A
MoveType= A
Physics = A
Ctrl = 0
Anim = 10701
SprPriority = 1

;--------------------諸数値変化
[State 10721, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10721, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = S10200, 0
Channel = 2

[State 10721, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 39,-76
ID = 16020
StateNo = 16020
Name = "AirSShot-1"

[State 10721, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 39,-76
ID = 16020
StateNo = 16021
Name = "AirSShot-1"

[State 10721, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 39,-76
ID = 16020
StateNo = 16022
Name = "AirSShot-1"

[State 10721, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 39,-76
ID = 16020
StateNo = 16023
Name = "AirSShot-1"

[State 10721, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 39,-76
ID = 16020
StateNo = 16024
Name = "AirSShot-1"

;--------------------霊力制御
[State 10721, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 40
Value = -(IfElse(PrevStateNo=StateNo, 25, 100))

[State 10721, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 42
Value = 60

;--------------------再射撃
[State 10721, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holdc"
Value = 10721

;--------------------次へ
[State 10721, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10702

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃２　開始
;--------------------------------------------------
[StateDef 10725]
Type = A
MoveType= A
Physics = N
Ctrl = 0
Anim = 10725
SprPriority = 1

;--------------------諸数値初期化
[State 10725, VarSet];射撃回数
Type = VarSet
Trigger1 = Time = 0
V = 20
Value = 3

;--------------------速度設定
[State 10725, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = Const(Movement.YAccel)

[State 10725, VelSet]
Type = VelSet
Trigger1 = Pos Y >= 0
X = 0
Y = 0

[State 10725, PosSet]
Type = PosSet
Trigger1 = Pos Y > 0
Y = 0

[State 10725, VelSet]
Type = VelSet
Trigger1 = AnimTime = 0
X = -1.5
Y = -4.0

;--------------------次へ
[State 10725, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10726

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[本体]空中射撃２　弾射出
;--------------------------------------------------
[StateDef 10726]
Type = A
MoveType= A
Physics = A
Ctrl = 0
Anim = 10706
SprPriority = 1

;--------------------諸数値変化
[State 10726, VarAdd];射撃回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 20
Value = -1

;--------------------射撃音
[State 10726, PlaySnd]
Type = PlaySnd
Trigger1 = AnimElem = 1
Value = S10200, 0
Channel = 2

[State 10726, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 32,-35
ID = 16020
StateNo = 16020
Name = "AirSShot-2"

[State 10726, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 32,-35
ID = 16020
StateNo = 16021
Name = "AirSShot-2"

[State 10726, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 32,-35
ID = 16020
StateNo = 16022
Name = "AirSShot-2"

[State 10726, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 32,-35
ID = 16020
StateNo = 16023
Name = "AirSShot-2"

[State 10726, Helper]
Type = Helper
Trigger1 = AnimElem = 1
PauseMoveTime = 0
OwnPal = 1
PosType = P1
Pos = 32,-35
ID = 16020
StateNo = 16024
Name = "AirSShot-2"

;--------------------霊力制御
[State 10726, VarAdd];霊力消費
Type = VarAdd
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 40
Value = -(IfElse(PrevStateNo=StateNo, 25, 100))

[State 10726, VarSet];霊力回復停止時間
Type = VarSet
TriggerAll = Var(46) = 0
Trigger1 = AnimElem = 1
V = 42
Value = 60

;--------------------再射撃
[State 10726, ChangeState]
Type = ChangeState
TriggerAll = Var(20) > 0
Trigger1 = AnimTime = 0
Trigger1 = Command = "holdc"
Value = 10726

;--------------------次へ
[State 10726, ChangeState]
Type = ChangeState
Trigger1 = AnimTime = 0
Value = 10702

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾１　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16000]
Type = A
Movetype= A
Physics = N
Anim = 16000
SprPriority = 9

;--------------------諸数値初期化
[State 16000, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -10, 10

[State 16000, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16000, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16005

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾２　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16001]
Type = A
Movetype= A
Physics = N
Anim = 16000
SprPriority = 9

;--------------------諸数値初期化
[State 16001, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -210, -190

[State 16001, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16001, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16005

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾３　初期設定
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16002]
Type = A
Movetype= A
Physics = N
Anim = 16000
SprPriority = 9

;--------------------諸数値初期化
[State 16002, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 290, 310

[State 16002, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16002, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16005

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾　攻撃
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16005]
Movetype= A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16065, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16005, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16005, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16005, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16005, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16008
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16005, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-9-(EnemyNear,Const(Size.Ground.Front)), 9+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-1, 1-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16005, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-9-(EnemyNear,Const(Size.Ground.Front)), 9+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-1, 1-(EnemyNear,Const(Size.Head.Pos.Y))]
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

[State 16005, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-9-(EnemyNear,Const(Size.Ground.Front)), 9+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-1, 1-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16006

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16005, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Persistent = 0
Attr = A, NP
HitFlag = MAF
GuardFlag = MA
AnimType = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Floor(Parent,FVar(10)*10), 1
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 20
Guard.CtrlTime = 16
Guard.Dist = 50
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -7,-4
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 20
P1SprPriority = 9
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(20*Parent,FVar(10))
Guard.Kill = 0
HitOnce = 1
GetPower = 15, 15
GivePower = 0, 8
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16005, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.98

[State 16005, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 16005, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16005, Helper];ヒットエフェクト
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

[State 16005, Helper];ガードエフェクト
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
[State 16005, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Value = 16008

[State 16005, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16009

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16005, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------速度及び回転の設定
[State 16005, VelSet]
Type = VelSet
Trigger1 = 1
X = 12.5*Cos(Pi*FVar(1)/180)
Y = 12.5*Sin(Pi*FVar(1)/180)

[State 16005, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16005, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾　無力状態
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16006]
Movetype= I

;--------------------復帰
[State 16006, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 16005

;--------------------消滅条件
[State 16006, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------相殺処理
[State 16006, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16006, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6008
IgnoreHitPause = 1

;--------------------速度及び回転の設定
[State 16006, VelSet]
Type = VelSet
Trigger1 = 1
X = 12.5*Cos(Pi*FVar(1)/180)
Y = 12.5*Sin(Pi*FVar(1)/180)

[State 16006, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16006, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾　回転消滅
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16008]
Movetype= I

;--------------------消滅条件
[State 16008, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])

;--------------------速度及び回転の設定
[State 16008, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = -300, -200

[State 16008, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 21
Range = -350, -300

[State 16008, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 22
Range = -250, -150

[State 16008, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0.01*Var(20)
Y = 0.01*Var(21)

[State 16008, VelAdd]
Type = VelAdd
Trigger1 = 1
Y = 0.2

[State 16008, VarAdd]
Type = VarAdd
Trigger1 = 1
FV = 1
Value = 0.1*Var(22)

[State 16008, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16008, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16008, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち拳ショット弾　消滅
;--------------------------------------------------
;各Varについて（St6000～6009独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16009]
Movetype= I

;--------------------消滅条件
[State 16009, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(3) <= 0

;--------------------速度及び回転の設定
[State 16009, VelSet]
Type = VelSet
Trigger1 = 1
X = 12.5*Cos(Pi*FVar(1)/180)
Y = 12.5*Sin(Pi*FVar(1)/180)

[State 16009, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16009, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16009, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度減少
[State 16009, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 16009, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -26

[State 16009, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;--------------------明度
[State 16009, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

[State 16009, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち蹴ショット弾１　初期設定
;--------------------------------------------------
;各Varについて（St6010～6019独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16010]
Type = A
Movetype= A
Physics = N
Anim = 16010
SprPriority = 10

;--------------------諸数値初期化
[State 16010, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -30, 30

[State 16010, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

[State 16010, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16010, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 5.0

[State 16010, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

;--------------------次へ
[State 16010, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16015

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち蹴ショット弾２　初期設定
;--------------------------------------------------
;各Varについて（St6010～6019独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16011]
Type = A
Movetype= A
Physics = N
Anim = 16010
SprPriority = 10

;--------------------諸数値初期化
[State 16011, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = -10, 10

[State 16011, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

[State 16011, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.0

[State 16011, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 6
Value = 5.0

[State 16011, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

;--------------------次へ
[State 16011, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16015

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち蹴ショット弾　攻撃
;--------------------------------------------------
;各Varについて（St6010～6019独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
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
[StateDef 16015]
Movetype= A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16015, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16015, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16015, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16015, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16015, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 6019
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16015, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-7-(EnemyNear,Const(Size.Ground.Front)), 7+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-7, 7-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16015, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-7-(EnemyNear,Const(Size.Ground.Front)), 7+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-7, 7-(EnemyNear,Const(Size.Head.Pos.Y))]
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

[State 16015, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-7-(EnemyNear,Const(Size.Ground.Front)), 7+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-7, 7-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16016

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16015, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Persistent = 0
Attr = A, NP
HitFlag = MAF
GuardFlag = MA
AnimType = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Floor(Parent,FVar(10)*10), 1
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 25
Guard.CtrlTime = 16
Guard.Dist = 40
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -7,-4
AirGuard.Velocity = -3,-3
AirGuard.CtrlTime = 20
P1SprPriority = 10
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(25*Parent,FVar(10))
Guard.Kill = 0
HitOnce = 1
GetPower = 15, 15
GivePower = 0, 8
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16015, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.96

[State 16015, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 16015, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16015, Helper];ヒットエフェクト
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

[State 16015, Helper];ガードエフェクト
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
[State 16015, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16019

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16015, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------相手がいる場合：相手の位置を取得
[State 16015, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 2
Value = P2Dist X

[State 16015, VarSet]
Type = VarSet
Trigger1 = NumEnemy > 0
FV = 3
Value = (P2Dist Y)+(EnemyNear,Const(Size.Mid.Pos.Y))

;--------------------相手がいる場合：相手への角度を計算
[State 16015, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(2)) > Abs(FVar(3))
FV = 4
Value = Atan(FVar(3)/FVar(2))*180/Pi

[State 16015, VarSet]
Type = VarSet
TriggerAll = NumEnemy > 0
Trigger1 = 1000*Abs(FVar(2)) <= Abs(FVar(3))
FV = 4
Value = IfElse(FVar(3)>0, 90, -90)

[State 16015, VarAdd]
Type = VarAdd
TriggerAll = NumEnemy > 0
Trigger1 = FVar(2) < 0
FV = 4
Value = 180

;--------------------相手がいない場合：そのままの角度を保つ
[State 16015, VarSet]
Type = VarSet
Trigger1 = NumEnemy = 0
Trigger2 = NumEnemy = 1
Trigger2 = P2StateNo = 0
Trigger2 = P2Life = 0
FV = 4
Value = FVar(1)

;--------------------角度を-180°～180°内に保つ
[State 16015, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 180
FV = 1
Value = -360

[State 16015, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < -180
FV = 1
Value = 360

[State 16015, VarAdd]
Type = VarAdd
Trigger1 = FVar(4) > 180
FV = 4
Value = -360

[State 16015, VarAdd]
Type = VarAdd
Trigger1 = FVar(4) < -180
FV = 4
Value = 360

;--------------------方向を相手方面へ修正
[State 16015, VarAdd]
Type = VarAdd
TriggerAll = Var(2) < 30
Trigger1 = FVar(4)-FVar(1) >    10
Trigger1 = FVar(4)-FVar(1) <=  180
Trigger2 = FVar(4)-FVar(1) >  -350
Trigger2 = FVar(4)-FVar(1) <  -180
FV = 5
Value = 0.1

[State 16015, VarAdd]
Type = VarAdd
TriggerAll = Var(2) < 30
Trigger1 = FVar(4)-FVar(1) >= -180
Trigger1 = FVar(4)-FVar(1) <=  -10
Trigger2 = FVar(4)-FVar(1) >   180
Trigger2 = FVar(4)-FVar(1) <   350
FV = 5
Value = -0.1

[State 16015, VarAdd]
Type = VarAdd
TriggerAll = FVar(5) <= -0.1
Trigger1 = FVar(4)-FVar(1) = (-10, 10)
Trigger2 = FVar(4)-FVar(1) = (350, 360]
Trigger3 = FVar(4)-FVar(1) = [-360, -350)
FV = 5
Value = 0.1

[State 16015, VarAdd]
Type = VarAdd
TriggerAll = FVar(5) >= 0.1
Trigger1 = FVar(4)-FVar(1) = (-10, 10)
Trigger2 = FVar(4)-FVar(1) = (350, 360]
Trigger3 = FVar(4)-FVar(1) = [-360, -350)
FV = 5
Value = -0.1

[State 16015, VarSet]
Type = VarSet
Trigger1 = FVar(5) > 0.8
FV = 5
Value = 0.8

[State 16015, VarSet]
Type = VarSet
Trigger1 = FVar(5) < -0.8
FV = 5
Value = -0.8

[State 16015, VarAdd]
Type = VarAdd
Trigger1 = NumEnemy > 0
FV = 1
Value = FVar(5)

;--------------------角度を-180°～180°内に保つ
[State 16015, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) > 180
FV = 1
Value = -360

[State 16015, VarAdd]
Type = VarAdd
Trigger1 = FVar(1) < -180
FV = 1
Value = 360

;--------------------速度及び回転の設定
[State 16015, VelSet]
Type = VelSet
Trigger1 = 1
X = FVar(6)*Cos(Pi*FVar(1)/180)
Y = FVar(6)*Sin(Pi*FVar(1)/180)

[State 16015, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16015, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

[State 16015, Trans]
Type = Trans
Trigger1 = 1
Trans = Add
IgnoreHitPause = 1

;--------------------速度上昇
[State 16015, VarAdd] 
Type = VarAdd
Trigger1 = 1
FV = 6
Value = 0.1

;--------------------時間経過
[State 16015, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち蹴ショット弾　無力状態
;--------------------------------------------------
;各Varについて（St6010～6019独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16016]
Movetype= I

;--------------------復帰
[State 16016, ChangeState]
Type = ChangeState
Trigger1 = Time > 1
Value = 16015

;--------------------消滅条件
[State 16016, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------相殺処理
[State 16016, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16016, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16019
IgnoreHitPause = 1

;--------------------速度及び回転の設定
[State 16016, VelSet]
Type = VelSet
Trigger1 = 1
X = FVar(6)*Cos(Pi*FVar(1)/180)
Y = FVar(6)*Sin(Pi*FVar(1)/180)

[State 16016, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16016, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16016, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------速度上昇
[State 16016, VarAdd] 
Type = VarAdd
Trigger1 = 1
FV = 6
Value = 0.1

;--------------------時間経過
[State 16016, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち蹴ショット弾　消滅
;--------------------------------------------------
;各Varについて（St6010～6019独自）
;  Var(1)	初期角度
;  Var(2)	Time
;  Var(3)	明度
;
; FVar(1)	自分の方向
; FVar(2)	相手の相対位置X
; FVar(3)	相手の相対位置Y
; FVar(4)	相手のいる方向
; FVar(5)	角度上昇角
; FVar(6)	速度
;
;------------------------------
[StateDef 16019]
Movetype= I

;--------------------消滅条件
[State 16019, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(3) <= 0

;--------------------速度及び回転の設定
[State 16019, VelSet]
Type = VelSet
Trigger1 = 1
X = FVar(6)*Cos(Pi*FVar(1)/180)
Y = FVar(6)*Sin(Pi*FVar(1)/180)

[State 16019, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 0.5, 0.5

;--------------------透過設定
[State 16019, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16019, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度減少
[State 16019, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 16019, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -26

[State 16019, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;--------------------明度
[State 16019, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

[State 16019, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　初期設定１
;--------------------------------------------------
;各Varについて（St6020～6039独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16020]
Type = A
Movetype= A
Physics = N
Anim = 16020
SprPriority = 9

;--------------------角度設定
[State 16020, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = -100

[State 16020, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10326
V = 1
Value = -300

[State 16020, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10726
V = 1
Value = 400

[State 16020, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 6020, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16025

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　初期設定２
;--------------------------------------------------
;各Varについて（St6020～6039独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16021]
Type = A
Movetype= A
Physics = N
Anim = 16020
SprPriority = 9

;--------------------角度設定
[State 16021, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16021, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10326
V = 1
Value = -400

[State 16021, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10726
V = 1
Value = 500

[State 16021, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16021, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16025

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　初期設定３
;--------------------------------------------------
;各Varについて（St6020～6039独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16022]
Type = A
Movetype= A
Physics = N
Anim = 16020
SprPriority = 9

;--------------------角度設定
[State 16022, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 100

[State 16022, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10326
V = 1
Value = -500

[State 16022, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10726
V = 1
Value = 600

[State 16022, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16022, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16025

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　初期設定４
;--------------------------------------------------
;各Varについて（St6020～6039独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16023]
Type = A
Movetype= A
Physics = N
Anim = 16020
SprPriority = 9

;--------------------角度設定
[State 16023, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = -200

[State 16023, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10326
V = 1
Value = -200

[State 16023, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10726
V = 1
Value = 300

[State 16023, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16023, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16025

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　初期設定５
;--------------------------------------------------
;各Varについて（St6020～6039独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16024]
Type = A
Movetype= A
Physics = N
Anim = 16020
SprPriority = 9

;--------------------角度設定
[State 16024, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 200

[State 16024, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10326
V = 1
Value = -600

[State 16024, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10726
V = 1
Value = 700

[State 16024, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.1*Var(1)

;--------------------次へ
[State 16024, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16025

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　攻撃
;--------------------------------------------------
;各Varについて（St6020～6029独自）
;  Var(1)	初期角度
;  Var(3)	明度
;  Var(20)	グレイズエフェクトランダム
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16025]
Movetype= A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16025, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16025, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16025, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16025, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16025, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16029
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16025, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-6-(EnemyNear,Const(Size.Ground.Front)), 6+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-3, 3-(EnemyNear,Const(Size.Head.Pos.Y))]
V = 19
Value = 1

[State 16025, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-6-(EnemyNear,Const(Size.Ground.Front)), 6+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-3, 3-(EnemyNear,Const(Size.Head.Pos.Y))]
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

[State 16025, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [-6-(EnemyNear,Const(Size.Ground.Front)), 6+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-3, 3-(EnemyNear,Const(Size.Head.Pos.Y))]
Value = 16029

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16025, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Persistent = 0
Attr = A, NP
HitFlag = MAF
GuardFlag = MA
AnimType = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Floor(Parent,FVar(10)*8), 1
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 20
Guard.CtrlTime = 16
Guard.Dist = 50
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = -7,-4
AirGuard.Velocity = -3,-4
AirGuard.CtrlTime = 20
P1SprPriority = 9
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(20*Parent,FVar(10))
Guard.Kill = 0
HitOnce = 1
GetPower = 18, 18
GivePower = 0, 9
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16025, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.98

[State 16025, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
Persistent = 0
IgnoreHitPause = 1
V = 17
Value = 2

[State 16025, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Persistent = 0
IgnoreHitPause = 1
V = 18
Value = 1

[State 16025, Helper];ヒットエフェクト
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

[State 16025, Helper];ガードエフェクト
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
[State 16025, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16029

;========== 共通の処理 ==========

;--------------------消滅条件
[State 16025, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------速度及び回転の設定
[State 16025, VelSet]
Type = VelSet
Trigger1 = 1
X = 5.3*Cos(Pi*FVar(1)/180)
Y = 5.3*Sin(Pi*FVar(1)/180)

[State 16025, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 1.0, 1.0

;--------------------透過設定
[State 16025, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
IgnoreHitPause = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]立ち射撃弾　消滅
;--------------------------------------------------
;各Varについて（St6020～6029独自）
;  Var(1)	初期角度
;  Var(3)	明度
;
; FVar(1)	自分の方向
;
;------------------------------
[StateDef 16029]
Type = A
Movetype= I
Physics = N
SprPriority = 9

;--------------------消滅条件
[State 16029, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Var(3) <= 0

;--------------------速度及び回転の設定
[State 16029, VelSet]
Type = VelSet
Trigger1 = 1
X = 5.3*Cos(Pi*FVar(1)/180)
Y = 5.3*Sin(Pi*FVar(1)/180)

[State 16029, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = -FVar(1)
Scale = 1.0, 1.0

;--------------------透過設定
[State 16029, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16029, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------明度減少
[State 16029, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 16029, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -26

[State 16029, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;--------------------明度
[State 16029, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

[State 16029, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]方陣弾　初期設定
;--------------------------------------------------
;各Varについて（St6030～6039独自）
;  Var(1)	弾タイプ
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット回数
;  Var(5)	次のヒットまで
;
;------------------------------
[StateDef 16030]
Type = C
Movetype= A
Physics = N
Anim = 16030
SprPriority = -10

[State 16030, PosAdd]
Type = PosAdd
Trigger1 = Time = 0
X = -60

;--------------------弾タイプ設定
[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 0

[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10500
V = 1
Value = 3

[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10510
V = 1
Value = 2

[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
Trigger1 = Root,StateNo = 10520
V = 1
Value = 1

[State 16030, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;--------------------Time初期化
[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 0

;--------------------ヒット回数初期化
[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 3

;--------------------ヒットまでの時間初期化
[State 16030, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 5
Value = 0

;--------------------次へ
[State 16030, ChangeState]
Type = ChangeState
Trigger1 = Time = 0
Value = 16035

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]方陣弾　攻撃
;--------------------------------------------------
;各Varについて（St6030～6039独自）
;  Var(1)	弾タイプ
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット回数
;  Var(20)	グレイズエフェクトランダム
;
;------------------------------
[StateDef 16035]
Movetype= A

;========== 共通の処理 ==========

;--------------------エフェクトランダム
[State 16035, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 20
Range = 0, 3

;--------------------グレイズ有効条件
[State 16035, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = (EnemyNear,StateNo) = [100,119]
Trigger2 = (((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = I

;--------------------グレイズ無効条件
[State 16035, StateTypeSet]
Type = StateTypeSet
TriggerAll = NumEnemy > 0
Trigger1 = !((EnemyNear,StateNo) = [100,119])
Trigger1 = !(((EnemyNear,StateNo) = [5210,5219]) && ((EnemyNear,Time) < 14))
MoveType = A

;--------------------相殺処理
[State 16035, HitBy]
Type = HitBy
Trigger1 = 1
Value = SCA, AP
IgnoreHitPause = 1

[State 16035, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA,AA,AP,AT
Stateno = 16036
IgnoreHitPause = 1

;========== グレイズ時の処理 ==========

;--------------------グレイズ処理条件
[State 16035, ParentVarSet]
Type = ParentVarSet
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [5-(EnemyNear,Const(Size.Ground.Front)), 105+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-10, 10-(EnemyNear,Const(Size.Head.Pos.Y))]
Trigger1 = Var(2) >= 20
Trigger1 = Var(4) > 0
Trigger1 = Var(5) = 0
V = 19
Value = 1

[State 16035, Explod];グレイズエフェクト
Type = Explod
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [5-(EnemyNear,Const(Size.Ground.Front)), 105+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-10, 10-(EnemyNear,Const(Size.Head.Pos.Y))]
Trigger1 = Var(2) >= 20
Trigger1 = Var(4) > 0
Trigger1 = Var(5) = 0
Anim = 31600+Var(20)
ID = 31600
Pos = 60, -10
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 10
OnTop = 1
OwnPal = 1

[State 16035, ChangeState]
Type = ChangeState
Trigger1 = MoveType = I
Trigger1 = NumEnemy > 0
Trigger1 = P2Dist X = [5-(EnemyNear,Const(Size.Ground.Front)), 105+(EnemyNear,Const(Size.Ground.Back))]
Trigger1 = P2Dist Y = [-10, 10-(EnemyNear,Const(Size.Head.Pos.Y))]
Trigger1 = Var(2) >= 20
Trigger1 = Var(4) > 0
Trigger1 = Var(5) = 0
Value = 16036

;========== 攻撃時の処理 ==========

;--------------------攻撃設定
[State 16035, HitDef]
Type = HitDef
Trigger1 = Parent,Var(34)
Trigger1 = MoveType = A
Trigger1 = !MoveContact
Trigger1 = Var(2) >= 20
Attr = C, NP
HitFlag = M
GuardFlag = M
AnimType = Midium
Air.AnimType = Back
;Priority = 1, Hit
Damage = Floor(Parent,FVar(10)*25), 3
PauseTime = 0, 0
Ground.Type = High
Ground.SlideTime = 12
Ground.HitTime = 16
Guard.HitTime = 16
Air.HitTime  = 20
Guard.CtrlTime = 16
Guard.Dist = 140
Ground.Velocity = -4, 0
Guard.Velocity = -4
Air.Velocity = 0,-4
AirGuard.Velocity = -1,-4
AirGuard.CtrlTime = 20
P1SprPriority = -10
Fall = 0
Air.Fall = 1
Fall.Recover = 1
Fall.RecoverTime = Ceil(20*Parent,FVar(10))
Guard.Kill = 0
HitOnce = 1
GetPower = 50, 50
GivePower = 0, 25
Ground.CornerPush.VelOff = 0
Air.CornerPush.VelOff = 0
Guard.CornerPush.VelOff = 0
AirGuard.CornerPush.VelOff = 0

;--------------------ヒット後処理
[State 16035, ParentVarSet];ダメージ補正
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
IgnoreHitPause = 1
FV = 10
Value = Parent,FVar(10) * 0.94

[State 16035, ParentVarSet];ヒット音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveHit
IgnoreHitPause = 1
V = 17
Value = 3

[State 16035, ParentVarSet];ガード音
Type = ParentVarSet
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
IgnoreHitPause = 1
V = 18
Value = 1

[State 16035, Helper];ヒットエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveHit
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -10
ID = 31020
StateNo = 31020
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

[State 16035, Helper];ガードエフェクト
Type = Helper
Trigger1 = MoveType = A
Trigger1 = MoveGuarded
Trigger1 = NumEnemy > 0
IgnoreHitPause = 1
OwnPal = 1
PosType = P1
Pos = 60, -10
ID = 31500
StateNo = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------攻撃完了条件
[State 16035, ChangeState]
Type = ChangeState
Trigger1 = MoveType = A
Trigger1 = MoveContact
Value = 16036

;========== 共通の処理 ==========

;--------------------攻撃完了条件
[State 16035, ChangeState]
Type = ChangeState
Trigger1 = Var(2) > 90
Value = 16039

;--------------------消滅条件
[State 16035, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-200,520])
Trigger2 = !(ScreenPos Y = [-200,440])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------速度の設定
[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) = [0,4]
X = 25.0*Var(1)/3.0

[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) = [5,7]
X = 20*Var(1)/3.0

[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) = [8,10]
X = 15*Var(1)/3.0

[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) = [11,13]
X = 10*Var(1)/3.0

[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) = [14,16]
X = 5*Var(1)/3.0

[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) = [17,19]
X = 1*Var(1)/3.0

[State 16035, VelSet]
Type = VelSet
Trigger1 = Var(2) > 19
X = 0.4

;--------------------拡大率の設定
[State 16035, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 2.0, 0.5

;--------------------透過設定
[State 16035, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16035, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------時間経過
[State 16035, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]方陣弾　無力状態
;--------------------------------------------------
;各Varについて（St6030～6039独自）
;  Var(1)	弾タイプ
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット回数
;
;------------------------------
[StateDef 16036]
Movetype= I

;--------------------復帰
[State 16036, ChangeState]
Type = ChangeState
Trigger1 = Time > 8
Value = 16035

;--------------------消滅条件
[State 16036, ChangeState]
Type = ChangeState
Trigger1 = Var(2) > 90
Trigger2 = Var(4) = 0
Value = 16039

[State 16036, ChangeState]
Type = ChangeState
Trigger1 = !(ScreenPos X = [-200,520])
Trigger2 = !(ScreenPos Y = [-200,440])
Trigger3 = Root,MoveType = H && Root,StateNo != [120,159]
Value = 30150

;--------------------速度の設定
[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) = [0,4]
X = 25.0*Var(1)/3.0

[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) = [5,7]
X = 20*Var(1)/3.0

[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) = [8,10]
X = 15*Var(1)/3.0

[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) = [11,13]
X = 10*Var(1)/3.0

[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) = [14,16]
X = 5*Var(1)/3.0

[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) = [17,19]
X = 1*Var(1)/3.0

[State 16036, VelSet]
Type = VelSet
Trigger1 = Var(2) > 19
X = 0.4

;--------------------拡大率の設定
[State 16036, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 2.0, 0.5

;--------------------透過設定
[State 16036, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16036, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------時間経過
[State 16036, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

[State 16036, VarAdd];ヒット回数減少
Type = VarAdd
Trigger1 = Time = 0
V = 4
Value = -1

[State 16036, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]方陣弾　消滅
;--------------------------------------------------
;各Varについて（St6030～6039独自）
;  Var(1)	弾タイプ
;  Var(2)	Time
;  Var(3)	明度
;  Var(4)	ヒット回数
;
;------------------------------
[StateDef 16039]
Movetype= I

;--------------------消滅条件
[State 16039, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-200,520])
Trigger2 = !(ScreenPos Y = [-200,440])
Trigger3 = Var(3) <= 0

;--------------------速度の設定
[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) = [0,4]
X = 25*Var(1)/3.0

[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) = [5,7]
X = 20*Var(1)/3.0

[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) = [8,10]
X = 15*Var(1)/3.0

[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) = [11,13]
X = 10*Var(1)/3.0

[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) = [14,16]
X = 5*Var(1)/3.0

[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) = [17,19]
X = 1*Var(1)/3.0

[State 16039, VelSet]
Type = VelSet
Trigger1 = Var(2) > 19
X = 0.2

;--------------------拡大率の設定
[State 16039, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 2.0, 0.5

;--------------------透過設定
[State 16039, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16039, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

;--------------------時間経過
[State 16039, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 2
Value = 1

;--------------------明度減少
[State 16039, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 16039, VarAdd]
Type = VarAdd
Trigger1 = 1
V = 3
Value = -13

[State 16039, VarSet]
Type = VarSet
Trigger1 = Var(3) < 0
V = 3
Value = 0

;--------------------明度
[State 16039, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(3)

[State 16039, NotHitBy]
Type = NotHitBy
Trigger1 = 1
Value = SCA

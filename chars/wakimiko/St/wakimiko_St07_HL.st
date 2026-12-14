
;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊力表示＆画面暗転
;--------------------------------------------------
;各Varについて（St6900独自）
;  Var(1)	暗転制御：フラグ
;  Var(2)	暗転制御：度合
;
;  Var( 6)	CPUスペカ符名表示：制御
;  Var( 7)	CPUスペカ符名表示：拡大率
;  Var( 8)	符名表示：制御
;  Var( 9)	符名表示：符名
;  Var(10)	符名表示：時間
;
;  Var(40)	オプション設定：ジャグル制限可否
;  Var(41)	オプション設定：弾幕自動消滅可否
;
;------------------------------
[StateDef 16900]
Type    = A
Movetype= I
Physics = N
Anim = 16900

[State 16900, PosAdd];本体に貼り付く
Type = PosAdd
triggerall = Var(50) = 1
TriggerAll = NumEnemy > 0
Trigger1 = Floor(P2Dist X) != 0
Trigger2 = Floor(P2Dist Y) != 0
X = Floor(P2Dist X)
Y = Floor(P2Dist Y)

;■■■■■■■■■■　霊力ゲージ表示

;--------------------霊力残量を修正
[State 16900, ParentVarSet];霊力最低値は 0（保険）
Type = ParentVarSet
Trigger1 = Parent,Var(40) < 0
V = 40
Value = 0

[State 16900, ParentVarSet];霊力最低値は 0（保険）
Type = ParentVarSet
Trigger1 = Parent,Var(40) > 1000
V = 40
Value = 1000

;--------------------霊力ゲージ枠を表示
[State 16900, Explod];1P側霊力ゲージ　枠（ボム０）
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(43) = 0
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16910) = 0
Anim = 16910
ID = 16910
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 0
Facing = 1
BindTime = -1
OwnPal = 1
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.495, 0.5

[State 16900, Explod];1P側霊力ゲージ　枠（ボム１）
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(43) = 1
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16911) = 0
Anim = 16911
ID = 16911
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 1
Facing = 1
BindTime = -1
OwnPal = 1
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.495, 0.5

[State 16900, Explod];1P側霊力ゲージ　枠（ボム２）
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(43) = 2
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16912) = 0
Anim = 16912
ID = 16912
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 1
Facing = 1
BindTime = -1
OwnPal = 1
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.495, 0.5

[State 16900, Explod];2P側霊力ゲージ　枠（ボム０）
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(43) = 0
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16910) = 0
Anim = 16910
ID = 16910
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 0
Facing = -1
BindTime = -1
OwnPal = 1
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.495, 0.5

[State 16900, Explod];2P側霊力ゲージ　枠（ボム１）
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(43) = 1
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16911) = 0
Anim = 16911
ID = 16911
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 1
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.495, 0.5

[State 16900, Explod];2P側霊力ゲージ　枠（ボム２）
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(43) = 2
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16912) = 0
Anim = 16912
ID = 16912
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 1
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.495, 0.5

;--------------------霊力ゲージを表示
[State 16900, Explod];1P側霊力ゲージ　ゲージ青
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [751,1000]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16915) = 0
Anim = 16915
ID = 16915
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 10
Facing = 1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];1P側霊力ゲージ　ゲージ緑
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [501,750]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16916) = 0
Anim = 16916
ID = 16916
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 10
Facing = 1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];1P側霊力ゲージ　ゲージ黄
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [251,500]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16917) = 0
Anim = 16917
ID = 16917
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 10
Facing = 1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];1P側霊力ゲージ　ゲージ点滅
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [1,250]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16918) = 0
Anim = 16918
ID = 16918
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 10
Facing = 1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];1P側霊力ゲージ　ゲージ赤
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(41) = 1
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(16919) = 0
Anim = 16919
ID = 16919
Pos = (Root,Var(36)), (Root,Var(37))
PosType = Left
SprPriority = 10
Facing = 1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];2P側霊力ゲージ　ゲージ青
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [751,1000]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16915) = 0
Anim = 16915
ID = 16915
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];2P側霊力ゲージ　ゲージ緑
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [501,750]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16916) = 0
Anim = 16916
ID = 16916
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];2P側霊力ゲージ　ゲージ黄
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [251,500]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16917) = 0
Anim = 16917
ID = 16917
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];2P側霊力ゲージ　ゲージ点滅
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = (Root,Var(40) = [1,250]) && (Root,Var(41) = 0)
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16918) = 0
Anim = 16918
ID = 16918
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

[State 16900, Explod];2P側霊力ゲージ　ゲージ赤
Type = Explod
Trigger1 = (RoundState > 0) && (Root,StateNo != 181)
Trigger1 = !(Root,Life = 0 && Root,StateNo = 5150)
Trigger1 = Root,Alive
Trigger1 = (Root,Var(30)/10)%10 = 0
Trigger1 = Root,Var(41) = 1
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(16919) = 0
Anim = 16919
ID = 16919
Pos = -(Root,Var(36)), (Root,Var(37))
PosType = Right
SprPriority = 10
Facing = -1
BindTime = -1
OwnPal = 0
OnTop = 1
RemoveTime = -1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
Scale = 0.5, 0.5

;--------------------霊力ゲージを消去
[State 16900, RemoveExplod];枠（ボム０）
Type = RemoveExplod
TriggerAll = NumExplod(16910) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = Root,Var(43) != 0
ID = 16910

[State 16900, RemoveExplod];枠（ボム１）
Type = RemoveExplod
TriggerAll = NumExplod(16911) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = Root,Var(43) != 1
ID = 16911

[State 16900, RemoveExplod];枠（ボム２）
Type = RemoveExplod
TriggerAll = NumExplod(16912) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = Root,Var(43) != 2
ID = 16912

[State 16900, RemoveExplod];ゲージ青
Type = RemoveExplod
TriggerAll = NumExplod(16915) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = !((Root,Var(40) = [751,1000]) && (Root,Var(41) = 0))
ID = 16915

[State 16900, RemoveExplod];ゲージ緑
Type = RemoveExplod
TriggerAll = NumExplod(16916) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = !((Root,Var(40) = [501,750]) && (Root,Var(41) = 0))
ID = 16916

[State 16900, RemoveExplod];ゲージ黄
Type = RemoveExplod
TriggerAll = NumExplod(16917) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = !((Root,Var(40) = [251,500]) && (Root,Var(41) = 0))
ID = 16917

[State 16900, RemoveExplod];ゲージ点滅
Type = RemoveExplod
TriggerAll = NumExplod(16918) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = !((Root,Var(40) = [1,250]) && (Root,Var(41) = 0))
ID = 16918

[State 16900, RemoveExplod];ゲージ赤
Type = RemoveExplod
TriggerAll = NumExplod(16919) > 0
Trigger1 = (RoundState = 4) && (Root,StateNo = 181)
Trigger2 = (Root,Life = 0) && (Root,StateNo = 5150)
Trigger3 = !Root,Alive
Trigger4 = (Root,Var(30)/10)%10 = 1
Trigger5 = Root,Var(41) = 0
ID = 16919

;--------------------霊力ゲージの長さを変化
[State 16900, ModifyExplod];ゲージ青
type = ModifyExplod
Trigger1 = NumExplod(16915) > 0
ID = 16915
Scale = 0.0005*Root,Var(40), 0.5

[State 16900, ModifyExplod];ゲージ緑
type = ModifyExplod
Trigger1 = NumExplod(16916) > 0
ID = 16916
Scale = 0.0005*Root,Var(40), 0.5

[State 16900, ModifyExplod];ゲージ黄
type = ModifyExplod
Trigger1 = NumExplod(16917) > 0
ID = 16917
Scale = 0.0005*Root,Var(40), 0.5

[State 16900, ModifyExplod];ゲージ点滅
type = ModifyExplod
Trigger1 = NumExplod(16918) > 0
ID = 16918
Scale = 0.0005*Root,Var(40), 0.5

[State 16900, ModifyExplod];ゲージ赤
type = ModifyExplod
Trigger1 = NumExplod(16919) > 0
ID = 16919
Scale = 0.0005*Root,Var(40), 0.5

[State 16900, VarSet];霊力ゲージ消滅確認　初期化
Type = VarSet
Trigger1 = NumExplod(16910) > 0
Trigger2 = NumExplod(16911) > 0
Trigger3 = NumExplod(16912) > 0
Trigger4 = NumExplod(16915) > 0
Trigger5 = NumExplod(16916) > 0
Trigger6 = NumExplod(16917) > 0
Trigger7 = NumExplod(16918) > 0
Trigger8 = NumExplod(16919) > 0
V = 3
Value = 3

[State 16900, VarAdd];霊力ゲージ消滅確認　デクリメント
Type = VarAdd
TriggerAll = Var(3) > 0
Trigger1 = NumExplod(16910) = 0
Trigger1 = NumExplod(16911) = 0
Trigger1 = NumExplod(16912) = 0
Trigger1 = NumExplod(16915) = 0
Trigger1 = NumExplod(16916) = 0
Trigger1 = NumExplod(16917) = 0
Trigger1 = NumExplod(16918) = 0
Trigger1 = NumExplod(16919) = 0
V = 3
Value = -1

;--------------------弾ヒット音再生

[State 16900, PlaySnd];打撃小
Type = PlaySnd
Trigger1 = Parent,Var(17) = 1
Value = S10100, 0
Channel = 7

[State 16900, PlaySnd];打撃中
Type = PlaySnd
Trigger1 = Parent,Var(17) = 2
Value = S10100, 1
Channel = 7

[State 16900, PlaySnd];打撃大
Type = PlaySnd
Trigger1 = Parent,Var(17) = 3
Value = S10100, 2
Channel = 7

[State 16900, PlaySnd];打撃特大
Type = PlaySnd
Trigger1 = Parent,Var(17) = 4
Value = S10100, 3
Channel = 7

[State 16900, PlaySnd];弾
Type = PlaySnd
Trigger1 = Parent,Var(17) = 5
Value = S10100, 8
Channel = 7

[State 16900, PlaySnd];ガード
Type = PlaySnd
Trigger1 = Parent,Var(18) = 1
Value = S10100, 9
Channel = 8

[State 16900, PlaySnd];グレイズ
Type = PlaySnd
Trigger1 = Parent,Var(19) = 1
Value = S10100, 26
Channel = 9

;--------------------弾ヒット音制御

[State 16900, ParentVarSet];ヒット
Type = ParentVarSet
Trigger1 = Parent,Var(17) > 0
V = 17
Value = 0

[State 16900, ParentVarSet];ガード
Type = ParentVarSet
Trigger1 = Parent,Var(18) = 1
V = 18
Value = 0

[State 16900, ParentVarSet];グレイズ
Type = ParentVarSet
Trigger1 = Parent,Var(19) = 1
V = 19
Value = 0

;--------------------暗転制御
[State 16900, VarSet]
Type = VarSet
triggerall = Var(50) = 1
Trigger1 = Root,StateNo = 5900
V = 1
Value = 0

[State 16900, VarSet];暗転開始スイッチ（条件：超必殺発動）
Type = VarSet
TriggerAll	= RoundState < 4
TriggerAll	= (Var(1) = 0) || (Var(1) = [3, 4])
TriggerAll	= Root,MoveType != H
Trigger1	= Root,StateNo = [13020, 13039]; 	夢想妙珠
Trigger1	= Root,StateNo%5 = 0
Trigger1	= Root,AnimElem = 3
Trigger2	= Root,StateNo = [13040, 13059]; 	封魔陣
Trigger2	= Root,StateNo%5 = 0
Trigger2	= Root,AnimElem = 7,=2
Trigger3	= Root,StateNo = [13060, 13079]; 	陰陽宝玉
Trigger3	= Root,StateNo%5 = 0
Trigger3	= Root,AnimElem = 1
Trigger4	= Root,StateNo = 13160;		天覇風神脚
Trigger4	= Root,AnimElem = 2
Trigger5	= Root,Var(46) = 1;		CPU符宣言
V = 1
Value = IfElse(Var(1)=0, 1, 2)

[State 16900, VarSet]
Type = VarSet
Trigger1 = Var(1) = 1
V = 2
Value = 256

[State 16900, VarSet]
Type = VarSet
Trigger1 = Var(1) = 1
Trigger1 = Var(2) = 256
V = 1
Value = 2

[State 16900, VarAdd]
Type = VarAdd
Trigger1 = Var(1) = 2
Trigger1 = Var(2) > 120
V = 2
Value = -12

[State 16900, VarSet]
Type = VarSet
Trigger1 = Var(1) = 2
Trigger1 = Var(2) < 120
V = 2
Value = 120

[State 16900, VarSet]
Type = VarSet
Trigger1 = Var(1) = 2
Trigger1 = Var(2) = 120
V = 1
Value = 3

[State 16900, VarSet];暗転終了スイッチ（条件１：超必殺終了）
Type = VarSet
TriggerAll = Root,Var(46) = 0;		CPU符宣言
TriggerAll = Var(1) = [2,3]
Trigger1 = Root,MoveType = H
Trigger2 = !(Root,StateNo=[13020,13039]); 			夢想妙珠
Trigger2 =!((Root,Var(12)=[13020,13039])&&(Root,StateNo=10119));	夢想妙珠
Trigger2 = !(Root,StateNo=[13040,13059]);				封魔陣
Trigger2 = !(Root,StateNo=[13060,13079]);				陰陽宝玉
Trigger2 = !(Root,StateNo=[13160,13163]);				天覇風神脚
Trigger3 = Root,StateNo = 13022; 	夢想妙珠が終了
Trigger4 = Root,StateNo = 13027; 	夢想妙珠（空中）が終了
Trigger5 = Root,StateNo = 13042; 	封魔陣が終了
Trigger5 = Root,Time > 60
Trigger6 = Root,StateNo = 13062; 	陰陽宝玉が終了
Trigger7 = Root,StateNo = 13163; 	天覇風神脚が終了
Trigger7 = Root,Time > 20
V = 1
Value = 4

[State 16900, VarSet];暗転終了スイッチ（条件２：試合終了）
Type = VarSet
TriggerAll = Var(1) = [2,3]
Trigger1 = RoundState >= 4
V = 1
Value = 4

[State 16900, VarAdd]
Type = VarAdd
Trigger1 = Var(1) = 4
Trigger1 = Var(2) < 256
V = 2
Value = 4

[State 16900, VarSet]
Type = VarSet
Trigger1 = Var(1) = 4
Trigger1 = Var(2) > 256
V = 2
Value = 256

[State 16900, VarSet]
Type = VarSet
Trigger1 = Var(1) = 4
Trigger1 = Var(2) = 256
V = 1
Value = 0

[State 16900, BGPalFX]
Type = BGPalFX
Trigger1 = Var(1) > 0
Time = 1
Mul = Var(2), Var(2), Var(2)

[State 16900, AssertSpecial]
Type = AssertSpecial
Trigger1 = Var(1) > 0
Flag = NoFG

;■■■■■■■■■■CPUスペカ符名表示
[State 16900, VarSet]
Type = VarSet
Trigger1 = NumExplod(21200) = 0
V = 6
Value = 0

[State 16900, VarAdd]
Type = VarAdd
Trigger1 = Var(6) > 5
V = 6
Value = -1

[State 16900, VarSet]
Type = VarSet
Trigger1 = NumExplod(21200) = 0
Trigger1 = Root,Var(46) = 1
Trigger1 = Root,Var(52) > 0
V = 6
Value = 25

[State 16900, Explod]
Type = Explod
Trigger1 = RoundState < 4
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(21200) = 0
Trigger1 = Var(6) = 25
Anim = 21200 + Root,Var(52) -1
ID = 21200
Pos = 9,176
PosType = Left
SprPriority = 9999
BindTime = -1
OwnPal = 1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
OnTop = 1
Scale = 2.5, 2.5

[State 16900, Explod]
Type = Explod
Trigger1 = RoundState < 4
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(21200) = 0
Trigger1 = Var(6) = 25
Anim = 21210 + Root,Var(52) -1
ID = 21200
Pos = -9,176
PosType = Right
SprPriority = 9999
BindTime = -1
OwnPal = 1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
OnTop = 1
Scale = 2.5, 2.5

[State 16900, ReMoveExplod]
Type = ReMoveExplod
TriggerAll = NumExplod(21200) > 0
Trigger1 = Root,Var(46) = 0
Trigger2 = !(Root,Alive)
Trigger3 = RoundState >= 4
ID = 21200

[State 16900, ModifyExplod]
Type = ModifyExplod
TriggerAll = NumExplod(21200) > 0
Trigger1 = Var(6) = [5,25]
ID = 21200
Scale = 0.1*Var(6), 0.1*Var(6)

;■■■■■■■■■■スペカ名表示

;--------------------初期化
[State 16900, VarSet];制御フラグ
Type = VarSet
Trigger1 = Root,StateNo = 5900
V = 8
Value = 0

[State 16900, VarSet];符名
Type = VarSet
Trigger1 = Root,StateNo = 5900
V = 9
Value = 0

;--------------------符名表示準備
[State 16900, VarSet];制御フラグ
Type = VarSet
TriggerAll = Var(8) = 0
TriggerAll = (Root,TeamMode = Single) || (Root,TeamMode = Turns)
TriggerAll = Root,MoveType != H
Trigger1 = Root,StateNo = [13020, 13039]; 夢想妙珠＆夢想封印
Trigger1 = Root,StateNo%5 = 0
Trigger1 = Root,AnimElem = 3
Trigger2 = Root,StateNo = 13040; 	封魔陣
Trigger2 = Root,AnimElem = 7,=2
Trigger3 = Root,StateNo = 13050; 	八方鬼縛陣
Trigger3 = Root,AnimElem = 7,=2
Trigger4 = Root,StateNo = 13060; 	陰陽宝玉
Trigger4 = Root,AnimElem = 1
Trigger5 = Root,StateNo = 13070; 	陰陽鬼神玉
Trigger5 = Root,AnimElem = 1
V = 8
Value = 1

[State 16900, VarSet];符名（夢想妙珠）
Type = VarSet
Trigger1 = Var(8) = 1
Trigger1 = Root,StateNo = [13020,13039]
Trigger1 = Root,Var(51) = 0
V = 9
Value = 1

[State 16900, VarSet];符名（夢想封印）
Type = VarSet
Trigger1 = Var(8) = 1
Trigger1 = Root,StateNo = [13020,13039]
Trigger1 = Root,Var(51) = 1
V = 9
Value = 2

[State 16900, VarSet];符名（封魔陣）
Type = VarSet
Trigger1 = Var(8) = 1
Trigger1 = Root,StateNo = 13040
Trigger1 = Root,Var(51) = 0
V = 9
Value = 3

[State 16900, VarSet];符名（八方鬼縛陣）
Type = VarSet
Trigger1 = Var(8) = 1
Trigger1 = Root,StateNo = 13040
Trigger1 = Root,Var(51) = 1
V = 9
Value = 4

[State 16900, VarSet];符名（陰陽宝玉）
Type = VarSet
Trigger1 = Var(8) = 1
Trigger1 = Root,StateNo = 13060
Trigger1 = Root,Var(51) = 0
V = 9
Value = 5

[State 16900, VarSet];符名（陰陽鬼神玉）
Type = VarSet
Trigger1 = Var(8) = 1
Trigger1 = Root,StateNo = 13060
Trigger1 = Root,Var(51) = 1
V = 9
Value = 6

[State 16900, VarSet];表示時間
Type = VarSet
Trigger1 = Var(8) = 1
V = 10
Value = 61

;--------------------符名表示
[State 16900, Explod]
Type = Explod
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(21010) = 0
Trigger1 = Var(8) = 1
Anim = 21010 + Var(9)
ID = 21010
Pos = 9,176
PosType = Left
SprPriority = 9999
BindTime = -1
OwnPal = 1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
OnTop = 1
Scale = 2.5, 2.5

[State 16900, Explod]
Type = Explod
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(21010) = 0
Trigger1 = Var(8) = 1
Anim = 21030 + Var(9)
ID = 21010
Pos = -9,176
PosType = Right
SprPriority = 9999
BindTime = -1
OwnPal = 1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
OnTop = 1
Scale = 2.5, 2.5

;--------------------表示消滅まで待機
[State 16900, VarAdd];表示時間
Type = VarAdd
Trigger1 = Var(10) > 0
V = 10
Value = -1

[State 16900, ModifyExplod]
Type = ModifyExplod
TriggerAll = NumExplod(21010) > 0
Trigger1 = Var(10) >= 40
ID = 21010
Scale = 0.5+0.1*(Var(10)-40), 0.5+0.1*(Var(10)-40)

[State 16900, VarSet];制御フラグ
Type = VarSet
Trigger1 = Var(8) = 1
V = 8
Value = 2

[State 16900, VarSet];制御フラグ
Type = VarSet
TriggerAll = Var(8) = 2
TriggerAll = Var(10) = 0
Trigger1 = !(Root,StateNo=[13020,13039]);				夢想妙珠
Trigger1 =!((Root,Var(12)=[13020,13039])&&(Root,StateNo=10119));	夢想妙珠
Trigger1 = !(Root,StateNo=[13040,13059]);				封魔陣
Trigger1 = !(Root,StateNo=[13060,13079]);				陰陽宝玉
Trigger2 = Root,StateNo = 13022; 	夢想妙珠が終了
Trigger3 = Root,StateNo = 13027; 	夢想妙珠（空中）が終了
Trigger4 = Root,StateNo = 13042; 	封魔陣が終了
Trigger4 = Root,Time > 60
Trigger5 = Root,StateNo = 13062; 	陰陽宝玉が終了
V = 8
Value = 3

;--------------------表示消滅
[State 16900, Explod]
Type = Explod
Trigger1 = TeamSide = 1
Trigger1 = NumExplod(21010) > 0
Trigger1 = Var(8) = 3
Anim = 21020 + Var(9)
ID = 21020
Pos = 9,176
PosType = Left
SprPriority = 9999
BindTime = -1
OwnPal = 1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
OnTop = 1
Scale = 0.5, 0.5

[State 16900, Explod]
Type = Explod
Trigger1 = TeamSide = 2
Trigger1 = NumExplod(21010) > 0
Trigger1 = Var(8) = 3
Anim = 21040 + Var(9)
ID = 21020
Pos = -9,176
PosType = Right
SprPriority = 9999
BindTime = -1
OwnPal = 1
SuperMove = 1
PauseMoveTime = 99999999
SuperMoveTime = 99999999
OnTop = 1
Scale = 0.5, 0.5

[State 16900, ReMoveExplod]
Type = ReMoveExplod
Trigger1 = NumExplod(21010) > 0
Trigger1 = Var(8) = 3
ID = 21010

[State 16900, VarSet];制御フラグ
Type = VarSet
Trigger1 = Var(8) = 3
V = 8
Value = 0

;--------------------ゲージオフ
[State 16900, AssertSpecial]
Type = Null;AssertSpecial
Trigger1 = Root,Var(30)%10 = 1
Flag = NoBarDisplay

;--------------------消滅条件
[State 16900, DestroySelf]
Type = DestroySelf
Trigger1 = Root,Life = 0
Trigger1 = Root,StateNo = 5150

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]ガードエフェクト　出現中
;--------------------------------------------------
;各Varについて（St6950～6951独自）
;  Var(1)	明度
;
;------------------------------
[StateDef 16950]
Type = A
Movetype= I
Physics = N
SprPriority = 3

[State 16950, ChangeAnim]
Type = ChangeAnim
Trigger1 = Anim != 16950
Value = 16950

;--------------------消滅条件
[State 16950, ChangeState]
Type = ChangeState
Trigger1 = Root,StateNo != [120,159]
Value = 16951

[State 16950, VarSet];明度設定
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 256

[State 16950, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16950, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 30, -45

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]ガードエフェクト　消滅
;--------------------------------------------------
;各Varについて（St6950～6951独自）
;  Var(1)	明度
;
;------------------------------
[StateDef 16951]

;--------------------再配置
[State 16951, ChangeState]
Type = ChangeState
Trigger1 = Root,StateNo = [120,159]
Value = 16950

;--------------------消滅条件
[State 16951, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

[State 16951, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16951, VarAdd];明度減少
Type = VarAdd
Trigger1 = Var(1) > 0
V = 1
Value = -32

[State 16951, PalFX];明度
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]空中拳エフェクト　出現中
;--------------------------------------------------
;各Varについて（St6955～6956独自）
;  Var(1)	明度
;
;------------------------------
[StateDef 16955]
Type = A
Movetype= I
Physics = N
Anim = 16955
SprPriority = 3

;--------------------消滅条件
[State 16955, ChangeState]
Type = ChangeState
Trigger1 = Root,StateNo != 10600
Trigger2 = (Root,StateNo = 10600) && (Root,AnimElem = 9, >=0)
Value = 16956

[State 16955, VarSet];明度設定
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 256

[State 16955, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16955, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Pos = 70, -50

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]空中拳エフェクト　消滅
;--------------------------------------------------
;各Varについて（St6955～6956独自）
;  Var(1)	明度
;
;------------------------------
[StateDef 16956]

;--------------------消滅条件
[State 16956, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0
Trigger2 = Root,StateNo = 1600
Trigger2 = Root,AnimElem = 3, >=0
Trigger2 = Root,AnimElem = 9, <0
Value = 16956

[State 16956, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 16956, VarAdd];明度減少
Type = VarAdd
Trigger1 = Var(1) > 0
V = 1
Value = -32

[State 16956, PalFX];明度
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]グレイズ処理　ヒット待ち
;--------------------------------------------------
[StateDef 16960]
Type = A
MoveType = I
Physics = N
Anim = 16960

;--------------------消滅
[State 16960, DestroySelf]
Type = DestroySelf
Trigger1 = Root,Var(16) = 0

;--------------------毎フレーム処理
[State 16960, ReversalDef]
Type = ReversalDef
Trigger1 = 1
Reversal.Attr = SCA, AP
PauseTime = 0, 0
SparkNo = -1
NumHits = 0
P1StateNo = 16961

[State 16960, NotHitby]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 16960, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Facing = 1
Pos = 0, 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]グレイズ処理　ヒット後
;--------------------------------------------------
[StateDef 16961]
Type = A
MoveType = I
Physics = N
Anim = 16960

;--------------------消滅
[State 16961, DestroySelf]
Type = DestroySelf
Trigger1 = Root,Var(16) = 0
Trigger1 = Time > 0

;--------------------戻る
[State 16961, ChangeState]
Type = ChangeState
Trigger1 = Time > 2
Value = 16960

;--------------------グレイズ効果
[State 16961, Explod]
Type = Explod
Trigger1 = Time = 0
Persistent = 0
Anim = 31600
ID = 31000
Pos = 10, -45
PosType = P1
Facing = IfElse(Random%2=0, 1, -1)
VFacing = IfElse(Random%2=0, 1, -1)
PauseMoveTime = 999999
SuperMoveTime = 999999
Scale = 0.5, 0.5
SprPriority = 20
OnTop = 1
OwnPal = 1
IgnoreHitPause = 1

[State 16961, PlaySnd]
Type = PlaySnd
Trigger1 = Time = 0
Value = S100, 26
Channel = 9

;--------------------毎フレーム処理
[State 16961, NotHitby]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 16961, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Facing = 1
Pos = 0, 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]アーマー処理　ヒット待ち
;--------------------------------------------------
[StateDef 16965]
Type = A
MoveType = I
Physics = N
Anim = 16965

;--------------------消滅
[State 16965, DestroySelf]
Type = DestroySelf
Trigger1 = Root,MoveType = H
Trigger2 = !(Root,StateNo=13521);			夢想妙珠連
Trigger2 = !((Root,StateNo=13522)&&(Root,Time<20));	夢想妙珠連
Trigger2 = !(Root,StateNo=[13524,13526]);			夢想妙珠連
Trigger2 = !((Root,StateNo=13527)&&(Root,Time<20));	夢想妙珠連
Trigger2 = !((Root,StateNo=13561)&&(Root,AnimElem=9,<0));魔浄閃結
Trigger2 = !(Root,StateNo=[13564,13565]);			魔浄閃結
Trigger2 = !((Root,StateNo=13580)&&(Root,AnimElem=7,<0));陰陽玉将
Trigger2 = !(Root,StateNo=[13682,13683]);			ハクレイドラグーン

;--------------------毎フレーム処理
[State 16965, HitOverride]
Type = HitOverride
Trigger1 = 1
Attr = SCA, AA, AP
StateNo = 16966
Time = 1
ForceAir = 0

[State 16965, NotHitby]
Type = NotHitBy
Trigger1 = 1
Value = , AT
Time = 1

[State 16965, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Facing = 1
Pos = 0, 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]アーマー処理　ヒット後
;--------------------------------------------------
[StateDef 16966]
Type = A
MoveType = I
Physics = N

;--------------------ダメージ中継
[State 16966, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = GetHitVar(Damage)/2

[State 16966, VarSet]
Type = VarSet
Trigger1 = Var(1) > 300
V = 1
Value = 300

[State 16966, ParentVarAdd]
Type = ParentVarAdd
Trigger1 = Time = 0
V = 29
Value = Var(1)

;--------------------消滅
[State 16966, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = Root,MoveType = H
Trigger2 = !(Root,StateNo=13521);			夢想妙珠連
Trigger2 = !((Root,StateNo=13522)&&(Root,Time<20));	夢想妙珠連
Trigger2 = !(Root,StateNo=[13524,13526]);			夢想妙珠連
Trigger2 = !((Root,StateNo=13527)&&(Root,Time<20));	夢想妙珠連
Trigger2 = !((Root,StateNo=13561)&&(Root,AnimElem=9,<0));魔浄閃結
Trigger2 = !(Root,StateNo=[13564,13565]);			魔浄閃結
Trigger2 = !((Root,StateNo=13580)&&(Root,AnimElem=7,<0));陰陽玉将
Trigger2 = !(Root,StateNo=[13682,13683]);			ハクレイドラグーン

;--------------------戻る
[State 16966, ChangeState]
Type = ChangeState
Trigger1 = Time > 2
Value = 16965

;--------------------毎フレーム処理
[State 16966, NotHitby]
Type = NotHitBy
Trigger1 = 1
Value = SCA
Time = 1

[State 16966, BindToRoot]
Type = BindToRoot
Trigger1 = 1
Time = 1
Facing = 1
Pos = 0, 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]高速ジャンプエフェクト
;--------------------------------------------------
;各Animについて
;30000		高速ジャンプエフェクト
;
;各Varについて（St30000独自）
;  Var( 1)	フェードアウト
;  Var( 2)	拡大率 X
;  Var( 3)	拡大率 Y
;
;------------------------------
[StateDef 30000]
Type = A
MoveType = I
Physics = N
Anim = 30000
SprPriority = 100

[State 30000, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;----------エフェクトの大きさ X
[State 30000, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 150

[State 30000, VarAdd] 
Type = VarAdd
Trigger1 = Time = [1, 2]
V = 2
Value = 40

[State 30000, VarAdd] 
Type = VarAdd
Trigger1 = Time = [3, 4]
V = 2
Value = 35

[State 30000, VarAdd] 
Type = VarAdd
Trigger1 = Time = 5
V = 2
Value = 30

[State 30000, VarAdd] 
Type = VarAdd
Trigger1 = Time > 5
V = 2
Value = 20

;----------エフェクトの大きさ Y
[State 30000, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 40

[State 30000, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
V = 3
Value = 10

;----------エフェクトの明るさ
[State 30000, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 30000, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
Trigger1 = Var(1) > 0
V = 1
Value = -36

[State 30000, VarSet] 
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

;----------透明化＆大きさ変更
[State 30000, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30000, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

[State 30000, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5*Var(2)/242, 0.5*Var(3)/242

;----------消滅条件
[State 30000, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]ダッシュエフェクト - 青１Ａ
;--------------------------------------------------
;各Animについて
;30020		ダッシュエフェクト - 青１
;
;------------------------------
[StateDef 30020]
Type = A
MoveType = I
Physics = N
Anim = 30020
SprPriority = 100

[State 30020, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 30020, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 45, 0
StateNo = 30025
Name = " "

;----------透明化＆大きさ変更
[State 30020, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30020, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5, 0.5

;----------消滅条件
[State 30020, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]ダッシュエフェクト - 青１Ｂ
;--------------------------------------------------
;各Animについて
;30020		ダッシュエフェクト - 青１
;
;------------------------------
[StateDef 30021]
Type = A
MoveType = I
Physics = N
Anim = 30020
SprPriority = 100

[State 30021, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 30021, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
StateNo = 30025
Name = " "

;----------透明化＆大きさ変更
[State 30021, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30021, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5, 0.5

;----------消滅条件
[State 30021, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]ダッシュエフェクト - 青２
;--------------------------------------------------
;各Animについて
;30000		高速ジャンプエフェクト
;
;各Varについて（St30025独自）
;  Var( 1)	フェードアウト
;  Var( 2)	拡大率 X
;  Var( 3)	拡大率 Y
;
;------------------------------
[StateDef 30025]
Type = A
MoveType = I
Physics = N
Anim = 30000
SprPriority = 100

[State 30025, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;----------エフェクトの大きさ X
[State 30025, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 64

[State 30025, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
V = 2
Value = 16

;----------エフェクトの大きさ Y
[State 30025, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 150

[State 30025, VarAdd] 
Type = VarAdd
Trigger1 = Time = [1, 2]
V = 3
Value = 40

[State 30025, VarAdd] 
Type = VarAdd
Trigger1 = Time = [3, 4]
V = 3
Value = 35

[State 30025, VarAdd] 
Type = VarAdd
Trigger1 = Time = 5
V = 3
Value = 30

[State 30025, VarAdd] 
Type = VarAdd
Trigger1 = Time > 5
V = 3
Value = 20

;----------エフェクトの明るさ
[State 30025, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 30025, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
Trigger1 = Var(1) > 0
V = 1
Value = -36

[State 30025, VarSet] 
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

;----------透明化＆大きさ変更
[State 30025, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30025, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

[State 30025, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5*Var(2)/242, 0.5*Var(3)/242

;----------消滅条件
[State 30025, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]霊撃エフェクト - 輪
;--------------------------------------------------
;各Animについて
;30000		高速ジャンプエフェクト
;
;各Varについて（St30100独自）
;  Var( 1)	フェードアウト
;  Var( 2)	拡大率
; FVar( 1)	拡大率増加分
;
;------------------------------
[StateDef 30100]
Type = A
MoveType = I
Physics = N
Anim = 30000
SprPriority = 100

[State 30100, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 30100, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
StateNo = 30110
Name = " "

;----------エフェクトの大きさ
[State 30100, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 25

[State 30100, VarSet] 
Type = VarSet
Trigger1 = Time > 0
FV = 1
Value = 0.83*FVar(1)

[State 30100, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 50

[State 30100, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
V = 2
Value = Floor(FVar(1))

;----------エフェクトの明るさ
[State 30100, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 30100, VarAdd] 
Type = VarAdd
Trigger1 = Time > 9
Trigger1 = Var(1) > 0
V = 1
Value = -25

[State 30100, VarSet] 
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

;----------透明化＆大きさ変更
[State 30100, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30100, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

[State 30100, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 1.2*Var(2)/122, 0.5*Var(2)/122

;----------消滅条件
[State 30100, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]霊撃エフェクト - 拡散
;--------------------------------------------------
;各Animについて
;30110		霊撃エフェクト - 拡散
;
;各Varについて（St30110独自）
;  Var( 1)	フェードアウト
;  Var( 2)	拡大率
;  Var( 3)	拡大率増加分
;
;------------------------------
[StateDef 30110]
Type = A
MoveType = I
Physics = N
Anim = 30110
SprPriority = 100

[State 30110, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;----------エフェクトの大きさ
[State 30110, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 100

[State 30110, VarAdd] 
Type = VarAdd
Trigger1 = Time = [2, 6]
V = 3
Value = -10

[State 30110, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 460

[State 30110, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
V = 2
Value = Var(3)

;----------エフェクトの明るさ
[State 30110, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 30110, VarAdd] 
Type = VarAdd
Trigger1 = Time > 3
Trigger1 = Var(1) > 0
V = 1
Value = -40

[State 30110, VarSet] 
Type = VarSet
Trigger1 = Var(1) < 0
V = 1
Value = 0

;----------透明化＆大きさ変更
[State 30110, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30110, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

[State 30110, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5*Var(2)/240, 0.5*Var(2)/240

;----------消滅条件
[State 30110, DestroySelf]
Type = DestroySelf
Trigger1 = Var(1) = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[ヘルパー]霊アイテム
;--------------------------------------------------
[StateDef 30150]
Type = A
MoveType = I
Physics = N
Anim = 30150
SprPriority = 11

;--------------------消滅条件
[State 30150, DestroySelf]
Type = DestroySelf
TriggerAll = Time > 0
Trigger1 = !(ScreenPos X = [-100,420])
Trigger2 = !(ScreenPos Y = [-100,340])
Trigger3 = Time = 20

;--------------------速度設定
[State 30150, VarRandom]
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 1500, 3000

[State 30150, VarRandom]
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 0, 360

[State 30150, VelSet]
Type = VelSet
Trigger1 = Time = 0
X = 0
Y = 0

[State 30150, VelSet]
Type = VelSet
Trigger1 = Time = 1
X = 0.001*Var(1)*Cos(3.1415/180*Var(2))
Y = 0.001*Var(1)*Sin(3.1415/180*Var(2))

[State 30150, VelMul]
Type = VelMul
Trigger1 = Time > 6
X = 0.7
Y = 0.7

;--------------------毎フレーム処理
[State 30150, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 30150, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = 0.5, 0.5

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]壱符エフェクト　円（傾き有り）
;--------------------------------------------------
;各Animについて
;30200	壱符エフェクト　円
;30210	壱符エフェクト　棒１
;30211	壱符エフェクト　棒２
;30212	壱符エフェクト　棒３
;30213	壱符エフェクト　棒４
;30220	壱符エフェクト　拡散
;
;各Varについて（St30200独自）
;  Var( 1)	円（傾き有り）拡大率
;  Var( 2)	円（傾き有り）明度RG
;  Var( 3)	円（傾き有り）明度B
; FVar( 1)	円（傾き有り）拡大率
; FVar( 2)	円（傾き有り）拡大率増加量
; FVar( 3)	円（傾き有り）回転角
; FVar( 4)	円（傾き有り）Y方向拡大率
;
; FVar( 5)	円（傾き無し）拡大率
;
;  Var( 6)	棒　エフェクトランダム
;
;  Var( 7)	拡散　拡大率
;
;------------------------------
[StateDef 30200]
Type = A
MoveType = I
Physics = N
Anim = 30200
SprPriority = 999

[State 30200, DestroySelf];消滅条件
Type = DestroySelf
Trigger1 = Time = 19

;--------------------明度
[State 30200, VarSet];明度RG初期化
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 30200, VarSet];明度B初期化
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 30200, VarAdd];明度RG減少
Type = VarAdd
Trigger1 = Time = [1,12]
V = 2
Value = -21

[State 30200, VarAdd];明度B減少
Type = VarAdd
Trigger1 = Time = [1,18]
V = 3
Value = -14

[State 30200, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(2), Var(2), Var(3)

;--------------------円（傾き有り）
[State 30200, VarRandom];拡大率初期化
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 450, 500

[State 30200, VarSet];拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.001*Var(1)

[State 30200, VarSet];拡大率増加量初期化
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.085*(2*FVar(1))

[State 30200, VarAdd];拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = FVar(2)

[State 30200, VarSet];回転角初期化
Type = VarSet
Trigger1 = Time = 0
FV = 3
Value = 0

[State 30200, VarAdd];回転角増加量初期化
Type = VarAdd
Trigger1 = Time > 0
FV = 3
Value = 5.9

[State 30200, VarSet];Y方向拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 4
Value = 0

[State 30200, VarAdd];Y方向拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 4
Value = 5.9

[State 30200, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(3)
Scale = FVar(1), FVar(1)*cos(Pi*FVar(4)/180)

[State 30200, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30200, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;--------------------円（傾き無し）
[State 30200, VarSet];拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0.5

[State 30200, VarAdd];拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 5
Value = 0.085

[State 30200, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 30200
ID = 30200
Pos = 0, 0
PosType = P1
RemoveTime = 18
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
SprPriority = 999
OnTop = 1
OwnPal = 0

[State 30200, ModifyExplod]
type = ModifyExplod
Trigger1 = NumExplod(30200) > 0
ID = 30200
Scale = FVar(5), FVar(5)

;--------------------棒
[State 30200, VarRandom];エフェクトランダム
Type = VarRandom
Trigger1 = Time = 0
V = 6
Range = 0, 3

[State 30200, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 30210+Var(6)
ID = 30210
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
SprPriority = 999
OnTop = 1
OwnPal = 1

;--------------------拡散
[State 30200, VarSet];拡大率初期化
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = 400

[State 30200, VarAdd];拡大率増加
Type = VarAdd
Trigger1 = Time > 0
V = 7
Value = 100

[State 30200, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 30220
ID = 30220
Pos = 0, 0
PosType = P1
RemoveTime = 18
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
SprPriority = 999
OnTop = 1
OwnPal = 0

[State 30200, ModifyExplod]
type = ModifyExplod
Trigger1 = NumExplod(30220) > 0
ID = 30220
Scale = 0.5*Var(7)/240, 0.5*Var(7)/240

;--------------------三日月（傾き無し）
[State 30200, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30205
StateNo = 30205
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------三日月（傾き有り１）
[State 30200, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30206
StateNo = 30206
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;--------------------三日月（傾き有り２）
[State 30200, Helper]
Type = Helper
Trigger1 = Time = 0
Persistent = 0
OwnPal = 1
PosType = P1
Pos = 0, 0
ID = 30207
StateNo = 30207
PauseMoveTime = 999999
SuperMoveTime = 999999
Name = " "

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]壱符エフェクト　三日月（傾き無し）
;--------------------------------------------------
;各Animについて
;30205	壱符エフェクト　三日月１
;30206	壱符エフェクト　三日月２
;30207	壱符エフェクト　三日月３
;30208	壱符エフェクト　三日月４
;
;各Varについて（St30205独自）
;  Var( 1)	エフェクトランダム
;  Var( 2)	拡大率
; FVar( 2)	拡大率
; FVar( 3)	拡大率増加量
;  Var( 4)	回転角
; FVar( 4)	回転角
;  Var( 6)	円（傾き有り）明度RG
;  Var( 7)	円（傾き有り）明度B
;
;------------------------------
[StateDef 30205]
Type = A
MoveType = I
Physics = N
Anim = 30205
SprPriority = 999

[State 30205, DestroySelf];消滅条件
Type = DestroySelf
Trigger1 = Time = 19

[State 30205, VarRandom];エフェクトランダム
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 30205, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = Anim + Var(1)

;--------------------明度
[State 30205, VarSet];明度RG初期化
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 256

[State 30205, VarSet];明度B初期化
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = 256

[State 30205, VarAdd];明度RG減少
Type = VarAdd
Trigger1 = Time = [1,12]
V = 6
Value = -21

[State 30205, VarAdd];明度B減少
Type = VarAdd
Trigger1 = Time = [1,18]
V = 7
Value = -14

[State 30205, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(6), Var(6), Var(7)

;--------------------拡大等
[State 30205, VarRandom];拡大率初期化
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 450, 500

[State 30205, VarSet];拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.001*Var(2)

[State 30205, VarSet];拡大率増加量初期化
Type = VarSet
Trigger1 = Time = 0
FV = 3
Value = 0.06*(2*FVar(2))

[State 30205, VarAdd];拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = FVar(3)

[State 30205, VarRandom];回転角初期化
Type = VarRandom
Trigger1 = Time = 0
V = 4
Range = 0, 359

[State 30205, VarSet];回転角初期化
Type = VarSet
Trigger1 = Time = 0
FV = 4
Value = Var(4)

[State 30205, VarAdd];回転角増加
Type = VarAdd
Trigger1 = Time > 0
FV = 4
Value = 9.9

[State 30205, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(4)
Scale = FVar(2), FVar(2)

[State 30205, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30205, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]壱符エフェクト　三日月（傾き有り１）
;--------------------------------------------------
;各Animについて
;30205	壱符エフェクト　三日月１
;30206	壱符エフェクト　三日月２
;30207	壱符エフェクト　三日月３
;30208	壱符エフェクト　三日月４
;
;各Varについて（St30206独自）
;  Var( 1)	エフェクトランダム
;  Var( 2)	拡大率
; FVar( 2)	拡大率
; FVar( 3)	拡大率増加量
; FVar( 4)	回転角
; FVar( 5)	Y方向拡大率
;  Var( 6)	円（傾き有り）明度RG
;  Var( 7)	円（傾き有り）明度B
;
;------------------------------
[StateDef 30206]
Type = A
MoveType = I
Physics = N
Anim = 30205
SprPriority = 999

[State 30206, DestroySelf];消滅条件
Type = DestroySelf
Trigger1 = Time = 19

[State 30206, VarRandom];エフェクトランダム
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 30206, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = Anim + Var(1)

;--------------------明度
[State 30206, VarSet];明度RG初期化
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 256

[State 30206, VarSet];明度B初期化
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = 256

[State 30206, VarAdd];明度RG減少
Type = VarAdd
Trigger1 = Time = [1,12]
V = 6
Value = -21

[State 30206, VarAdd];明度B減少
Type = VarAdd
Trigger1 = Time = [1,18]
V = 7
Value = -14

[State 30206, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(6), Var(6), Var(7)

;--------------------拡大等
[State 30206, VarRandom];拡大率初期化
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 450, 500

[State 30206, VarSet];拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.001*Var(2)

[State 30206, VarSet];拡大率増加量初期化
Type = VarSet
Trigger1 = Time = 0
FV = 3
Value = 0.085*(2*FVar(2))

[State 30206, VarAdd];拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = FVar(3)

[State 30206, VarRandom];回転角初期化
Type = VarRandom
Trigger1 = Time = 0
V = 4
Range = 0, 359

[State 30206, VarSet];回転角初期化
Type = VarSet
Trigger1 = Time = 0
FV = 4
Value = Var(4)

[State 30206, VarAdd];回転角増加
Type = VarAdd
Trigger1 = Time > 0
FV = 4
Value = 2.8

[State 30206, VarSet];Y方向拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0

[State 30206, VarAdd];Y方向拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 5
Value = 5.5

[State 30206, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(4)
Scale = FVar(2), FVar(2)*cos(Pi*FVar(5)/180)

[State 30206, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30206, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]壱符エフェクト　三日月（傾き有り２）
;--------------------------------------------------
;各Animについて
;30205	壱符エフェクト　三日月１
;30206	壱符エフェクト　三日月２
;30207	壱符エフェクト　三日月３
;30208	壱符エフェクト　三日月４
;
;各Varについて（St30207独自）
;  Var( 1)	エフェクトランダム
;  Var( 2)	拡大率
; FVar( 2)	拡大率
; FVar( 3)	拡大率増加量
; FVar( 4)	回転角
; FVar( 5)	Y方向拡大率
;  Var( 6)	円（傾き有り）明度RG
;  Var( 7)	円（傾き有り）明度B
;
;------------------------------
[StateDef 30207]
Type = A
MoveType = I
Physics = N
Anim = 30205
SprPriority = 999

[State 30207, DestroySelf];消滅条件
Type = DestroySelf
Trigger1 = Time = 19

[State 30207, VarRandom];エフェクトランダム
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 30207, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = Anim + Var(1)

;--------------------明度
[State 30207, VarSet];明度RG初期化
Type = VarSet
Trigger1 = Time = 0
V = 6
Value = 256

[State 30207, VarSet];明度B初期化
Type = VarSet
Trigger1 = Time = 0
V = 7
Value = 256

[State 30207, VarAdd];明度RG減少
Type = VarAdd
Trigger1 = Time = [1,12]
V = 6
Value = -21

[State 30207, VarAdd];明度B減少
Type = VarAdd
Trigger1 = Time = [1,18]
V = 7
Value = -14

[State 30207, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(6), Var(6), Var(7)

;--------------------拡大等
[State 30207, VarRandom];拡大率初期化
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 450, 500

[State 30207, VarSet];拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 0.001*Var(2)

[State 30207, VarSet];拡大率増加量初期化
Type = VarSet
Trigger1 = Time = 0
FV = 3
Value = 0.085*(2*FVar(2))

[State 30207, VarAdd];拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = FVar(3)

[State 30207, VarRandom];回転角初期化
Type = VarRandom
Trigger1 = Time = 0
V = 4
Range = 0, 359

[State 30207, VarSet];回転角初期化
Type = VarSet
Trigger1 = Time = 0
FV = 4
Value = Var(4)

[State 30207, VarAdd];回転角増加
Type = VarAdd
Trigger1 = Time > 0
FV = 4
Value = 5

[State 30207, VarSet];Y方向拡大率初期化
Type = VarSet
Trigger1 = Time = 0
FV = 5
Value = 0

[State 30207, VarAdd];Y方向拡大率増加
Type = VarAdd
Trigger1 = Time > 0
FV = 5
Value = 5.1

[State 30207, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = FVar(4)
Scale = FVar(2), FVar(2)*cos(Pi*FVar(5)/180)

[State 30207, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30207, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]弐符エフェクト
;--------------------------------------------------
;各Animについて
;30300	弐符エフェクト　輪
;30310	弐符エフェクト　棒１
;30311	弐符エフェクト　棒２
;30312	弐符エフェクト　棒３
;30313	弐符エフェクト　棒４
;
;各Varについて（St30300独自）
;  Var( 1)	明度
;  Var( 2)	ランダムエフェクト
; FVar( 1)	拡大率①
; FVar( 2)	拡大率②
; FVar( 3)	拡大率③
; FVar( 4)	拡大率上昇度
;
;------------------------------
[StateDef 30300]
Type = A
MoveType = I
Physics = N
Anim = 30300
SprPriority = 999

[State 30300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 0, 3

[State 30300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 30310+Var(2)
ID = 30310
Pos = 0, 0
PosType = P1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
SprPriority = 999
OnTop = 1
OwnPal = 1
RemoveOnGetHit = 0
IgnoreHitPause = 1

[State 30300, AssertSpecial]
Type = AssertSpecial
Trigger1 = Time >= 0
Flag = NoShadow

;----------エフェクト拡大率
[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 1.00

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 2
Value = 1.00

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 3
Value = 1.00

;----------エフェクト拡大率上昇度
[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 0
FV = 4
Value = 0.00

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 1
FV = 4
Value = 0.20

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 2
FV = 4
Value = 0.18

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 3
FV = 4
Value = 0.16

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 4
FV = 4
Value = 0.14

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 5
FV = 4
Value = 0.12

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 6
FV = 4
Value = 0.10

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 7
FV = 4
Value = 0.08

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 8
FV = 4
Value = 0.06

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 9
FV = 4
Value = 0.05

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 10
FV = 4
Value = 0.04

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 11
FV = 4
Value = 0.03

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 12
FV = 4
Value = 0.02

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 13
FV = 4
Value = 0.01

;----------エフェクト拡大率変化
[State 30300, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 1
Value = FVar(4)

[State 30300, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 2
Value = 0.75*FVar(4)

[State 30300, VarAdd]
Type = VarAdd
Trigger1 = Time > 0
FV = 3
Value = 0.50*FVar(4)

;----------エフェクトの明度
[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 0
V = 1
Value = 255

[State 30300, VarSet]
Type = VarSet
Trigger1 = Time = 8
V = 1
Value = 240

[State 30300, VarAdd]
Type = VarAdd
Trigger1 = Time > 8
V = 1
Value = -30

;----------３重エフェクト
[State 30300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 30300
ID = 30301
Pos = 0, 0
PosType = P1
BindTime = -1
RemoveTime = -1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
SprPriority = 999
OnTop = 1
OwnPal = 0

[State 30300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 30300
ID = 30302
Pos = 0, 0
PosType = P1
BindTime = -1
RemoveTime = -1
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
SprPriority = 999
OnTop = 1
OwnPal = 0

;----------透明化＆大きさ変更
[State 30300, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 30300, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(1), Var(1), Var(1)

[State 30300, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Value = 0
Scale = (240.0/256)*FVar(1), (240.0/256)*FVar(1)

[State 30300, ModifyExplod]
type = ModifyExplod
Trigger1 = NumExplod(30301) > 0
ID = 30301
Scale = (195.0/256)*FVar(2), (195.0/256)*FVar(2)

[State 30300, ModifyExplod]
type = ModifyExplod
Trigger1 = NumExplod(30302) > 0
ID = 30302
Scale = (140.0/256)*FVar(3), (140.0/256)*FVar(3)

;----------消滅条件
[State 30300, RemoveExplod]
Type = RemoveExplod
Trigger1 = Time = 16
ID = 30301

[State 30300, RemoveExplod]
Type = RemoveExplod
Trigger1 = Time = 16
ID = 30302

[State 30300, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 16

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]打撃エフェクト　小
;--------------------------------------------------
;各Animについて
; 6900		スカ
;31000		打撃エフェクト　小１
;31001		打撃エフェクト　小２
;31002		打撃エフェクト　小３
;31003		打撃エフェクト　小４
;
;各Varについて（St31000独自）
;  Var( 1)	ランダムエフェクト
;  Var( 2)	ランダムエフェクト
;
;------------------------------
[StateDef 31000]
Type = A
MoveType = I
Physics = N
Anim = 16900
SprPriority = 999

[State 31000, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 31000, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 0, 3

[State 31000, Explod]
Type = Explod
Trigger1 = Time = 0
SprPriority = 999
OwnPal = 1
OnTop = 1
PosType = P1
Pos = 0, 0
ID = 31000
Anim = 31000+Var(1)
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 31000, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]打撃エフェクト　中
;--------------------------------------------------
;各Animについて
; 6900		スカ
;31010		打撃エフェクト　中１
;31011		打撃エフェクト　中２
;31012		打撃エフェクト　中３
;31013		打撃エフェクト　中４
;
;各Varについて（St31010独自）
;  Var( 1)	ランダムエフェクト
;  Var( 2)	ランダムエフェクト
;
;------------------------------
[StateDef 31010]
Type = A
MoveType = I
Physics = N
Anim = 16900
SprPriority = 999

[State 31010, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 31010, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 0, 3

[State 31010, Explod]
Type = Explod
Trigger1 = Time = 0
SprPriority = 999
OwnPal = 1
OnTop = 1
PosType = P1
Pos = 0, 0
ID = 31000
Anim = 31010+Var(1)
PauseMoveTime = 999999
SuperMoveTime = 999999

[State 31010, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 1

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]打撃エフェクト　大
;--------------------------------------------------
;各Animについて
;31020		打撃エフェクト　大１
;31021		打撃エフェクト　大２
;31022		打撃エフェクト　大３
;31023		打撃エフェクト　大４
;31110		打撃拡散エフェクト　大１
;31111		打撃拡散エフェクト　大２
;31112		打撃拡散エフェクト　大３
;31113		打撃拡散エフェクト　大４
;
;各Varについて（St31020独自）
;  Var( 1)	ランダムエフェクト
;  Var( 2)	ランダムエフェクト
;
;------------------------------
[StateDef 31020]
Type = A
MoveType = I
Physics = N
Anim = 31110
SprPriority = 999

[State 31020, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 31020, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 31020, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 0, 3

[State 31020, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = Anim + Var(1)

[State 31020, Explod]
Type = Explod
Trigger1 = Time = 0
SprPriority = 999
OwnPal = 1
OnTop = 1
PosType = P1
Pos = 0, 0
ID = 31000
Anim = 31020+Var(2)
PauseMoveTime = 999999
SuperMoveTime = 999999

;--------------------明度変化
[State 31020, VarSet];B初期化
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 31020, VarSet];RG初期化
Type = VarSet
Trigger1 = Time = 0
V = 4
Value = 256

[State 31020, VarAdd];B減少
Type = VarAdd
Trigger1 = Time = [4,19]
V = 3
Value = -16

[State 31020, VarAdd];B減少
Type = VarAdd
Trigger1 = Time = [4,11]
V = 4
Value = -32

[State 31020, PalFX]
Type = PalFX
Trigger1 = Time >= 0
Time = 1
Add = 0, 0, 0
Mul = Var(4), Var(4), Var(3)

;--------------------消滅
[State 31020, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]カウンターヒットエフェクト
;--------------------------------------------------
;各Animについて
;31300		カウンターヒットエフェクト　白
;31301		カウンターヒットエフェクト　星１
;31302		カウンターヒットエフェクト　星２
;31303		カウンターヒットエフェクト　星３
;31304		カウンターヒットエフェクト　星４
;
;各Varについて（St31300独自）
;  Var( 1)	星大１　ランダムエフェクト
;  Var( 2)	星大１　ランダムエフェクト
;  Var( 3)	星中　　ランダムエフェクト
;  Var( 4)	星小１　ランダムエフェクト
;  Var( 5)	星小２　ランダムエフェクト
;  Var( 6)	星大１　X速度ランダム
;  Var( 7)	星大１　X速度ランダム
;  Var( 8)	星中　　X速度ランダム
;  Var( 9)	星小１　X速度ランダム
;  Var(10)	星小２　X速度ランダム
;  Var(11)	星大１　Y速度ランダム
;  Var(12)	星大１　Y速度ランダム
;  Var(13)	星中　　Y速度ランダム
;  Var(14)	星小１　Y速度ランダム
;  Var(15)	星小２　Y速度ランダム
;  Var(21)	白エフェクト　拡大率
;  Var(22)	白エフェクト　明度
;
;------------------------------
[StateDef 31300]
Type = A
MoveType = I
Physics = N
Anim = 31300
SprPriority = 999

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 2
Range = 0, 3

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 3
Range = 0, 3

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 4
Range = 0, 3

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 5
Range = 0, 3

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 6
Range = -90, -5

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 7
Range = 5, 90

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 8
Range = -90, 90

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 9
Range = -90, -5

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 10
Range = 5, 90

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 11
Range = -90, -30

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 12
Range = -90, -30

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 13
Range = -90, -30

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 14
Range = -90, -30

[State 31300, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 15
Range = -90, -30

[State 31300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 31301+Var(1)
ID = 31301
Pos = 0, 0
PosType = P1
Vel = 0.1*Var(6), 0.1*Var(11)
Accel = 0, 0.3
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 1.0, 1.0
SprPriority = 999
OnTop = 1
OwnPal = 1

[State 31300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 31301+Var(2)
ID = 31301
Pos = 0, 0
PosType = P1
Vel = 0.1*Var(7), 0.1*Var(12)
Accel = 0, 0.3
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 1.0, 1.0
SprPriority = 999
OnTop = 1
OwnPal = 1

[State 31300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 31301+Var(3)
ID = 31301
Pos = 0, 0
PosType = P1
Vel = 0.1*Var(8), 0.1*Var(13)
Accel = 0, 0.3
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.6, 0.6
SprPriority = 999
OnTop = 1
OwnPal = 1

[State 31300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 31301+Var(4)
ID = 31301
Pos = 0, 0
PosType = P1
Vel = 0.1*Var(9), 0.1*Var(14)
Accel = 0, 0.3
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
SprPriority = 999
OnTop = 1
OwnPal = 1

[State 31300, Explod]
Type = Explod
Trigger1 = Time = 0
Anim = 31301+Var(5)
ID = 31301
Pos = 0, 0
PosType = P1
Vel = 0.1*Var(10), 0.1*Var(15)
Accel = 0, 0.3
SuperMove = 1
SuperMoveTime = 999999
PauseMoveTime = 999999
Scale = 0.3, 0.3
SprPriority = 999
OnTop = 1
OwnPal = 1

;----------透過処理等
[State 31300, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 21
Value = 240

[State 31300, VarAdd] 
Type = VarAdd
Trigger1 = Time > 0
V = 21
Value = 10

[State 31300, VarSet] 
Type = VarSet
Trigger1 = Time = 0
V = 22
Value = 240

[State 31300, VarAdd] 
Type = VarAdd
Trigger1 = Time > 10
V = 22
Value = -24

[State 31300, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 31300, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 31300, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = 0.01*Var(21), 0.01*Var(21)

[State 31300, PalFX]
Type = PalFX
Trigger1 = 1
Time = 1
Add = 0, 0, 0
Mul = Var(22), Var(22), Var(22)

[State 31300, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 20
Trigger2 = Var(22) <= 0

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]ガードクラッシュエフェクト
;--------------------------------------------------
;各Animについて
;31400	ガードクラッシュエフェクト
;
;各Varについて（St31400独自）
; FVar( 1)	拡大率
;
;------------------------------
[StateDef 31400]
Type = A
MoveType = I
Physics = N
Anim = 31400
SprPriority = 999

;----------拡大率
[State 31400, VarSet] 
Type = VarSet
Trigger1 = Time = 0
FV = 1
Value = 0.5

[State 31400, VarAdd] 
Type = VarAdd
Trigger1 = Time = [1,4]
FV = 1
Value = 0.18

[State 31400, VarAdd] 
Type = VarAdd
Trigger1 = Time = [5,8]
FV = 1
Value = 0.16

[State 31400, VarAdd] 
Type = VarAdd
Trigger1 = Time = [9,12]
FV = 1
Value = 0.14

[State 31400, VarAdd] 
Type = VarAdd
Trigger1 = Time = [13,16]
FV = 1
Value = 0.12

[State 31400, VarAdd] 
Type = VarAdd
Trigger1 = Time > 16
FV = 1
Value = 0.10

;----------透過処理等
[State 31400, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 31400, Trans]
Type = Trans
Trigger1 = 1
Trans = Add

[State 31400, AngleSet]
Type = AngleSet
Trigger1 = Time = 0
Value = 20

[State 31400, AngleAdd]
Type = AngleAdd
Trigger1 = Time > 0
Value = 10

[State 31400, AngleDraw]
Type = AngleDraw
Trigger1 = 1
Scale = FVar(1), FVar(1)

;----------消滅条件
[State 31400, DestroySelf]
Type = DestroySelf
Trigger1 = Time = 32

;■■■■■■■■■■■■■■■■■■■■■■■■■
;	[エフェクト]防御エフェクト
;--------------------------------------------------
;各Animについて
;31500		防御エフェクト
;31510		防御拡散エフェクト１
;31511		防御拡散エフェクト２
;31512		防御拡散エフェクト３
;31513		防御拡散エフェクト４
;
;各Varについて（St31500独自）
;  Var( 1)	ランダムエフェクト
;  Var( 2)	明度B
;  Var( 3)	明度RG
;
;------------------------------
[StateDef 31500]
Type = A
MoveType = I
Physics = N
Anim = 31510
SprPriority = 999

[State 31500, AssertSpecial]
Type = AssertSpecial
Trigger1 = 1
Flag = NoShadow

[State 31500, VarRandom] 
Type = VarRandom
Trigger1 = Time = 0
V = 1
Range = 0, 3

[State 31500, ChangeAnim]
Type = ChangeAnim
Trigger1 = Time = 0
Value = Anim + Var(1)

[State 31500, Explod]
Type = Explod
Trigger1 = Time = 0
SprPriority = 999
OwnPal = 1
OnTop = 1
PosType = P1
Pos = 0, 0
ID = 31500
Anim = 31500
PauseMoveTime = 999999
SuperMoveTime = 999999

;--------------------明度変化
[State 31500, VarSet];B初期化
Type = VarSet
Trigger1 = Time = 0
V = 2
Value = 256

[State 31500, VarSet];RG初期化
Type = VarSet
Trigger1 = Time = 0
V = 3
Value = 256

[State 31500, VarAdd];B減少
Type = VarAdd
Trigger1 = Time = [4,19]
V = 2
Value = -16

[State 31500, VarAdd];B減少
Type = VarAdd
Trigger1 = Time = [4,11]
V = 3
Value = -32

[State 31500, PalFX]
Type = PalFX
Trigger1 = Time >= 0
Time = 1
Add = 0, 0, 0
Mul = Var(3), Var(3), Var(2)

;--------------------消滅
[State 31500, DestroySelf]
Type = DestroySelf
Trigger1 = AnimTime = 0

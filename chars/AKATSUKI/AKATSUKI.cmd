; キャラクター『アカツキ』のコマンドファイルです。
; コマンドに関する設定は４部構成になっています。
;==============================================================================
; Win版専用パート
;==============================================================================
;------------------------------------------------------------------------------
; ここはWin版から（正確にはLinux版から）追加された要素の二つ。
; コマンド関連の初期設定を任意に指定出来るようになった(`・ω・´)
;
;『ボタンリマップ』はボタン配置変更用の項目。
; 定義パートでいちいち変更しなくても良いようになっちゃった。
; 面倒臭い人用かな！（ﾏﾃｺﾗ
;
;『デフォルト設定』では各[Command]で省略した場合の
; 入力受付時間と入力記憶時間を予め決めておく項目。
;
;
; この２項目は省略可能。
;------------------------------------------------------------------------------
;-| ボタンリマップ（ボタンコンフィグ）|---------------------------------------- 第１部

[Remap]
x = x      ;Ｘボタンの入力判定を実際に押すボタンに割り当てる。
y = y      ;Ｙボタン　　　　　　　　　〃
z = z      ;Ｚボタン　　　　　　　　　〃
a = a      ;Ａボタン　　　　　　　　　〃
b = b      ;Ｂボタン　　　　　　　　　〃
c = c      ;Ｃボタン　　　　　　　　　〃
s = s      ;スタートボタン　　　　　　〃

;------------------------------------------------------------------------------
; 例えば「本来Ｘボタンで出す弱パンチをＢボタンに変えたい場合」なら、
;
; x = b
;
; で簡単に出来る。使わないボタンを使っているボタンに割り当てる事も可能。
;------------------------------------------------------------------------------
;-| デフォルト設定 |----------------------------------------------------------- 第２部

[Defaults]
command.time = 20  ;標準のコマンド入力受付時間。
                   ;各コマンドで省略している場合に有効。
                   ;このパラメータを消した場合、デフォルトは１フレームになる。
                   ;（　M.U.G.E.Nでの１フレーム　＝　１／６０秒　）

command.buffer.time = 5  ;標準のコマンド入力記憶時間。
                         ;入力した直後にコマンドを記憶し、
                         ;指を離してもコマンドが成功している状態を
                         ;ここで設定した時間の分維持する。
                         ;１～３０フレームまでの間で設定可能。
                         ;デフォルトは１フレーム。

;============================================================================== 第３部
; コマンド定義パート（入力キーを設定する）
;==============================================================================
;------------------------------------------------------------------------------
; ここがキーとボタンの組み合わせで格闘ゲームにおける
;『入力コマンド』を直接設定・編集するパート。
;
; 一つずつコマンドに名前を付けて入力キーを組み合わせる単純な作業になるけど、
; 組み合わせが独特だから覚えるのは難易度が少し高い。
;
; 下記で「書式の決まり」と「組み合わせに必要なアルファベットと記号」を
; 全て説明しましょう。
;------------------------------------------------------------------------------
;■書式の決まり■
;
; [Command]         ：入力コマンドを１個定義する。
; name = "***"      ：コマンド名を決める。大文字と小文字も区別される。
; command = ###     ：実際に入力するキーを組み合わせる。詳細は後述。
; time = &&&        ：入力受付時間を設定（オプション）。
; buffer.time = @@@ ：入力記憶時間を設定（オプション）。
;
; 小ネタでも説明している通り、登録が可能な数は最大『１２８個』まで。
;
;
;※『必須コマンド名』と書いてるコマンドは、システム側で処理してます。
;　コマンド名を変えたり、消してはいけません。キーの変更は出来ます。
;------------------------------------------------------------------------------
;■必要なアルファベットと記号■
;
; 上記の「command = ###」の『###』に該当する部分で、
; 組み合わせるキーとボタンを設定しなければならない。
;
; ※設定したキーやボタンはM.U.G.E.Nのオプションモードにある
;  「キーコンフィグ」にて設定したキーなどに対応しています。
;
; ★方向キー★（全て必ず大文字で）
;
; 　B 　：「後方」にキーを入れる（ Backward ）
; 　D 　：「下方」にキーを入れる（ Downward ）
; 　F 　：「前方」にキーを入れる（ Forward ）
; 　U 　：「上方」にキーを入れる（ Upward ）
;
; 　DB　：「後ろ斜め下」にキーを入れる（「D」と「B」が同時に入力された事を認識）
; 　UB　：「後ろ斜め上」にキーを入れる（「U」と「B」が同時に入力された事を認識）
; 　DF　：「前斜め下」にキーを入れる（「D」と「F」が同時に入力された事を認識）
; 　UF　：「前斜め上」にキーを入れる（「U」と「F」が同時に入力された事を認識）
;
; ★ボタン★（全て必ず小文字で）
;
; 　a 　：「Ａボタン」を押す
; 　b 　：「Ｂボタン」を押す
; 　c 　：「Ｃボタン」を押す
; 　x 　：「Ｘボタン」を押す
; 　y 　：「Ｙボタン」を押す
; 　z 　：「Ｚボタン」を押す
; 　s 　：「スタートボタン」を押す
;
; ★記号★（入力効果を変化させる命令）
;
; 　/ 　：（スラッシュ）キーやボタンを「押しっぱなし」にしている事を認識する場合に追加する
;
; 　　（例）：　/b       = Ｂボタンを押したままにする
; 　　　　　　　/F       = 前キーを押したままにする
; 　　　　　　　/U,z     = 上キーを押したままＺボタンを入力する
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　~ 　：（チルダ）キーやボタンが「離された時」を認識する場合に追加する
;
; 　　（例）：　~x       = Ｘボタンを離す
; 　　　　　　　~DF      =「前斜め下」のキーを離す
; 　　　　　　　~DB,F,c  =「後ろ斜め下」を離した後に前キー・Ｃボタンの順番に入力する
;
; 　　　　　　※「ボタンを離すまでの時間（溜め時間）」も設定する事が出来る
;
; 　　　　　　　~30x     = Ｘボタンを押したままにして、３０フレーム以上経ったら離す
; 　　　　　　　~50B,F,a = 後ろキーを５０フレームまで溜めて前キー・Ａボタンの順番に入力する
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　$ 　：（ドル）方向キーの「複数の内どれかが入力されている事」を認識する場合に追加する
;
; 　　（例）：　$B       =「後方」「後ろ斜め下」「後ろ斜め上」のどれかが入力されている状態
; 　　　　　　　$UF      =「前」「上」「前斜め上」のどれかが入力されている状態
;
; 　　　　　　※この記号は「方向キー」でしか使えません。
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　+ 　：（プラス）ボタンを「同時押し」している事を認識する場合に追加する
;
; 　　（例）：　x+y      = ＸボタンとＹボタンを同時押しする
; 　　　　　　　a+b+c    = ＡボタンとＢボタンとＣボタンを同時押しする
;
; 　　　　　　※この記号は「ボタン」でしか使えません。
;
;　　━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
;
; 　> 　：（グレーターザン）大なり（Win版で追加された記号）
; 　　　　　　　　　　　　「他のキーが入力されていない事を確認して、そのキーを押す」場合
;
; 　　（例）：　a,>~a    = Ａボタン以外が入力されていない状態でＡボタンを離す
; 　　　　　　　F,>~F,>F = 前キー以外が入力されていない状態で前キーを離し、
;　　　　　　　　　　　　　もう一度前キーを入力する
;
;-------------------------------------------------------------------------------
; ●これらの記号は全て組み合わせて使う事が出来る●
;
; 　　（例）：　~80$DB,DF,F,/a+y+c
; 　　　　　　　
; 　　　　　　「後方」「下」「後ろ斜め下」のどれかを８０フレームまで溜めて
; 　　　　　　「前斜め下」→「前」を入力した後、ＡとＹとＣを同時押ししたままにする
;


;------------------------------------------------------------------------------
;-| 超必殺技 |-----------------------------------------------------------------

;※名前が同じならば、違うコマンドでも同じステートの技を出す事が可能。
[Command]
name = "神風"
command = a+b+c

[Command]
name = "神風"
command = z

[Command]
name = "特攻人間迫砲"
command = D, D, b+c

[Command]
name = "特攻人間迫砲"
command = D, /D, b+c

[Command]
name = "特攻電光弾"
command = D, F, b+c

[Command]
name = "特攻徹甲脚"
command = D, B, b+c

[Command]
name = "特攻人間迫砲"
command = D, D, y

[Command]
name = "特攻人間迫砲"
command = D, /D, y

[Command]
name = "特攻電光弾"
command = D, F, y

[Command]
name = "特攻徹甲脚"
command = D, B, y

;------------------------------------------------------------------------------
;-| 必殺技 |-------------------------------------------------------------------
[Command]
name = "電光弾A"
command = D, DF, F, a

[Command]
name = "電光弾B"
command = D, DF, F, b

[Command]
name = "電光弾C"
command = D, DF, F, c

[Command]
name = "徹甲脚A"
command = D, B, a

[Command]
name = "徹甲脚B"
command = D, B, b

[Command]
name = "徹甲脚C"
command = D, B, c

[Command]
name = "人間迫砲A"
command = D, D, a

[Command]
name = "人間迫砲B"
command = D, D, b

[Command]
name = "人間迫砲C"
command = D, D, c

;------------------------------------------------------------------------------
;-| キー２回連続入力 |---------------------------------------------------------

[Command]
name = "FF"       ;必須コマンド名
command = F, F
time = 10

[Command]
name = "BB"       ;必須コマンド名
command = B, B
time = 10

;------------------------------------------------------------------------------
;-| 同時押し |-----------------------------------------------------------------

[Command]
name = "recovery" ;必須コマンド名
command = x+y
time = 1

[Command]
name = "a+b"
command = a+b
time = 1

[Command]
name = "a+b"
command = x
time = 1

[Command]
name = "b+c"
command = b+c
time = 1

[Command]
name = "b+c"
command = y
time = 1

[Command]
name = "a+c"
command = a+c
time = 1

;------------------------------------------------------------------------------
;------------------------------------------------------------------------------
;-| ボタン単発 |---------------------------------------------------------------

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

[command]
name = "fwd"
command = F
time = 1

[command]
name = "back"
command = B
time = 1

[command]
name = "up"
command = U
time = 1

[command]
name = "down"
command = D
time = 1

[Command]
name = "start"
command = s
time = 1

;---------------------------
[Command]
name = "hold_a"
command = /a

[Command]
name = "hold_b"
command = /b

[Command]
name = "hold_c"
command = /c

;------------------------------------------------------------------------------
;-| 方向キー |-----------------------------------------------------------------

[Command]
name = "holdfwd"   ;必須コマンド名
command = /$F
time = 1

[Command]
name = "holdback"  ;必須コマンド名
command = /$B
time = 1

[Command]
name = "holdup"    ;必須コマンド名
command = /$U
time = 1

[Command]
name = "holddown"  ;必須コマンド名
command = /$D
time = 1

;============================================================================== 第４部
; ステートエントリーパート（技などを出せるようにするための条件を設定）
;==============================================================================
;------------------------------------------------------------------------------
; コマンド名と入力するコマンドを設定しただけじゃ意味が無いので、ここから
;「実際に入力したコマンドでどの番号のステートをどういう条件で出せるか」
; を決めなければならない。
;
; ステートコントローラ「ChangeState」しか使わないけど、
; そんなに難しくないのでトリガーを覚えてたらすぐ出来る。
;
; ここさえ押さえておけば簡単なトリガー設定の流れは覚えられるかと。
;
; エントリーの順番にはある程度の法則があるけど、
; おまけフォルダの「小ネタ.txt」を参照。（波動拳が暴発ﾅﾝﾀﾗｶﾝﾀﾗ）
;
; ChangeStateなどステートコントローラの基本的な設置例は
; おまけフォルダの「テンプレート.txt」を参照。
;------------------------------------------------------------------------------
; ■準常時監視ステート（－１）■
; コマンドファイル（のステートエントリーパート）に必要な項目です。
; 絶対に消してはいけないので要注意。
;
; 通常の食らい状態以外の「P2StateNo」や「TargetState」等で制御された、
; 作成者が任意に指定した相手側の食らいステートに限り、
; 登録したステートコントローラが有効にはなりません。
;------------------------------------------------------------------------------

[Statedef -1] ;←この行は絶対に消さないでね。必須項目です。

[State -1, 神風]
type = ChangeState
triggerall = var(59)=0 && (command = "神風")
triggerall = (StateType != A)
triggerall = Power >= 3000
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410 || stateno = 1400 || stateno = 1410 || stateno = 1420
trigger2 = movecontact
trigger3 = ProjContactTime(1200) = 1 
value = 2500

[State -1, 特攻人間迫砲]
type = ChangeState
triggerall = var(59)=0 && (command = "特攻人間迫砲")
triggerall = (StateType != A)
triggerall = Power >= 1000
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410 || stateno = 1400 || stateno = 1410 || stateno = 1420
trigger2 = movecontact
trigger3 = ProjContactTime(1200) = 1 
value = 2200

[State -1, 空中特攻徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "特攻徹甲脚")
triggerall = (StateType = A)
triggerall = Power >= 1000
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615 || stateno = 1400 || stateno = 1410 || stateno = 1420 || stateno = [1300,1360]
trigger2 = movecontact
trigger3 = ProjContactTime(1200) = 1 
value = 2150

[State -1, 地上特攻徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "特攻徹甲脚")
triggerall = (StateType != A)
triggerall = Power >= 1000
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410 || stateno = 1400 || stateno = 1410 || stateno = 1420
trigger2 = movecontact
trigger3 = ProjContactTime(1200) = 1 
value = 2100

[State -1, 空中特攻電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "特攻電光弾")
triggerall = (StateType = A)
triggerall = Power >= 1000
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615 || stateno = 1400 || stateno = 1410 || stateno = 1420 || stateno = [1300,1360]
trigger2 = movecontact
trigger3 = ProjContactTime(1200) = 1 
value = 2050

[State -1, 地上特攻電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "特攻電光弾")
triggerall = (StateType != A)
triggerall = Power >= 1000
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410 || stateno = 1400 || stateno = 1410 || stateno = 1420
trigger2 = movecontact
trigger3 = ProjContactTime(1200) = 1 
value = 2000




[State -1, 空中C電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "電光弾C")
triggerall = (StateType = A)
triggerall = NumProjID(1200) = 0
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1260

[State -1, 空中B電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "電光弾B")
triggerall = (StateType = A)
triggerall = NumProjID(1200) = 0
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1250

[State -1, 空中A電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "電光弾A")
triggerall = (StateType = A)
triggerall = NumProjID(1200) = 0
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1240

[State -1, C電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "電光弾C")
triggerall = (StateType != A)
triggerall = NumProjID(1200) = 0
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1220

[State -1, B電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "電光弾B")
triggerall = (StateType != A)
triggerall = NumProjID(1200) = 0
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1210

[State -1, A電光弾]
type = ChangeState
triggerall = var(59)=0 && (command = "電光弾A")
triggerall = (StateType != A)
triggerall = NumProjID(1200) = 0
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1200

[State -1, 空中C徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "徹甲脚C")
triggerall = (StateType = A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1360

[State -1, 空中B徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "徹甲脚B")
triggerall = (StateType = A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1350

[State -1, 空中A徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "徹甲脚A")
triggerall = (StateType = A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1340

[State -1, 地上C徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "徹甲脚C")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1320

[State -1, 地上B徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "徹甲脚B")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1310

[State -1, 地上A徹甲脚]
type = ChangeState
triggerall = var(59)=0 && (command = "徹甲脚A")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1300

[State -1, C人間迫砲]
type = ChangeState
triggerall = var(59)=0 && (command = "人間迫砲C")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1420

[State -1, B人間迫砲]
type = ChangeState
triggerall = var(59)=0 && (command = "人間迫砲B")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1410

[State -1, A人間迫砲]
type = ChangeState
triggerall = var(59)=0 && (command = "人間迫砲A")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 210 || stateno = 215 || stateno = 225 || stateno = 400 || stateno = 410
trigger2 = movecontact
value = 1400

[State -1, 地上投げ]
type = ChangeState
triggerall = var(59)=0 && (command = "a+b")
triggerall = (StateType != A)
trigger1 = Ctrl
trigger1 = command != "holddown"
value = 800

[State -1, 空中投げ]
type = ChangeState
triggerall = var(59)=0 && (command = "a+b")
triggerall = (StateType = A)
trigger1 = Ctrl
value = 850

[State -1, 空中攻性防禦]
type = ChangeState
triggerall = var(59)=0 && (command = "b+c")
triggerall = (StateType = A)
trigger1 = Ctrl
value = 3020

[State -1, 屈攻性防禦]
type = ChangeState
triggerall = var(59)=0 && (command = "b+c")
triggerall = var(59)=0 && (command = "holddown")
triggerall = (StateType != A)
trigger1 = Ctrl
value = 3010

[State -1, 地上攻性防禦]
type = ChangeState
triggerall = var(59)=0 && (command = "b+c")
triggerall = (command != "holddown")
triggerall = (StateType != A)
trigger1 = Ctrl
value = 3000

[State -1, 瓦割リ]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType = A)
triggerall = var(59)=0 && (command = "holddown")
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600 || stateno = 610 || stateno = 615
trigger2 = movecontact
value = 1020

[State -1, 顎割リ]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType != A)
triggerall = var(59)=0 && (command = "holdfwd")
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 400 || stateno = 401 || stateno = 215 || stateno = 410 || stateno = 210 || stateno = 225
trigger2 = movecontact
value = 1010

[State -1, 兜割リ]
type = ChangeState
triggerall = var(59)=0 && (command = "b")
triggerall = (StateType != A)
triggerall = var(59)=0 && (command = "holdfwd")
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 400 || stateno = 401 || stateno = 215 || stateno = 410 || stateno = 210 || stateno = 225
trigger2 = movecontact
value = 1000

[State -1, 立近C]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType != A)
triggerall = p2bodydist x <= 25
triggerall = command != "holddown"
trigger1 = Ctrl
value = 225

[State -1, 立近B]
type = ChangeState
triggerall = var(59)=0 && (command = "b")
triggerall = (StateType != A)
triggerall = p2bodydist x <= 25
triggerall = command != "holddown"
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 400 || stateno = 401 || stateno = 410
trigger2 = movecontact
value = 215

[State -1, 立A]
type = ChangeState
triggerall = var(59)=0 && (command = "a")
triggerall = (StateType != A)
triggerall = command != "holddown"
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 201 || stateno = 400 || stateno = 401
trigger2 = movecontact
trigger3 = Stateno = 201
trigger3 = AnimElem = 3, >= 2
trigger3 = command != "holddown"
value = 200

[State -1, 立A派生]
type = ChangeState
triggerall = var(59)=0 && (command = "a")
triggerall = (StateType != A)
triggerall = command != "holddown"
trigger1 = 0
trigger2 = var(17) = 1
trigger2 = stateno = 200
trigger2 = movecontact
trigger3 = Stateno = 200
trigger3 = AnimElem = 3, >= 2
trigger3 = command != "holddown"
value = 201

[State -1, 立遠B]
type = ChangeState
triggerall = var(59)=0 && (command = "b")
triggerall = (StateType != A)
triggerall = p2bodydist x > 25
triggerall = command != "holddown"
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 400 || stateno = 401 ||stateno = 215 || stateno = 410
trigger2 = movecontact
value = 210

[State -1, 立遠C]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType != A)
triggerall = p2bodydist x > 25
triggerall = command != "holddown"
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 400 || stateno = 401 || stateno = 215 || stateno = 410 || stateno = 210
trigger2 = movecontact
value = 220

[State -1, 屈A]
type = ChangeState
triggerall = var(59)=0 && (command = "a")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 401
trigger2 = movecontact
trigger3 = Stateno = 401
trigger3 = AnimElem = 3, >= 2
trigger3 = command = "holddown"
value = 400

[State -1, 屈A派生]
type = ChangeState
triggerall = var(59)=0 && (command = "a")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = 0
trigger2 = var(17) = 1
trigger2 = stateno = 400
trigger2 = movecontact
trigger3 = Stateno = 400
trigger3 = AnimElem = 3, >= 2
trigger3 = command = "holddown"
value = 401

[State -1, 屈B]
type = ChangeState
triggerall = var(59)=0 && (command = "b")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 200 || stateno = 201 || stateno = 400 || stateno = 401 || stateno = 215
trigger2 = movecontact
value = 410

[State -1, 屈C]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType != A)
triggerall = command = "holddown"
trigger1 = Ctrl
value = 420

[State -1, 空A]
type = ChangeState
triggerall = var(59)=0 && (command = "a")
triggerall = (StateType = A)
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = Ctrl
value = 600

[State -1, 斜空B]
type = ChangeState
triggerall = var(59)=0 && (command = "b")
triggerall = (StateType = A)
triggerall = Vel X != 0
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600
trigger2 = movecontact
value = 615

[State -1, 垂直空B]
type = ChangeState
triggerall = var(59)=0 && (command = "b")
triggerall = (StateType = A)
triggerall = Vel X = 0
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = Ctrl
trigger2 = var(17) = 1
trigger2 = stateno = 600
trigger2 = movecontact
value = 610

[State -1, 斜空C]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType = A)
triggerall = Vel X != 0
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = Ctrl
value = 625

[State -1, 垂直空C]
type = ChangeState
triggerall = var(59)=0 && (command = "c")
triggerall = (StateType = A)
triggerall = Vel X = 0
triggerall = stateno != 610
triggerall = stateno != 615
triggerall = stateno != 620
triggerall = stateno != 625
trigger1 = Ctrl
value = 620


;==============================================================================
; 移動関連
;==============================================================================
;------------------------------------------------------------------------------

[State -1, フロントステップ]
type = ChangeState
value = 100
triggerall = var(59)=0
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, バックステップ]
type = ChangeState
value = 4000
triggerall = var(59)=0
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, 受身]
type = ChangeState
triggerall = var(30) = 0
triggerall = stateno = 5100
trigger1 = var(59)=0 && (command = "a")
trigger2 = var(59)=0 && (command = "b")
trigger3 = var(59)=0 && (command = "c")
trigger4 = var(59)=0 && (command = "x")
trigger5 = var(59)=0 && (command = "y")
trigger6 = var(59)=0 && (command = "z")
value = 4000

[State -1, 前転]
type = ChangeState
triggerall = var(59)=0 && (command = "y")
triggerall = (StateType != A)
triggerall = var(59)=0 && (command = "holdfwd")
trigger1 = Ctrl
value = 4000


;Movimientos basicos
;-------------------

；sidou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = ctrl || (stateno = 20) || (stateno = 0) || (stateno = 21)
triggerall = (p2statetype!=A)
triggerall = p2bodydist X = [-5,30]
Trigger1 = Facing = 1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = -1 
Trigger2 = enemynear(0),Facing = -1
value = 400
；通常投げ
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = ctrl || (stateno = 20) 
triggerall = (p2statetype!=A)
triggerall = p2bodydist X = [-5,12]
triggerall = (p2movetype!=H)
Trigger1 = Facing = -1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = 1 
Trigger2 = enemynear(0),Facing = -1
value = 800
；通常投げ
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype =A
triggerall =  (p2statetype!=L) 
TriggerAll = P2BodyDist X - Var(58) * Enemynear,Vel x * 2 - Vel X * 2 = [-30,15]
TriggerAll = P2BodyDist Y + Enemynear,const(movement.yaccel) / 2 * 4 + const(movement.yaccel) / 2 * 4 + (Enemynear,Vel y * 2) + (Vel y * 2) = [-60,-10]
trigger1 = ctrl || (stateno = [40,50]) 
trigger1 = (p2statetype=A)
trigger1 = (p2movetype!=H)
value = 850
;kamikaze
[State -1, kubigari]
type = ChangeState
value = 2500
triggerall = var(59)=1 && roundstate=2 && statetype !=A && power>=3000
triggerall = ctrl || (stateno = 20) || (stateno = 100) || (stateno = [200,600]) 
trigger1 = (p2movetype=A) && (p2statetype!=A)
;trigger1 = (p2life>300) || (life<400)
trigger1 = p2bodydist X =[-5,100]
;syouryuu
[State -1, kubigari]
type = ChangeState
value = 2200
triggerall = var(59)=1 && roundstate=2 && statetype !=A && power>=1000
triggerall = ctrl || (stateno = 20) || (stateno = 100) || (stateno = [200,600]) 
triggerall = (p2movetype=A) && (p2statetype!=A)
triggerall = p2bodydist X =[-5,30]
Trigger1 = Facing = -1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = 1 
Trigger2 = enemynear(0),Facing = -1
;syouryuu
[State -1, kubigari]
type = ChangeState
value = 1400
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = ctrl || (stateno = 20) || (stateno = 100) || (stateno = [200,600]) 
trigger1 = (p2statetype=A) && (p2movetype!=H) 
trigger1 = p2bodydist X =[-30,30]
;syouryuu
[State -1, kubigari]
type = ChangeState
value = 1400
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = ctrl || (stateno = 20) || (stateno = 100) || (stateno = [200,600]) 
triggerall = (p2movetype=A) 
triggerall = p2bodydist X =[-5,30]
Trigger1 = Facing = -1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = 1 
Trigger2 = enemynear(0),Facing = -1
;kouseisyagami 
[State -1, kubigari]
type = ChangeState
value = 4000
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = ctrl || (stateno = 20) || (stateno = 100) 
triggerall = (p2movetype=A)
triggerall = p2bodydist X >30
Trigger1 = Facing = -1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = 1 
Trigger2 = enemynear(0),Facing = -1
;kouseisyagami 
[State -1, kubigari]
type = ChangeState
value = 3010
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = ctrl || (stateno = 20) || (stateno = 100) 
triggerall = (p2movetype=A) && (p2statetype=C)
triggerall = p2bodydist X =[-5,100]
Trigger1 = Facing = -1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = 1 
Trigger2 = enemynear(0),Facing = -1
;kouseisyagami 
[State -1, kubigari]
type = ChangeState
value = 3000
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = ctrl || (stateno = 20) || (stateno = 100) 
triggerall = (p2movetype=A) 
Trigger1 = Facing = -1
Trigger1 = enemynear(0),Facing = 1 
Trigger2 = Facing = 1 
Trigger2 = enemynear(0),Facing = -1
[State -1, kubigari]
type = ChangeState
value = 3020
triggerall = var(59)=1 && roundstate=2 && statetype =A
triggerall = ctrl || (stateno = [40,50]) 
trigger1 = (p2movetype=A) 
[State -1, 受身]
type = ChangeState
triggerall = var(30) = 0
triggerall = stateno = 5100
trigger1 = var(59)=1 && roundstate=2 
value = 4000
[State -1, Guard(AI)]
Type = ChangeState
Value = 120
triggerall = var(59)=1 && roundstate = 2
TriggerAll = Ctrl||(StateNo=[20,22])||(StateNo=100&&Time>12)
TriggerAll = StateNo!=[120,155]
Trigger1 = P2StateType!=A
Trigger1 = P2Dist X>=0
Trigger1 = InGuardDist
Trigger1 = !EnemyNear,hitdefattr=SCA,NT,ST,HT
Trigger2 = !EnemyNear,hitdefattr=SCA,NT,ST,HT
Trigger2 = P2MoveType=A
Trigger2 = P2Dist X<0
Trigger3 = Enemy,NumHelper>0||Enemy,NumProj>0
Trigger3 = InGuardDist
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) && power>=3000
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 210) 
trigger1 = movehit
value = 2500
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 210) 
trigger1 = movehit
value = 1010
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 210) 
trigger1 = movecontact
value = 1000
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 410) 
trigger1 = movecontact
value = 210
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 400) 
trigger1 = movecontact
value = 410
；sidou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist 
trigger1 = ctrl || (stateno = 20) || (stateno = 0) || (stateno = 21)
trigger1 = (p2statetype!=A)
trigger1 = p2bodydist X = [-5,30]
value = 400
；sidou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) && (prevstateno!=1000)
triggerall = !inguarddist 
trigger1 = ctrl || (stateno = 20) || (stateno = 0) || (stateno = 21)
trigger1 = (p2statetype!=A) && p2movetype=H
trigger1 = NumProjID(1200) > 0
value = 1010
；sidou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype =A && p2statetype =A
triggerall =  (p2statetype!=L) && power>=1000
triggerall = !inguarddist
TriggerAll = P2BodyDist X - Var(58) * Enemynear,Vel x * 2 - Vel X * 2 = [-30,40]
TriggerAll = P2BodyDist Y + Enemynear,const(movement.yaccel) / 2 * 4 + const(movement.yaccel) / 2 * 4 + (Enemynear,Vel y * 2) + (Vel y * 2) = [-60,-10]
trigger1 = ctrl || (stateno = 1360) 
trigger1 = movehit && time>20
trigger1 = enemynear,GetHitVar(hitcount)<10
trigger2 = ctrl || (stateno = 1400) 
trigger2 = movehit 
value = 2150
；sidou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype =A && p2statetype !=A
triggerall =  (p2statetype!=L) && power>=1000
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 1400) 
trigger1= moveguarded
value = 2050
;kuuyuutekkou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype =A && p2statetype =A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = [30000,3030]) 
trigger1 = movehit
Trigger1 = P2BodyDist Y + Enemynear,const(movement.yaccel) / 2 * 4 + const(movement.yaccel) / 2 * 4 + (Enemynear,Vel y * 2) + (Vel y * 2) = [-70,0]
Trigger1 = P2BodyDist X - Var(58) * Enemynear,Vel x * 2 - Vel X * 2 = [-5,40]
trigger2 = ctrl || (stateno = 615)
trigger2 = movehit
value = 1360
[State -1]
type = ChangeState
triggerall=vel x!=0
triggerall = var(59)=1 && roundstate=2 && statetype =A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 600) 
trigger1 = movecontact
trigger2= ctrl || (stateno = [40,50]) 
trigger2= p2statetype!=A
trigger2 = p2bodydist X = [-30,50]
Trigger2 = Pos Y + const(movement.yaccel) / 2 * 36 + (Vel y * 6) <= -5
Trigger2 = Pos Y + const(movement.yaccel) / 2 * 81 + (Vel y * 9) >= 0
Trigger2 = Pos Y + const(movement.yaccel) / 2 * 36 + (Vel y * 6) >= (Enemynear,const(size.head.pos.y) / ((Enemynear,StateType = C) + 1) + 10)
trigger3= ctrl || (stateno = [40,50]) 
trigger3= p2statetype=A && p2movetype!=H
Trigger3 = P2BodyDist X - Var(58) * Enemynear,Vel x * 2 - Vel X * 2 = [-30,40]
Trigger3 = P2BodyDist Y + Enemynear,const(movement.yaccel) / 2 * 4 + const(movement.yaccel) / 2 * 4 + (Enemynear,Vel y * 2) + (Vel y * 2) = [-70,0]
value = 615
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype =A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist 
trigger1 = ctrl || (stateno = [40,50]) 
trigger1 = p2statetype=A
trigger1 = p2bodydist X = [-5,30]
value = 600

[State -1,kopann]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=a
triggerall = !inguarddist 
triggerall = Ctrl || (stateno = 20)  || (stateno = 0) || (stateno = 100) || (stateno = 21)  
trigger1 = p2statetype = L && p2bodydist X<50 && backedgedist<50
trigger2 = enemynear,GetHitVar(hitcount)<4
trigger2 = p2statetype = L && p2bodydist X<70
value = 420
[State -1,kopann]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=a
triggerall = !inguarddist 
triggerall = Ctrl || (stateno = 20)  || (stateno = 0) || (stateno = 100) || (stateno = 21)  
trigger1 = p2statetype = L && p2bodydist X<50
trigger2 = p2stateno=[805,806]
value = 105


;ジャンプ
[State -1, Dash]
type = ChangeState
value = 40
triggerall = var(59) = 1 && RoundState = 2 && p2statetype!=L
triggerall = statetype != A && ctrl
triggerall = !inguarddist && (p2stateno!=[805,806])
trigger1 = P2BodyDist X =[-5,100]
trigger1 = P2movetype=H
trigger1 = P2statetype=A 
trigger1 = enemynear,GetHitVar(hitcount)>1
;trigger2 = P2statetype!=A && stateno!=0
;trigger2 = p2bodydist X = [31,120]
;trigger2 = random<=800 
ctrl = 1
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 ;&& statetype !=A
triggerall =  (p2statetype!=L) && power>=1000
triggerall = !inguarddist
trigger1 = ctrl || (stateno = 1320) 
trigger1 = movehit && time>=23
value = 2150
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall =  (p2statetype!=L) 
triggerall = !inguarddist
trigger1 = ctrl || (stateno = [3000,3030]) 
trigger1 = movehit
value = 1320


[state -2,AI]
type = varset
trigger1 = var(24) = 1      ;AI判定
trigger1 = stateno =1200  ;特定の技のステート
v = 57        ;var(56)を使用
value = 800   ;180フレーム（３秒間）

[state -2,AI]
type = varadd
trigger1 = var(57) > 0
var(57) = -1

[state -2,AI]
type = varset
trigger1 = var(24) = 1      ;AI判定
trigger1 = stateno =1010  ;特定の技のステート
v = 58        ;var(56)を使用
value = 100   ;180フレーム（３秒間）

[state -2,AI]
type = varadd
trigger1 = var(58) > 0
var(58) = -1

；sidou
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = NumProjID(1200) = 0
triggerall = !inguarddist && stateno!=0
triggerall = ctrl || (stateno = 20) || (stateno = 0) || (stateno = 21)
trigger1 = (p2statetype!=A) && var(57)=0
trigger1 = p2bodydist X >150
value = 1200
[State -1]
type = ChangeState
triggerall = var(59)=1 && roundstate=2 && statetype !=A
triggerall = NumProjID(1200) = 0
triggerall = !inguarddist ;&& stateno!=0
triggerall = ctrl || (stateno = 20) || (stateno = 0) || (stateno = 21)
trigger1 = (p2statetype=A)
trigger1 = p2movetype=H && var(58)=0
trigger2 = (p2statetype=L)
trigger3 = (p2stateno=[805,806])
value = 1210
;立ち回り用・歩き
[State -1, Walk]
type = ChangeState
value = 100
triggerall = var(59) = 1 && RoundState = 2
triggerall = !inguarddist
triggerall= statetype != A
triggerall = p2statetype != A && p2statetype!=L
triggerall = ctrl && stateno != 100
trigger1 = P2BodyDist X > 200
trigger2 = P2BodyDist X > 150
trigger2 = NumProjID(1200) > 0

;立ち回り用・歩き
[State -1, Walk]
type = ChangeState
value = 20
triggerall = var(59) = 1 && RoundState = 2
triggerall = !inguarddist
trigger1 = statetype != A
trigger1 = ctrl && stateno != 20 && stateno!=[120,155]
trigger1 = P2statetype!=L
trigger1 = statetype != L
ctrl = 1

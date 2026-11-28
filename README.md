# formal-first-mnist-mlp

MNIST でニューラルネットワークを学習する研究を、実験の前に Lean で宣言し、「ML研究の信頼性条件」の表のとおりに検証する試行。形は、[formal-first-diabetes-regression-8](https://github.com/auto-res2/formal-first-diabetes-regression-8) と同じ。

これまでの表は、線形回帰の研究だけを見て作った。タスクを変えて、表が当てはまるか、足りない観点が無いかを見る。

研究の指示: MNIST データセットでニューラルネットワークを学習し、テストデータに対する正解率が 0.97 を上回るかを調べる

```
C01（メインの claim）: C03〜C12 がすべて成り立ち、検証される正解率 > 0.97
├─ L01 共通の補題 ─ R01〜R05
├─ C03 データセット X をダウンロードする ─ L01、R06〜R11
├─ C04 データセット X を、関数 F で読み込む ─ L01、R12〜R21
├─ C05 データ D を、関数 F で前処理する（訓練データ） ─ L01、R22〜R27
├─ C06 データ D を、関数 F で前処理する（テストデータ） ─ L01、R28〜R33
├─ C07 モデル M を、関数 F で初期化する ─ L01、R34〜R41
├─ C08 モデル M を、データ D で、関数 F で学習する ─ L01、R42〜R54
├─ C09 モデル M で、データ D を、関数 F で推論する ─ L01、R55〜R64
├─ C10 予測値 P と正解 Y から、評価指標を、関数 F で計算する ─ L01、R65〜R73
├─ C11 計算環境 E を使用する ─ L01、R74〜R83
└─ C12 コードと依存ライブラリ K を使用する ─ L01、R84〜R88
```

## 実験

- データ: MNIST（`mnist.npz`。訓練 60,000 件、テスト 10,000 件。分け方は、ファイルが定めるもの）
- 前処理: 画素の値を 255 で割り、画像ごとに 1 行に並べる
- モデル: 全結合 2 層（784 → 128 → 10、ReLU）。PyTorch、CPU
- 学習: ミニバッチの確率的勾配降下法（学習率 0.1、バッチ 64、3 エポック、シード 0）
- 評価指標: テストデータに対する正解率

## 結果

本番は 1 回実行した（[実験の run](https://github.com/auto-res2/formal-first-mnist-mlp/actions/runs/46116681447)、[検証の run](https://github.com/auto-res2/formal-first-mnist-mlp/actions/runs/46116747117)）。

- `main_claim`: C01 は偽。C03〜C12 はすべて真で、検証される正解率が 0.9577 で、0.97 を上回らない
- 100 claims: 真 56、偽 1、公理 26、検証不能 17
  - 検証不能の 17 は、仕様 S についての 14 行（判定する検証器が無い）、「実験コードは、記録の処理に干渉していない」、「agent は、テストデータの中身を閲覧していない」、「宣言したデータセットは、LeCun らの MNIST データセットである」
- 検証される値は [`formal/lean/Values.lean`](formal/lean/Values.lean)、各 claim の判定の定理は [`formal/lean/Theorems.lean`](formal/lean/Theorems.lean)。どちらも検証の run が生成したもの
- 論文: [`report/report.pdf`](report/report.pdf)（文は、claims の説明の文と、検証の結果から、[`formal/write_report.py`](formal/write_report.py) が機械的に作る）

## 置いてあるもの

- スキーマ: [`formal/claims.json`](formal/claims.json)（共通の記号、宣言、claims の形式化、値の取り方。検証の結果もここに書く）
  - claim 1 つが Lean の命題 1 つで、命題の名前が claim の ID
  - `formal/lean/Spec.lean` は、ここから生成する（commit しない）
- 実験コード: [`src/run_experiment.py`](src/run_experiment.py)、[`src/mnist_mlp.py`](src/mnist_mlp.py)（工程ごとの関数。記録を取る処理は持たない）
- artifact への記録: 実験コードの外で行う
  - [`formal/cli.py`](formal/cli.py) の `execute`: データのダウンロード、計算機の計測、実行中のプロセスの計測、言語と依存ライブラリの版の記録（実験のプロセスの外）
  - [`formal/observe/sitecustomize.py`](formal/observe/sitecustomize.py): 宣言された関数の呼び出しの記録（実験のプロセスの中）。引数、渡されたデータと返したデータのチェックサム、モデルの構造とパラメータのチェックサム、モデルに渡された行、モデルのモード、最適化手法、損失関数、シードの設定、使われた乱数生成器（乱数は、実験コードが呼んだ所だけを見る）
- 実行の設定: [`formal/execution.json`](formal/execution.json)
- artifact からの読み取り: [`formal/verifiers.py`](formal/verifiers.py)（artifact の digest を照合し、決められた場所から値を読む）
- 判定: [`formal/parse_claims.py`](formal/parse_claims.py)（読んだ値を Lean の値に直し、claim ごとに、真の定理と偽の定理のどちらが通るかを見る）

## 手順

1. 実行に関するものを commit する（実験コード、依存の固定、実行の設定、記録の処理）
2. その commit を指定して、claims を宣言する
3. GitHub Actions の `run_experiment` で実験を実行する（`sanity` は合成データでの試運転、`full` は本番）
4. GitHub Actions の `verify_claims` で、artifact から値を読み、Lean で判定する

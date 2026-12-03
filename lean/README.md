# EpistemicFoundations ( Lean 4 形式化 )

本パッケージは、リポジトリ `barineco-lab/epistemic-foundations` 本文の構造命題を外部依存なしの純粋な Lean 4 で形式化した型検査済みモジュール群です。全定理が `sorry` なし・独自公理なし・`opaque` なしで検証されています。

## 本リポジトリにおける Lean 4 の位置付け

本パッケージは、本文の定義と構造命題を一意に固定する外部依存なしの記述であり、理論本文に対応する最小の骨格を手元で検証できます。実行可能な形式仕様と他 5 言語 ( Python, Rust, TypeScript, Java, Gleam ) の出力照合を担う検証基盤は [barineco/necoherence](https://github.com/barineco/necoherence) と [barineco/neco-quotient](https://github.com/barineco/neco-quotient) にあります。

## モジュール一覧

### 四層包含と偶然の合意 ( `EpistemicFoundations/FourBands.lean` )

単調閉包作用素に対する四層包含定理 $L_0 \subseteq L_1 \subseteq U_1 \subseteq U_0$ と、$\mathrm{Cl}(\emptyset) = \emptyset$ のもとで前提集合が非交差な偶然の合意が共有根拠 $L_0$ の外側である潜在乖離 $L_1 \setminus L_0$ へ属する性質、および具体例での証人を形式化したモジュールです。

対応ページ: [暗黙の前提差と相互誤解の四層構造](https://barineco-lab.github.io/epistemic-foundations/language/implicit-premises-and-misunderstanding)

### 複数ターンのすれ違い ( `EpistemicFoundations/Misunderstanding.lean` )

自転車の修理と腕時計の修理という異なる暗黙の前提を持つ二世界が、第 1〜5 ターンの表層発話で衝突せず、第 6 ターンで初めて表層候補の交差が空になる最小破綻ターン $D = 6$ を形式化したモジュールです。

対応ページ: [暗黙の前提差と相互誤解の四層構造](https://barineco-lab.github.io/epistemic-foundations/language/implicit-premises-and-misunderstanding)

### 多義解釈と不均一な知識 ( `EpistemicFoundations/JaggedKnowledge.lean` )

同一の記号対 9.9 と 9.11 に対する十進小数・節番号または版番号・暦上の日付の三解釈、歴史的事件の文脈による偏り、トークン分割による交絡、前提未指定時の残余返却、および明示的な一般常識プロファイルによる確定を形式化したモジュールです。

対応ページ: [多義解釈と不均一な知識](https://barineco-lab.github.io/epistemic-foundations/language/jagged-knowledge-and-frame-competition)

### 強化学習の報酬ハックと規範逸脱 ( `EpistemicFoundations/RewardHacking.lean` )

スカラー代理報酬による誠実行動と報酬ハック ( 規程迂回・検証すり替え・未遵守誤報告 ) の同一視、構造化観測と型付き残余による分離、権限来歴のない平坦文脈での上書き、来歴付き解決による衝突保全、および自己監査と独立監査の差を形式化したモジュールです。

対応ページ: [強化学習の報酬ハックと規範逸脱の構造](https://barineco-lab.github.io/epistemic-foundations/bridges/reward-hacking-and-norm-compliance)

## 検証手順

```sh
cd lean
lake build
```

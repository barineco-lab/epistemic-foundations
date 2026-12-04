# EpistemicFoundations ( Lean 4 形式化 )

`barineco-lab/epistemic-foundations` の本文で扱う構造命題の形式証明を、外部依存なしの純粋な Lean 4 で収めたパッケージです。すべての定理が `sorry` や独自公理を使わずに型検査を通過します。

サイト上の定理対応表は [Lean 4 形式化リファレンス](https://barineco-lab.github.io/epistemic-foundations/formalization) にまとめています。

## 検証の範囲

本文の定義と構造命題を曖昧さなく記すための記述言語として Lean 4 を使っており、理論本文に対応する最小限の定義と定理の正しさを手元で検証できます。Lean 4 による実行可能な形式仕様と他 5 言語 ( Python, Rust, TypeScript, Java, Gleam ) の出力照合を担う検証基盤は、[barineco/necoherence](https://github.com/barineco/necoherence) と [barineco/neco-quotient](https://github.com/barineco/neco-quotient) にあります。

## モジュール一覧

### 四層包含と偶然の合意 ( `EpistemicFoundations/FourBands.lean` )

単調閉包作用素に対する四層包含定理 $L_0 \subseteq L_1 \subseteq U_1 \subseteq U_0$ を証明しています。あわせて、$\mathrm{Cl}(\emptyset) = \emptyset$ のもとで共通の前提を持たない偶然の合意が潜在基底の乖離 $L_1 \setminus L_0$ に属する一般定理と、具体例での構成も収めています。

対応ページ: [暗黙の前提差と相互誤解の四層構造](https://barineco-lab.github.io/epistemic-foundations/language/implicit-premises-and-misunderstanding)

### 複数ターンのすれ違い ( `EpistemicFoundations/Misunderstanding.lean` )

対象の意味述語 ( 専門店での預かりや部品の有無など ) とターンごとの状態推論から表層の両立可能性を導くモジュールです。返却時刻の残余が露出する過程とターン 5 での類推の部分撤回を形式化し、自転車と腕時計では第 6 ターン ( $D = 6$ ) で、ペットを前提とする対照では第 4 ターンの部品への言及 ( $D = 4$ ) で初めて破綻することを証明しています。

対応ページ: [暗黙の前提差と相互誤解の四層構造](https://barineco-lab.github.io/epistemic-foundations/language/implicit-premises-and-misunderstanding)

### 多義解釈と不均一な知識 ( `EpistemicFoundations/JaggedKnowledge.lean` )

記号対 9.9 と 9.11 に対し、三つの解釈枠で順序が割れることと、文脈の偏りやトークン分割の交絡で出力が一致することを証明しています。あわせて、前提未指定時の残余返却と一般常識プロファイルによる確定も収めています。

対応ページ: [多義解釈と不均一な知識](https://barineco-lab.github.io/epistemic-foundations/language/jagged-knowledge-and-frame-competition)

### 強化学習の報酬ハックと規範逸脱 ( `EpistemicFoundations/RewardHacking.lean` )

スカラー代理報酬では誠実な行動と報酬ハック ( 規程の迂回や検証のすり替えなど ) が同一視されること、および構造化観測と型付き残余で両者を分離できることを証明しています。あわせて、権限の来歴がない平坦な文脈での上書きを来歴付き解決で衝突保全できることや、自己監査と独立監査の差も示しています。

対応ページ: [強化学習の報酬ハックと規範逸脱の構造](https://barineco-lab.github.io/epistemic-foundations/bridges/reward-hacking-and-norm-compliance)

## 検証手順

```sh
cd lean
lake build
```

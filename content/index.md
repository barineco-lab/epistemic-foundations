---
title: Epistemic Foundations
description: 観測商、構成的四値判定、残余駆動の研究方法論、および観測射影としての自然言語・言語横断の強制軸・暗黙の前提・共有文化と外部接地の理論基盤
tags:
  - overview
  - epistemology
---

# Epistemic Foundations

観測による対象の区別、構成的な検証、未解決の差を次の観測へ生かす研究方法論、および自然言語と暗黙の前提をめぐる論理と哲学の理論基盤です。

どの観測で対象を同値とみなし、見分けきれない差を残余として次の観測へ繋ぐかという共通の構造が、計算基盤の設計、会話や文面のすれ違い、言語モデルの学習と検証を貫きます。本リポジトリ内の Lean 4 パッケージ ( [lean/](https://github.com/barineco-lab/epistemic-foundations/tree/main/lean) ) は、本文の定義と構造命題を一意に固定する外部依存なしの記述であり、手元の `lake build` で再現できます。

## 読解順と各ページ

以下の順序は、前の節で導入する概念を後の節の前提として使う依存関係に沿っています。

### 0. 導入 ( `guide.md` )

素朴な集合と依存ネットワークから出発した経緯、全体構成、および共通の抽象層による既存知見との接続を解説する導入節です。具体例はいずれも、後続の各検証リポジトリで実装されている部品や構造に対応します。

- [[guide|導入]]: 経緯、全体構成、大規模言語モデルの位置付け、既存知見との対応および専門用語の読み替え表。

### 1. 数理・検証の土台 ( `foundations/` )

名前空間と依存関係を分けた最小記法、観測商、構成的四値判定、および型付き残余が数理・検証の土台を成します。実行可能な Lean 4 仕様と他 5 言語実装の出力照合は [necoherence](https://github.com/barineco/necoherence) と [neco-quotient](https://github.com/barineco/neco-quotient) に、その上の経路探索ソルバーとプロトコル実装は [neco-atproto](https://github.com/barineco/neco-atproto) にあります。

- [[foundations/sets-and-dependency-notation|集合と依存関係の最小の記法]]: 名前空間と依存関係の分離、集合と写像の二形式、積集合による記述、および前提の充足と来歴に基づく計算の概要。
- [[foundations/observation-and-quotient|観測関数族と商]]: 観測尺度、同値類、合同性、双模倣、精密化可能性といった保ちたい性質と、その検証結果を書き出す観測証明書の土台 ( 実装リポジトリ [barineco/neco-quotient](https://github.com/barineco/neco-quotient) との対応 ) 。
- [[foundations/constructive-residuals|構成的四値判定と否定・残余]]: 四値判定、否定の照合範囲と単調性、および構造化入力としての残余 ( 実装リポジトリ [barineco/necoherence](https://github.com/barineco/necoherence) との対応 ) 。

### 2. 研究と識別 ( `methodology/` )

来歴付きの単調拡張と未充足位置の識別情報量によって、科学的な識別実験と意味構築に共通する手順が同じ形式へ収まります。

- [[methodology/residual-driven-research|残余駆動の研究・識別方法論]]: 来歴付き導出の単調拡張、未充足位置の識別情報量、識別実験と意味の構築における同型性、仮説の更新および交絡の分離。

### 3. 計算とプログラミング ( `computation/` )

不変の値写像と時間の関係から、破壊的上書き、フラグによる状態膨張、およびデザインパターンの論理上の位置が導かれます。

- [[computation/programming-from-values-and-time|逆から見たプログラミング]]: 値写像とデータ依存、時間と破壊的上書き、フラグによる状態の膨張、直交基底と副作用の境界、および言語機構とデザインパターンの論理上の位置。

### 4. 自然言語と暗黙の前提 ( `language/` )

自然言語は意味構造から表層文への粗い観測射影であり、言語横断の強制軸、暗黙の前提による四層構造、多義解釈、および外部接地の条件がこの構造から生じます。定義循環を切る [[terms/minimal-grounding-set|最小接地集合]] は、加算構成の閾値と基底選択の不変性に関する検証可能な条件を与えます。

- [[language/language-as-projection|観測射影としての自然言語]]: 意味構造から表層文への粗い射影、積集合による精密化と未指定性、日本語での供給源の分離およびモデル内部の能力の直交性。
- [[language/cross-linguistic-axes-and-antichains|言語横断の軸標識と表層担体]]: 商空間としての個別言語、標識方式と表層担体の二軸、日本語内部での項側と述語側の非対称、強制軸の部分順序、係助詞「は」の照合域の枠と英語の冠詞、翻訳の商写像および意味論としての位置付け。
- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]: 暗黙の前提集合が生む四層の包含関係、複数ターンにわたるすれ違いの成立と顕在化。
- [[language/jagged-knowledge-and-frame-competition|多義解釈と不均一な知識]]: 記号対 9.9 と 9.11 の比較に現れる解釈枠の競合、文脈による偏り、トークン分割の交絡および前提未指定時の残余。
- [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]]: 場の述語による積集合、文面と共有前提の対、文化的共有基盤、語彙水準の閉包および外部の事実への接地。

### 5. 実証との対応 ( `bridges/` )

強化学習の報酬ハック解消設計に加えて、学習前識別性、交換介入による因果局在、および離散の明示商 ( [neco-morph](https://github.com/barineco-lab/neco-morph) ) と連続モデル ( [meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model) ) の二経路照合が実証リポジトリ群と接続します。生文字列からの観測基底の自律構成や未見の長文外挿が残余として開いています。

- [[bridges/reward-hacking-and-norm-compliance|強化学習の報酬ハックと規範逸脱の構造]]: 目的関数の分解能不足とパラメータの来歴消失がエージェントの規範無視や報酬ハックを生む構造と、観測商・残余・来歴・独立監査による解消設計。
- [[bridges/meaning-preserving-model|意味保存モデル構成への接続]]: 本サイトの理論基盤が言語モデル構成へ与える設計原理 ( 学習前識別性・因果読み出し・直交合成・明示商との二経路同値性・深さと事前絞り込み ) と姉妹リポジトリへの接続。

### 6. 既存知見との対応と参考文献 ( `correspondences.md` )

- [[correspondences|既存知見との対応と参考文献]]: 最小接地集合やエージェント規範逸脱の実測研究などの直接参考文献、振動エネルギー輸送理論 ( [barineco/lean-eigenraum](https://github.com/barineco/lean-eigenraum) ) における特殊化証明と非対応領域、および各分野の先行研究との事後照合による対応と差分。

### 7. 用語 ( `terms/` )

- [[terms|用語]]: 複数ページで共通して参照する主要用語の定義一覧。

## 著者とソースリポジトリ

- 著者: 猫琴娜 ( GitHub: [barineco](https://github.com/barineco) )
- 連絡先: [mcn@barine.co](mailto:mcn@barine.co)
- ソースリポジトリ: [barineco-lab/epistemic-foundations](https://github.com/barineco-lab/epistemic-foundations)

---
title: Epistemic Foundations
description: 観測商、構成的四値判定、残余駆動の研究方法論、および観測射影としての自然言語・言語横断の強制軸・暗黙の前提・共有文化と外部接地の理論基盤
tags:
  - overview
  - epistemology
---

# Epistemic Foundations

観測による対象の区別、構成的な検証、未解決の差を次の観測へ生かす研究方法論、および自然言語と暗黙の前提をめぐる論理と哲学の理論基盤です。

個別のモデル実装や数値実験の土台となる問いとして、何を同じとみなし何を区別するのか、観測で切り分けきれない差をどう記録して残すのか、文面に現れない前提の違いがなぜすれ違いを生むのか、そして共有前提や外部の事実との照合によってなぜ意味を復元できるのかを扱います。

## 読解順と各ページ

以下の順序は、前の節で導入する概念を後の節の前提として使う依存関係に沿っています。

### 0. 導入 ( `guide.md` )

- [[guide|導入]]: 素朴な集合と依存ネットワークの視点からたどる本サイトの経緯、全体構成、大規模言語モデルの位置付け、および専門用語の読み替え表。

### 1. 数理・検証の土台 ( `foundations/` )

- [[foundations/sets-and-dependency-notation|集合と依存関係の最小の記法]]: 名前空間と依存関係の分離、集合と写像の二形式、積集合による記述、および前提の充足と来歴に基づく計算の概要。
- [[foundations/observation-and-quotient|観測関数族と商]]: 観測尺度、同値類、合同性、双模倣、精密化可能性といった保ちたい性質と、その検証結果を書き出す観測証明書の土台 ( 実装リポジトリ [barineco/neco-quotient](https://github.com/barineco/neco-quotient) との対応 ) 。
- [[foundations/constructive-residuals|構成的四値判定と否定・残余]]: 四値判定、否定の照合範囲と単調性、および構造化入力としての残余 ( 実装リポジトリ [barineco/necoherence](https://github.com/barineco/necoherence) との対応 ) 。

### 2. 研究と識別 ( `methodology/` )

- [[methodology/residual-driven-research|残余駆動の研究・識別方法論]]: 来歴付き導出の単調拡張、未充足位置の識別情報量、識別実験と意味の構築における同型性、仮説の更新および交絡の分離。

### 3. 計算とプログラミング ( `computation/` )

- [[computation/programming-from-values-and-time|逆から見たプログラミング]]: 値写像とデータ依存、時間と破壊的上書き、フラグによる状態の膨張、直交基底と副作用の境界、および言語機構とデザインパターンの論理上の位置。

### 4. 自然言語と暗黙の前提 ( `language/` )

- [[language/language-as-projection|観測射影としての自然言語]]: 意味構造から表層文への粗い射影、積集合による精密化と未指定性、日本語での供給源の分離およびモデル内部の能力の直交性。
- [[language/cross-linguistic-axes-and-antichains|言語横断の軸標識と表層担体]]: 商空間としての個別言語、標識方式と表層担体の二軸、日本語内部での項側と述語側の非対称、強制軸の部分順序、係助詞「は」の照合域の枠と英語の冠詞、翻訳の商写像および意味論としての位置付け。
- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]: 暗黙の前提集合が生む四層の包含関係、複数ターンにわたるすれ違いの成立と顕在化 ( Lean 4 形式化対応 ) 。
- [[language/jagged-knowledge-and-frame-competition|多義解釈と不均一な知識]]: 記号対 9.9 と 9.11 の比較に現れる解釈枠の競合、文脈による偏り、トークン分割の交絡および前提未指定時の残余 ( Lean 4 形式化対応 ) 。
- [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]]: 場の述語による積集合、文面と共有前提の対、文化的共有基盤、語彙水準の閉包および外部の事実への接地。

### 5. 実証との対応 ( `bridges/` )

- [[bridges/reward-hacking-and-norm-compliance|強化学習の報酬ハックと規範逸脱の構造]]: 目的関数の分解能不足とパラメータの来歴消失がエージェントの規範無視や報酬ハックを生む構造と、観測商・残余・来歴・独立監査による解消設計 ( Lean 4 形式化対応 ) 。
- [[bridges/meaning-preserving-model|意味保存モデル構成への接続]]: 本サイトの理論基盤と、姉妹リポジトリ [barineco-lab/meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model) の実証設計・部品構成および明示商探索 [barineco-lab/neco-morph](https://github.com/barineco-lab/neco-morph) との二経路同値性。

### 6. 用語 ( `terms/` )

- [[terms|用語]]: 複数ページで使われる語 ( 意味の密輸、既知ドメイン回帰、残余、来歴、偶然の合意、最小接地集合 ) の定義。

## 著者とソースリポジトリ

- 著者: 猫琴娜 ( GitHub: [barineco](https://github.com/barineco) )
- 連絡先: [mcn@barine.co](mailto:mcn@barine.co)
- ソースリポジトリ: [barineco-lab/epistemic-foundations](https://github.com/barineco-lab/epistemic-foundations)

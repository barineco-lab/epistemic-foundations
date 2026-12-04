---
title: Epistemic Foundations
description: 観測による対象の区別と構成的検証から出発し、研究方法論や自然言語の意味論へ展開する理論基盤
tags:
  - overview
  - epistemology
---

# Epistemic Foundations

観測による対象の区別と構成的な検証から出発し、未解決の差を次の観測に生かす研究方法論や、自然言語と暗黙の前提をめぐる論理と哲学へ展開する理論基盤です。

何を同じとみなし、見分けきれない差をどう残して次の観測に繋ぐか。この一つの見方が、計算基盤の設計から会話のすれ違い、言語モデルの学習と検証までを貫きます。理論の中核となる構造命題は Lean 4 で形式証明しており、定理一覧と再現手順は [[formalization|Lean 4 形式化リファレンス]] にまとめています。

## 読解順と各ページ

以下の順序は、前の節で導入する概念を後の節の前提として使う依存関係に沿っています。

### 0. 導入と経緯

素朴な集合と依存ネットワークの視点からサイト全体の輪郭をつかむ案内と、開発の経緯および関連リポジトリの全体地図です。

- [[guide|導入]]: 素朴な集合と観測商から、言語モデルと他分野の接続までを平易にたどる案内
- [[origin-and-ecosystem|開発経緯と関連リポジトリ]]: AT Protocol からの経緯と `lean-eigenraum` との相互影響、関連リポジトリの地図

### 1. 数理・検証の土台 ( `foundations/` )

名前空間と依存関係を分けた最小記法と観測商、構成的四値判定と無界反復の切り分けが数理と検証の土台を成します。

- [[foundations/sets-and-dependency-notation|集合と依存関係の最小の記法]]: 名前空間と依存関係の分離と、積集合や来歴に基づく計算
- [[foundations/observation-and-quotient|観測関数族と商]]: 観測同値や合同性などの性質と、観測証明書の土台
- [[foundations/constructive-residuals|構成的四値判定と否定・残余]]: 四値判定と否定の照合範囲、構造化入力としての残余
- [[foundations/termination-and-monotonic-flow|停止性と単調データフローの極限]]: 局所的な停止検証と決定不能性、単調データフロー機械における最小不動点

### 2. 研究と識別 ( `methodology/` )

来歴付きの単調拡張と未充足項の識別情報量によって、科学的な識別実験と意味構築に共通する手順が同じ形式に収まります。

- [[methodology/residual-driven-research|残余駆動の研究・識別方法論]]: 来歴付き導出の単調拡張と識別情報量、仮説の状態更新と交絡の分離

### 3. 計算とプログラミング ( `computation/` )

不変の値写像と時間の関係から状態設計の骨格を導き、その基準形から言語機構とデザインパターンの位置付けを見直します。

- [[computation/values-time-and-state|値・時間と状態設計]]: 値写像と時間による破壊的上書き、直交基底と副作用の境界
- [[computation/language-mechanisms-and-patterns|言語機構とデザインパターンの位置付け]]: 圧縮記法としての言語機構と、デザインパターンやモナドとの関係

### 4. 自然言語と暗黙の前提 ( `language/` )

自然言語を意味構造からの粗い観測射影として捉え、言語横断の強制軸と翻訳から、暗黙の前提によるすれ違いや外部接地までを順に扱います。

- [[language/language-as-projection|観測射影としての自然言語]]: 意味構造から表層文への粗い射影と、積集合による精密化や日本語の供給源分離
- [[language/cross-linguistic-axes|言語横断の軸標識と表層担体]]: 標識方式と表層担体の二軸、6 言語の強制軸と部分順序
- [[language/topic-frame-and-translation|照合域の枠と翻訳の商写像]]: 係助詞「は」と英語冠詞の構造差と、商空間の写像としての翻訳
- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]: 暗黙の前提集合が生む四層の包含関係と、複数ターンにわたるすれ違いの顕在化
- [[language/jagged-knowledge-and-frame-competition|多義解釈と不均一な知識]]: 記号対 9.9 と 9.11 の解釈枠競合と、前提未指定時の残余
- [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]]: 場の述語や文化的共有基盤と、語彙水準の閉包および外部接地

### 5. 実証と他分野への接続 ( `bridges/` )

言語モデル構成や物理モデリングでの具体例と、強化学習における報酬ハックの解消設計をまとめています。

- [[bridges/meaning-preserving-model|意味保存モデル構成への接続]]: 学習前識別性と因果読み出し、直交合成と明示商の照合
- [[bridges/vibrational-energy-transport|振動エネルギー輸送理論の特殊化事例]]: 物理モデリングピアノから生まれた `barineco/lean-eigenraum` のゲージ同値な二候補と、固有モード展開やチャネル計数の解説
- [[bridges/reward-hacking-and-norm-compliance|強化学習の報酬ハックと規範逸脱の構造]]: 代理報酬による同値類の崩壊と、権限来歴や独立監査による解消設計

### 6. 形式化と参考文献

- [[formalization|Lean 4 形式化リファレンス]]: Lean 4 パッケージ `lean/` の概要と検証済み定理の一覧
- [[correspondences|既存知見との対応と参考文献]]: 直接参照する先行研究と、構成的証明による特殊化や事後照合による構造対応の整理

### 7. 用語 ( `terms/` )

- [[terms|用語一覧]]: 複数ページで共通して参照する主要用語の定義一覧

## 著者とソースリポジトリ

- 著者: 猫琴娜 ( GitHub: [barineco](https://github.com/barineco) )
- 連絡先: [mcn@barine.co](mailto:mcn@barine.co)
- ソースリポジトリ: [barineco-lab/epistemic-foundations](https://github.com/barineco-lab/epistemic-foundations)

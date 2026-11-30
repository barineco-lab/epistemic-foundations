---
title: Epistemic Foundations
description: 観測商、構成的四値判定、残余駆動の研究方法論、および観測射影としての自然言語・言語横断の強制軸・暗黙前提・共有文化と外部接地の理論基盤
tags:
  - overview
  - epistemology
---

# Epistemic Foundations

このサイトは、観測と区別、構成的な検証、残余に基づく研究方法論、および観測射影としての自然言語と暗黙の前提をめぐる論理哲学的な土台をまとめる公開文書群です。

個別のモデル実装や数値実験の手前にある「何を同じとみなし、何を区別するのか」「観測で切り分けきれない差をどう保存するのか」「文面に現れない前提の違いがなぜすれ違いを生み、共有前提や外部接地がなぜ意味を復元できるのか」という前提体系を、自己完結した散文と形式化で整理しています。

## 全体の見取り図

```mermaid
flowchart LR
  Q["観測関数族と商 (neco-quotient)"] --> M["残余駆動の研究方法論"]
  C["構成的四値判定と否定・残余 (necoherence)"] --> M
  Q --> K["逆から見たプログラミング"]
  C --> K
  Q --> L["観測射影としての自然言語"]
  L --> X["言語横断の軸標識と表層担体"]
  X --> P["暗黙の前提差と相互誤解の四層"]
  P --> S["共有前提・文化・語彙と外部接地"]
  M --> B["意味保存モデル構成への接続"]
  S --> B
```

## 読解順と各ページ

### 1. 数理・検証の土台 ( `foundations/` )

- [[foundations/observation-and-quotient|観測関数族と商]]: 観測尺度、同値類、合同性、双模倣、精密化および観測証明書の土台 ( [neco-quotient](https://github.com/barineco/neco-quotient) との接続 ) 。
- [[foundations/constructive-residuals|構成的四値判定と否定・残余]]: 四値判定、否定の照合範囲と単調性、および構造化入力としての残余 ( [necoherence](https://github.com/barineco/necoherence) との接続 ) 。

### 2. 研究と識別 ( `methodology/` )

- [[methodology/residual-driven-research|残余駆動の研究・識別方法論]]: 来歴付き導出の単調拡張、未充足位置の識別情報量、識別実験と意味構築の同型性、仮説更新および交絡分離。

### 3. 計算とプログラミング ( `computation/` )

- [[computation/programming-from-values-and-time|逆から見たプログラミング]]: 値写像とデータ依存、時間と破壊的上書き、フラグによる状態膨張、直交基底と副作用境界、および言語機構とデザインパターンの論理上の位置。

### 4. 自然言語と暗黙前提 ( `language/` )

- [[language/language-as-projection|観測射影としての自然言語]]: 意味構造から表層文への粗い射影、積集合による精密化と未指定性、日本語の供給源分離およびモデル内部の能力直交性。
- [[language/cross-linguistic-axes-and-antichains|言語横断の軸標識と表層担体]]: 商空間としての個別言語、標識方式と表層担体の二軸、日本語内部の項側・述語側非対称、強制軸の部分順序、係助詞「は」の照合域の枠と英語冠詞、翻訳の商写像および意味論としての位置付け。
- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]: 暗黙の前提集合が生む四層包含、複数ターンにわたるすれ違いの成立と顕在化。
- [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]]: 場の述語による積集合、文面と共有前提の対、文化的共有基盤、語彙水準の閉包および外部接地への接続。

### 5. 実証への接続 ( `bridges/` )

- [[bridges/meaning-preserving-model|意味保存モデル構成への接続]]: 本サイトの理論基盤が姉妹リポジトリ [meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model) の実証設計と部品構成へどう対応するかの見取り図。

### 6. 用語 ( `terms/` )

- [[terms|用語]]: 複数ページから参照される用語 ( 意味の密輸、既知ドメイン回帰、残余、来歴、偶然の合意、最小接地集合 ) の参照ページ群。

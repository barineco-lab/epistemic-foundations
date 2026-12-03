---
title: 意味の密輸
description: 来歴を隠して暗黙前提を混入する現象と、保留・条件付き導出・明示プロファイルによる回避
tags:
  - terms
  - meaning-smuggling
  - provenance
---

# 意味の密輸

入力の文面にも共有文脈にも与えられていない前提や解釈が、[[terms/provenance|来歴]] を隠したまま補われ、元の入力から直接に定まった事実であるかのように後続の推論や出力へ混入する現象を指します。未知の規範や未確定の関係を既知の型へ無理に当てはめてしまう側面は [[terms/known-domain-regression|既知ドメイン回帰]] として現れます。

## 来歴を保つ明示操作

不足している前提がある場面であっても、導入した仮定の [[terms/provenance|来歴]] を出力や推論へ明示したまま扱う操作は、由来を隠す意味の密輸とは異なり、後から前提の妥当性を検証・撤回できる形で成立します。

- 未指定の保留と質問: 不足している前提を [[terms/residual|残余]] として示し、判断を保留するか、追加の観測や質問によって前提の供給を求める。
- 条件を明示した導出: 「前提 $A$ を置いた場合は結論 $C$ が導かれる」という形で、導入した前提を明示した条件付き命題として述べる。
- 明示プロファイルの下での動作: 既定の前提集合 ( たとえば単純な大小比較を十進小数の数値型として扱う一般常識 ) を論理表現のプロファイルとして明示的に与えた上で、そのプロファイルへの依存来歴を保ったまま導出と応答を行う。

## 現れる文脈

- 場の述語が欠けた推論・応答: [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]] ( 電話口における欠落述語の補完 )
- 無標語句への入力外限定: [[language/language-as-projection|観測射影としての自然言語]] ( 未指定の数量や定性への無根拠な充填 )
- 記号対の解釈枠競合: [[language/jagged-knowledge-and-frame-competition|多義解釈と不均一な知識]] ( 数値・版番号・日付が競合する大小比較での暗黙の枠選択 )
- 言語間の翻訳・変換: [[language/cross-linguistic-axes-and-antichains|言語横断の軸標識と表層担体]] ( 原文に根拠がない強制軸の頻度推定 )
- 強化学習における来歴消失: [[bridges/reward-hacking-and-norm-compliance|強化学習の報酬ハックと規範逸脱の構造]] ( 権限階層と前提来歴の脱落 )
- 学習時の事前絞り込み ( 未検証の仮説 ) : [[bridges/meaning-preserving-model|意味保存モデル構成への接続]] ( post-training による来歴のない候補刈り込み )

## 関連項目

- [[foundations/constructive-residuals|構成的四値判定と否定・残余]]
- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]

---
title: 観測証明書
description: 観測同値・合同性・精密化といった性質の検証条件、射影ダイジェスト、残余を再照合可能に記録する成果物
tags:
  - terms
  - quotient
  - certificate
---

# 観測証明書

ある対象系の上で観測同値、合同性、双模倣、または精密化可能性といった性質を確かめた際の条件と結果を、別の環境や別の言語実装からも再照合できる形へ書き出した成果物です ( [[foundations/observation-and-quotient|観測関数族と商]] ) 。

性質そのもの ( 不変量 ) と、その性質が特定の観測尺度と有限入力の上で成り立ったことを示す記録を分けることで、ある主張が「どの観測のもとで確定し、どの区別を未解決のまま残しているか」を後から検証できます。

## 構成要素

観測証明書は、次の要素を組にして記録します。

- 観測の宣言 ( `observations` ) : 用いた観測関数族と検証条件の記録
- 射影ダイジェスト ( `digests` ) : 入力と観測結果から再計算できる正規バイト列のダイジェスト値 ( 例: SHA-256 )
- [[terms/residual|残余]] ( `residuals` ) : 当該の観測尺度で切り分けきれずに残った区別や未充足の列挙

データ構造と検証実装は [barineco/neco-quotient](https://github.com/barineco/neco-quotient) にあり、入力の並びや実装言語の違いによらず正規バイト列とダイジェストの一致によって再照合できます。

## 関連項目

- [[foundations/constructive-residuals|構成的四値判定と否定・残余]]
- [[bridges/meaning-preserving-model|意味保存モデル構成への接続]]

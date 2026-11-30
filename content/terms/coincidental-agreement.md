---
title: 偶然の合意
description: 結論や表層発話は一致しているにもかかわらず、双方でそれを支える初期前提の交差が空になっている状態
tags:
  - terms
  - misunderstanding
  - premises
---

# 偶然の合意

二人の主体 ( または二つの解釈系 ) が同じ結論や同じ表層発話 $q$ に到達しているにもかかわらず、左右の側で $q$ を支えている初期前提の集合が一つも重なっていない状態を指します。

## 形式的な定義

二者の前提集合を $F_1, F_2$、導出の閉包を $\mathrm{Cl}(\cdot)$、各主体において帰結 $q$ を支える初期前提の集合を $\mathrm{Supp}_1(q) \subseteq F_1$ および $\mathrm{Supp}_2(q) \subseteq F_2$ とするとき、偶然の合意は次の条件で表されます。

$$
q \in \mathrm{Cl}(F_1) \cap \mathrm{Cl}(F_2)
\quad\land\quad
\mathrm{Supp}_1(q) \cap \mathrm{Supp}_2(q) = \emptyset
$$

[[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]] が定める四層包含 $L_0 \subseteq L_1 \subseteq U_1 \subseteq U_0$ の中では、共有前提だけから導ける領域 $L_0 = \mathrm{Cl}(F_1 \cap F_2)$ の外側にあり、潜在基底の乖離 $G = L_1 \setminus L_0$ に属する極端な場合です。

## 表層一致との違い

表層の発話や最終出力の一致だけを見る観測尺度では、共有根拠に基づく合意 $L_0$ と偶然の合意は同じ同値類へ潰れます。両者を区別するには、結論を支える初期前提を [[terms/provenance|来歴]] として辿るか、左右の前提が排他になる追加の問いや対話ターンで双方の表層候補の交差が空になる現象を観測する必要があります。

## 関連項目

- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]
- [[terms/provenance|来歴]]
- [[foundations/observation-and-quotient|観測関数族と商]]

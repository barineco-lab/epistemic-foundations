---
title: 暗黙の前提差と相互誤解の四層構造
description: 文面にならない暗黙の前提集合の差が同一の表層発話へ潰れる機構、四層包含定理、偶然の合意およびすれ違いの顕在化
tags:
  - language
  - misunderstanding
  - premises
  - four-bands
---

# 暗黙の前提差と相互誤解の四層構造

意味構造から表層文への射影 $\pi_L : M \to \mathcal{P}(S_L)$ は多対多の対応であり、複数の異なる意味状態が同一の文面へ潰れる場合があります ( [[language/language-as-projection|観測射影としての自然言語]] と [[language/cross-linguistic-axes-and-antichains|言語横断の軸標識と表層担体]] ) 。同じ一つの言語を使う二者の間であっても、発話者が保有している暗黙の前提は射影の過程で表層文字列から脱落します。異なる暗黙の前提を持つ二者が同じ表層発話をやり取りするとき、受け手は文面だけから発話者が込めた前提の違いを区別できず、すれ違い ( 相互誤解 ) が構造的に成立します。

## 前提集合と四層の包含関係

二人の主体 ( 話し手と聞き手、あるいは二つの解釈系 ) がそれぞれ保有する前提と事実の集合を $F_1, F_2$ とし、規則の適用によってそこから導出される帰結の全体を閉包 $\mathrm{Cl}(\cdot)$ で表します。導出の [[terms/provenance|来歴]] を保ったまま二者の共有と相違を観測するため、次の四つの層を定義します。

$$
\begin{aligned}
L_0 &= \mathrm{Cl}(F_1 \cap F_2) &&\text{( 共有された前提だけから導ける領域 )}\\
L_1 &= \mathrm{Cl}(F_1) \cap \mathrm{Cl}(F_2) &&\text{( 双方がそれぞれの前提から個別に到達した共通の帰結 )}\\
U_1 &= \mathrm{Cl}(F_1) \cup \mathrm{Cl}(F_2) &&\text{( いずれか一方の閉包に含まれる帰結の和 )}\\
U_0 &= \mathrm{Cl}(F_1 \cup F_2) &&\text{( 双方の前提を統合した集合から導ける領域 )}
\end{aligned}
$$

閉包作用素の単調性から、次の包含列が常に成り立ちます。

$$
L_0 \;\subseteq\; L_1 \;\subseteq\; U_1 \;\subseteq\; U_0
$$

- 共有根拠の合意 $L_0$: 双方が共有する前提 $F_1 \cap F_2$ に直接支えられ、根拠の水準まで一致している領域。
- 潜在基底の乖離 $G = L_1 \setminus L_0$: 結論や表層上の表現としては双方で一致しているにもかかわらず、共有された前提だけからは導けておらず、左右が別々の前提から独立に到達している領域。
- 非対称差 $U_1 \setminus L_1$: 一方の主体には見えているものの他方の主体には見えていない前提や帰結の領域。
- 統合導出と衝突の領域 $U_0 \setminus U_1$: 双方の前提を突き合わせて初めて生まれる新しい導出、あるいは前提どうしの衝突が顕在化する領域。

とりわけ潜在基底の乖離 $G = L_1 \setminus L_0$ の極端な場合として、結論や表層発話が一致しているにもかかわらず、双方でそれを支える初期前提が一つも重なっていない [[terms/coincidental-agreement|偶然の合意]] が成立し得ます。表層の一致だけを見る観測尺度では、共有根拠に基づく合意 $L_0$ と偶然の合意を区別できません。

## 複数ターンの相互誤解

ある世界 ( 前提集合の閉包 ) $W$ と発話位置 $u$ において、その意味状態から表層へ実現可能な発話文字列の集合を次のように書きます。

$$
\mathrm{Surface}(W, u) = \{\, s \in S_L \mid \mathrm{Realizable}(L, u, s) \in \mathrm{Cl}(W) \,\}
$$

お笑いコンビ・アンジャッシュのすれ違いコントは、この構造の典型例です。たとえば、一方の主体は「自転車の修理」を暗黙の前提として持ち、他方の主体は「腕時計の修理」を暗黙の前提として持っているとします。二人が「昨日、専門店へ預けてきたよ」「いつ戻るって？」「来週の火曜日には仕上がるそうだ」「部品はすぐ見つかったの？」「取り寄せになったけれど間に合うらしい」というやり取りを交わすとき、各ターン $k = 1, 2, 3, 4, 5$ の発話 $s_k$ は左右双方の前提閉包から矛盾なく実現可能です。

$$
s_k \in \mathrm{Surface}(W_1, u_k) \cap \mathrm{Surface}(W_2, u_k)
$$

自転車か腕時計かという前提の違いは、発話 $s_k$ の表層へ射影される段階で潰されています。そのため受け手は文面だけを受け取っている限り、自分が想定している前提とは別の前提から同じ文面が出されたことを観測できません。このすれ違いは、左右の表層候補の交差が初めて空になる最小のターン $D$ で破綻し、顕在化します。

$$
D = \min \{\, k \mid \mathrm{Surface}(W_1, u_k) \cap \mathrm{Surface}(W_2, u_k) = \emptyset \,\}
$$

第 6 ターンに、自転車を想定している側が「じゃあ火曜日にそのまま乗って帰れるね」と述べ、腕時計を想定している側が「え、腕につけるだけだよ？」と返した瞬間、乗り物と装身具が排他であることから両者の想定可能な意味集合の交差が初めて空になり、潜在していた前提の差 $F_1 \neq F_2$ が表層の破綻 ( 観測上の [[terms/residual|残余]] ) として顕在化します。一方、左右双方の前提と来歴を同時に見渡せる観測者 ( 舞台の観客に相当する立場 ) にとっては、第 1 ターンの時点から「同一の表層発話 $s_1$ へ到達する互いに排他的な二つの導出経路」が同時に観測されています。

## 観測商からの帰結

- 表層一致と前提共有の分離: 自然言語の表層発話は前提の差を潰す粗い商写像であり、文面の一致 $s \in \mathrm{Surface}(W_1, u) \cap \mathrm{Surface}(W_2, u)$ は共有前提に支えられた合意 $L_0$ とは別の関係になる。
- 相互誤解の構造的定義: 誤解とは、発話者が射影の際に落とした前提と受け手が解釈の際に補った前提が食い違っているにもかかわらず、途中の観測尺度ではその差が表層へ現れていない状態として厳密に定義できる。
- 共有前提の必要性: 受け手が発話者の意図した意味を取り出すには、文面の外側にある共有前提、文脈および文化的基盤が双方の閉包へ組み込まれていることが必要条件になる。

## Lean 4 形式化との対応

本ページの四層包含関係、偶然の合意、および複数ターンのすれ違い ( アンジャッシュ型の修理コント ) は、外部依存なしの Lean 4 モジュール ( [FourBands.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/FourBands.lean) ・ [Misunderstanding.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/Misunderstanding.lean) ) で機械検証されています。

### 四層包含定理

任意の単調閉包作用素に対する四層の包含列 $L_0 \subseteq L_1 \subseteq U_1 \subseteq U_0$ は、定理 `four_band_inclusion` によって証明されています。

### 偶然の合意と潜在乖離

空集合から何も導かれない閉包 ( $\mathrm{Cl}(\emptyset) = \emptyset$ ) のもとで、初期前提が非交差な偶然の合意は共有根拠 $L_0$ に入らず潜在乖離 $L_1 \setminus L_0$ へ属する性質が次の定理で証明されています。

$$
\mathrm{Cl}(\emptyset) = \emptyset \;\land\; F_1 \cap F_2 = \emptyset \;\land\; p \in L_1 \implies p \in L_1 \setminus L_0
$$

- 一般定理: `coincidental_agreement_in_latent_gap`
- 修理コントにおける具体証人: `coincidental_agreement_witness`

### 複数ターンにわたるすれ違いと最小破綻ターン

自転車修理と腕時計修理の二世界について、第 1〜5 ターンでの表層発話の両立、第 6 ターンでの最小破綻 $D = 6$、および複数ターン連続の表層一致から前提世界の一致が導かれない性質が次の定理で証明されています。

$$
(\forall k < 6,\; \mathrm{Overlap}(W_1, W_2, k)) \;\not\Rightarrow\; W_1 = W_2
$$

- 第 1〜5 ターンの両立: `unjash_turns_1_to_5_compatible`
- 第 6 ターンの非交差と最小破綻: `unjash_turn_6_disjoint`, `unjash_breakdown_at_turn_6`
- 表層一致と前提一致の非同値: `unjash_surface_agreement_does_not_imply_premise_agreement`

## 関連項目

- [[language/jagged-knowledge-and-frame-competition|多義解釈と不均一な知識]]
- [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]]
- [[foundations/observation-and-quotient|観測関数族と商]]

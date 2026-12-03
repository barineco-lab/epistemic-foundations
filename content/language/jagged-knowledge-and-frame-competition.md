---
title: 多義解釈と不均一な知識
description: 記号対 9.9 と 9.11 の比較に現れる解釈枠の競合、文脈による偏り、トークン分割の交絡、および前提未指定時の残余と明示プロファイル
tags:
  - language
  - jagged-knowledge
  - ambiguity
  - residual
---

# 多義解釈と不均一な知識

大規模言語モデルが複雑な推論をこなす一方で、文字列の対 `9.9` と `9.11` の大小比較のような一見単純な問いで「9.11 の方が大きい」と答える現象は、能力の不均一さ ( jagged knowledge ) を象徴する例として広く知られています。この現象の背後には、算術能力の不足に加えて、記号列そのものが持つ解釈枠の多義性と、出力の一致によって隠れる複数要因の交絡があります。

## 記号列だけでは定まらない解釈枠

文字列「9.9 と 9.11 はどちらが大きいか」だけを見ると、十進小数として比べよという前提自体は文字列の中に含まれていません。同じ記号対 $x = (\text{9.9}, \text{9.11})$ に対して、実務や日常で自然に使われる解釈枠の集合 $\mathcal{F}(x)$ には少なくとも次の三つが並びます。

- 十進小数 $f_{\mathrm{dec}}$: 小数点以下の桁を合わせた有理数 $9.90 = 990/100$ と $9.11 = 911/100$ を比べるため、$\mathrm{cmp}_{f_{\mathrm{dec}}}(\text{9.9}, \text{9.11}) = \mathrm{gt}$ ( 9.9 が大きい ) 。
- 節番号・版番号・索引 $f_{\mathrm{ver}}$: 二つの自然数の組 $(9, 9)$ と $(9, 11)$ を辞書式に比べるため、$\mathrm{cmp}_{f_{\mathrm{ver}}}(\text{9.9}, \text{9.11}) = \mathrm{lt}$ ( 9.11 が後・大きい ) 。
- 暦上の日付 $f_{\mathrm{date}}$: 月が $1 \le m \le 12$、日が $1 \le d \le 31$ を満たす日付として 9 月 9 日と 9 月 11 日を比べるため、$\mathrm{cmp}_{f_{\mathrm{date}}}(\text{9.9}, \text{9.11}) = \mathrm{lt}$ ( 9.11 が後 ) 。

このように、同じ記号対であっても、どの解釈枠 $f \in \mathcal{F}(x)$ を前提に置くかによって順序の結論そのものが反転します。対照的に、記号対 `9.1` と `10.2` では十進小数・版番号・日付のいずれの解釈枠でも $\mathrm{lt}$ が一致するため、前提の差が結果へ露出しません。

## 出力の一致が生む原因の交絡

現実の言語モデルが「9.11 の方が大きい」と答えるとき、背後には意味の解釈枠だけでなく複数の異なる要因が同じ出力 $\mathrm{lt}$ へ合流します。

- 節番号・版番号の規則の適用: ソフトウェアの版番号や文書の見出し番号の比較規則 $f_{\mathrm{ver}}$ による判定 ( 9.11 が後 ) 。
- 文脈による日付解釈の偏り: 9 月 11 日に結び付く歴史的に極めて大きな事件の強い共起や周囲の文脈が、日付解釈 $f_{\mathrm{date}}$ を暗黙に押し上げる経路。
- 数値トークナイザの分割と表層比較: 文字列 `"9.9"` と `"9.11"` が小数点の前後のトークンへ分割され、後半の数値トークンを整数として比べる表層的な機構 $m_{\mathrm{tok}}$ 。

各機構 $m \in \mathcal{M}$ が記号対 $x$ に対して返す出力を $\mathrm{out}(m, x)$ と書くと、$x = (\text{9.9}, \text{9.11})$ では次の等式が成り立ちます。

$$
\mathrm{out}(f_{\mathrm{ver}}, x) = \mathrm{out}(f_{\mathrm{date}}, x) = \mathrm{out}(m_{\mathrm{event}}, x) = \mathrm{out}(m_{\mathrm{tok}}, x) = \mathrm{lt}
$$

ここで $m_{\mathrm{event}}$ は顕著な事件の文脈によって日付解釈へ偏った機構を表します。どの経路を通っても観測される出力は同じ $\mathrm{lt}$ になるため、答えの文字列だけを眺める粗い観測からは、解釈枠の選択とトークン分割の不具合と文脈バイアスを切り分けられません ( [[foundations/observation-and-quotient|観測関数族と商]] および [[methodology/residual-driven-research|残余駆動の研究・識別方法論]] ) 。

## 前提未指定時の残余と明示的な確定

意味と前提を明示的に扱う系では、解釈枠の指定の有無と競合の有無に応じて、判定結果が確定・全枠一致・残余へ分かれます。任意の記号対 $(a, b)$ に対し、許容される解釈枠の集合を $\mathcal{F}(a, b)$ と置きます。

$$
\mathrm{Eval}(o, a, b) = \begin{cases}
\mathrm{Determined}(f, \mathrm{cmp}_f(a, b)) & ( o = \mathrm{Some}(f) ) \\
\mathrm{Unanimous}(\mathcal{F}(a, b), v) & ( o = \mathrm{None} \;\land\; \mathcal{F}(a, b) \neq \emptyset \;\land\; \forall f \in \mathcal{F}(a, b),\; \mathrm{cmp}_f(a, b) = v ) \\
\mathrm{Residual}(\{\, (f, \mathrm{cmp}_f(a, b)) \mid f \in \mathcal{F}(a, b) \,\}) & ( \text{それ以外} )
\end{cases}
$$

解釈枠が明示されていない状態で `9.9` と `9.11` を受け取った場合、許容される解釈枠どうしが $\mathrm{gt}$ と $\mathrm{lt}$ へ割れます。暗黙に一枠へ決め打ちする [[terms/meaning-smuggling|意味の密輸]] に頼る代わりに、前提の扱い方に応じて未指定の残余返却または明示プロファイルによる確定という操作が採られます。

- 前提未指定時の明示的な残余返却: 解釈枠が指定されていない段階では、十進小数・版番号・日付といった競合候補とそれぞれの順序の組を [[terms/residual|残余]] として返す。
- 明示プロファイルの下での確定: 単に大小比較を問う場合は十進小数の数値型を扱う、といった一般常識の既定前提を検証可能な明示プロファイル $P_{\mathrm{common}}$ として与えた上で判定を確定させ、どの枠に依拠したかという [[terms/provenance|来歴]] を同時に保存する。

人間が「9.9 と 9.11 はどちらが大きいか」という問いを一見して自明に感じるのは、こうした一般常識の前提を日常の文脈へ焼き込みすぎて、前提そのものを意識しないほど不可視にしているためです。理想的には、推論の思考ステップ ( thinking ) の内側でも「ここで問われているのは数値の大小比較であり、先ほど挙げた暦上の日付や節番号・索引番号ではないため、十進小数として比べる」という解釈枠の確定を経由して答えを導く形が望まれます ( 否定を用いる思考であっても、日付や索引番号という有限の排他候補へ照合範囲を閉じて棄却する点で [[foundations/constructive-residuals|構成的四値判定と否定・残余]] と一致します ) 。

この「未指定なら残余を返し、既定前提を使うなら明示プロファイルや思考ステップで来歴を保って確定する」という区分は、[[bridges/meaning-preserving-model|意味保存モデル構成への接続]] における未指定保留と事前絞り込みの境界へそのまま結び付きます。言語モデルで不均一な知識として観測される現象の一部は、人間が文脈へ不可視に焼き込んだ前提が明示されないまま、訓練分布の偏りやトークン分割の都合と衝突して単一の答えが押し出される構造から生じます。

## Lean 4 形式化との対応

上記で示した解釈枠ごとの順序、出力の交絡、および残余と明示プロファイルの振る舞いは、外部依存なしの Lean 4 モジュール [JaggedKnowledge.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/JaggedKnowledge.lean) で機械検証されています。

### 解釈枠ごとの順序の反転

節「記号列だけでは定まらない解釈枠」の三つの比較結果 $\mathrm{cmp}_f(\text{9.9}, \text{9.11})$ が次の定理で個別に証明されています。

- 十進小数枠 ( `gt` ) : `decimal_9_9_gt_9_11`
- 節番号・版番号枠 ( `lt` ) : `version_9_9_lt_9_11`
- 暦上の日付枠 ( `lt` ) : `date_9_9_lt_9_11`

### 出力の一致による原因の交絡

節「出力の一致が生む原因の交絡」で示した四機構の同一出力 $\mathrm{out}(\cdot, x) = \mathrm{lt}$ は、定理 `output_alone_cannot_separate_causes` で検証されています。

### 前提未指定時の残余と全枠一致

節「前提未指定時の残余と明示的な確定」の $\mathrm{Eval}(\mathrm{None}, \cdot)$ について、競合が生じる記号対では残余へ落ち、全枠が一致する記号対では未指定のまま確定する性質が次の定理で証明されています。

$$
\mathrm{Eval}(\mathrm{None}, x) = \mathrm{Residual}(\dots), \qquad
\mathrm{Eval}(\mathrm{None}, y) = \mathrm{Unanimous}(\mathcal{F}(y), \mathrm{lt})
$$

- 競合対での残余返却: `unframed_9_9_vs_9_11_is_residual`
- 全枠一致対での確定: `unframed_9_1_vs_10_2_is_unanimous`

### 明示前提と一般常識プロファイルによる確定

解釈枠 $f$ または一般常識プロファイル $P_{\mathrm{common}}$ を与えたとき、来歴を保って一意に確定する性質が次の定理で証明されています。

$$
\mathrm{Eval}(\mathrm{Some}(P_{\mathrm{common}}(\text{大小比較})), x) = \mathrm{Determined}(f_{\mathrm{dec}}, \mathrm{gt})
$$

- 任意の明示枠による確定: `explicit_frame_resolves_conflict`
- 一般常識プロファイルによる確定: `commonsense_profile_resolves_bare_magnitude`

## 関連項目

- [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]
- [[language/shared-context-culture-and-lexicon|共有前提・文化・語彙と外部接地]]
- [[bridges/reward-hacking-and-norm-compliance|強化学習の報酬ハックと規範逸脱の構造]]

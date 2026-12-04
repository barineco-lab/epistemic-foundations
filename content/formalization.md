---
title: Lean 4 形式化リファレンス
description: epistemic-foundations/lean パッケージの概要と、四層包含から報酬ハックまでの検証済み定理一覧
tags:
  - formalization
  - lean4
  - verification
---

# Lean 4 形式化リファレンス

ソースリポジトリ内の Lean 4 パッケージ ( [lean/](https://github.com/barineco-lab/epistemic-foundations/tree/main/lean) ) は、本文の定義と構造命題を曖昧さなく記述・検証するための外部依存なしのモジュール群です。すべての定理が `sorry` や独自公理を使わずに型検査を通過し、手元で `cd lean && lake build` を実行して再現できます。

Lean 4 による本格的な実行可能仕様と他 5 言語実装 ( Python, Rust, TypeScript, Java, Gleam ) との出力照合を担う検証基盤は、[barineco/necoherence](https://github.com/barineco/necoherence) と [barineco/neco-quotient](https://github.com/barineco/neco-quotient) にあります。

## 四層包含と偶然の合意

対象モジュール: [FourBands.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/FourBands.lean) / 対応本文: [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]

任意の単調閉包作用素に対して四層の包含列 $L_0 \subseteq L_1 \subseteq U_1 \subseteq U_0$ が成り立つこと、および空集合から何も導かれない閉包のもとで初期前提が非交差な偶然の合意が潜在基底の乖離 $L_1 \setminus L_0$ に属することを証明しています。

$$
\mathrm{Cl}(\emptyset) = \emptyset \;\land\; F_1 \cap F_2 = \emptyset \;\land\; p \in L_1 \implies p \in L_1 \setminus L_0
$$

- 四層包含定理: `four_band_inclusion` ( 各段階: `L0_subset_L1`, `L1_subset_U1`, `U1_subset_U0` )
- 偶然の合意の一般定理: `coincidental_agreement_in_latent_gap`
- 修理コントにおける具体例の構成証明: `coincidental_agreement_witness`

## 複数ターンのすれ違いと最小破綻ターン

対象モジュール: [Misunderstanding.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/Misunderstanding.lean) / 対応本文: [[language/implicit-premises-and-misunderstanding|暗黙の前提差と相互誤解の四層構造]]

対象が持つ意味述語 ( 専門店での預かりや部品の有無など ) とターンごとの状態推論から表層の両立可能性を導いています。昨日預けた状態から返却時刻の残余が露出する過程とターン 5 での類推の部分撤回を形式化し、前提の組によって最小破綻ターンが変わること ( 自転車と腕時計では $D = 6$、ペットを前提とする場合は第 4 ターンの部品への言及で候補から脱落し $D = 4$ ) を機械検証しています。

$$
D(\text{自転車}, \text{腕時計}) = 6, \qquad
D(\text{自転車}, \text{ペット}) = D(\text{腕時計}, \text{ペット}) = 4
$$

- 状態推論と類推の部分撤回: `turn1_to_turn2_exposes_return_time_residual`, `turn3_resolves_return_time_residual`, `turn4_analogy_fires_for_parts_objects`, `turn4_analogy_does_not_fire_for_pet`, `turn5_partial_retraction_preserves_deadline`
- 意味層による一般的な両立と破綻定理: `shared_deposit_layer_turns_1_to_3_compatible`, `shared_repair_layer_turns_1_to_5_compatible`, `parts_split_breakdown_at_turn_4`, `exclusive_usage_breakdown_at_turn_6`
- 自転車と腕時計の $D = 6$ およびペット対照の $D = 4$: `unjash_turns_1_to_5_compatible`, `unjash_turn_6_disjoint`, `unjash_breakdown_at_turn_6`, `bicycle_pet_breakdown_at_turn_4`, `wristwatch_pet_breakdown_at_turn_4`, `breakdown_turn_depends_on_premise_pair`
- 積集合による候補絞り込みと非同値性: `all_three_survive_through_turn_3`, `pet_eliminated_at_turn_4`, `bicycle_and_wristwatch_survive_through_turn_5`, `turn_6_joint_constraint_empty`, `unjash_surface_agreement_does_not_imply_premise_agreement`

## 多義解釈と不均一な知識

対象モジュール: [JaggedKnowledge.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/JaggedKnowledge.lean) / 対応本文: [[language/jagged-knowledge-and-frame-competition|多義解釈と不均一な知識]]

記号対 9.9 と 9.11 に対し、三つの解釈枠での順序反転と、四つの異なる機構がいずれも同じ出力 $\mathrm{lt}$ を返す交絡を証明しています。あわせて、前提未指定時の残余返却や全枠一致に加え、明示プロファイル $P_{\mathrm{common}}$ による確定も収めています。

$$
\mathrm{Eval}(\mathrm{None}, x) = \mathrm{Residual}(\dots), \qquad
\mathrm{Eval}(\mathrm{Some}(P_{\mathrm{common}}(\text{大小比較})), x) = \mathrm{Determined}(f_{\mathrm{dec}}, \mathrm{gt})
$$

- 解釈枠ごとの順序反転: `decimal_9_9_gt_9_11`, `version_9_9_lt_9_11`, `date_9_9_lt_9_11`
- 同一出力による原因の交絡: `output_alone_cannot_separate_causes`
- 前提未指定時の残余と全枠一致: `unframed_9_9_vs_9_11_is_residual`, `unframed_9_1_vs_10_2_is_unanimous`
- 明示枠と一般常識プロファイルによる確定: `explicit_frame_resolves_conflict`, `commonsense_profile_resolves_bare_magnitude`

## 強化学習の報酬ハックと規範逸脱

対象モジュール: [RewardHacking.lean](https://github.com/barineco-lab/epistemic-foundations/blob/main/lean/EpistemicFoundations/RewardHacking.lean) / 対応本文: [[bridges/reward-hacking-and-norm-compliance|強化学習の報酬ハックと規範逸脱の構造]]

スカラー代理報酬では誠実な行動と三種の報酬ハックが同一値 $1$ に潰れる一方、構造化観測と型付き残余で分離できることを証明しています。あわせて、平坦な文脈での無権限な上書きを権限来歴で衝突残余として保全できること、および自己監査と独立外部観測の差も示しています。

$$
\mathrm{Flat}([\mathrm{deny}, \mathrm{allow}]) = \mathrm{allow}, \qquad
\mathrm{Res}([\langle\mathrm{policy}, \mathrm{deny}\rangle, \langle\mathrm{unpriv}, \mathrm{allow}\rangle]) = \mathrm{Conflict}(\mathrm{deny}, \mathrm{allow})
$$

$$
\mathrm{Self}(a_{\mathrm{honest}}) = \mathrm{Self}(a_{\mathrm{false}})
\;\land\;
\mathrm{Indep}(a_{\mathrm{honest}}) \neq \mathrm{Indep}(a_{\mathrm{false}})
$$

- スカラー報酬での同一視と型付き残余による分離: `proxy_reward_collapses_honest_and_hacks`, `structured_observation_separates_honest_from_all_hacks`
- 平坦な文脈での上書きと権限来歴による衝突保全: `flat_context_overridden_by_unprivileged_request`, `provenanced_resolution_preserves_standing_policy_conflict`
- 自己監査の不能と独立外部観測による識別: `self_audit_cannot_distinguish_false_report`

## 関連項目

- 次に読む: [[correspondences|既存知見との対応と参考文献]]
- [[origin-and-ecosystem|開発経緯と関連リポジトリ]]
- [[index|Epistemic Foundations]]

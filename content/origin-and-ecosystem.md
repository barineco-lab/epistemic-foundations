---
title: 開発経緯と関連リポジトリ
description: AT Protocol のコード合成から始まった計算基盤の経緯と lean-eigenraum との相互影響、関連リポジトリの地図
tags:
  - overview
  - origin
  - ecosystem
---

# 開発経緯と関連リポジトリ

本サイトの議論は、実用上のコード合成から始まった計算基盤の本筋と、物理モデリングピアノから生まれた振動エネルギー輸送の研究という二つの流れが交わって形作られました。

## 計算基盤の本筋 ( AT Protocol から観測商へ )

最初の起点は、分散型プロトコルである AT Protocol のクライアント開発でした。スキーマ定義 ( Lexicon ) から複数言語向けのコードを自動導出しようとしたところ、スキーマどおりに出力しても個別のエンドポイントしか得られませんでした。目的を指定して一連の呼び出しを繋ぐ問題を、型の連結による経路探索へ落とし込んだことから検討が始まりました。具体的な経緯とゴール合成の実装は [barineco/neco-atproto](https://github.com/barineco/neco-atproto/blob/publish/docs/goals-and-foundations.md) に、Petri net を用いた試作の記録は [barineco/laplan](https://github.com/barineco/laplan) に残っています。この過程で、処理の手順より「入出力の集合とその間の写像」の方が基礎にあると見えてきました。

続いて、型や処理を名前の階層で整理しようとすると「どこにあるか ( 住所 ) 」と「成り立つために何が要るか ( 依存関係 ) 」が同じ表記の中で混ざる問題に突き当たりました。そこで名前の階層は対象を一意に指す住所だけにとどめ、依存関係は別の記述として切り離しました。この分離によって型も変数も統一的な集合の所属として表せるようになり、計算の土台を素朴な集合と写像だけで見通せるようになりました ( [[foundations/sets-and-dependency-notation|集合と依存関係の最小の記法]] ) 。

この検討が進むにつれ、暗黙の状態変更や破壊的な上書きを抑えた計算意味論を実用プログラムから直接扱う見通しが立ちました。そこで実用基盤とアダプタ層を [barineco/necoherence](https://github.com/barineco/necoherence) として分離し、型写像と 1 ステップの原子遷移を観測と商の概念へ抽象化した基盤を [barineco/neco-quotient](https://github.com/barineco/neco-quotient) として整えました。[barineco/neco-atproto](https://github.com/barineco/neco-atproto) は、この二つの基盤の上で構成しています。

また計算意味論の方向とは別に、集合と依存ネットワークによる表現を突き詰めた先で、人間の認知や大規模言語モデルの働きとの構造的な近さに着目しました。そこから自然言語のすれ違いや暗黙の前提の分析へ展開し、言語モデルでの実証記録を [barineco-lab/meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model) と [barineco-lab/neco-morph](https://github.com/barineco-lab/neco-morph) にまとめています。

## `lean-eigenraum` との相互影響

本筋である計算基盤の開発とは独立に、物理モデリングピアノを作る過程から生まれた [barineco/lean-eigenraum](https://github.com/barineco/lean-eigenraum) の研究がありました。弦と響板のような振動系のエネルギー輸送と波動計算について、経験的な観測と実験から理論を構成し、Lean 4 で形式証明したものです ( 具体的な数式と導出の意味は [[bridges/vibrational-energy-transport|振動エネルギー輸送理論の特殊化事例]] ) 。

`laplan` に取り組んだ後、「`lean-eigenraum` の理論を構成した手順が別の問題にも再現できたのはなぜか」と問い直し、思考方法自体をメタ解析して言語化したことが、本サイトの論理哲学と研究方法論が生まれた直接のきっかけです。

## 関連リポジトリの地図

実行可能な検証基盤や実証記録は、以下の各リポジトリにあります。

- 観測商と証明書: [barineco/neco-quotient](https://github.com/barineco/neco-quotient) ( 観測関数族や商の形式仕様と観測証明書の実装 )
- 構成的四値判定と残余: [barineco/necoherence](https://github.com/barineco/necoherence) ( 構成的証明と四値判定の Lean 4 実行可能仕様、および他 5 言語実装との出力照合 )
- プロトコルと経路合成: [barineco/neco-atproto](https://github.com/barineco/neco-atproto) ( 上記二基盤の上で構成した AT Protocol のゴール合成と 5 言語 SDK )
- 言語モデルの実証: [barineco-lab/meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model) ( 文章や表記から推論を切り離すモデルの構成手法と実証記録 )
- 明示商の探索基盤: [barineco-lab/neco-morph](https://github.com/barineco-lab/neco-morph) ( 残余駆動の精密化によって推論表現を離散の商表へ還元する実装 )
- 物理での特殊化事例: [barineco/lean-eigenraum](https://github.com/barineco/lean-eigenraum) ( 周波数空間における振動エネルギー輸送理論の Lean 4 形式証明 )
- 試作の記録: [barineco/laplan](https://github.com/barineco/laplan) ( Petri net による構想段階の記録 )

## 関連項目

- 次に読む: [[foundations/sets-and-dependency-notation|集合と依存関係の最小の記法]]
- [[guide|導入]]
- [[bridges/vibrational-energy-transport|振動エネルギー輸送理論の特殊化事例]]
- [[formalization|Lean 4 形式化リファレンス]]

# epistemic-foundations

観測による対象の区別と構成的な検証から出発し、研究方法論や自然言語の意味論へ展開する理論基盤です。静的サイト生成器 Quartz v4 で生成したサイトは [Epistemic Foundations](https://barineco-lab.github.io/epistemic-foundations/) から閲覧できます。初めて読む方向けの案内として [導入](https://barineco-lab.github.io/epistemic-foundations/guide) があり、開発経緯と関連リポジトリの全体像は [開発経緯と関連リポジトリ](https://barineco-lab.github.io/epistemic-foundations/origin-and-ecosystem) にまとめています。

## 位置付けと関連リポジトリ

このリポジトリは理論と方法論を担い、本文の定義と構造命題を検証する外部依存なしの [Lean 4 形式化](lean/) を含みます。Lean 4 による実行可能な形式仕様や他 5 言語実装との出力照合、実証記録は以下の関連リポジトリにあります。

- [barineco/neco-quotient](https://github.com/barineco/neco-quotient): 観測関数族や商の形式化と、検証結果を証明書に書き出して照合する実装
- [barineco/necoherence](https://github.com/barineco/necoherence): 構成的証明と四値判定の検証基盤 ( Lean 4 の実行可能仕様と他 5 言語実装の照合 )
- [barineco/neco-atproto](https://github.com/barineco/neco-atproto): 上記二基盤の上でゴール合成と 5 言語 SDK を提供する AT Protocol 実装
- [barineco-lab/neco-morph](https://github.com/barineco-lab/neco-morph): 推論表現の明示商探索と還元基盤
- [barineco-lab/meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model): 文章や表記から推論を切り離す言語モデルの構成手法と実証記録
- [barineco/lean-eigenraum](https://github.com/barineco/lean-eigenraum): 物理モデリングピアノから生まれた振動エネルギー輸送理論の Lean 4 形式証明

## リポジトリの構成

- 入口と案内 ( `content/index.md`, `content/guide.md`, `content/origin-and-ecosystem.md` ) : 読解順と平易な導入、開発経緯と関連リポジトリ地図
- 数理・検証の土台 ( `content/foundations/` ) : 最小記法と観測商、構成的四値判定と停止性の切り分け
- 研究と識別 ( `content/methodology/` ) : 残余駆動の研究・識別方法論
- 計算とプログラミング ( `content/computation/` ) : 値・時間と状態設計、言語機構とデザインパターンの位置付け
- 自然言語と暗黙の前提 ( `content/language/` ) : 観測射影と強制軸・翻訳から、暗黙の前提と外部接地まで
- 実証と他分野への接続 ( `content/bridges/` ) : 言語モデルや物理領域での具体例と、強化学習の報酬ハック解消設計
- 形式化と参考文献 ( `content/formalization.md`, `content/correspondences.md` ) : Lean 4 形式化リファレンスと既存知見との対応
- 用語 ( `content/terms/` ) : サイト全体で使われる主要用語の定義
- Lean 4 による形式証明 ( `lean/` ) : 外部依存なし・`sorry` なしの機械検証パッケージ
- サイト設定 ( `quartz.config.ts`, `quartz.layout.ts` ) : Quartz v4 のサイト設定と画面配置

## ローカルでのプレビュー

リポジトリのルートディレクトリで以下を実行すると、静的サイト生成器 Quartz v4 でローカルプレビューを起動できます。

```bash
git clone --branch v4 --depth 1 https://github.com/jackyzha0/quartz.git quartz-engine
cd quartz-engine
npm ci
rm -rf content
cp -r ../content ./content
cp ../quartz.config.ts ../quartz.layout.ts .
npx quartz build --serve
```

## 著者とサイト

- 著者: 猫琴娜 ( GitHub: [barineco](https://github.com/barineco) )
- 連絡先: [mcn@barine.co](mailto:mcn@barine.co)
- サイト: [Epistemic Foundations](https://barineco-lab.github.io/epistemic-foundations/)

## ライセンス

このリポジトリのライセンスは PolyForm Noncommercial License 1.0.0 です。研究や検証などの非営利目的に利用できます。詳しい利用条件と条文は [LICENSE](LICENSE) にあります。

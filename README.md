# epistemic-foundations

観測による対象の区別、構成的な検証、未解決の差から次の観測を導く研究方法論、および自然言語と暗黙の前提をめぐる論理と哲学の理論基盤です。静的サイト生成器 Quartz v4 で生成した版を [Epistemic Foundations](https://barineco-lab.github.io/epistemic-foundations/) で閲覧でき、素朴な集合と依存ネットワークの視点から全体の筋道をたどる記事として [導入](https://barineco-lab.github.io/epistemic-foundations/guide) があります。

## 位置付けと関連リポジトリ

名前空間と依存関係を分けた素朴な集合、観測商、構成的四値判定、型付き残余および来歴という最小の抽象層が、以下の数理・検証ライブラリと言語モデル実証リポジトリに共通する理論および方法論の土台を成します。本リポジトリ内の [Lean 4 形式化](lean/) は本文の定義と構造命題を一意に固定する外部依存なしの記述であり、本格的な実行可能仕様と複数言語の照合は下の検証ライブラリ群にあります。

- [barineco/neco-quotient](https://github.com/barineco/neco-quotient): 観測関数族、商、合同、双模倣の形式化と、それらを書き出して照合する証明書の実装
- [barineco/necoherence](https://github.com/barineco/necoherence): 構成的証明、四値判定および残余の検証基盤 ( Lean 4 の実行可能仕様と他 5 言語実装の照合 )
- [barineco/neco-atproto](https://github.com/barineco/neco-atproto): 上記二基盤の上でゴール・レシピ合成と五言語 SDK を提供する AT Protocol 実装
- [barineco-lab/neco-morph](https://github.com/barineco-lab/neco-morph): 推論表現の明示商探索と還元基盤 ( 姉妹リポジトリ )
- [barineco-lab/meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model): 本サイトの理論に基づく言語モデル構成、ツールキットおよび実証記録 ( 姉妹リポジトリ )

## リポジトリの構成

- トップページ ( `content/index.md` ) : サイトの概要と読解順
- 導入 ( `content/guide.md` ) : 素朴な集合と依存ネットワークの視点から経緯と全体構成をたどる案内と、用語の読み替え表
- 数理・検証の土台 ( `content/foundations/` ) : 集合と依存関係の最小の記法、観測商、構成的四値判定、否定の照合範囲と単調性
- 研究と識別 ( `content/methodology/` ) : 構成的導出の単調拡張、残余と識別情報量、識別実験と意味の構築における同型性
- 計算とプログラミング ( `content/computation/` ) : 値写像、時間依存、破壊的上書き、フラグによる状態の膨張、およびデザインパターンの論理上の位置
- 自然言語と暗黙の前提 ( `content/language/` ) : 観測射影、言語横断の強制軸、暗黙の前提と相互誤解、多義解釈と不均一な知識、共有前提・文化・語彙と外部接地
- 実証との対応 ( `content/bridges/` ) : 強化学習の報酬ハックと規範逸脱の構造、および姉妹リポジトリとの対応関係
- 既存知見との対応と参考文献 ( `content/correspondences.md` ) : 直接参照している参考文献、構成的証明による特殊化、および事後照合による構造の対応と差分
- 用語 ( `content/terms/` ) : サイト全体で使われる語の定義
- 機械検証の Lean 4 形式化 ( `lean/` ) : 四層包含、アンジャッシュ型すれ違い、9.9 と 9.11 の多義解釈、および報酬ハック・権限来歴・自己監査の独立した Lean 4 機械検証 ( 外部依存なし・`sorry` なし )
- サイト設定 ( `quartz.config.ts`, `quartz.layout.ts` ) : サイトの構成と画面配置の設定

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

このリポジトリのライセンスは PolyForm Noncommercial License 1.0.0 です。非営利の目的での研究、学習、検証および引用に利用できます。詳しい利用条件と条文は [LICENSE](LICENSE) にあります。

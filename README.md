# epistemic-foundations

観測商、構成的四値判定、残余駆動の研究方法論、および観測射影としての自然言語と暗黙前提・共有文化の論理哲学的土台をまとめる公開文書リポジトリです。静的サイト生成器 Quartz v4 で公開できる Markdown 知識ベースとして構成しています。

## 位置付けと関連リポジトリ

このリポジトリは、数理・検証の公開基盤と、言語モデルの実証リポジトリを結ぶ理論および方法論の層を担います。

- 観測関数族・商・合同・双模倣・証明書 ( 公開済み ) : [barineco/neco-quotient](https://github.com/barineco/neco-quotient)
- 構成的証明・四値判定・残余の整合 ( 公開済み ) : [barineco/necoherence](https://github.com/barineco/necoherence)
- 意味保存の言語モデル構成・ツールキット・実証リソース ( 姉妹リポジトリ ) : [barineco-lab/meaning-preserving-model](https://github.com/barineco-lab/meaning-preserving-model)

## 構成

- トップページ ( `content/index.md` ) : 全体の見取り図と読解順
- 数理・検証の土台 ( `content/foundations/` ) : 観測商、構成的四値判定、否定の照合範囲と単調性
- 研究と識別 ( `content/methodology/` ) : 構成的導出の単調拡張、残余と識別情報量、識別実験と意味構築の同型性
- 計算とプログラミング ( `content/computation/` ) : 値写像・時間依存・破壊的上書き・フラグの状態膨張・デザインパターンの逆転構成
- 自然言語と暗黙前提 ( `content/language/` ) : 観測射影、言語横断の強制軸、暗黙前提と相互誤解、共有前提・文化・語彙と外部接地
- 実証への接続 ( `content/bridges/` ) : 姉妹リポジトリとの対応関係
- 用語 ( `content/terms/` ) : サイト横断の用語ページ群
- サイト設定: 構成ファイル `quartz.config.ts` と画面配置 `quartz.layout.ts`
- 自動公開処理: 静的サイト公開用ワークフロー `.github/workflows/deploy.yml`

## ローカルプレビューと公開

静的サイト公開ワークフロー `.github/workflows/deploy.yml` が静的サイト生成器を取得して記事一式をビルドします。ローカルで確認する際は、静的サイト生成器を別途取得して依存を導入した作業ディレクトリへ記事一式と 2 本の設定ファイルを配置してプレビューを起動します。

```bash
git clone --branch v4 --depth 1 https://github.com/jackyzha0/quartz.git quartz-engine
cd quartz-engine
npm ci
rm -rf content
cp -r ../content ./content
cp ../quartz.config.ts ../quartz.layout.ts .
npx quartz build --serve
```

## ライセンス

このリポジトリのすべての文書および設定ファイルは [PolyForm Noncommercial License 1.0.0](LICENSE) の下で公開しています。非営利の研究、学習、検証および引用に自由に利用できます。

# 夜間バッチ ジョブネット（サンプル）

保険業務の夜間バッチ処理（ジョブネット）を [Starlight](https://starlight.astro.build/) でドキュメント化し、GitHub Pages に公開するサンプルです。
ジョブネット図は draw.io で描き、CI で SVG に書き出してページに表示します。

> 掲載している業務・ジョブ・時刻はすべて説明用の架空のものです。

## 構成

```text
.
├── public/jobnets/            # ジョブネット図（.drawio）※ここを編集する
│   └── svg/                   # CI が書き出す SVG（コミットしない）
├── src/
│   ├── components/Jobnet.astro  # 図を表示するコンポーネント
│   └── content/docs/          # ドキュメント本体（Markdown / MDX）
│       ├── overview/          # 概要・タイムテーブル
│       ├── jobnets/           # ジョブネットごとのページ
│       ├── operations/        # 障害時の対応
│       └── guides/            # 記載ルール・追加手順
├── scripts/export-drawio.sh   # .drawio → SVG の書き出し
└── .github/workflows/deploy.yml  # SVG 書き出し → ビルド → GitHub Pages 公開
```

## ローカルで動かす

```sh
npm install
npm run dev          # http://localhost:4321/
```

| コマンド | 内容 |
| --- | --- |
| `npm run dev` | 開発サーバーを起動する |
| `npm run build` | `dist/` にサイトをビルドする |
| `npm run preview` | ビルド結果を確認する |
| `npm run export:svg` | `.drawio` を SVG に書き出す（draw.io Desktop が必要） |

## 図の表示方法

`<Jobnet file="jn_premium.drawio" />` は、ビルドするときに次のように表示方法を切り替えます。

| 状況 | 表示 |
| --- | --- |
| `public/jobnets/svg/jn_premium.svg` がある（CI） | SVG を画像として表示する。外部サービスに依存しない |
| SVG がない（ローカル） | diagrams.net のビューアで `.drawio` を直接表示する。draw.io を入れなくても確認できる |

公開サイトでは、各図の下の「ビューアで開く」から diagrams.net のビューアで開くこともできます（ズームとジョブ詳細のツールチップが使えます）。

## GitHub Pages への公開

push するとブランチごとに公開されます。公開物は `gh-pages` ブランチにまとめ、GitHub Pages はそこから配信します。

| ブランチ | 公開 URL |
| --- | --- |
| `main` | https://satoshisyohu.github.io/job_net_sample/ |
| それ以外（例: `feature/hugo-hextra`） | https://satoshisyohu.github.io/job_net_sample/preview/feature-hugo-hextra/ |

- ブランチ名の `/` などの記号は `-` に置き換えます。
- ブランチを削除すると、そのブランチのプレビューも自動で削除されます（`.github/workflows/cleanup-preview.yml`）。
- 公開 URL とベースパスはビルド時に環境変数で渡すので、`astro.config.mjs` を書き換える必要はありません。
- 初回だけ、GitHub の **Settings → Pages** で Source を「Deploy from a branch」、Branch を `gh-pages` / `/ (root)` にします。

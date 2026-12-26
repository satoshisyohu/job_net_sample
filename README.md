# 夜間バッチ ジョブネット（Hugo + Hextra 版サンプル）

保険業務の夜間バッチ処理（ジョブネット）を [Hugo](https://gohugo.io/) と [Hextra](https://imfing.github.io/hextra/) テーマでドキュメント化し、GitHub Pages に公開するサンプルです。
ジョブネット図は draw.io で描き、CI で SVG に書き出してページに表示します。

> [!NOTE]
> `main` ブランチは同じ内容の Starlight（Astro）版です。このブランチ（`feature/hugo-hextra`）は、Go に慣れたチーム向けに Hugo で作り直したものです。

> 掲載している業務・ジョブ・時刻はすべて説明用の架空のものです。

## 構成

```text
.
├── hugo.yaml                    # サイト設定（Hextra を Hugo Modules で取り込む）
├── go.mod / go.sum              # Hugo Modules の依存（テーマのバージョン固定）
├── content/                     # ページ（Markdown）
│   ├── _index.md                # トップページ
│   └── docs/
│       ├── overview/            # 概要・タイムテーブル
│       ├── jobnets/             # ジョブネットごとのページ
│       ├── operations/          # 障害時の対応
│       └── guides/              # 記載ルール・追加手順
├── static/jobnets/              # ジョブネット図（.drawio）※ここを編集する
│   └── svg/                     # CI が書き出す SVG（コミットしない）
├── layouts/
│   ├── _shortcodes/jobnet.html  # 図を表示するショートコード
│   └── _partials/custom/head-end.html  # toc: false のページで目次の枠を消す
├── assets/css/custom.css        # 図と表の見た目の調整
├── scripts/export-drawio.sh     # .drawio → SVG の書き出し
└── .github/workflows/deploy.yml # SVG 書き出し → Hugo ビルド →（main のみ）GitHub Pages 公開
```

## ローカルで動かす

必要なもの:

- Hugo extended **v0.166.0**（Hextra v0.13.0 がテストしているバージョン。新しすぎる Hugo ではテーマが動かないことがあります）
- Go（テーマを Hugo Modules で取得するため）

```sh
hugo server          # http://localhost:1313/
```

| コマンド | 内容 |
| --- | --- |
| `hugo server` | 開発サーバーを起動する（保存すると自動で再読み込み） |
| `hugo --gc --minify` | `public/` にサイトをビルドする |
| `bash scripts/export-drawio.sh` | `.drawio` を SVG に書き出す（draw.io Desktop が必要） |
| `hugo mod get -u github.com/imfing/hextra` | テーマを更新する |

## 図の表示方法

ページには次のように書きます。

```markdown
{{</* jobnet file="jn_premium.drawio" title="JN_PREMIUM 保険料収納" */>}}
```

ショートコードは、ビルド時に表示方法を切り替えます。

| 状況 | 表示 |
| --- | --- |
| `static/jobnets/svg/jn_premium.svg` がある（CI） | SVG を画像として表示する。外部サービスに依存しない |
| SVG がない（ローカル） | diagrams.net のビューアで `.drawio` を直接表示する。draw.io を入れなくても確認できる |

指定した `.drawio` が無いとビルドがエラーで止まるので、ファイル名の書き間違いにすぐ気づけます。

## 書き方のポイント

- ページ間のリンクは `[JN_PRE](jn-pre.md)` のように `.md` ファイルへの相対パスで書きます（Hextra がページの URL に変換します。GitHub 上でもリンクをたどれます）。
- 注記は GitHub と同じ `> [!NOTE]` / `> [!WARNING]` などで書けます。
- サイドバーの並び順は front matter の `weight`、表示名は `linkTitle` で決まります。

## GitHub Pages への公開

push するとブランチごとに公開されます。公開物は `gh-pages` ブランチにまとめ、GitHub Pages はそこから配信します。

| ブランチ | 公開 URL |
| --- | --- |
| `main` | https://satoshisyohu.github.io/job_net_sample/ |
| それ以外（例: `feature/hugo-hextra`） | https://satoshisyohu.github.io/job_net_sample/preview/feature-hugo-hextra/ |

- ブランチ名の `/` などの記号は `-` に置き換えます。
- ブランチを削除すると、そのブランチのプレビューも自動で削除されます（main の `.github/workflows/cleanup-preview.yml`）。
- 公開 URL は `--baseURL` でビルド時に渡すので、`hugo.yaml` の `baseURL` を書き換える必要はありません。

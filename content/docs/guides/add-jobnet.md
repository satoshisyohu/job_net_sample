---
title: ジョブネットの追加・変更手順
description: ジョブネット図とページを追加・変更して公開するまでの手順
weight: 2
---

## 全体の流れ

```text
.drawio を編集 ─→ ページ(.md)を編集 ─→ ローカルで確認 ─→ プルリクエスト ─→ main にマージ
                                                                     │
                       GitHub Actions: SVG書き出し → Hugo でビルド → GitHub Pages に公開
```

## 1. ジョブネット図を描く

1. 既存の図をコピーして、新しいファイルを作ります。

   ```sh
   cp static/jobnets/jn_premium.drawio static/jobnets/jn_newjob.drawio
   ```

2. VS Code（Draw.io Integration 拡張）か draw.io Desktop で開いて編集します。描き方は[記載ルール](drawio-rules.md)に従ってください。

## 2. ページを作る

`content/docs/jobnets/` に `.md` ファイルを作ります。既存のページをコピーするのが簡単です。

```markdown
---
title: JN_NEWJOB 新しいジョブネット
description: このジョブネットの説明
weight: 9        # サイドバーでの並び順
toc: false       # 右側の目次を出さない（図と表を広く見せる）
---

## ジョブネット図

{{</* jobnet file="jn_newjob.drawio" title="JN_NEWJOB 新しいジョブネット" */>}}

## ジョブ一覧

| ジョブID | ジョブ名 | 実行基盤 | 開始条件 | 予定 | 終了期限 | 処理内容 |
| --- | --- | --- | --- | --- | --- | --- |

## Dataflow の設定

| ジョブID | ジョブ名 | マシンタイプ | 初期ワーカー数 | 最大ワーカー数 | 備考 |
| --- | --- | --- | --- | --- | --- |
```

- `jobnet` ショートコードの `file` には、`static/jobnets/` に置いた `.drawio` のファイル名を書きます。ファイルが無いとビルドがエラーで止まるので、書き間違いにすぐ気づけます。
- Dataflow で動くジョブがある場合は、「Dataflow の設定」の表も書いてください（無ければ見出しごと省きます）。
- 他のページへのリンクは `[JN_PRE](jn-pre.md)` のように **`.md` ファイルへの相対パス**で書きます。ビルド時にページの URL に変換されるうえ、GitHub 上で Markdown を開いたときもリンクをたどれます。
- 注記は GitHub と同じ書き方（`> [!NOTE]`、`> [!WARNING]` など）が使えます。

サイドバーには自動で追加されます。メイン図（`jn_nightly.drawio`）と[全体ページ](../jobnets/_index.md)、[タイムテーブル](../overview/timetable.md)にも追記してください。

## 3. ローカルで確認する

Hugo（extended 版、v0.166.0）と Go をインストールしておきます。Go は、テーマ（Hextra）を Hugo Modules で取り込むために使います。

```sh
hugo server      # http://localhost:1313/ で確認（保存すると自動で再読み込み）
```

ローカルでは、図は diagrams.net のビューアで `.drawio` を直接表示します（インターネット接続が必要です）。
draw.io Desktop を入れてあれば、CI と同じ SVG 表示で確認することもできます。

```sh
bash scripts/export-drawio.sh   # static/jobnets/svg/ に SVG を書き出す
hugo server
```

書き出した SVG は `.gitignore` に入っているのでコミットされません。

## 4. 公開する

push すると、GitHub Actions（`.github/workflows/deploy.yml`）が次の順に動き、**ブランチごとに**公開します。

1. draw.io Desktop をインストールし、`.drawio` をすべて SVG に書き出す
2. Hugo でサイトをビルドする
3. `gh-pages` ブランチに置き、GitHub Pages で公開する

| ブランチ | 公開先 |
| --- | --- |
| `main` | `https://<owner>.github.io/<repo>/` |
| それ以外 | `https://<owner>.github.io/<repo>/preview/<ブランチ名>/`（`/` は `-` に置き換え） |

プルリクエストを出す前に、自分のブランチのプレビューで見た目を確認できます。
ブランチを削除すると、そのブランチのプレビューも自動で削除されます。

### 初回だけ必要な設定

GitHub のリポジトリで **Settings → Pages → Build and deployment** を次のようにしてください。

- **Source**: Deploy from a branch
- **Branch**: `gh-pages` / `/ (root)`

---
title: ドキュメント
linkTitle: ドキュメント
toc: false
---

保険業務の夜間バッチ処理（ジョブネット）のドキュメントです。

> [!WARNING] サンプルです
> 掲載している業務・ジョブ・時刻はすべて説明用の架空のものです。

## はじめに

{{< cards >}}
  {{< card link="overview/" title="夜間バッチの概要" icon="book-open" subtitle="目的・関係するシステム・実行基盤・命名規則" >}}
  {{< card link="overview/timetable/" title="タイムテーブル" icon="clock" subtitle="ジョブネットごとの時刻と余裕、外部とのファイル授受" >}}
{{< /cards >}}

## ジョブネット

{{< cards >}}
  {{< card link="jobnets/" title="JN_NIGHTLY 夜間バッチ（メイン）" icon="view-grid" subtitle="全ジョブネットの関係と時間帯" >}}
  {{< card link="jobnets/jn-pre/" title="JN_PRE 前処理" subtitle="閉局確認・業務日付更新　20:30〜" >}}
  {{< card link="jobnets/jn-contract/" title="JN_CONTRACT 契約管理" subtitle="新契約成立・異動・解約　期限 00:00" >}}
  {{< card link="jobnets/jn-premium/" title="JN_PREMIUM 保険料収納" subtitle="口座振替・カード収納の消込、失効判定　期限 01:00" >}}
  {{< card link="jobnets/jn-claim/" title="JN_CLAIM 保険金・給付金支払" subtitle="支払額計算・振込データ送信　期限 02:00" >}}
  {{< card link="jobnets/jn-account/" title="JN_ACCOUNT 会計連携" subtitle="仕訳作成・会計システム連携　期限 04:00" >}}
  {{< card link="jobnets/jn-monthend/" title="JN_MONTHEND 月末処理" subtitle="責任準備金計算など（月末営業日のみ）　期限 05:00" >}}
  {{< card link="jobnets/jn-post/" title="JN_POST 後処理・開局準備" subtitle="帳票送信・DWH連携・バックアップ　期限 06:00" >}}
{{< /cards >}}

## 運用・記載ガイド

{{< cards >}}
  {{< card link="operations/incident/" title="障害時の対応" icon="exclamation" subtitle="異常終了時・期限超過時の共通手順" >}}
  {{< card link="guides/drawio-rules/" title="ジョブネット図の記載ルール" icon="pencil" subtitle="レイアウト・図形・色・バッジ・属性" >}}
  {{< card link="guides/add-jobnet/" title="ジョブネットの追加・変更手順" icon="document-add" subtitle="図とページを追加して公開するまで" >}}
{{< /cards >}}

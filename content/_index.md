---
title: 夜間バッチ ジョブネット
layout: hextra-home
---

{{< hextra/hero-badge link="docs/" >}}
  <span>サンプル: 掲載内容はすべて架空です</span>
  {{< icon name="arrow-circle-right" attributes="height=14" >}}
{{< /hextra/hero-badge >}}

<div class="hx:mt-6 hx:mb-6">
{{< hextra/hero-headline >}}
  夜間バッチ&nbsp;<br class="hx:sm:block hx:hidden" />ジョブネット
{{< /hextra/hero-headline >}}
</div>

<div class="hx:mb-12">
{{< hextra/hero-subtitle >}}
  生命保険会社の基幹システムで毎晩動くバッチ処理の&nbsp;<br class="hx:sm:block hx:hidden" />流れ・起動時刻・終了期限をまとめたドキュメントです。
{{< /hextra/hero-subtitle >}}
</div>

<div class="hx:mb-6">
{{< hextra/hero-button text="全体ジョブネットを見る" link="docs/jobnets/" >}}
{{< hextra/hero-button text="タイムテーブル" link="docs/overview/timetable/" style="background: transparent; color: inherit; border: 1px solid currentColor;" >}}
</div>

<div class="hx:mt-6"></div>

{{< hextra/feature-grid >}}
  {{< hextra/feature-card title="処理の流れ" icon="switch-horizontal"
    subtitle="どのジョブがどのジョブの終了を待つのか。draw.io で描いたジョブネット図で示します。" >}}
  {{< hextra/feature-card title="時刻と期限" icon="clock"
    subtitle="時刻起動の条件、予定時刻、終了期限。図の横軸を時刻にして、期限は赤線で示します。" >}}
  {{< hextra/feature-card title="実行基盤" icon="cloud"
    subtitle="Dataflow / GKE のどちらで動くか、Dataflow のマシンタイプとワーカー数まで記載します。" >}}
  {{< hextra/feature-card title="障害時の対応" icon="exclamation"
    subtitle="ジョブごとの異常時の対応と、期限を超えそうなときの判断基準。" >}}
  {{< hextra/feature-card title="図の描き方" icon="pencil"
    subtitle="ジョブネット図の記載ルールと、ジョブネットを追加・変更する手順。" >}}
  {{< hextra/feature-card title="全文検索" icon="document-search"
    subtitle="ジョブID（例: PRM070）やジョブ名で、すべてのページを検索できます。" >}}
{{< /hextra/feature-grid >}}

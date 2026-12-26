// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

// GitHub Pages の公開URL・ベースパスは CI（actions/configure-pages）から環境変数で渡す。
// ローカルでは未設定のまま http://localhost:4321/ で確認できる。
const site = process.env.SITE_URL || undefined;
const base = process.env.BASE_PATH || '/';

// https://astro.build/config
export default defineConfig({
	site,
	base,
	integrations: [
		starlight({
			title: '夜間バッチ ジョブネット',
			description: '保険業務の夜間バッチ処理（ジョブネット）を管理するサンプルドキュメント',
			defaultLocale: 'root',
			locales: {
				root: { label: '日本語', lang: 'ja' },
			},
			customCss: ['./src/styles/custom.css'],
			sidebar: [
				{
					label: 'はじめに',
					items: [
						{ label: '夜間バッチの概要', slug: 'overview' },
						{ label: 'タイムテーブル', slug: 'overview/timetable' },
					],
				},
				{
					label: 'ジョブネット',
					items: [{ autogenerate: { directory: 'jobnets' } }],
				},
				{
					label: '運用',
					items: [{ autogenerate: { directory: 'operations' } }],
				},
				{
					label: '記載ガイド',
					items: [{ autogenerate: { directory: 'guides' } }],
				},
			],
		}),
	],
});

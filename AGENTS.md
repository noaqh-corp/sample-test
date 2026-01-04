# Agent Instructions

## プロジェクト概要

SvelteKit + Better Auth + Prisma + Tailwind CSS を使用したサンプルアプリケーション。

## アクセス情報

- Web: http://localhost:5042
- Mailhog: http://localhost:5242
- MinIO Console: http://localhost:5543

## ログの確認方法

ログは `logs/` ディレクトリに出力されます：

- `logs/web.log` - SvelteKitサーバーログ
- `logs/mailhog.log` - Mailhogログ
- `logs/postgres.log` - PostgreSQLログ
- `logs/minio.log` - MinIOログ

エラー調査時はこれらのログを確認してください。

## コマンド

```bash
bun run dev        # 開発環境起動（Docker + マイグレーション + シード + サーバー）
bun run kill       # すべてのサービス停止
bun run reset:all  # DBリセット + 再初期化
```

## データベース操作

### マイグレーション作成

```bash
bunx prisma migrate dev --name <migration-name>
```

### スキーマ確認

```bash
bunx prisma studio
```

**注意**: SQLファイルを直接編集しないでください。

## テストユーザー

サンプルデータとして以下のユーザーが登録されています：

- Email: `test@example.com`
- Password: `password123`

## デバッグログイン

開発環境では以下のURLでデバッグログインが可能です：

- ログイン: `/debug/login?email=test@example.com`
- ログアウト: `/debug/logout`

## 型チェック

```bash
bunx tsc --noEmit
```

## フォーマット

```bash
bun run format
```

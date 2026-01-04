# Sample Test App

SvelteKit + Better Auth + Prisma + Tailwind CSS を使用したサンプルアプリケーション。

## アクセス情報

- Web: http://localhost:5042
- Mailhog: http://localhost:5242
- MinIO Console: http://localhost:5543

## コマンド

```bash
bun run dev        # 開発環境起動
bun run kill       # すべてのサービス停止
bun run reset:all  # DBリセット + 再初期化
bun run dev:tunnel # トンネル付き開発環境起動
bun run format     # Prettierでフォーマット
bun run lint       # Oxlintでリント
```

## ログ

- SvelteKitのログは `logs/web.log` に出力される
- Mailhogのログは `logs/mailhog.log` に出力される
- PostgreSQLのログは `logs/postgres.log` に出力される
- MinIOのログは `logs/minio.log` に出力される

## 技術スタック

- SvelteKit 2
- Better Auth（認証）
- Prisma（ORM）
- PostgreSQL（データベース）
- Tailwind CSS（スタイリング）
- Mailhog（ローカルメール）
- MinIO（S3互換ストレージ）

## 開発ルール

- マイグレーションは `bunx prisma migrate dev` を使用する
- SQLファイルを直接編集しない
- 型チェックは `bunx tsc --noEmit` で確認

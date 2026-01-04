# ブラウザ操作ガイド

## アクセス情報

- Web: http://localhost:5042
- Mailhog: http://localhost:5242
- MinIO Console: http://localhost:5543

## ログイン方法

### 通常のログイン

1. http://localhost:5042 にアクセス
2. 「ログイン」ボタンをクリック
3. メールアドレスとパスワードを入力
4. 「ログイン」ボタンをクリック

### テストユーザー

- Email: `test@example.com`
- Password: `password123`

### デバッグログイン（開発環境のみ）

URLで直接ログインが可能です：

```
http://localhost:5042/debug/login?email=test@example.com
```

ログアウト：

```
http://localhost:5042/debug/logout
```

## サインアップ方法

1. http://localhost:5042 にアクセス
2. 「サインアップ」ボタンをクリック
3. 名前、メールアドレス、パスワードを入力
4. 「サインアップ」ボタンをクリック

## メール確認（Mailhog）

1. http://localhost:5242 にアクセス
2. 送信されたメールを確認

## ファイルアップロード（MinIO）

1. http://localhost:5543 にアクセス
2. ユーザー名: `minioadmin`
3. パスワード: `minioadmin`
4. `uploads` バケットでファイルを確認

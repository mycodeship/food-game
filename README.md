# CardExchange — Supabase + Netlify セットアップ手順

## 全体の流れ

```
Supabase でDB設定 → index.html にキーを貼る → Netlify にドロップ
```

---

## ① Supabase の設定

### 1. プロジェクト作成
1. https://supabase.com にアクセスしてアカウント作成（無料）
2. 「New project」でプロジェクトを作成

### 2. テーブルを作成
1. 左メニューの **SQL Editor** を開く
2. `supabase_setup.sql` の中身をすべてコピーして貼り付け、**Run** を実行

### 3. ストレージを作成（画像用）
1. 左メニューの **Storage** を開く
2. 「New bucket」をクリック
3. 名前を `card-images` と入力
4. **Public bucket** にチェックを入れて作成
5. 作成した `card-images` バケットを開く
6. 「Policies」タブ → 「New policy」→「For full customization」
   - Policy name: `public access`
   - Allowed operations: SELECT, INSERT, UPDATE, DELETE すべてチェック
   - Target roles: (空のまま = 全員)
   - USING expression: `true`
   - WITH CHECK expression: `true`
   - Save をクリック

### 4. APIキーを確認
1. 左メニューの **Settings → API** を開く
2. 以下をメモ：
   - **Project URL**（例: `https://xxxxxxxxxxxx.supabase.co`）
   - **anon / public** キー（`eyJ...` で始まる長い文字列）

---

## ② index.html にキーを設定

`public/index.html` をテキストエディタで開き、冒頭の2行を書き換えます：

```js
const SUPABASE_URL  = 'https://xxxxxxxxxxxx.supabase.co';  // ← Project URL
const SUPABASE_KEY  = 'eyJ...';                             // ← anon key
```

---

## ③ Netlify に公開

### 方法A：ドラッグ＆ドロップ（最速）
1. https://app.netlify.com にアクセス（アカウント作成、無料）
2. **Sites** ページを開く
3. `public` フォルダをそのままページにドラッグ＆ドロップ
4. 自動でデプロイされ、URLが発行される（例: `https://random-name.netlify.app`）

### 方法B：GitHub 連携（更新が楽）
1. このフォルダをGitHubリポジトリにプッシュ
2. Netlify で「Import from Git」
3. **Publish directory** を `public` に設定してデプロイ

---

## ファイル構成

```
card-exchange-netlify/
├── supabase_setup.sql   # SupabaseのSQL（手順②で使用）
├── README.md            # この手順書
└── public/              # ← このフォルダをNetlifyにドロップ
    ├── index.html
    └── fonts/
        ├── tabler-icons.woff2
        └── tabler-icons.woff
```

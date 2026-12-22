# hoshibbs

SQLite を使う PHP 製の 2ch/5ch 型掲示板です。1 つの設置で複数の掲示板を運営できます。

## 設置

1. PHP 8.2 以上（PDO SQLite、セッション、mbstring 拡張が有効）を用意します。
2. `vendor/` を含む `hoshibbs/` を公開します。ソースから用意する場合は、開発者が `composer install --working-dir=hoshibbs --no-dev` を実行してください。
3. 掲示板名やデータベースの場所を変える場合は、`hoshibbs/config.local.php` を作り、変更する項目だけを返します。

   ```php
   <?php
   return [
     'boards' => ['general' => '雑談', 'help' => '質問'],
     'database' => '/var/lib/hoshibbs/boards.sqlite',
   ];
   ```

   掲示板 ID は英小文字・数字・ハイフンのみで、先頭は英小文字または数字です。既定では `general`（雑談）があり、SQLite は `hoshibbs/` の外側にある `hoshibbs-data/` に初回アクセス時に作られます。データベースとその親ディレクトリは Web で公開せず、PHP から書き込めるようにします。更新時は `config.local.php` とデータベースを上書きしないでください。

トップから掲示板を選ぶとスレッドの閲覧・作成ができ、スレッド内で返信できます。本文は必須で、名前とメール欄は任意です。名前が空欄なら「名無しさん」と表示します。メール欄は公開される自由入力欄で、`sage` などを入力できますが、スレッドの表示順は変わりません。

## 専用ブラウザ向けの閲覧

サイトのルートに設置し、互換 URL を `index.php` に内部転送してください。Apache では同梱の `.htaccess` を使えます（mod_rewrite と `AllowOverride FileInfo` が必要）。PHP の簡易サーバーは下記スクリプトが設定します。

外部板として `https://example.org/general/` を登録します。一括登録用のメニューを使うには、`config.local.php` に `'public_url' => 'https://example.org/'` を追加します。HTML メニューは `/bbsmenu.html`、JSON メニューは `/bbsmenu.json` です。専用ブラウザからの投稿には対応していません。詳しくは [互換設計](docs/design.md) を参照してください。

## ローカルテスト

依存ライブラリ同梱の `hoshibbs-local-test.zip` を展開し、`hoshibbs-local-test/` で実行します。必要なのは Bash と PHP 8.2 以上（PDO SQLite、セッション、mbstring 拡張）です。Composer や起動時のダウンロードは不要です。

```sh
bash scripts/serve-test.sh
```

ブラウザーで <http://127.0.0.1:8080/> を開きます。ポートを変えるには `bash scripts/serve-test.sh 8081` のように指定します。`Ctrl+C` で停止します。

テスト版は「雑談」と「質問」の2つの掲示板を用意します。設置者の `config.local.php` や実運用データは読み込まず、テスト投稿とセッションは一時ディレクトリに保存し、停止時に削除します。

### Siki でのローカルテスト

先に Web で「雑談」にスレッドを1件作成してください。Siki 0.43.14 のアドレス欄では `127.0.0.1` や `localhost` が検索語として扱われるため、ドット付きのホスト名を使います。たとえば端末の hosts ファイルで `hoshibbs.test` を `127.0.0.1` に割り当て、Siki のアドレス欄に `http://hoshibbs.test:8080/general/` を入力して登録します。

### 開発者向け

ソースから直接起動する場合は、先に `composer install --working-dir=hoshibbs` を実行してください。ローカルテスト版を配布する場合は、リポジトリのルートで `bash scripts/package-local-test.sh` を実行します（Composer と `zip` が必要）。`dist/hoshibbs-local-test.zip` が生成されます。配布物にはロックファイルの実行時依存ライブラリが入り、設置者の設定やデータは入りません。

## 更新履歴

### [2026/12/22] v0.4.2

- Siki で、外部板の名前が板 ID ではなく設定した板名になるよう修正。

### [2026/12/22] v0.4.1

- DAT の差分取得で、終端が始端より小さい巨大なバイト範囲を無視するよう修正。
- Composer のインストールが不要なローカルテスト版を作成する機能を追加。

### [2026/12/14] v0.4.0

- スレッド作成と返信の投稿フォームに名前欄とメール欄を追加。

### [2026/12/14] v0.3.0

- DAT の差分取得と、未更新時に本文を省略する機能を追加。

### [2026/11/26] v0.2.1

- Twig を脆弱性修正版に更新。

### [2026/11/26] v0.2.0

- 専用ブラウザ向けの板メニュー、スレッド一覧、DAT 閲覧機能を追加。

### [2026/11/23] v0.1.0

- SQLite と Twig を使った複数掲示板の運営、スレッド作成、返信機能を追加。
- PHP の簡易サーバーでローカルテスト版を起動する機能を追加。

### [2026/03/31] v0.0.0

- リポジトリを作成。

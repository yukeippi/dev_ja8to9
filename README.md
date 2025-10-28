# tomcat9 - Java開発環境

Java 8 + Tomcat 9 + PostgreSQL 16.4を使用した開発環境です。

## 環境構成

- **OS**: Debian Linux (bookworm)
- **Java**: OpenJDK 8
- **アプリケーションサーバー**: Apache Tomcat 9
- **データベース**: PostgreSQL 16.4 (クライアント)
- **ビルドツール**: Apache Ant
- **ロケール**: ja_JP.UTF-8
- **タイムゾーン**: Asia/Tokyo

## インストール済みツール

- vim
- git
- psql (PostgreSQLクライアント)
- curl
- wget

## セットアップ

### 1. DevContainerで開く

VS Codeで以下の手順を実行します：

1. このフォルダを開く
2. コマンドパレット（Ctrl+Shift+P）を開く
3. "Dev Containers: Reopen in Container" を選択
4. コンテナのビルドと起動を待つ

### 2. 環境の確認

コンテナ起動後、以下のコマンドで環境を確認できます：

```bash
# Javaバージョン確認
java -version

# Tomcatバージョン確認
$CATALINA_HOME/bin/version.sh

# PostgreSQLクライアント確認
psql --version

# Antバージョン確認
ant -version
```

## プロジェクト構造

```
tomcat9/
├── .devcontainer/
│   ├── Dockerfile          # コンテナ定義
│   └── devcontainer.json   # VS Code設定
├── src/                    # Javaソースコード
│   └── com/
│       └── example/
│           └── HelloServlet.java
├── WebContent/             # Webリソース
│   ├── WEB-INF/
│   │   └── web.xml        # デプロイメント記述子
│   └── index.jsp          # トップページ
├── lib/                    # 外部ライブラリ（JARファイル）
├── build.xml              # Antビルド定義
├── build.sh               # ビルドスクリプト
└── start.sh               # Tomcat起動スクリプト
```

## 使用方法

### ビルド

プロジェクトをビルドしてWARファイルを生成します：

```bash
chmod +x build.sh
./build.sh
```

生成されたWARファイルは `dist/tomcat9.war` に配置されます。

### Tomcatの起動

Tomcatを起動してアプリケーションをデプロイします：

```bash
chmod +x start.sh
./start.sh
```

アプリケーションにアクセス：
- トップページ: http://localhost:8080/tomcat9/
- サンプルサーブレット: http://localhost:8080/tomcat9/hello

### Tomcatの停止

```bash
$CATALINA_HOME/bin/shutdown.sh
```

### ログの確認

```bash
tail -f $CATALINA_HOME/logs/catalina.out
```

## PostgreSQLへの接続

PostgreSQLサーバーに接続する場合：

```bash
# ローカルまたはリモートのPostgreSQLに接続
psql -h localhost -U username -d database_name

# または環境変数を使用
export PGHOST=localhost
export PGPORT=5432
export PGUSER=your_username
export PGDATABASE=your_database
psql
```

## Antターゲット

`build.xml`で定義されている主なターゲット：

- `ant clean` - ビルド成果物を削除
- `ant compile` - Javaソースをコンパイル
- `ant war` - WARファイルを作成（デフォルト）
- `ant all` - クリーン後にビルド

## 開発のヒント

### JDBCドライバの追加

PostgreSQL JDBCドライバを使用する場合：

1. [PostgreSQL JDBC Driver](https://jdbc.postgresql.org/)をダウンロード
2. `lib/`ディレクトリに配置
3. ビルドして再デプロイ

### 環境変数

コンテナ内で設定されている主な環境変数：

- `JAVA_HOME=/opt/java/jdk8`
- `CATALINA_HOME=/opt/tomcat/tomcat9`
- `LANG=ja_JP.UTF-8`
- `TZ=Asia/Tokyo`

### デバッグ

VS CodeのJava拡張機能を使用してデバッグできます。

## トラブルシューティング

### ポート8080が使用中の場合

既にTomcatが起動している可能性があります：

```bash
# プロセス確認
pgrep -f catalina

# 停止
$CATALINA_HOME/bin/shutdown.sh
```

### ビルドエラー

- `lib/`ディレクトリに必要なJARファイルがあることを確認
- `CATALINA_HOME`環境変数が正しく設定されていることを確認

### 文字化け

ロケール設定を確認：

```bash
locale
echo $LANG
```

## ライセンス

このプロジェクトテンプレートは自由に使用できます。

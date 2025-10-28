#!/bin/bash

# Tomcat起動スクリプト

set -e

echo "========================================="
echo "Tomcat 9を起動します..."
echo "========================================="

# CATALINA_HOMEが設定されているか確認
if [ -z "$CATALINA_HOME" ]; then
    echo "エラー: CATALINA_HOMEが設定されていません"
    echo "CATALINA_HOMEを設定してください: export CATALINA_HOME=/opt/tomcat/tomcat9"
    exit 1
fi

# Tomcatディレクトリが存在するか確認
if [ ! -d "$CATALINA_HOME" ]; then
    echo "エラー: Tomcatディレクトリが見つかりません: $CATALINA_HOME"
    exit 1
fi

# WARファイルをTomcatのwebappsにデプロイ（distディレクトリにある場合）
if [ -d "dist" ]; then
    WAR_FILES=$(find dist -name "*.war" 2>/dev/null)
    if [ -n "$WAR_FILES" ]; then
        echo "WARファイルをデプロイします..."
        cp -v dist/*.war $CATALINA_HOME/webapps/
    else
        echo "警告: distディレクトリにWARファイルが見つかりません"
    fi
fi

# 既存のTomcatプロセスをチェック
if pgrep -f "catalina" > /dev/null; then
    echo "警告: Tomcatは既に起動しています"
    echo "停止する場合は: $CATALINA_HOME/bin/shutdown.sh"
    exit 1
fi

# Tomcatを起動
echo "Tomcatを起動中..."
$CATALINA_HOME/bin/startup.sh

echo ""
echo "========================================="
echo "Tomcatが起動しました"
echo "========================================="
echo "アクセスURL: http://localhost:8080"
echo "ログ確認: tail -f $CATALINA_HOME/logs/catalina.out"
echo "停止コマンド: $CATALINA_HOME/bin/shutdown.sh"
echo "========================================="

# ログをリアルタイムで表示（オプション）
echo ""
echo "ログを表示します (Ctrl+Cで終了)..."
sleep 2
tail -f $CATALINA_HOME/logs/catalina.out

exit 0

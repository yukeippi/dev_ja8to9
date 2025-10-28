#!/bin/bash

# ビルドスクリプト - Apache Antを使用

set -e

echo "========================================="
echo "ビルドを開始します..."
echo "========================================="

# プロジェクトルートに移動
cd "$(dirname "$0")"

# Antが利用可能か確認
if ! command -v ant &> /dev/null; then
    echo "エラー: Apache Antがインストールされていません"
    exit 1
fi

# build.xmlが存在するか確認
if [ ! -f "build.xml" ]; then
    echo "警告: build.xmlが見つかりません"
    echo "サンプルのbuild.xmlを使用する場合は、プロジェクトに適したものを作成してください"
    exit 1
fi

# Antビルドの実行
echo "Antビルドを実行中..."
ant clean compile

echo "========================================="
echo "ビルドが完了しました"
echo "========================================="

# コンパイルされたclassファイルの場所を表示
if [ -d "build/classes" ]; then
    echo "コンパイル済みclassファイル:"
    find build/classes -name "*.class" | head -10
    echo ""
    echo "classファイルのディレクトリ: build/classes"
fi

exit 0

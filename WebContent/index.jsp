<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>tomcat9 - ようこそ</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            border-bottom: 3px solid #007bff;
            padding-bottom: 10px;
        }
        .info {
            background-color: #e7f3ff;
            border-left: 4px solid #007bff;
            padding: 15px;
            margin: 20px 0;
        }
        .success {
            color: #28a745;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎉 tomcat9 アプリケーション</h1>
        
        <div class="info">
            <p class="success">✓ アプリケーションが正常に起動しました！</p>
        </div>
        
        <h2>環境情報</h2>
        <ul>
            <li><strong>Java バージョン:</strong> <%= System.getProperty("java.version") %></li>
            <li><strong>サーバー情報:</strong> <%= application.getServerInfo() %></li>
            <li><strong>文字エンコーディング:</strong> <%= request.getCharacterEncoding() != null ? request.getCharacterEncoding() : "UTF-8" %></li>
            <li><strong>現在時刻:</strong> <%= new java.util.Date() %></li>
        </ul>
        
        <h2>次のステップ</h2>
        <ol>
            <li>srcディレクトリにJavaソースコードを配置</li>
            <li><code>./build.sh</code> でビルド実行</li>
            <li>PostgreSQLに接続してデータベース操作</li>
        </ol>
    </div>
</body>
</html>

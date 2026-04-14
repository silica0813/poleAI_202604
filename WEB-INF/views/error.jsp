<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>오류 - YOLO AI</title>
    <style>
        body {
            font-family: 'Malgun Gothic', sans-serif;
            background: #0f172a;
            color: #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
        }
        .box {
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 16px;
            padding: 40px;
            max-width: 480px;
            text-align: center;
        }
        .emoji { font-size: 56px; margin-bottom: 20px; }
        h2 { font-size: 20px; margin-bottom: 12px; }
        p { color: #94a3b8; font-size: 14px; line-height: 1.6; margin-bottom: 24px; }
        a {
            display: inline-block;
            padding: 10px 24px;
            background: #2563eb;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
        }
        a:hover { background: #1d4ed8; }
    </style>
</head>
<body>
    <div class="box">
        <div class="emoji">⚠️</div>
        <h2>페이지를 찾을 수 없습니다</h2>
        <p>요청한 페이지가 없거나 오류가 발생했습니다.<br>업로드 페이지로 돌아가주세요.</p>
        <a href="upload.do">← 처음으로 돌아가기</a>
    </div>
</body>
</html>

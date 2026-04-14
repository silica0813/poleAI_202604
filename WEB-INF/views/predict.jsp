<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"%>
<%!
/**
 * YOLO 클래스명 → 한국어 변환
 */
String toKorean(String name) {
    if (name == null || name.isEmpty()) return name;
    String n = name.toLowerCase().trim();
    if (n.startsWith("insulator-h"))   return "고압애자";
    if (n.startsWith("insulator-l"))   return "저압애자";
    if (n.startsWith("insulator-s"))   return "LP애자";
    if (n.startsWith("transformer"))   return "변압기";
    if (n.startsWith("switch"))        return "개폐기";
    return name;
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>예측 결과 - YOLO AI 전주 부품 탐지</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', 'Malgun Gothic', sans-serif;
            background: #EEF3F9;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ── 헤더 ── */
        .header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: #fff;
            border-bottom: 3px solid #0B5CAB;
            padding: 0 32px;
            height: 62px;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }
        .header-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }
        .logo-icon {
            width: 36px; height: 36px;
            background: linear-gradient(135deg, #0B5CAB 0%, #0ea5e9 100%);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .logo-icon svg { width: 22px; height: 22px; fill: #fff; }
        .header-logo h1 {
            color: #0B5CAB;
            font-size: 18px;
            font-weight: 700;
            letter-spacing: -0.3px;
        }
        .header-actions { margin-left: auto; }
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 18px;
            background: #EEF3F9;
            border: 1.5px solid #c7d9ee;
            border-radius: 8px;
            color: #0B5CAB;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.2s;
        }
        .btn-back:hover {
            background: #dce8f4;
            border-color: #0B5CAB;
        }

        /* ── 메인 ── */
        .main {
            flex: 1;
            padding: 24px 28px;
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        /* ── 메타 정보 바 ── */
        .meta-bar {
            background: #fff;
            border: 1px solid #dce8f4;
            border-radius: 12px;
            padding: 14px 22px;
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            align-items: center;
            box-shadow: 0 2px 8px rgba(11,92,171,0.06);
        }
        .meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            color: #64748b;
            font-size: 13px;
        }
        .meta-item strong { color: #1e293b; font-weight: 600; }
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge-success { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; }
        .badge-error   { background: #fee2e2; color: #dc2626; border: 1px solid #fecaca; }

        /* ── 콘텐츠 (좌/우 2분할) ── */
        .content-row {
            display: grid;
            grid-template-columns: 1fr 420px;
            gap: 18px;
            flex: 1;
        }

        /* ── 공통 패널 ── */
        .panel {
            background: #fff;
            border: 1px solid #dce8f4;
            border-radius: 14px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            box-shadow: 0 2px 12px rgba(11,92,171,0.06);
        }
        .panel-header {
            padding: 14px 20px;
            border-bottom: 1px solid #e8f0f9;
            display: flex;
            align-items: center;
            gap: 8px;
            background: #F8FAFD;
        }
        .panel-header-icon {
            width: 30px; height: 30px;
            background: #EEF3F9;
            border-radius: 7px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .panel-header-icon svg { width: 17px; height: 17px; }
        .panel-title {
            color: #0B5CAB;
            font-size: 14px;
            font-weight: 700;
        }
        .panel-body {
            flex: 1;
            padding: 16px;
            overflow: auto;
        }

        /* 결과 이미지 */
        .img-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f1f5f9;
            min-height: 420px;
            padding: 16px;
        }
        .result-img {
            max-width: 100%;
            max-height: 620px;
            object-fit: contain;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.12);
        }
        .no-img {
            color: #94a3b8;
            font-size: 14px;
            text-align: center;
            padding: 40px;
        }
        .no-img-icon {
            width: 64px; height: 64px;
            background: #e2ecf7;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
        }

        /* 총 탐지 수 카드 */
        .total-count {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 14px 18px;
            background: linear-gradient(135deg, #EEF3F9 0%, #e2ecf7 100%);
            border: 1.5px solid #c7d9ee;
            border-radius: 10px;
            margin-bottom: 16px;
        }
        .total-label {
            color: #0B5CAB;
            font-size: 13px;
            font-weight: 600;
        }
        .total-number {
            font-size: 32px;
            font-weight: 800;
            color: #0B5CAB;
            line-height: 1;
        }
        .total-number span {
            font-size: 14px;
            color: #64748b;
            font-weight: 500;
        }

        /* 탐지 결과 테이블 */
        .detect-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
        }
        .detect-table thead tr {
            background: #F8FAFD;
        }
        .detect-table th {
            padding: 10px 12px;
            color: #64748b;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            font-weight: 700;
            text-align: left;
            border-bottom: 1.5px solid #dce8f4;
        }
        .detect-table th:not(:first-child) { text-align: center; }
        .detect-table td {
            padding: 12px;
            border-bottom: 1px solid #e8f0f9;
            color: #334155;
        }
        .detect-table td:not(:first-child) { text-align: center; }
        .detect-table tbody tr:hover {
            background: #F8FAFD;
        }
        .detect-table tbody tr:last-child td { border-bottom: none; }

        .class-name {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .class-dot {
            width: 10px; height: 10px;
            border-radius: 50%;
            flex-shrink: 0;
        }
        .class-label-ko {
            color: #1e293b;
            font-weight: 700;
            font-size: 14px;
        }
        .class-label-en {
            color: #94a3b8;
            font-size: 10px;
            margin-top: 1px;
        }

        .count-badge {
            display: inline-block;
            padding: 3px 12px;
            border-radius: 20px;
            background: #EEF3F9;
            color: #0B5CAB;
            font-weight: 800;
            font-size: 15px;
            border: 1px solid #c7d9ee;
        }

        /* 신뢰도 바 */
        .conf-wrap {
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .conf-bar-bg {
            height: 6px;
            background: #e8f0f9;
            border-radius: 3px;
            overflow: hidden;
        }
        .conf-bar-fill {
            height: 100%;
            border-radius: 3px;
        }
        .conf-pct {
            font-size: 12px;
            font-weight: 700;
            color: #0B5CAB;
        }

        /* 빈 결과 */
        .empty-result {
            text-align: center;
            padding: 40px 20px;
            color: #94a3b8;
        }
        .empty-icon {
            width: 60px; height: 60px;
            background: #EEF3F9;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 14px;
        }

        /* 오류 패널 */
        .error-panel {
            background: #fef2f2;
            border: 1.5px solid #fecaca;
            border-radius: 12px;
            padding: 24px;
            color: #dc2626;
        }
        .error-panel h3 { font-size: 16px; margin-bottom: 10px; color: #b91c1c; }
        .error-panel pre {
            background: #fff;
            border: 1px solid #fecaca;
            padding: 12px;
            border-radius: 8px;
            font-size: 12px;
            white-space: pre-wrap;
            word-break: break-all;
            color: #dc2626;
            margin-top: 10px;
        }

        /* 푸터 */
        .footer {
            background: #fff;
            border-top: 1px solid #dce8f4;
            padding: 14px 32px;
            text-align: center;
            color: #94a3b8;
            font-size: 12px;
        }
        .footer strong { color: #0B5CAB; }

        @media (max-width: 900px) {
            .content-row { grid-template-columns: 1fr; }
            .main { padding: 16px; }
        }
    </style>
</head>
<body>

<!-- 헤더 -->
<header class="header">
    <a class="header-logo" href="upload.do">
        <div class="logo-icon">
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/>
            </svg>
        </div>
        <h1>YOLO AI 전주 부품 탐지 시스템</h1>
    </a>
    <div class="header-actions">
        <a href="upload.do" class="btn-back">
            ← 새 이미지 예측
        </a>
    </div>
</header>

<!-- 메인 -->
<div class="main">

    <!-- 메타 정보 바 -->
    <div class="meta-bar">
        <div class="meta-item">
            <span>📄</span>
            <span>파일:</span>
            <strong>${result.originalFileName}</strong>
        </div>
        <div class="meta-item">
            <span>🤖</span>
            <span>모델:</span>
            <strong>${result.modelName}</strong>
        </div>
        <div class="meta-item">
            <span>🎯</span>
            <span>신뢰도:</span>
            <strong><fmt:formatNumber value="${result.confThreshold}" pattern="0.00"/></strong>
        </div>
        <div class="meta-item">
            <span>⏱️</span>
            <span>처리 시간:</span>
            <strong>${result.elapsedSeconds}</strong>
        </div>
        <div class="meta-item" style="margin-left: auto;">
            <c:choose>
                <c:when test="${result.success}">
                    <span class="badge badge-success">✓ 예측 완료</span>
                </c:when>
                <c:otherwise>
                    <span class="badge badge-error">✗ 오류 발생</span>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- 오류 발생 시 -->
    <c:if test="${not result.success}">
        <div class="error-panel">
            <h3>⚠️ 예측 중 오류가 발생했습니다</h3>
            <p>${result.errorMessage}</p>
            <p style="margin-top:10px; font-size:13px;">
                Python 경로, 모델 파일, ultralytics 설치 여부를 확인해주세요.
            </p>
        </div>
    </c:if>

    <!-- 정상 결과 -->
    <c:if test="${result.success}">
        <div class="content-row">

            <!-- 좌측: 결과 이미지 -->
            <div class="panel">
                <div class="panel-header">
                    <div class="panel-header-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="#0B5CAB" stroke-width="2" xmlns="http://www.w3.org/2000/svg">
                            <rect x="3" y="3" width="18" height="18" rx="2" ry="2"/>
                            <circle cx="8.5" cy="8.5" r="1.5"/>
                            <polyline points="21 15 16 10 5 21"/>
                        </svg>
                    </div>
                    <span class="panel-title">탐지 결과 이미지</span>
                </div>
                <div class="img-wrapper">
                    <c:choose>
                        <c:when test="${not empty result.resultImageUrl}">
                            <img class="result-img"
                                 src="${pageContext.request.contextPath}/${result.resultImageUrl}"
                                 alt="탐지 결과 이미지">
                        </c:when>
                        <c:otherwise>
                            <div class="no-img">
                                <div class="no-img-icon">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.5" width="32" height="32" xmlns="http://www.w3.org/2000/svg">
                                        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
                                    </svg>
                                </div>
                                <p style="font-size:14px; color:#64748b;">결과 이미지를 생성하지 못했습니다.<br>탐지된 객체가 없거나 신뢰도 임계값을 낮춰보세요.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- 우측: 탐지 통계 -->
            <div class="panel">
                <div class="panel-header">
                    <div class="panel-header-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="#0B5CAB" stroke-width="2" xmlns="http://www.w3.org/2000/svg">
                            <line x1="18" y1="20" x2="18" y2="10"/>
                            <line x1="12" y1="20" x2="12" y2="4"/>
                            <line x1="6"  y1="20" x2="6"  y2="14"/>
                        </svg>
                    </div>
                    <span class="panel-title">탐지 결과 요약</span>
                </div>
                <div class="panel-body">

                    <!-- 총 탐지 수 -->
                    <div class="total-count">
                        <div class="total-label">🔎 총 탐지 개수</div>
                        <div class="total-number">
                            ${result.totalCount}<span> 개</span>
                        </div>
                    </div>

                    <!-- 장치별 결과 테이블 -->
                    <c:choose>
                        <c:when test="${empty result.summaryList}">
                            <div class="empty-result">
                                <div class="empty-icon">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="1.5" width="30" height="30" xmlns="http://www.w3.org/2000/svg">
                                        <circle cx="12" cy="12" r="10"/>
                                        <line x1="12" y1="8" x2="12" y2="12"/>
                                        <line x1="12" y1="16" x2="12.01" y2="16"/>
                                    </svg>
                                </div>
                                <p style="font-size:14px; line-height:1.7;">탐지된 객체가 없습니다.<br>신뢰도 임계값을 낮추거나<br>다른 이미지를 시도해보세요.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <table class="detect-table">
                                <thead>
                                    <tr>
                                        <th>장치명</th>
                                        <th>수량</th>
                                        <th>평균 정확도</th>
                                        <th>최대 정확도</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${result.summaryList}" var="item" varStatus="status">
                                        <tr>
                                            <td>
                                                <div class="class-name">
                                                    <div class="class-dot"
                                                         style="background: hsl(${(status.index * 47 + 210) % 360}, 65%, 52%);"></div>
                                                    <div>
                                                        <div class="class-label-ko"><%= toKorean(((com.yolo.ai.dto.DetectionSummary)pageContext.getAttribute("item")).getClassName()) %></div>
                                                        <div class="class-label-en">${item.className}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="count-badge">${item.count}</span>
                                            </td>
                                            <td>
                                                <div class="conf-wrap">
                                                    <div class="conf-pct">${item.avgConfPercent}</div>
                                                    <div class="conf-bar-bg">
                                                        <div class="conf-bar-fill"
                                                             style="width: ${item.avgConf * 100}%;
                                                                    background: linear-gradient(90deg,
                                                                    hsl(${(status.index * 47 + 210) % 360}, 65%, 45%),
                                                                    hsl(${(status.index * 47 + 240) % 360}, 65%, 58%));"></div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <div class="conf-wrap">
                                                    <div class="conf-pct">${item.maxConfPercent}</div>
                                                    <div class="conf-bar-bg">
                                                        <div class="conf-bar-fill"
                                                             style="width: ${item.maxConf * 100}%;
                                                                    background: linear-gradient(90deg,
                                                                    hsl(${(status.index * 47 + 210) % 360}, 65%, 45%),
                                                                    hsl(${(status.index * 47 + 240) % 360}, 65%, 58%));"></div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>

                </div>
            </div>

        </div>
    </c:if>

</div>

<!-- 푸터 -->
<footer class="footer">
    <strong>YOLO AI 전주 부품 탐지 시스템</strong> &nbsp;|&nbsp; Powered by YOLOv8 &amp; Spring MVC &nbsp;|&nbsp; ⓒ 2025
</footer>

</body>
</html>

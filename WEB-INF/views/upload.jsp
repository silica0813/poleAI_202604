<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YOLO AI 전주 부품 탐지 시스템 | 한전KDN</title>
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
            z-index: 200;
            background: #fff;
            border-bottom: 3px solid #003087;
            padding: 0 28px;
            height: 64px;
            display: flex;
            align-items: center;
            box-shadow: 0 2px 12px rgba(0,48,135,0.10);
        }
        .kdn-ci { display: flex; align-items: center; text-decoration: none; flex-shrink: 0; }
        .kdn-emblem { display: flex; align-items: center; justify-content: center; height: 42px; padding: 0 6px; }

        .header-divider {
            width: 1px; height: 28px;
            background: #c7d9ee;
            margin: 0 8px 0 14px;
            flex-shrink: 0;
        }
        .header-title-wrap {
            display: flex; align-items: center; gap: 10px; text-decoration: none;
        }
        .header-bolt {
            width: 30px; height: 30px;
            background: linear-gradient(135deg, #003087 0%, #0ea5e9 100%);
            border-radius: 7px;
            display: flex; align-items: center; justify-content: center;
        }
        .header-bolt svg { width: 18px; height: 18px; fill: #fff; }
        .header-title {
            color: #003087; font-size: 17px; font-weight: 700;
            letter-spacing: -0.3px; white-space: nowrap;
        }
        .header-right { margin-left: auto; display: flex; align-items: center; gap: 10px; }
        .header-tag {
            background: #EEF3F9; color: #003087;
            font-size: 11px; font-weight: 700;
            padding: 4px 10px; border-radius: 20px;
            border: 1px solid #c0d4ef; letter-spacing: 0.3px; text-transform: uppercase;
        }

        /* ── 히어로 배너 ── */
        .hero {
            position: relative;
            background: linear-gradient(120deg, #001f5b 0%, #003087 45%, #005bab 78%, #007ec6 100%);
            padding: 14px 28px 16px;
            overflow: hidden;
        }
        .hero::before {
            content: ''; position: absolute; inset: 0; pointer-events: none;
            background:
                radial-gradient(ellipse at 85% 50%, rgba(0,126,198,0.28) 0%, transparent 55%),
                radial-gradient(ellipse at 15% 70%, rgba(0,70,140,0.25) 0%, transparent 45%);
        }
        .hero::after {
            content: ''; position: absolute; inset: 0; pointer-events: none;
            background-image:
                linear-gradient(rgba(255,255,255,0.035) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,0.035) 1px, transparent 1px);
            background-size: 36px 36px;
        }
        .hero-inner {
            position: relative; z-index: 1;
            max-width: 1200px; margin: 0 auto;
            display: flex; align-items: center; gap: 18px; flex-wrap: wrap;
        }
        .hero-eyebrow {
            display: inline-flex; align-items: center; gap: 6px;
            background: rgba(255,255,255,0.12); color: #93c5fd;
            font-size: 10px; font-weight: 700; padding: 3px 10px;
            border-radius: 20px; letter-spacing: 0.8px; text-transform: uppercase;
            border: 1px solid rgba(255,255,255,0.15); flex-shrink: 0;
        }
        .hero-eyebrow svg { width: 11px; height: 11px; fill: #93c5fd; }
        .hero h2 {
            color: #fff; font-size: 20px; font-weight: 800;
            line-height: 1.2; letter-spacing: -0.4px; margin: 0;
        }
        .hero h2 em { font-style: normal; color: #60d6ff; }
        .hero-desc {
            color: rgba(255,255,255,0.65); font-size: 12px;
            line-height: 1.5; margin-left: auto; text-align: right; flex-shrink: 0;
        }

        /* ── 메인 레이아웃: 2열 폼 ── */
        .layout {
            flex: 1;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            max-width: 1300px;
            margin: 0 auto;
            width: 100%;
            padding: 32px 28px;
            align-items: start;
        }

        /* ── 폼 카드 공통 ── */
        .form-card {
            border-radius: 18px;
            padding: 32px 34px;
            box-shadow: 0 6px 32px rgba(0,0,0,0.09);
            border: 1.5px solid transparent;
            transition: box-shadow 0.2s;
        }
        .form-card:hover {
            box-shadow: 0 10px 40px rgba(0,0,0,0.13);
        }

        /* 전주 카드 - 파란 계열 */
        .card-pole {
            background: linear-gradient(160deg, #f0f6ff 0%, #ffffff 60%);
            border-color: #bdd4f0;
        }
        /* 송전탑 카드 - 청록 계열 */
        .card-tower {
            background: linear-gradient(160deg, #f0faf8 0%, #ffffff 60%);
            border-color: #99d6cc;
        }

        /* 카드 상단 헤더 */
        .form-card-header {
            display: flex; align-items: center; gap: 14px;
            margin-bottom: 24px; padding-bottom: 20px;
        }
        .card-pole .form-card-header   { border-bottom: 2px solid #dbeafe; }
        .card-tower .form-card-header  { border-bottom: 2px solid #ccf0ea; }

        .form-card-icon {
            width: 52px; height: 52px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center; flex-shrink: 0;
        }
        .card-pole  .form-card-icon { background: linear-gradient(135deg, #003087 0%, #0ea5e9 100%); }
        .card-tower .form-card-icon { background: linear-gradient(135deg, #0f766e 0%, #06b6d4 100%); }
        .form-card-icon svg { width: 26px; height: 26px; }

        .form-card-title { font-size: 19px; font-weight: 800; }
        .card-pole  .form-card-title { color: #003087; }
        .card-tower .form-card-title { color: #0f766e; }
        .form-card-subtitle { color: #64748b; font-size: 12px; margin-top: 4px; line-height: 1.5; }

        /* 카드 배지 */
        .card-badge {
            margin-left: auto;
            font-size: 11px; font-weight: 700;
            padding: 5px 12px; border-radius: 20px;
            letter-spacing: 0.5px; text-transform: uppercase;
            flex-shrink: 0;
        }
        .card-pole  .card-badge { background: #dbeafe; color: #1d4ed8; border: 1px solid #bfdbfe; }
        .card-tower .card-badge { background: #ccfbf1; color: #0f766e; border: 1px solid #99f6e4; }

        /* 폼 요소 공통 */
        .form-group { margin-bottom: 18px; }
        .form-label {
            display: flex; align-items: center; gap: 7px;
            font-size: 13px; font-weight: 700; margin-bottom: 8px; color: #1e3a5f;
        }
        .form-label .dot {
            width: 7px; height: 7px; border-radius: 50%;
        }
        .card-pole  .form-label .dot { background: #003087; }
        .card-tower .form-label .dot { background: #0f766e; }

        select {
            width: 100%; padding: 11px 16px;
            background: #F8FAFD; border: 1.5px solid #c7d9ee;
            border-radius: 9px; color: #1e293b; font-size: 14px; font-family: inherit;
            appearance: none; -webkit-appearance: none; cursor: pointer;
            background-repeat: no-repeat; background-position: right 12px center;
            padding-right: 40px; transition: border-color 0.2s, box-shadow 0.2s;
        }
        .card-pole  select { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23003087' stroke-width='2'%3E%3Cpath d='m6 9 6 6 6-6'/%3E%3C/svg%3E"); }
        .card-tower select { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%230f766e' stroke-width='2'%3E%3Cpath d='m6 9 6 6 6-6'/%3E%3C/svg%3E"); }
        .card-pole  select:focus { outline: none; border-color: #003087; box-shadow: 0 0 0 3px rgba(0,48,135,0.10); background-color: #fff; }
        .card-tower select:focus { outline: none; border-color: #0f766e; box-shadow: 0 0 0 3px rgba(15,118,110,0.10); background-color: #fff; }
        select option { background: #fff; color: #1e293b; }

        /* 업로드 영역 */
        .upload-area {
            border: 2px dashed #b6cfe8; border-radius: 12px;
            padding: 24px 16px; text-align: center; cursor: pointer;
            transition: all 0.25s; position: relative; background: #F8FAFD;
        }
        .card-tower .upload-area { border-color: #99d6cc; }
        .card-pole  .upload-area:hover, .card-pole  .upload-area.dragover { border-color: #003087; background: #e4edf9; }
        .card-tower .upload-area:hover, .card-tower .upload-area.dragover { border-color: #0f766e; background: #e4f5f2; }
        .upload-area input[type="file"] {
            position: absolute; inset: 0; opacity: 0; cursor: pointer; width: 100%; height: 100%;
        }
        .upload-icon-wrap {
            width: 46px; height: 46px; border-radius: 11px;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 10px;
        }
        .card-pole  .upload-icon-wrap { background: #dbeafe; }
        .card-tower .upload-icon-wrap { background: #ccfbf1; }
        .upload-icon-wrap svg { width: 24px; height: 24px; }
        .upload-text { color: #475569; font-size: 13px; line-height: 1.6; }
        .card-pole  .upload-text strong { color: #003087; }
        .card-tower .upload-text strong { color: #0f766e; }
        .upload-hint { color: #94a3b8; font-size: 11px; margin-top: 5px; }

        .preview-wrap {
            display: none; margin-top: 10px; border-radius: 9px;
            overflow: hidden; border: 1.5px solid #c7d9ee;
        }
        .card-tower .preview-wrap { border-color: #99d6cc; }
        .preview-img { width: 100%; max-height: 180px; object-fit: contain; background: #f1f5f9; }
        .file-name { padding: 7px 12px; background: #EEF3F9; color: #475569; font-size: 11px; }
        .card-tower .file-name { background: #f0faf8; }

        /* 슬라이더 */
        .slider-row { display: flex; align-items: center; gap: 12px; }
        input[type="range"] {
            flex: 1; -webkit-appearance: none; height: 5px;
            background: #dce8f4; border-radius: 3px; outline: none;
        }
        .card-tower input[type="range"] { background: #b2e4de; }
        .card-pole  input[type="range"]::-webkit-slider-thumb {
            -webkit-appearance: none; width: 20px; height: 20px;
            background: #003087; border-radius: 50%; cursor: pointer;
            box-shadow: 0 0 0 4px rgba(0,48,135,0.12);
        }
        .card-tower input[type="range"]::-webkit-slider-thumb {
            -webkit-appearance: none; width: 20px; height: 20px;
            background: #0f766e; border-radius: 50%; cursor: pointer;
            box-shadow: 0 0 0 4px rgba(15,118,110,0.12);
        }
        .conf-val {
            min-width: 48px; text-align: center;
            border: 1.5px solid #c7d9ee; border-radius: 7px;
            padding: 5px 10px; font-size: 14px; font-weight: 700;
        }
        .card-pole  .conf-val { background: #EEF3F9; color: #003087; }
        .card-tower .conf-val { background: #f0faf8; color: #0f766e; border-color: #99d6cc; }

        .divider { height: 1px; margin: 16px 0; }
        .card-pole  .divider { background: #dbeafe; }
        .card-tower .divider { background: #ccfbf1; }

        /* 제출 버튼 */
        .btn-submit {
            width: 100%; padding: 14px; border: none;
            border-radius: 10px; font-size: 15px; font-weight: 800;
            font-family: inherit; cursor: pointer; transition: all 0.25s;
            margin-top: 6px; display: flex; align-items: center;
            justify-content: center; gap: 8px; letter-spacing: 0.3px; color: #fff;
        }
        .card-pole  .btn-submit { background: linear-gradient(135deg, #003087 0%, #005bab 60%, #0ea5e9 100%); }
        .card-tower .btn-submit { background: linear-gradient(135deg, #0f766e 0%, #0d9488 60%, #06b6d4 100%); }
        .card-pole  .btn-submit:hover { background: linear-gradient(135deg, #00256b 0%, #004a94 60%, #0284c7 100%); transform: translateY(-1px); box-shadow: 0 8px 22px rgba(0,48,135,0.28); }
        .card-tower .btn-submit:hover { background: linear-gradient(135deg, #0a5c57 0%, #0b7c74 60%, #0891b2 100%); transform: translateY(-1px); box-shadow: 0 8px 22px rgba(15,118,110,0.28); }
        .btn-submit:active { transform: translateY(0); box-shadow: none; }
        .btn-submit:disabled { background: #cbd5e1; cursor: not-allowed; transform: none; box-shadow: none; }
        .btn-submit svg { width: 20px; height: 20px; fill: #fff; }

        /* 알림 */
        .alert-error {
            background: #fef2f2; border: 1.5px solid #fecaca;
            border-radius: 10px; padding: 11px 14px; color: #dc2626;
            font-size: 13px; margin-bottom: 16px;
            display: flex; align-items: center; gap: 8px;
        }
        .no-model-msg {
            background: #fffbeb; border: 1.5px solid #fde68a;
            border-radius: 10px; padding: 11px 14px;
            color: #92400e; font-size: 13px; line-height: 1.6;
        }

        /* 로딩 */
        #loading {
            display: none; position: fixed; inset: 0;
            background: rgba(238,243,249,0.88); backdrop-filter: blur(8px);
            z-index: 1000; align-items: center; justify-content: center;
            flex-direction: column; gap: 18px;
        }
        #loading.active { display: flex; }
        .spinner {
            width: 56px; height: 56px;
            border: 4px solid #c7d9ee; border-top-color: #003087;
            border-radius: 50%; animation: spin 0.8s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }
        .loading-text { color: #003087; font-size: 17px; font-weight: 800; }
        .loading-sub  { color: #64748b; font-size: 13px; }

        /* 푸터 */
        .footer {
            background: #001f5b; padding: 18px 28px;
            display: flex; align-items: center; justify-content: space-between;
            flex-wrap: wrap; gap: 10px;
        }
        .footer-left  { color: rgba(255,255,255,0.55); font-size: 12px; }
        .footer-left strong { color: rgba(255,255,255,0.85); }
        .footer-right { color: rgba(255,255,255,0.4);  font-size: 11px; }

        /* 반응형 */
        @media (max-width: 860px) {
            .layout { grid-template-columns: 1fr; padding: 20px 16px; }
        }
        @media (max-width: 600px) {
            .header { padding: 0 16px; }
            .header-title { font-size: 14px; }
            .form-card { padding: 22px 18px; }
        }
    </style>
</head>
<body>

<!-- ── 헤더 ── -->
<header class="header">
    <a class="kdn-ci" href="upload.do">
        <div class="kdn-emblem">
            <img src="${pageContext.request.contextPath}/images/KDN_CI.png"
                 alt="한전KDN" style="height:30px; width:auto; display:block;">
        </div>
    </a>

    <div class="header-divider"></div>

    <a class="header-title-wrap" href="upload.do">
        <div class="header-bolt">
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/>
            </svg>
        </div>
        <span class="header-title">YOLO AI 전주 부품 탐지 시스템</span>
    </a>

    <div class="header-right">
        <span class="header-tag">YOLOv8 AI</span>
    </div>
</header>

<!-- ── 히어로 배너 ── -->
<section class="hero">
    <div class="hero-inner">
        <div class="hero-eyebrow">
            <svg viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg">
                <path fill-rule="evenodd" d="M11.3 1.046A1 1 0 0112 2v5h4a1 1 0 01.82 1.573l-7 10A1 1 0 018 18v-5H4a1 1 0 01-.82-1.573l7-10a1 1 0 011.12-.38z" clip-rule="evenodd"/>
            </svg>
            AI 기반 전력설비 자동 탐지
        </div>
        <h2>스마트 <em>전력설비</em> 인식 시스템</h2>
        <p class="hero-desc">YOLOv8 · 변압기 · 애자 · 개폐기 자동 탐지<br>지능형 전력망 관리 플랫폼</p>
    </div>
</section>

<!-- ── 2열 폼 레이아웃 ── -->
<div class="layout">

    <!-- ── 좌측: 전주 이미지 예측 ── -->
    <div class="form-card card-pole">
        <div class="form-card-header">
            <div class="form-card-icon">
                <!-- 전주 아이콘 (송전 기둥) -->
                <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <line x1="12" y1="2"  x2="12" y2="22" stroke="#fff" stroke-width="2" stroke-linecap="round"/>
                    <line x1="6"  y1="7"  x2="18" y2="7"  stroke="#fff" stroke-width="2" stroke-linecap="round"/>
                    <line x1="7"  y1="12" x2="17" y2="12" stroke="#fff" stroke-width="1.5" stroke-linecap="round"/>
                    <circle cx="6"  cy="7"  r="1.5" fill="#60d6ff"/>
                    <circle cx="18" cy="7"  r="1.5" fill="#60d6ff"/>
                    <circle cx="7"  cy="12" r="1.2" fill="#60d6ff"/>
                    <circle cx="17" cy="12" r="1.2" fill="#60d6ff"/>
                </svg>
            </div>
            <div>
                <div class="form-card-title">전주 이미지 예측</div>
                <div class="form-card-subtitle">배전 전주 사진에서 변압기 · 애자 · 개폐기를 탐지합니다</div>
            </div>
            <span class="card-badge">POLE</span>
        </div>

        <c:if test="${not empty errorMsg}">
            <div class="alert-error">⚠️ ${errorMsg}</div>
        </c:if>

        <form id="poleForm" method="post" action="upload.do" enctype="multipart/form-data">
            <input type="hidden" name="detectType" value="pole">

            <!-- 모델 선택 -->
            <div class="form-group">
                <label class="form-label"><span class="dot"></span> YOLO 모델 선택</label>
                <c:choose>
                    <c:when test="${empty modelFiles}">
                        <div class="no-model-msg">⚠️ <strong>모델 파일(.pt)을 찾을 수 없습니다.</strong><br>
                            <code>C:\Util\DLearn\ai_model\</code> 에 .pt 파일을 넣어주세요.</div>
                        <input type="hidden" name="modelName" value=""/>
                    </c:when>
                    <c:otherwise>
                        <select name="modelName" required>
                            <option value="">-- 모델을 선택하세요 --</option>
                            <c:forEach items="${modelFiles}" var="mf">
                                <option value="${mf}">${mf}</option>
                            </c:forEach>
                        </select>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- 파일 업로드 -->
            <div class="form-group">
                <label class="form-label"><span class="dot"></span> 전주 이미지 업로드</label>
                <div class="upload-area" id="poleUploadArea">
                    <input type="file" name="imageFile" id="poleFileInput"
                           accept=".jpg,.jpeg,.png,.bmp,.webp" required>
                    <div class="upload-icon-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="#003087" stroke-width="2" xmlns="http://www.w3.org/2000/svg">
                            <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                            <polyline points="17 8 12 3 7 8"/>
                            <line x1="12" y1="3" x2="12" y2="15"/>
                        </svg>
                    </div>
                    <div class="upload-text"><strong>클릭하거나 드래그</strong>하여 업로드</div>
                    <div class="upload-hint">JPG · PNG · BMP · WEBP &nbsp;|&nbsp; 최대 50MB</div>
                </div>
                <div class="preview-wrap" id="polePreviewWrap">
                    <img class="preview-img" id="polePreviewImg" src="" alt="미리보기">
                    <div class="file-name" id="poleFileName"></div>
                </div>
            </div>

            <div class="divider"></div>

            <!-- 신뢰도 -->
            <div class="form-group">
                <label class="form-label"><span class="dot"></span> 신뢰도 임계값 (Confidence)</label>
                <div class="slider-row">
                    <input type="range" name="conf" id="poleConfSlider"
                           min="0.1" max="0.95" step="0.05" value="0.5">
                    <div class="conf-val" id="poleConfVal">0.50</div>
                </div>
            </div>

            <button type="submit" class="btn-submit" id="poleSubmitBtn">
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/>
                </svg>
                전주 예측 실행
            </button>
        </form>
    </div>

    <!-- ── 우측: 송전탑 이미지 예측 ── -->
    <div class="form-card card-tower">
        <div class="form-card-header">
            <div class="form-card-icon">
                <!-- 송전탑 아이콘 -->
                <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <line x1="12" y1="2"  x2="12" y2="22" stroke="#fff" stroke-width="2" stroke-linecap="round"/>
                    <line x1="4"  y1="6"  x2="20" y2="6"  stroke="#fff" stroke-width="2" stroke-linecap="round"/>
                    <line x1="12" y1="2"  x2="4"  y2="6"  stroke="#fff" stroke-width="1.5"/>
                    <line x1="12" y1="2"  x2="20" y2="6"  stroke="#fff" stroke-width="1.5"/>
                    <line x1="6"  y1="11" x2="18" y2="11" stroke="#fff" stroke-width="1.5" stroke-linecap="round"/>
                    <line x1="12" y1="6"  x2="6"  y2="11" stroke="#fff" stroke-width="1"/>
                    <line x1="12" y1="6"  x2="18" y2="11" stroke="#fff" stroke-width="1"/>
                    <circle cx="4"  cy="6"  r="1.5" fill="#a5f3e8"/>
                    <circle cx="20" cy="6"  r="1.5" fill="#a5f3e8"/>
                    <circle cx="6"  cy="11" r="1.2" fill="#a5f3e8"/>
                    <circle cx="18" cy="11" r="1.2" fill="#a5f3e8"/>
                    <line x1="5"  y1="22" x2="12" y2="11" stroke="#fff" stroke-width="1" opacity="0.5"/>
                    <line x1="19" y1="22" x2="12" y2="11" stroke="#fff" stroke-width="1" opacity="0.5"/>
                </svg>
            </div>
            <div>
                <div class="form-card-title">송전탑 이미지 예측</div>
                <div class="form-card-subtitle">송전 철탑 사진에서 부품 · 이상 징후를 탐지합니다</div>
            </div>
            <span class="card-badge">TOWER</span>
        </div>

        <c:if test="${not empty errorMsg}">
            <div class="alert-error">⚠️ ${errorMsg}</div>
        </c:if>

        <form id="towerForm" method="post" action="upload.do" enctype="multipart/form-data">
            <input type="hidden" name="detectType" value="tower">

            <!-- 모델 선택 -->
            <div class="form-group">
                <label class="form-label"><span class="dot"></span> YOLO 모델 선택</label>
                <c:choose>
                    <c:when test="${empty modelFiles}">
                        <div class="no-model-msg">⚠️ <strong>모델 파일(.pt)을 찾을 수 없습니다.</strong><br>
                            <code>C:\Util\DLearn\ai_model\</code> 에 .pt 파일을 넣어주세요.</div>
                        <input type="hidden" name="modelName" value=""/>
                    </c:when>
                    <c:otherwise>
                        <select name="modelName" required>
                            <option value="">-- 모델을 선택하세요 --</option>
                            <c:forEach items="${modelFiles}" var="mf">
                                <option value="${mf}">${mf}</option>
                            </c:forEach>
                        </select>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- 파일 업로드 -->
            <div class="form-group">
                <label class="form-label"><span class="dot"></span> 송전탑 이미지 업로드</label>
                <div class="upload-area" id="towerUploadArea">
                    <input type="file" name="imageFile" id="towerFileInput"
                           accept=".jpg,.jpeg,.png,.bmp,.webp" required>
                    <div class="upload-icon-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="#0f766e" stroke-width="2" xmlns="http://www.w3.org/2000/svg">
                            <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/>
                            <polyline points="17 8 12 3 7 8"/>
                            <line x1="12" y1="3" x2="12" y2="15"/>
                        </svg>
                    </div>
                    <div class="upload-text"><strong>클릭하거나 드래그</strong>하여 업로드</div>
                    <div class="upload-hint">JPG · PNG · BMP · WEBP &nbsp;|&nbsp; 최대 50MB</div>
                </div>
                <div class="preview-wrap" id="towerPreviewWrap">
                    <img class="preview-img" id="towerPreviewImg" src="" alt="미리보기">
                    <div class="file-name" id="towerFileName"></div>
                </div>
            </div>

            <div class="divider"></div>

            <!-- 신뢰도 -->
            <div class="form-group">
                <label class="form-label"><span class="dot"></span> 신뢰도 임계값 (Confidence)</label>
                <div class="slider-row">
                    <input type="range" name="conf" id="towerConfSlider"
                           min="0.1" max="0.95" step="0.05" value="0.5">
                    <div class="conf-val" id="towerConfVal">0.50</div>
                </div>
            </div>

            <button type="submit" class="btn-submit" id="towerSubmitBtn">
                <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                    <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/>
                </svg>
                송전탑 예측 실행
            </button>
        </form>
    </div>

</div><!-- /layout -->

<!-- 로딩 오버레이 -->
<div id="loading">
    <div class="spinner"></div>
    <div class="loading-text" id="loadingText">AI 예측 중...</div>
    <div class="loading-sub">YOLO 모델이 이미지를 분석하고 있습니다. 잠시 기다려주세요.</div>
</div>

<!-- 푸터 -->
<footer class="footer">
    <div class="footer-left">
        <strong>한전KDN</strong> &nbsp;YOLO AI 전주 부품 탐지 시스템 &nbsp;|&nbsp; Powered by YOLOv8 &amp; Spring MVC
    </div>
    <div class="footer-right">ⓒ 2025 Korea Electric Power Data Network. All rights reserved.</div>
</footer>

<script>
    /* ── 공통 함수 ── */
    function initSlider(sliderId, valId) {
        const slider = document.getElementById(sliderId);
        const val    = document.getElementById(valId);
        slider.addEventListener('input', function() {
            val.textContent = parseFloat(this.value).toFixed(2);
        });
    }

    function initUpload(areaId, inputId, previewWrapId, previewImgId, fileNameId) {
        const area      = document.getElementById(areaId);
        const input     = document.getElementById(inputId);
        const wrap      = document.getElementById(previewWrapId);
        const img       = document.getElementById(previewImgId);
        const nameEl    = document.getElementById(fileNameId);

        input.addEventListener('change', function() {
            if (this.files && this.files[0]) {
                const file = this.files[0];
                const reader = new FileReader();
                reader.onload = function(e) {
                    img.src = e.target.result;
                    nameEl.textContent = '📎 ' + file.name + ' (' + (file.size/1024).toFixed(1) + ' KB)';
                    wrap.style.display = 'block';
                };
                reader.readAsDataURL(file);
            }
        });
        area.addEventListener('dragover',  function(e) { e.preventDefault(); this.classList.add('dragover'); });
        area.addEventListener('dragleave', function()  { this.classList.remove('dragover'); });
        area.addEventListener('drop', function(e) {
            e.preventDefault(); this.classList.remove('dragover');
            if (e.dataTransfer.files.length > 0) {
                input.files = e.dataTransfer.files;
                input.dispatchEvent(new Event('change'));
            }
        });
    }

    function initForm(formId, fileInputId, labelText, submitBtnId) {
        document.getElementById(formId).addEventListener('submit', function(e) {
            const fileInput   = document.getElementById(fileInputId);
            const modelSelect = this.querySelector('select[name="modelName"]');
            if (!fileInput.value) {
                e.preventDefault(); alert('이미지 파일을 선택해주세요.'); return;
            }
            if (modelSelect && !modelSelect.value) {
                e.preventDefault(); alert('모델을 선택해주세요.'); return;
            }
            document.getElementById('loadingText').textContent = labelText + ' AI 예측 중...';
            document.getElementById('loading').classList.add('active');
            document.getElementById(submitBtnId).disabled = true;
        });
    }

    /* ── 전주 폼 초기화 ── */
    initSlider('poleConfSlider', 'poleConfVal');
    initUpload('poleUploadArea', 'poleFileInput', 'polePreviewWrap', 'polePreviewImg', 'poleFileName');
    initForm('poleForm', 'poleFileInput', '전주', 'poleSubmitBtn');

    /* ── 송전탑 폼 초기화 ── */
    initSlider('towerConfSlider', 'towerConfVal');
    initUpload('towerUploadArea', 'towerFileInput', 'towerPreviewWrap', 'towerPreviewImg', 'towerFileName');
    initForm('towerForm', 'towerFileInput', '송전탑', 'towerSubmitBtn');
</script>
</body>
</html>

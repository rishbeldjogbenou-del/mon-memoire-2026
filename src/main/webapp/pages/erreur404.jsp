<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Page introuvable – Guide Bancaire</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
    body{font-family:Arial,sans-serif;background:#f0f4f8;margin:0;padding:0;display:flex;flex-direction:column;min-height:100vh;}
    .error-container{flex:1;display:flex;align-items:center;justify-content:center;padding:40px 20px;}
    .error-box{background:white;border:0.5px solid #dde3eb;border-radius:16px;padding:48px 40px;text-align:center;max-width:480px;width:100%;}
    .error-code{font-size:72px;font-weight:700;color:#1a2f4e;line-height:1;margin-bottom:8px;}
    .error-title{font-size:22px;font-weight:500;color:#1a2f4e;margin-bottom:12px;}
    .error-msg{font-size:14px;color:#6b8cae;line-height:1.7;margin-bottom:32px;}
    .btn-home{display:inline-block;padding:12px 28px;background:#1a2f4e;color:white;border-radius:8px;font-size:14px;font-weight:500;text-decoration:none;margin-right:10px;}
    .btn-home:hover{background:#243f68;}
    .btn-back{display:inline-block;padding:12px 28px;background:white;color:#1a2f4e;border:0.5px solid #dde3eb;border-radius:8px;font-size:14px;font-weight:500;text-decoration:none;}
    .btn-back:hover{background:#f8fafc;}
    .icon-wrap{width:80px;height:80px;background:#e6f1fb;border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 24px;}
    footer{text-align:center;padding:20px;font-size:12px;color:#6b8cae;}
    </style>
</head>
<body>

<div class="error-container">
  <div class="error-box">
    <div class="icon-wrap">
      <svg width="36" height="36" fill="none" stroke="#0c447c" stroke-width="1.8"
           stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
        <circle cx="11" cy="11" r="8"/>
        <line x1="21" y1="21" x2="16.65" y2="16.65"/>
        <line x1="11" y1="8" x2="11" y2="11"/>
        <line x1="11" y1="14" x2="11.01" y2="14"/>
      </svg>
    </div>
    <div class="error-code">404</div>
    <div class="error-title">Page introuvable</div>
    <div class="error-msg">
      La page que vous recherchez n'existe pas ou a été déplacée.<br>
      Vérifiez l'URL ou retournez à l'accueil.
    </div>
    <a href="${pageContext.request.contextPath}/pages/accueil.jsp" class="btn-home">Retour à l'accueil</a>
    <a href="javascript:history.back()" class="btn-back">Page précédente</a>

    <div style="margin-top:32px;padding-top:24px;border-top:0.5px solid #f0f4f8;">
      <div style="font-size:12px;color:#6b8cae;margin-bottom:12px;">Vous cherchez peut-être :</div>
      <div style="display:flex;gap:8px;justify-content:center;flex-wrap:wrap;">
        <a href="${pageContext.request.contextPath}/pages/comparateur.jsp"
           style="font-size:12px;color:#2e6fb5;padding:5px 14px;border:0.5px solid #b5d4f4;border-radius:99px;text-decoration:none;">
           Comparer les banques
        </a>
        <a href="${pageContext.request.contextPath}/pages/agences.jsp"
           style="font-size:12px;color:#2e6fb5;padding:5px 14px;border:0.5px solid #b5d4f4;border-radius:99px;text-decoration:none;">
           Trouver une agence
        </a>
        <a href="${pageContext.request.contextPath}/pages/actualites.jsp"
           style="font-size:12px;color:#2e6fb5;padding:5px 14px;border:0.5px solid #b5d4f4;border-radius:99px;text-decoration:none;">
           Actualités
        </a>
      </div>
    </div>
  </div>
</div>

<footer>© 2026 Guide Bancaire — Tous droits réservés</footer>
</body>
</html>
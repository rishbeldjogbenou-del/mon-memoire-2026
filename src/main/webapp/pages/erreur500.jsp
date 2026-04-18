<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Erreur serveur – Guide Bancaire</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
    body{font-family:Arial,sans-serif;background:#f0f4f8;margin:0;padding:0;display:flex;flex-direction:column;min-height:100vh;}
    .error-container{flex:1;display:flex;align-items:center;justify-content:center;padding:40px 20px;}
    .error-box{background:white;border:0.5px solid #dde3eb;border-radius:16px;padding:48px 40px;text-align:center;max-width:480px;width:100%;}
    .error-code{font-size:72px;font-weight:700;color:#c0392b;line-height:1;margin-bottom:8px;}
    .error-title{font-size:22px;font-weight:500;color:#1a2f4e;margin-bottom:12px;}
    .error-msg{font-size:14px;color:#6b8cae;line-height:1.7;margin-bottom:32px;}
    .btn-home{display:inline-block;padding:12px 28px;background:#1a2f4e;color:white;border-radius:8px;font-size:14px;font-weight:500;text-decoration:none;margin-right:10px;}
    .btn-home:hover{background:#243f68;}
    .btn-retry{display:inline-block;padding:12px 28px;background:white;color:#1a2f4e;border:0.5px solid #dde3eb;border-radius:8px;font-size:14px;font-weight:500;text-decoration:none;cursor:pointer;}
    .btn-retry:hover{background:#f8fafc;}
    .icon-wrap{width:80px;height:80px;background:#fdecea;border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 24px;}
    .detail-box{background:#f8fafc;border:0.5px solid #dde3eb;border-radius:8px;padding:14px;margin-top:24px;text-align:left;}
    footer{text-align:center;padding:20px;font-size:12px;color:#6b8cae;}
    </style>
</head>
<body>

<div class="error-container">
  <div class="error-box">
    <div class="icon-wrap">
      <svg width="36" height="36" fill="none" stroke="#c0392b" stroke-width="1.8"
           stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
        <circle cx="12" cy="12" r="10"/>
        <line x1="12" y1="8" x2="12" y2="12"/>
        <line x1="12" y1="16" x2="12.01" y2="16"/>
      </svg>
    </div>
    <div class="error-code">500</div>
    <div class="error-title">Erreur interne du serveur</div>
    <div class="error-msg">
      Une erreur inattendue s'est produite sur le serveur.<br>
      Notre équipe a été notifiée. Veuillez réessayer dans quelques instants.
    </div>
    <a href="${pageContext.request.contextPath}/pages/accueil.jsp" class="btn-home">Retour à l'accueil</a>
    <a href="javascript:location.reload()" class="btn-retry">Réessayer</a>

    <%-- Détail de l'erreur en mode développement --%>
    <% if(exception != null){ %>
    <div class="detail-box">
      <div style="font-size:11px;font-weight:500;color:#c0392b;margin-bottom:6px;">Détail de l'erreur :</div>
      <div style="font-size:11px;color:#6b8cae;font-family:monospace;word-break:break-all;">
        <%= exception.getMessage() != null ? exception.getMessage() : exception.getClass().getName() %>
      </div>
    </div>
    <% } %>

    <div style="margin-top:24px;font-size:12px;color:#6b8cae;">
      Si le problème persiste, contactez l'administrateur du site.
    </div>
  </div>
</div>

<footer>© 2026 Guide Bancaire — Tous droits réservés</footer>
</body>
</html>

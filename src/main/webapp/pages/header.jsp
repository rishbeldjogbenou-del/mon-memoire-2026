<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.Utilisateur" %>
<%
    Utilisateur userSession = (Utilisateur) session.getAttribute("utilisateur");
    String pageCourante = request.getRequestURI();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guide Bancaire</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body>
<header style="background:#1a2f4e;padding:0;">
  <div class="container" style="display:flex;align-items:center;justify-content:space-between;height:62px;">

    <a href="${pageContext.request.contextPath}/pages/accueil.jsp"
       style="display:flex;align-items:center;gap:10px;text-decoration:none;flex-shrink:0;">
      <div style="width:36px;height:36px;background:#2e6fb5;border-radius:8px;display:flex;align-items:center;justify-content:center;color:white;font-weight:700;font-size:14px;">GB</div>
      <div>
        <div style="color:white;font-size:15px;font-weight:500;line-height:1.2;">Guide Bancaire</div>
        <div style="color:#7aaddb;font-size:10px;">Tous publics · France</div>
      </div>
    </a>

    <%-- Navigation desktop --%>
    <nav style="display:flex;gap:6px;" class="nav-desktop">
      <a href="${pageContext.request.contextPath}/pages/accueil.jsp"
         style="color:<%= pageCourante.contains("accueil") ? "white" : "#a8c4d8" %>;font-size:13px;padding:6px 12px;border-radius:6px;<%= pageCourante.contains("accueil") ? "background:rgba(255,255,255,0.1);" : "" %>">
         Accueil
      </a>
      <a href="${pageContext.request.contextPath}/pages/comparateur.jsp"
         style="color:<%= pageCourante.contains("comparateur") ? "white" : "#a8c4d8" %>;font-size:13px;padding:6px 12px;border-radius:6px;<%= pageCourante.contains("comparateur") ? "background:rgba(255,255,255,0.1);" : "" %>">
         Comparer
      </a>
      <a href="${pageContext.request.contextPath}/pages/agences.jsp"
         style="color:<%= pageCourante.contains("agences") ? "white" : "#a8c4d8" %>;font-size:13px;padding:6px 12px;border-radius:6px;<%= pageCourante.contains("agences") ? "background:rgba(255,255,255,0.1);" : "" %>">
         Agences
      </a>
      <a href="${pageContext.request.contextPath}/pages/actualites.jsp"
         style="color:<%= pageCourante.contains("actualites") ? "white" : "#a8c4d8" %>;font-size:13px;padding:6px 12px;border-radius:6px;<%= pageCourante.contains("actualites") ? "background:rgba(255,255,255,0.1);" : "" %>">
         Actualités
      </a>
      <% if(userSession != null && userSession.isAdmin()){ %>
        <a href="${pageContext.request.contextPath}/pages/admin.jsp"
           style="color:#f59e0b;font-size:13px;padding:6px 12px;border-radius:6px;<%= pageCourante.contains("admin") ? "background:rgba(245,158,11,0.15);" : "" %>">
           Admin
        </a>
      <% } %>
    </nav>

    <%-- Actions desktop --%>
    <div style="display:flex;align-items:center;gap:10px;" class="nav-actions-desktop">
      <% if (userSession != null) { %>
        <span style="color:#a8c4d8;font-size:13px;">Bonjour, <%= userSession.getNom() %></span>
        <a href="${pageContext.request.contextPath}/pages/profil.jsp"
           style="color:white;font-size:13px;padding:7px 14px;border-radius:7px;border:1px solid rgba(255,255,255,0.25);text-decoration:none;">
           Mon profil
        </a>
        <a href="${pageContext.request.contextPath}/Deconnexion"
           style="color:#fca5a5;font-size:13px;padding:7px 14px;border-radius:7px;border:1px solid rgba(252,165,165,0.3);text-decoration:none;">
           Déconnexion
        </a>
      <% } else { %>
        <a href="${pageContext.request.contextPath}/pages/connexion.jsp"
           style="color:white;font-size:13px;padding:7px 14px;border-radius:7px;border:1px solid rgba(255,255,255,0.25);text-decoration:none;">
           Connexion
        </a>
        <a href="${pageContext.request.contextPath}/pages/inscription.jsp"
           style="color:white;font-size:13px;padding:7px 14px;border-radius:7px;background:#2e6fb5;border:none;text-decoration:none;">
           S'inscrire
        </a>
      <% } %>
    </div>

    <%-- Bouton hamburger mobile --%>
    <button class="nav-mobile-toggle" onclick="toggleMenu()" aria-label="Menu">
      <svg id="icon-menu" width="22" height="22" fill="none" stroke="white" stroke-width="2" stroke-linecap="round" viewBox="0 0 24 24">
        <line x1="3" y1="6" x2="21" y2="6"/>
        <line x1="3" y1="12" x2="21" y2="12"/>
        <line x1="3" y1="18" x2="21" y2="18"/>
      </svg>
      <svg id="icon-close" width="22" height="22" fill="none" stroke="white" stroke-width="2" stroke-linecap="round" viewBox="0 0 24 24" style="display:none">
        <line x1="18" y1="6" x2="6" y2="18"/>
        <line x1="6" y1="6" x2="18" y2="18"/>
      </svg>
    </button>

  </div>

  <%-- Menu mobile déroulant --%>
  <div class="nav-mobile-menu" id="mobile-menu">
    <a href="${pageContext.request.contextPath}/pages/accueil.jsp">Accueil</a>
    <a href="${pageContext.request.contextPath}/pages/comparateur.jsp">Comparer</a>
    <a href="${pageContext.request.contextPath}/pages/agences.jsp">Agences</a>
    <a href="${pageContext.request.contextPath}/pages/actualites.jsp">Actualités</a>
    <% if(userSession != null && userSession.isAdmin()){ %>
      <a href="${pageContext.request.contextPath}/pages/admin.jsp" style="color:#f59e0b;">Admin</a>
    <% } %>
    <div style="border-top:0.5px solid rgba(255,255,255,0.1);margin:8px 0;"></div>
    <% if(userSession != null){ %>
      <a href="${pageContext.request.contextPath}/pages/profil.jsp">Mon profil</a>
      <a href="${pageContext.request.contextPath}/Deconnexion" style="color:#fca5a5;">Déconnexion</a>
    <% } else { %>
      <a href="${pageContext.request.contextPath}/pages/connexion.jsp">Connexion</a>
      <a href="${pageContext.request.contextPath}/pages/inscription.jsp">S'inscrire</a>
    <% } %>
  </div>

</header>

<style>
@media (max-width: 768px) {
  .nav-desktop { display: none !important; }
  .nav-actions-desktop { display: none !important; }
  .nav-mobile-toggle { display: block !important; }
}
@media (min-width: 769px) {
  .nav-mobile-toggle { display: none !important; }
  #mobile-menu { display: none !important; }
}
</style>

<script>
function toggleMenu() {
  var menu = document.getElementById('mobile-menu');
  var iconMenu  = document.getElementById('icon-menu');
  var iconClose = document.getElementById('icon-close');
  var isOpen = menu.classList.contains('open');
  menu.classList.toggle('open');
  iconMenu.style.display  = isOpen ? 'block' : 'none';
  iconClose.style.display = isOpen ? 'none'  : 'block';
}
</script>

<main>
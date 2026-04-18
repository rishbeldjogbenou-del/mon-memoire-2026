<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<style>
.hero{background:#1a2f4e;padding:56px 0;margin-bottom:40px;}
.hero h1{font-size:30px;font-weight:500;color:white;line-height:1.4;margin-bottom:14px;}
.hero p{font-size:15px;color:#a8c4d8;line-height:1.7;margin-bottom:28px;max-width:480px;}
.hero-stats{display:flex;gap:16px;margin-top:32px;}
.stat-box{background:rgba(255,255,255,0.07);border:0.5px solid rgba(255,255,255,0.12);border-radius:10px;padding:16px 22px;text-align:center;}
.stat-num{font-size:24px;font-weight:500;color:white;}
.stat-lbl{font-size:11px;color:#7aaddb;margin-top:3px;}
.hero-eyebrow{font-size:11px;letter-spacing:2px;color:#7aaddb;margin-bottom:14px;text-transform:uppercase;}
.bank-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:18px;transition:box-shadow 0.2s;}
.bank-card:hover{box-shadow:0 4px 16px rgba(0,0,0,0.07);}
.bank-logo{width:42px;height:42px;border-radius:9px;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:600;margin-bottom:12px;}
.news-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:18px;}
.news-date{font-size:10px;color:#888;text-transform:uppercase;letter-spacing:1px;margin-bottom:8px;}
.news-title{font-size:13px;font-weight:500;color:#1a2f4e;line-height:1.55;margin-bottom:6px;}
.news-src{font-size:11px;color:#6b8cae;}
.cta-bar{background:#1a2f4e;border-radius:14px;padding:36px 40px;display:flex;align-items:center;justify-content:space-between;gap:24px;margin:40px 0;}
.cta-bar p:first-child{font-size:18px;font-weight:500;color:white;margin-bottom:6px;}
.cta-bar p:last-child{font-size:13px;color:#a8c4d8;}
.see-more{color:#2e6fb5;font-size:13px;font-weight:500;}
.see-more:hover{text-decoration:underline;}
</style>

<div class="hero">
  <div class="container">
    <div style="display:flex;justify-content:space-between;align-items:center;gap:40px;">
      <div style="max-width:500px;">
        <div class="hero-eyebrow">Guide Bancaire · France</div>
        <h1>Trouvez la banque idéale pour votre situation</h1>
        <p>Comparez les offres, consultez les avis et localisez les agences partout en France. Gratuit et sans engagement.</p>
        <div style="display:flex;gap:12px;flex-wrap:wrap;">
          <a href="${pageContext.request.contextPath}/pages/comparateur.jsp" class="btn btn-primary">Comparer les banques</a>
          <a href="${pageContext.request.contextPath}/pages/agences.jsp" class="btn btn-outline" style="color:white;border-color:rgba(255,255,255,0.35);">Voir les agences</a>
        </div>
        <div class="hero-stats">
          <div class="stat-box"><div class="stat-num">42</div><div class="stat-lbl">Banques référencées</div></div>
          <div class="stat-box"><div class="stat-num">12k+</div><div class="stat-lbl">Agences cartographiées</div></div>
          <div class="stat-box"><div class="stat-num">100%</div><div class="stat-lbl">Gratuit</div></div>
        </div>
      </div>
      <div style="flex-shrink:0;display:flex;flex-direction:column;gap:12px;max-width:280px;">
        <div style="background:rgba(255,255,255,0.06);border:0.5px solid rgba(255,255,255,0.12);border-radius:12px;padding:16px;">
          <div style="font-size:11px;color:#7aaddb;margin-bottom:10px;text-transform:uppercase;letter-spacing:1px;">Recherche rapide</div>
          <form action="${pageContext.request.contextPath}/pages/comparateur.jsp" method="GET" style="display:flex;flex-direction:column;gap:8px;">
            <select name="categorie" style="padding:9px 12px;border-radius:7px;border:none;font-size:13px;background:#243f68;color:white;outline:none;">
              <option value="">Toutes les catégories</option>
              <option value="traditionnelle">Banque traditionnelle</option>
              <option value="en ligne">Banque en ligne</option>
              <option value="neobanque">Néobanque</option>
              <option value="publique">Banque publique</option>
            </select>
            <button type="submit" class="btn btn-primary" style="width:100%;">Rechercher</button>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="container">

  <%
    String[] categories = {"traditionnelle", "en ligne", "neobanque", "publique"};
    String[] nomsCategories = {"Banques traditionnelles", "Banques en ligne", "Néobanques", "Banques publiques"};
    String[][] couleurs = {
      {"#e6f1fb","#0c447c"}, {"#eaf3de","#27500a"},
      {"#faeeda","#633806"}, {"#f1efe8","#444441"}
    };
    for(int i = 0; i < categories.length; i++) {
      ArrayList<Banque> banques = Controleur.selectBanquesByCategorie(categories[i]);
      if(banques == null || banques.isEmpty()) continue;
  %>
  <div style="margin-bottom:36px;">
    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px;">
      <h2 class="section-title" style="margin:0;"><%= nomsCategories[i] %></h2>
      <a href="${pageContext.request.contextPath}/pages/comparateur.jsp?categorie=<%= categories[i] %>" class="see-more">Voir tout →</a>
    </div>
    <div class="grid-4">
      <% for(Banque b : banques) { %>
      <div class="bank-card">
        <div class="bank-logo" style="background:<%= couleurs[i][0] %>;color:<%= couleurs[i][1] %>;">
          <%= b.getNom().substring(0,Math.min(3,b.getNom().length())).toUpperCase() %>
        </div>
        <div style="font-size:14px;font-weight:500;color:#1a2f4e;margin-bottom:4px;"><%= b.getNom() %></div>
        <div style="font-size:12px;color:#6b8cae;margin-bottom:12px;"><%= b.getAdresse() %></div>
        <a href="${pageContext.request.contextPath}/pages/detail.jsp?id=<%= b.getId() %>"
           style="display:inline-block;font-size:12px;color:#2e6fb5;font-weight:500;padding:6px 14px;border:0.5px solid #b5d4f4;border-radius:6px;">
           Voir détails →
        </a>
      </div>
      <% } %>
    </div>
  </div>
  <% } %>

  <div style="margin-bottom:36px;">
    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px;">
      <h2 class="section-title" style="margin:0;">Dernières actualités</h2>
      <a href="${pageContext.request.contextPath}/pages/actualites.jsp" class="see-more">Voir tout →</a>
    </div>
    <div class="grid-3">
      <div class="news-card">
        <div class="news-date">24 mars 2026</div>
        <div class="news-title">La BCE maintient ses taux directeurs pour le 2e trimestre 2026</div>
        <div class="news-src">Banque Centrale Européenne</div>
      </div>
      <div class="news-card">
        <div class="news-date">20 mars 2026</div>
        <div class="news-title">Nouvelles conditions d'ouverture de compte pour résidents étrangers</div>
        <div class="news-src">Ministère des Finances</div>
      </div>
      <div class="news-card">
        <div class="news-date">15 mars 2026</div>
        <div class="news-title">Comparatif 2026 : les néobanques face aux banques traditionnelles</div>
        <div class="news-src">Guide Bancaire</div>
      </div>
    </div>
  </div>

  <div class="cta-bar">
    <div>
      <p>Prêt à trouver votre banque ?</p>
      <p>Créez un compte gratuit pour sauvegarder vos comparaisons et recevoir des alertes personnalisées.</p>
    </div>
    <% if(session.getAttribute("utilisateur") == null) { %>
      <a href="${pageContext.request.contextPath}/pages/inscription.jsp" class="btn btn-primary" style="white-space:nowrap;flex-shrink:0;">Créer un compte gratuit</a>
    <% } else { %>
      <a href="${pageContext.request.contextPath}/pages/comparateur.jsp" class="btn btn-primary" style="white-space:nowrap;flex-shrink:0;">Lancer une comparaison</a>
    <% } %>
  </div>

</div>

<%@ include file="footer.jsp" %>
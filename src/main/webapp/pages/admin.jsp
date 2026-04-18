<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<%
  Utilisateur admin = (Utilisateur) session.getAttribute("utilisateur");
  if(admin == null || !admin.isAdmin()){
    response.sendRedirect(request.getContextPath() + "/pages/accueil.jsp");
    return;
  }

  ArrayList<Banque>      lesBanques  = Controleur.selectBanques();
  ArrayList<Utilisateur> lesUsers    = Controleur.getAllUtilisateurs();
  ArrayList<String[]>    lesAvis     = Controleur.getTousLesAvis();
  int nbBanques  = lesBanques  != null ? lesBanques.size()  : 0;
  int nbUsers    = lesUsers    != null ? lesUsers.size()    : 0;
  int nbAvis     = Controleur.getNbAvis();
  int nbFavoris  = Controleur.getNbFavoris();

  String onglet = request.getParameter("onglet");
  if(onglet == null) onglet = "dashboard";
%>

<style>
.page-header{background:#1a2f4e;padding:36px 0;margin-bottom:32px;}
.page-header h1{font-size:24px;font-weight:500;color:white;margin-bottom:6px;}
.page-header p{font-size:13px;color:#a8c4d8;}
.admin-layout{display:grid;grid-template-columns:220px 1fr;gap:24px;margin-bottom:40px;}
.nav-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;overflow:hidden;}
.nav-item{display:flex;align-items:center;gap:10px;padding:13px 18px;font-size:13px;color:#6b8cae;border-bottom:0.5px solid #f8fafc;text-decoration:none;transition:background 0.12s;}
.nav-item:hover{background:#f8fafc;color:#1a2f4e;}
.nav-item.active{background:#1a2f4e;color:white;font-weight:500;}
.nav-item svg{width:15px;height:15px;flex-shrink:0;}
.stat-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px;margin-bottom:24px;}
.stat-box{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:18px;text-align:center;}
.stat-box .num{font-size:26px;font-weight:500;color:#1a2f4e;}
.stat-box .lbl{font-size:11px;color:#6b8cae;margin-top:3px;}
.section-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:24px;margin-bottom:16px;}
.section-card h2{font-size:16px;font-weight:500;color:#1a2f4e;margin-bottom:18px;padding-bottom:12px;border-bottom:0.5px solid #f0f4f8;}
.admin-table{width:100%;border-collapse:collapse;}
.admin-table thead tr{background:#f8fafc;}
.admin-table thead th{padding:11px 14px;font-size:12px;font-weight:500;color:#6b8cae;text-align:left;border-bottom:0.5px solid #dde3eb;}
.admin-table tbody tr{border-bottom:0.5px solid #f8fafc;transition:background 0.1s;}
.admin-table tbody tr:hover{background:#f8fafc;}
.admin-table td{padding:12px 14px;font-size:13px;color:#1a2f4e;vertical-align:middle;}
.btn-del{font-size:11px;color:#c0392b;padding:4px 10px;border:0.5px solid #f0a0a0;border-radius:6px;text-decoration:none;white-space:nowrap;}
.btn-del:hover{background:#fdecea;}
.badge-admin{background:#1a2f4e;color:white;font-size:10px;padding:2px 8px;border-radius:99px;}
.badge-user{background:#f1efe8;color:#444441;font-size:10px;padding:2px 8px;border-radius:99px;}
.panel{display:none;}
.panel.active{display:block;}
.star-sm{color:#f59e0b;font-size:12px;}
</style>

<div class="page-header">
  <div class="container">
    <h1>Administration</h1>
    <p>Gestion du site Guide Bancaire — connecté en tant que <%= admin.getNom() %></p>
  </div>
</div>

<div class="container">
  <div class="admin-layout">

    <div>
      <div class="nav-card">
        <div style="background:#1a2f4e;padding:16px 18px;">
          <div style="font-size:13px;font-weight:500;color:white;">Administration</div>
          <div style="font-size:11px;color:#7aaddb;margin-top:2px;">Guide Bancaire</div>
        </div>
        <a href="admin.jsp?onglet=dashboard" class="nav-item <%= "dashboard".equals(onglet)?"active":"" %>">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>
          Tableau de bord
        </a>
        <a href="admin.jsp?onglet=banques" class="nav-item <%= "banques".equals(onglet)?"active":"" %>">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><line x1="3" y1="22" x2="21" y2="22"/><line x1="6" y1="18" x2="6" y2="11"/><line x1="10" y1="18" x2="10" y2="11"/><line x1="14" y1="18" x2="14" y2="11"/><line x1="18" y1="18" x2="18" y2="11"/><polygon points="12 2 20 7 4 7"/></svg>
          Banques (<%= nbBanques %>)
        </a>
        <a href="admin.jsp?onglet=utilisateurs" class="nav-item <%= "utilisateurs".equals(onglet)?"active":"" %>">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 00-3-3.87"/><path d="M16 3.13a4 4 0 010 7.75"/></svg>
          Utilisateurs (<%= nbUsers %>)
        </a>
        <a href="admin.jsp?onglet=avis" class="nav-item <%= "avis".equals(onglet)?"active":"" %>">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><path d="M21 15a2 2 0 01-2 2H7l-4 4V5a2 2 0 012-2h14a2 2 0 012 2z"/></svg>
          Avis (<%= nbAvis %>)
        </a>
        <a href="${pageContext.request.contextPath}/pages/accueil.jsp"
           class="nav-item" style="color:#c0392b;border-top:0.5px solid #f0f4f8;">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 01-2 2H5a2 2 0 01-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
          Retour au site
        </a>
      </div>
    </div>

    <div>

      <%-- Dashboard --%>
      <% if("dashboard".equals(onglet)){ %>
      <div class="stat-grid">
        <div class="stat-box"><div class="num"><%= nbBanques %></div><div class="lbl">Banques</div></div>
        <div class="stat-box"><div class="num"><%= nbUsers %></div><div class="lbl">Utilisateurs</div></div>
        <div class="stat-box"><div class="num"><%= nbAvis %></div><div class="lbl">Avis publiés</div></div>
        <div class="stat-box"><div class="num"><%= nbFavoris %></div><div class="lbl">Favoris ajoutés</div></div>
      </div>

      <div class="section-card">
        <h2>Aperçu rapide</h2>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;">
          <div style="background:#f8fafc;border-radius:10px;padding:16px;">
            <div style="font-size:12px;font-weight:500;color:#6b8cae;margin-bottom:10px;">Derniers utilisateurs</div>
            <% int maxU = Math.min(5, lesUsers.size()); %>
            <% for(int i=0; i<maxU; i++){ Utilisateur usr = lesUsers.get(i); %>
            <div style="display:flex;align-items:center;justify-content:space-between;padding:7px 0;border-bottom:0.5px solid #f0f4f8;font-size:12px;">
              <span style="color:#1a2f4e;font-weight:500;"><%= usr.getNom() %></span>
              <span class="<%= usr.isAdmin() ? "badge-admin" : "badge-user" %>"><%= usr.getRole() %></span>
            </div>
            <% } %>
          </div>
          <div style="background:#f8fafc;border-radius:10px;padding:16px;">
            <div style="font-size:12px;font-weight:500;color:#6b8cae;margin-bottom:10px;">Derniers avis</div>
            <% int maxA = Math.min(5, lesAvis.size()); %>
            <% for(int i=0; i<maxA; i++){ String[] av = lesAvis.get(i); %>
            <div style="padding:7px 0;border-bottom:0.5px solid #f0f4f8;font-size:12px;">
              <div style="color:#1a2f4e;font-weight:500;"><%= av[4] %> → <%= av[5] %></div>
              <div style="color:#f59e0b;font-size:11px;">
                <% for(int s=1;s<=5;s++){ %><%= s<=Integer.parseInt(av[1])?"★":"☆" %><% } %>
              </div>
            </div>
            <% } %>
            <% if(lesAvis.isEmpty()){ %><div style="font-size:12px;color:#6b8cae;padding:10px 0;">Aucun avis pour l'instant.</div><% } %>
          </div>
        </div>
      </div>
      <% } %>

      <%-- Banques --%>
      <% if("banques".equals(onglet)){ %>
      <div class="section-card">
        <h2>Gestion des banques</h2>
        <table class="admin-table">
          <thead>
            <tr>
              <th>ID</th>
              <th>Nom</th>
              <th>Catégorie</th>
              <th>Adresse</th>
              <th></th>
            </tr>
          </thead>
          <tbody>
            <% if(lesBanques != null){ for(Banque b : lesBanques){ %>
            <tr>
              <td style="color:#6b8cae;">#<%= b.getId() %></td>
              <td style="font-weight:500;"><%= b.getNom() %></td>
              <td>
                <span style="font-size:11px;padding:2px 8px;border-radius:99px;background:#e6f1fb;color:#0c447c;">
                  <%= b.getCategorie() %>
                </span>
              </td>
              <td style="color:#6b8cae;"><%= b.getAdresse() %></td>
              <td>
                <a href="${pageContext.request.contextPath}/AdminAction?action=supprimerBanque&id=<%= b.getId() %>"
                   class="btn-del"
                   onclick="return confirm('Supprimer cette banque ?')">
                   Supprimer
                </a>
              </td>
            </tr>
            <% }} %>
          </tbody>
        </table>
      </div>
      <% } %>

      <%-- Utilisateurs --%>
      <% if("utilisateurs".equals(onglet)){ %>
      <div class="section-card">
        <h2>Gestion des utilisateurs</h2>
        <table class="admin-table">
          <thead>
            <tr>
              <th>ID</th>
              <th>Nom</th>
              <th>Email</th>
              <th>Rôle</th>
              <th></th>
            </tr>
          </thead>
          <tbody>
            <% if(lesUsers != null){ for(Utilisateur usr : lesUsers){ %>
            <tr>
              <td style="color:#6b8cae;">#<%= usr.getId() %></td>
              <td style="font-weight:500;"><%= usr.getNom() %></td>
              <td style="color:#6b8cae;"><%= usr.getEmail() %></td>
              <td><span class="<%= usr.isAdmin() ? "badge-admin" : "badge-user" %>"><%= usr.getRole() %></span></td>
              <td>
                <% if(!usr.isAdmin()){ %>
                <a href="${pageContext.request.contextPath}/AdminAction?action=supprimerUser&id=<%= usr.getId() %>"
                   class="btn-del"
                   onclick="return confirm('Supprimer cet utilisateur ?')">
                   Supprimer
                </a>
                <% } else { %>
                <span style="font-size:11px;color:#6b8cae;">Protégé</span>
                <% } %>
              </td>
            </tr>
            <% }} %>
          </tbody>
        </table>
      </div>
      <% } %>

      <%-- Avis --%>
      <% if("avis".equals(onglet)){ %>
      <div class="section-card">
        <h2>Modération des avis</h2>
        <% if(lesAvis.isEmpty()){ %>
          <div style="text-align:center;padding:30px;color:#6b8cae;font-size:13px;">Aucun avis pour l'instant.</div>
        <% } else { %>
        <table class="admin-table">
          <thead>
            <tr>
              <th>Utilisateur</th>
              <th>Banque</th>
              <th>Note</th>
              <th>Commentaire</th>
              <th>Date</th>
              <th></th>
            </tr>
          </thead>
          <tbody>
            <% for(String[] av : lesAvis){ %>
            <tr>
              <td style="font-weight:500;"><%= av[4] %></td>
              <td style="color:#6b8cae;"><%= av[5] %></td>
              <td>
                <% int n=Integer.parseInt(av[1]); for(int s=1;s<=5;s++){ %>
                  <span class="star-sm"><%= s<=n?"★":"☆" %></span>
                <% } %>
              </td>
              <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"><%= av[2] %></td>
              <td style="color:#6b8cae;font-size:11px;"><%= av[3] != null ? av[3].substring(0,10) : "" %></td>
              <td>
                <a href="${pageContext.request.contextPath}/AdminAction?action=supprimerAvis&id=<%= av[0] %>"
                   class="btn-del"
                   onclick="return confirm('Supprimer cet avis ?')">
                   Supprimer
                </a>
              </td>
            </tr>
            <% } %>
          </tbody>
        </table>
        <% } %>
      </div>
      <% } %>

    </div>
  </div>
</div>

<%@ include file="footer.jsp" %>
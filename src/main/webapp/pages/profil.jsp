<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<%
  Utilisateur u = (Utilisateur) session.getAttribute("utilisateur");
  if(u == null){
    response.sendRedirect(request.getContextPath() + "/pages/connexion.jsp");
    return;
  }
  String succesMsg = (String) session.getAttribute("succesProfil");
  String erreurMsg = (String) session.getAttribute("erreurProfil");
  session.removeAttribute("succesProfil");
  session.removeAttribute("erreurProfil");

  ArrayList<Banque> favoris = Controleur.getFavoris(u.getId());
%>

<style>
.page-header{background:#1a2f4e;padding:36px 0;margin-bottom:32px;}
.page-header h1{font-size:24px;font-weight:500;color:white;margin-bottom:6px;}
.page-header p{font-size:13px;color:#a8c4d8;}
.profil-layout{display:grid;grid-template-columns:260px 1fr;gap:24px;margin-bottom:40px;}
.nav-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;overflow:hidden;}
.nav-header{background:#f8fafc;padding:20px;border-bottom:0.5px solid #dde3eb;text-align:center;}
.avatar{width:64px;height:64px;border-radius:50%;background:#1a2f4e;color:white;display:flex;align-items:center;justify-content:center;font-size:22px;font-weight:500;margin:0 auto 10px;}
.nav-name{font-size:15px;font-weight:500;color:#1a2f4e;}
.nav-email{font-size:12px;color:#6b8cae;margin-top:2px;}
.nav-item{display:flex;align-items:center;gap:10px;padding:13px 18px;font-size:13px;color:#6b8cae;cursor:pointer;border-bottom:0.5px solid #f8fafc;transition:background 0.12s;}
.nav-item:last-child{border-bottom:none;}
.nav-item:hover{background:#f8fafc;color:#1a2f4e;}
.nav-item.active{background:#e6f1fb;color:#0c447c;font-weight:500;border-left:3px solid #1a2f4e;}
.nav-item svg{width:16px;height:16px;flex-shrink:0;}
.section-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:24px;margin-bottom:16px;}
.section-card h2{font-size:16px;font-weight:500;color:#1a2f4e;margin-bottom:18px;padding-bottom:12px;border-bottom:0.5px solid #f0f4f8;}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:16px;}
.form-group{margin-bottom:16px;}
.form-group label{display:block;font-size:12px;font-weight:500;color:#6b8cae;margin-bottom:6px;}
.form-group input, .form-group select{width:100%;padding:10px 14px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;color:#1a2f4e;outline:none;background:white;}
.form-group input:focus, .form-group select:focus{border-color:#1a2f4e;}
.form-group input[readonly]{background:#f8fafc;color:#6b8cae;cursor:not-allowed;}
.btn-save{padding:10px 24px;background:#1a2f4e;color:white;border:none;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;}
.btn-save:hover{background:#243f68;}
.btn-danger-outline{padding:10px 24px;background:white;color:#c0392b;border:1px solid #f0a0a0;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;}
.btn-danger-outline:hover{background:#fdecea;}
.stat-mini{background:#f8fafc;border-radius:10px;padding:14px;text-align:center;}
.stat-mini .num{font-size:20px;font-weight:500;color:#1a2f4e;}
.stat-mini .lbl{font-size:11px;color:#6b8cae;margin-top:2px;}
.activity-item{display:flex;align-items:flex-start;gap:12px;padding:12px 0;border-bottom:0.5px solid #f8fafc;}
.activity-item:last-child{border-bottom:none;}
.activity-dot{width:8px;height:8px;border-radius:50%;background:#2e6fb5;flex-shrink:0;margin-top:4px;}
.activity-text{font-size:13px;color:#1a2f4e;line-height:1.5;}
.activity-date{font-size:11px;color:#6b8cae;margin-top:2px;}
.badge-membre{display:inline-block;background:#e6f1fb;color:#0c447c;font-size:11px;padding:3px 10px;border-radius:99px;font-weight:500;margin-top:6px;}
.panel{display:none;}
.panel.active{display:block;}
.fav-card{background:#f8fafc;border:0.5px solid #dde3eb;border-radius:10px;padding:14px;display:flex;align-items:center;gap:12px;}
.fav-logo{width:38px;height:38px;border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:600;flex-shrink:0;}
</style>

<%
  String initiales = "";
  String[] parts = u.getNom().split(" ");
  if(parts.length >= 2){
    initiales = String.valueOf(parts[0].charAt(0)).toUpperCase() + String.valueOf(parts[1].charAt(0)).toUpperCase();
  } else if(u.getNom().length() >= 2){
    initiales = u.getNom().substring(0,2).toUpperCase();
  } else {
    initiales = u.getNom().toUpperCase();
  }
%>

<div class="page-header">
  <div class="container">
    <h1>Mon profil</h1>
    <p>Gérez vos informations personnelles et vos préférences</p>
  </div>
</div>

<div class="container">

  <% if(succesMsg != null){ %>
    <div class="alert alert-success" style="margin-bottom:20px;"><%= succesMsg %></div>
  <% } %>
  <% if(erreurMsg != null){ %>
    <div class="alert alert-error" style="margin-bottom:20px;"><%= erreurMsg %></div>
  <% } %>

  <div class="profil-layout">

    <div>
      <div class="nav-card">
        <div class="nav-header">
          <div class="avatar"><%= initiales %></div>
          <div class="nav-name"><%= u.getNom() %></div>
          <div class="nav-email"><%= u.getEmail() %></div>
          <span class="badge-membre">Membre</span>
        </div>
        <div class="nav-item active" onclick="afficherPanel('infos', this)">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
          Mes informations
        </div>
        <div class="nav-item" onclick="afficherPanel('favoris', this)">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
          Mes favoris
          <span style="margin-left:auto;background:#1a2f4e;color:white;font-size:10px;padding:2px 7px;border-radius:99px;"><%= favoris.size() %></span>
        </div>
		  <div class="nav-item" onclick="afficherPanel('historique', this)">
		  <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24">
		    <circle cx="12" cy="12" r="10"/>
		    <polyline points="12 6 12 12 16 14"/>
		  </svg>
		  Historique
		</div>
        <div class="nav-item" onclick="afficherPanel('securite', this)">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0110 0v4"/></svg>
          Sécurité
        </div>
        <div class="nav-item" onclick="afficherPanel('activite', this)">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
          Activité
        </div>
        <div class="nav-item" onclick="afficherPanel('preferences', this)">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 00.33 1.82l.06.06a2 2 0 010 2.83 2 2 0 01-2.83 0l-.06-.06a1.65 1.65 0 00-1.82-.33 1.65 1.65 0 00-1 1.51V21a2 2 0 01-4 0v-.09A1.65 1.65 0 009 19.4a1.65 1.65 0 00-1.82.33l-.06.06a2 2 0 01-2.83-2.83l.06-.06A1.65 1.65 0 004.68 15a1.65 1.65 0 00-1.51-1H3a2 2 0 010-4h.09A1.65 1.65 0 004.6 9a1.65 1.65 0 00-.33-1.82l-.06-.06a2 2 0 012.83-2.83l.06.06A1.65 1.65 0 009 4.68a1.65 1.65 0 001-1.51V3a2 2 0 014 0v.09a1.65 1.65 0 001 1.51 1.65 1.65 0 001.82-.33l.06-.06a2 2 0 012.83 2.83l-.06.06A1.65 1.65 0 0019.4 9a1.65 1.65 0 001.51 1H21a2 2 0 010 4h-.09a1.65 1.65 0 00-1.51 1z"/></svg>
          Préférences
        </div>
        <div class="nav-item" style="color:#c0392b;" onclick="window.location='${pageContext.request.contextPath}/Deconnexion'">
          <svg fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 01-2-2V5a2 2 0 012-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
          Déconnexion
        </div>
      </div>
    </div>

    <div>

      <!-- Panel : Mes informations -->
      <div id="panel-infos" class="panel active">
        <div class="section-card">
          <h2>Informations personnelles</h2>
          <form action="${pageContext.request.contextPath}/ModifierProfil" method="POST">
            <div class="form-row">
              <div class="form-group">
                <label>Nom complet</label>
                <input type="text" name="nom" value="<%= u.getNom() %>" required/>
              </div>
              <div class="form-group">
                <label>Email</label>
                <input type="email" value="<%= u.getEmail() %>" readonly/>
              </div>
            </div>
            <div class="form-row">
              <div class="form-group">
                <label>Pays de résidence</label>
                <input type="text" name="pays" value="France"/>
              </div>
              <div class="form-group">
                <label>Ville</label>
                <input type="text" name="ville" placeholder="Paris"/>
              </div>
            </div>
            <div class="form-group">
              <label>Situation bancaire actuelle</label>
              <select name="situation">
                <option value="">Sélectionner...</option>
                <option value="sans_compte">Sans compte bancaire</option>
                <option value="recherche">En recherche de banque</option>
                <option value="avec_compte">Déjà client d'une banque</option>
                <option value="multi">Multi-bancarisé</option>
              </select>
            </div>
            <button type="submit" class="btn-save">Enregistrer les modifications</button>
          </form>
        </div>

        <div class="section-card">
          <h2>Statistiques du compte</h2>
          <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:12px;">
            <div class="stat-mini">
              <div class="num"><%= favoris.size() %></div>
              <div class="lbl">Banques favorites</div>
            </div>
            <div class="stat-mini">
              <div class="num">0</div>
              <div class="lbl">Avis publiés</div>
            </div>
            <div class="stat-mini">
              <div class="num">0</div>
              <div class="lbl">Comparaisons</div>
            </div>
          </div>
        </div>
      </div>

      <!-- Panel : Mes favoris -->
      <div id="panel-favoris" class="panel">
        <div class="section-card">
          <h2>Mes banques favorites</h2>
          <% if(favoris == null || favoris.isEmpty()){ %>
            <div style="text-align:center;padding:40px 20px;">
              <svg width="40" height="40" fill="none" stroke="#dde3eb" stroke-width="1.5" viewBox="0 0 24 24" style="display:block;margin:0 auto 12px"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
              <p style="font-size:13px;color:#6b8cae;margin-bottom:12px;">Vous n'avez pas encore de favoris.</p>
              <a href="${pageContext.request.contextPath}/pages/comparateur.jsp"
                 style="display:inline-block;padding:9px 20px;background:#1a2f4e;color:white;border-radius:8px;font-size:13px;font-weight:500;">
                 Découvrir les banques
              </a>
            </div>
          <% } else { %>
            <div style="display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px;">
              <% for(Banque fav : favoris){
                   String fi = fav.getNom().substring(0,Math.min(3,fav.getNom().length())).toUpperCase();
                   String fc = fav.getCategorie() != null ? fav.getCategorie() : "";
                   String fbg = fc.equals("en ligne")?"#eaf3de":fc.equals("neobanque")?"#faeeda":fc.equals("publique")?"#f1efe8":"#e6f1fb";
                   String ftx = fc.equals("en ligne")?"#27500a":fc.equals("neobanque")?"#633806":fc.equals("publique")?"#444441":"#0c447c";
              %>
              <div class="fav-card">
                <div class="fav-logo" style="background:<%= fbg %>;color:<%= ftx %>;"><%= fi %></div>
                <div style="flex:1;min-width:0;">
                  <div style="font-size:13px;font-weight:500;color:#1a2f4e;margin-bottom:2px;"><%= fav.getNom() %></div>
                  <div style="font-size:11px;color:#6b8cae;"><%= fav.getAdresse() %></div>
                </div>
                <div style="display:flex;flex-direction:column;gap:5px;flex-shrink:0;">
                  <a href="${pageContext.request.contextPath}/pages/detail.jsp?id=<%= fav.getId() %>"
                     style="font-size:11px;color:#2e6fb5;padding:4px 10px;border:0.5px solid #b5d4f4;border-radius:6px;text-align:center;">
                     Voir
                  </a>
                  <a href="${pageContext.request.contextPath}/GererFavori?action=supprimer&id=<%= fav.getId() %>&retour=profil"
                     style="font-size:11px;color:#c0392b;padding:4px 10px;border:0.5px solid #f0a0a0;border-radius:6px;text-align:center;">
                     Retirer
                  </a>
                </div>
              </div>
              <% } %>
            </div>
            <div style="margin-top:14px;font-size:12px;color:#6b8cae;text-align:right;">
              <%= favoris.size() %> banque<%= favoris.size() > 1 ? "s" : "" %> en favori
            </div>
          <% } %>
        </div>
      </div>
      
      
<%
  ArrayList<String[]> historique = Controleur.getHistorique(u.getId());
%>

<!-- Panel : Historique -->
<div id="panel-historique" class="panel">
  <div class="section-card">
    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:18px;padding-bottom:12px;border-bottom:0.5px solid #f0f4f8;">
      <h2 style="margin:0;border:none;padding:0;">Historique des consultations</h2>
      <% if(!historique.isEmpty()){ %>
        <a href="${pageContext.request.contextPath}/ViderHistorique"
           style="font-size:12px;color:#c0392b;padding:5px 12px;border:0.5px solid #f0a0a0;border-radius:6px;"
           onclick="return confirm('Vider tout l historique ?')">
           Tout effacer
        </a>
      <% } %>
    </div>

    <% if(historique.isEmpty()){ %>
      <div style="text-align:center;padding:40px 20px;">
        <svg width="40" height="40" fill="none" stroke="#dde3eb" stroke-width="1.5" viewBox="0 0 24 24" style="display:block;margin:0 auto 12px">
          <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
        </svg>
        <p style="font-size:13px;color:#6b8cae;margin-bottom:12px;">Aucune consultation pour l'instant.</p>
        <a href="${pageContext.request.contextPath}/pages/comparateur.jsp"
           style="display:inline-block;padding:9px 20px;background:#1a2f4e;color:white;border-radius:8px;font-size:13px;font-weight:500;">
           Explorer les banques
        </a>
      </div>
    <% } else { %>
      <div style="display:flex;flex-direction:column;gap:10px;">
        <% for(String[] h : historique){
             String hcat = h[2] != null ? h[2] : "";
             String hbg  = hcat.equals("en ligne")?"#eaf3de":hcat.equals("neobanque")?"#faeeda":hcat.equals("publique")?"#f1efe8":"#e6f1fb";
             String htx  = hcat.equals("en ligne")?"#27500a":hcat.equals("neobanque")?"#633806":hcat.equals("publique")?"#444441":"#0c447c";
             String hini = h[1].substring(0,Math.min(3,h[1].length())).toUpperCase();
             String hdate = h[4] != null && h[4].length() >= 10 ? h[4].substring(0,10) : "";
        %>
        <div style="background:#f8fafc;border:0.5px solid #dde3eb;border-radius:10px;padding:14px;display:flex;align-items:center;gap:12px;">
          <div style="width:38px;height:38px;border-radius:8px;background:<%= hbg %>;color:<%= htx %>;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:600;flex-shrink:0;">
            <%= hini %>
          </div>
          <div style="flex:1;min-width:0;">
            <div style="font-size:13px;font-weight:500;color:#1a2f4e;margin-bottom:2px;"><%= h[1] %></div>
            <div style="font-size:11px;color:#6b8cae;"><%= h[3] %></div>
          </div>
          <div style="display:flex;flex-direction:column;align-items:flex-end;gap:5px;flex-shrink:0;">
            <span style="font-size:10px;color:#6b8cae;"><%= hdate %></span>
            <a href="${pageContext.request.contextPath}/pages/detail.jsp?id=<%= h[0] %>"
               style="font-size:11px;color:#2e6fb5;padding:4px 10px;border:0.5px solid #b5d4f4;border-radius:6px;">
               Revoir
            </a>
          </div>
        </div>
        <% } %>
      </div>
      <div style="margin-top:12px;font-size:12px;color:#6b8cae;text-align:right;">
        <%= historique.size() %> consultation<%= historique.size()>1?"s":"" %> récente<%= historique.size()>1?"s":"" %>
      </div>
    <% } %>
  </div>
</div>
      <!-- Panel : Sécurité -->
      <div id="panel-securite" class="panel">
        <div class="section-card">
          <h2>Changer le mot de passe</h2>
          <form action="${pageContext.request.contextPath}/ModifierMotDePasse" method="POST">
            <div class="form-group">
              <label>Mot de passe actuel</label>
              <input type="password" name="ancien_mdp" placeholder="••••••••" required/>
            </div>
            <div class="form-group">
              <label>Nouveau mot de passe</label>
              <input type="password" name="nouveau_mdp" placeholder="••••••••" required minlength="6"/>
            </div>
            <div class="form-group">
              <label>Confirmer le nouveau mot de passe</label>
              <input type="password" name="confirmer_mdp" placeholder="••••••••" required/>
            </div>
            <button type="submit" class="btn-save">Mettre à jour le mot de passe</button>
          </form>
        </div>
        <div class="section-card">
          <h2>Zone de danger</h2>
          <p style="font-size:13px;color:#6b8cae;line-height:1.6;margin-bottom:16px;">
            La suppression de votre compte est irréversible. Toutes vos données seront effacées définitivement.
          </p>
          <button class="btn-danger-outline" onclick="confirmerSuppression()">Supprimer mon compte</button>
        </div>
      </div>

      <!-- Panel : Activité -->
      <div id="panel-activite" class="panel">
        <div class="section-card">
          <h2>Historique d'activité</h2>
          <div class="activity-item">
            <div class="activity-dot"></div>
            <div>
              <div class="activity-text">Connexion au compte</div>
              <div class="activity-date">Aujourd'hui</div>
            </div>
          </div>
          <% if(!favoris.isEmpty()){ %>
          <div class="activity-item">
            <div class="activity-dot" style="background:#f59e0b;"></div>
            <div>
              <div class="activity-text"><%= favoris.size() %> banque<%= favoris.size()>1?"s":"" %> ajoutée<%= favoris.size()>1?"s":"" %> aux favoris</div>
              <div class="activity-date">Récemment</div>
            </div>
          </div>
          <% } %>
          <div class="activity-item">
            <div class="activity-dot" style="background:#27500a;"></div>
            <div>
              <div class="activity-text">Inscription sur Guide Bancaire</div>
              <div class="activity-date">Lors de la création du compte</div>
            </div>
          </div>
        </div>
      </div>

      <!-- Panel : Préférences -->
      <div id="panel-preferences" class="panel">
        <div class="section-card">
          <h2>Préférences de notification</h2>
          <div style="display:flex;flex-direction:column;gap:12px;">
            <% String[][] prefs = {
              {"Actualités bancaires hebdomadaires","Recevez un résumé chaque lundi"},
              {"Alertes taux d'intérêt","Soyez notifié en cas de changement de taux"},
              {"Nouvelles offres bancaires","Découvrez les nouveautés des banques"},
              {"Newsletter mensuelle","Bilan mensuel du marché bancaire"}
            }; %>
            <% for(String[] p : prefs){ %>
            <div style="display:flex;align-items:center;justify-content:space-between;padding:12px 16px;background:#f8fafc;border-radius:10px;">
              <div>
                <div style="font-size:13px;font-weight:500;color:#1a2f4e;"><%= p[0] %></div>
                <div style="font-size:11px;color:#6b8cae;margin-top:2px;"><%= p[1] %></div>
              </div>
              <div onclick="toggleSwitch(this)" style="width:40px;height:22px;border-radius:22px;background:#1a2f4e;position:relative;cursor:pointer;flex-shrink:0;">
                <div style="position:absolute;height:16px;width:16px;left:3px;bottom:3px;background:white;border-radius:50%;transition:0.2s;transform:translateX(18px);"></div>
              </div>
            </div>
            <% } %>
          </div>
          <div style="margin-top:20px;">
            <button class="btn-save">Sauvegarder les préférences</button>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>

<%@ include file="footer.jsp" %>

<script>
function afficherPanel(id, el){
  document.querySelectorAll('.panel').forEach(function(p){ p.classList.remove('active'); });
  document.querySelectorAll('.nav-item').forEach(function(n){ n.classList.remove('active'); });
  document.getElementById('panel-'+id).classList.add('active');
  el.classList.add('active');
}

function toggleSwitch(el){
  var inner = el.querySelector('div');
  var isOn = inner.style.transform == 'translateX(18px)';
  inner.style.transform = isOn ? 'translateX(0px)' : 'translateX(18px)';
  el.style.background = isOn ? '#dde3eb' : '#1a2f4e';
}

function confirmerSuppression(){
  if(confirm("Etes-vous sur de vouloir supprimer votre compte ? Cette action est irreversible.")){
    window.location = '${pageContext.request.contextPath}/SupprimerCompte';
  }
}
</script>
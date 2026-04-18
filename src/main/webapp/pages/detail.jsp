<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<style>
.page-header{background:#1a2f4e;padding:36px 0;margin-bottom:32px;}
.page-header h1{font-size:24px;font-weight:500;color:white;margin-bottom:6px;}
.page-header p{font-size:13px;color:#a8c4d8;}
.breadcrumb{font-size:12px;color:#7aaddb;margin-bottom:12px;}
.breadcrumb a{color:#7aaddb;}
.breadcrumb a:hover{color:white;}
.detail-grid{display:grid;grid-template-columns:2fr 1fr;gap:24px;margin-bottom:40px;}
.info-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:24px;}
.info-card h2{font-size:16px;font-weight:500;color:#1a2f4e;margin-bottom:18px;padding-bottom:12px;border-bottom:0.5px solid #f0f4f8;}
.info-row{display:flex;justify-content:space-between;align-items:center;padding:10px 0;border-bottom:0.5px solid #f8fafc;font-size:13px;}
.info-row:last-child{border-bottom:none;}
.info-label{color:#6b8cae;font-weight:500;}
.info-value{color:#1a2f4e;text-align:right;}
.bank-hero{display:flex;align-items:center;gap:20px;margin-bottom:16px;}
.bank-hero-logo{width:64px;height:64px;border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:20px;font-weight:700;flex-shrink:0;}
.bank-hero-name{font-size:22px;font-weight:500;color:#1a2f4e;margin-bottom:4px;}
.feature-list{list-style:none;display:flex;flex-direction:column;gap:10px;}
.feature-list li{display:flex;align-items:flex-start;gap:10px;font-size:13px;color:#1a2f4e;line-height:1.5;}
.check-icon{width:18px;height:18px;border-radius:50%;background:#eaf3de;display:flex;align-items:center;justify-content:center;flex-shrink:0;margin-top:1px;}
.action-card{background:#1a2f4e;border-radius:12px;padding:24px;color:white;margin-bottom:16px;}
.action-card h3{font-size:15px;font-weight:500;margin-bottom:8px;}
.action-card p{font-size:12px;color:#a8c4d8;line-height:1.6;margin-bottom:16px;}
.btn-white{background:white;color:#1a2f4e;border:none;padding:10px 20px;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;display:block;width:100%;text-align:center;}
.btn-white:hover{background:#f0f4f8;}
.similar-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px;margin-bottom:40px;}
.similar-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:16px;display:flex;flex-direction:column;gap:10px;}
.similar-logo{width:36px;height:36px;border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:600;}
.back-link{display:inline-flex;align-items:center;gap:6px;font-size:13px;color:#6b8cae;margin-bottom:20px;}
.back-link:hover{color:#1a2f4e;}
.btn-favori{display:inline-flex;align-items:center;gap:7px;margin-top:10px;padding:9px 18px;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;text-decoration:none;}
.btn-favori-on{background:#faeeda;color:#633806;border:0.5px solid #f0c070;}
.btn-favori-off{background:white;color:#1a2f4e;border:0.5px solid #dde3eb;}
.btn-favori-off:hover{background:#f8fafc;}
.btn-favori-lock{background:#f8fafc;color:#6b8cae;border:0.5px solid #dde3eb;}
.star-full{color:#f59e0b;font-size:18px;}
.star-empty{color:#d1d5db;font-size:18px;}
.avis-card{background:#f8fafc;border:0.5px solid #dde3eb;border-radius:10px;padding:16px;margin-bottom:10px;}
.avis-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:8px;}
.avis-auteur{font-size:13px;font-weight:500;color:#1a2f4e;}
.avis-date{font-size:11px;color:#6b8cae;}
.avis-commentaire{font-size:13px;color:#444;line-height:1.6;}
.star-input{display:flex;gap:4px;margin-bottom:12px;}
.star-input span{font-size:24px;cursor:pointer;color:#d1d5db;transition:color 0.1s;}
.star-input span.active{color:#f59e0b;}
</style>

<%
  String idParam = request.getParameter("id");
  Banque banque = null;
  if(idParam != null){
    try{
      int id = Integer.parseInt(idParam);
      banque = Controleur.selectBanqueById(id);
    } catch(NumberFormatException e){}
  }
  if(banque == null){
    response.sendRedirect(request.getContextPath() + "/pages/comparateur.jsp");
    return;
  }

  String cat = banque.getCategorie() != null ? banque.getCategorie() : "";
  String[][] palette = {
    {"traditionnelle","#e6f1fb","#0c447c","Banque traditionnelle"},
    {"en ligne","#eaf3de","#27500a","Banque en ligne"},
    {"neobanque","#faeeda","#633806","Neobanque"},
    {"publique","#f1efe8","#444441","Banque publique"}
  };
  String bg="#e6f1fb", tx="#0c447c", label="Banque";
  for(String[] p : palette){
    if(p[0].equals(cat)){ bg=p[1]; tx=p[2]; label=p[3]; break; }
  }
  String initiales = banque.getNom().substring(0,Math.min(3,banque.getNom().length())).toUpperCase();

  ArrayList<Banque> toutesLesSimilaires = Controleur.selectBanquesByCategorie(cat);
  ArrayList<Banque> similaires = new ArrayList<Banque>();
  if(toutesLesSimilaires != null){
    for(Banque b : toutesLesSimilaires){
      if(b.getId() != banque.getId()) similaires.add(b);
      if(similaires.size() == 3) break;
    }
  }

  Utilisateur userConnecte = (Utilisateur) session.getAttribute("utilisateur");
  boolean dejaFavori = false;
  boolean dejaAvis   = false;
  if(userConnecte != null){
    dejaFavori = Controleur.estFavori(userConnecte.getId(), banque.getId());
    dejaAvis   = Controleur.aDejaAvis(userConnecte.getId(), banque.getId());
  }

  double noteMoyenne = Controleur.getNoteMoyenne(banque.getId());
  ArrayList<String[]> lesAvis = Controleur.getAvisComplets(banque.getId());
  int nbAvis = lesAvis.size();
  int noteAffichee = (int) Math.round(noteMoyenne);

  // ← HISTORIQUE : enregistrer la visite si connecté
  if(userConnecte != null){
    Controleur.ajouterHistorique(userConnecte.getId(), banque.getId());
  }
%>

<div class="page-header">
  <div class="container">
    <div class="breadcrumb">
      <a href="${pageContext.request.contextPath}/pages/accueil.jsp">Accueil</a> ›
      <a href="${pageContext.request.contextPath}/pages/comparateur.jsp">Comparateur</a> ›
      <%= banque.getNom() %>
    </div>
    <h1><%= banque.getNom() %></h1>
    <p>Fiche détaillée · <%= label %></p>
  </div>
</div>

<div class="container">

  <a href="${pageContext.request.contextPath}/pages/comparateur.jsp" class="back-link">
    ← Retour au comparateur
  </a>

  <div class="detail-grid">
    <div>
      <div class="info-card" style="margin-bottom:20px;">
        <div class="bank-hero">
          <div class="bank-hero-logo" style="background:<%= bg %>;color:<%= tx %>"><%= initiales %></div>
          <div>
            <div class="bank-hero-name"><%= banque.getNom() %></div>
            <span style="background:<%= bg %>;color:<%= tx %>;display:inline-block;font-size:11px;padding:3px 10px;border-radius:99px;font-weight:500;"><%= label %></span>

            <div style="display:flex;align-items:center;gap:6px;margin-top:8px;">
              <% for(int s=1; s<=5; s++){ %>
                <span class="<%= s<=noteAffichee ? "star-full" : "star-empty" %>">★</span>
              <% } %>
              <span style="font-size:12px;color:#6b8cae;margin-left:4px;">
                <% if(nbAvis > 0){ %>
                  <%= String.format("%.1f", noteMoyenne) %> / 5 (<%= nbAvis %> avis)
                <% } else { %>
                  Aucun avis pour l'instant
                <% } %>
              </span>
            </div>

<%-- Message confirmation contact --%>
<% if("ok".equals(request.getParameter("contact"))){ %>
  <div style="background:#eaf3de;border:0.5px solid #c0dd97;border-radius:8px;padding:10px 14px;margin-top:10px;font-size:13px;color:#27500a;">
    ✓ Votre message a bien été envoyé à la banque. Nous vous répondrons sous 48h.
  </div>
<% } else if("erreur".equals(request.getParameter("contact"))){ %>
  <div style="background:#fdecea;border:0.5px solid #f0a0a0;border-radius:8px;padding:10px 14px;margin-top:10px;font-size:13px;color:#c0392b;">
    ✗ Erreur lors de l'envoi. Veuillez remplir tous les champs.
  </div>
<% } %>

<%-- Boutons favori + contact côte à côte --%>
<div style="display:flex;align-items:center;gap:10px;flex-wrap:wrap;margin-top:10px;">

  <%-- Bouton Favori --%>
  <% if(userConnecte != null){ %>
    <% if(dejaFavori){ %>
      <a href="${pageContext.request.contextPath}/GererFavori?action=supprimer&id=<%= banque.getId() %>"
         class="btn-favori btn-favori-on">
        <svg width="15" height="15" fill="#f59e0b" viewBox="0 0 24 24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
        Retirer des favoris
      </a>
    <% } else { %>
      <a href="${pageContext.request.contextPath}/GererFavori?action=ajouter&id=<%= banque.getId() %>"
         class="btn-favori btn-favori-off">
        <svg width="15" height="15" fill="none" stroke="#1a2f4e" stroke-width="2" viewBox="0 0 24 24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
        Ajouter aux favoris
      </a>
    <% } %>
  <% } else { %>
    <a href="${pageContext.request.contextPath}/pages/connexion.jsp"
       class="btn-favori btn-favori-lock">
      <svg width="15" height="15" fill="none" stroke="#6b8cae" stroke-width="2" viewBox="0 0 24 24"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0110 0v4"/></svg>
      Connectez-vous pour ajouter aux favoris
    </a>
  <% } %>

  <%-- Bouton Contact --%>
  <button onclick="ouvrirContact()" class="btn-favori"
    style="background:#eaf3de;color:#27500a;border:0.5px solid #a8d080;display:inline-flex;align-items:center;gap:7px;">
    <svg width="15" height="15" fill="none" stroke="#27500a" stroke-width="2" stroke-linecap="round" viewBox="0 0 24 24">
      <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
      <polyline points="22,6 12,13 2,6"/>
    </svg>
    Contacter la banque
  </button>

</div>

<%-- Modale Contact --%>
<div id="modal-contact" style="display:none;position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.45);z-index:9999;align-items:center;justify-content:center;">
  <div style="background:white;border-radius:14px;padding:28px;max-width:480px;width:90%;margin:auto;position:relative;top:0;">

    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:18px;">
      <div>
        <div style="font-size:15px;font-weight:600;color:#1a2f4e;">Contacter <%= banque.getNom() %></div>
        <div style="font-size:12px;color:#6b8cae;margin-top:2px;">Votre message sera transmis à la banque</div>
      </div>
      <button onclick="fermerContact()"
        style="background:none;border:none;cursor:pointer;font-size:20px;color:#6b8cae;line-height:1;">&#x2715;</button>
    </div>

    <form action="${pageContext.request.contextPath}/ContactBanque" method="POST">
      <input type="hidden" name="id_banque" value="<%= banque.getId() %>"/>

      <% if(userConnecte == null){ %>
      <div style="margin-bottom:12px;">
        <label style="font-size:12px;color:#6b8cae;display:block;margin-bottom:5px;">Votre nom</label>
        <input type="text" name="nom" required placeholder="Votre nom complet"
          style="width:100%;padding:9px 12px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;outline:none;"/>
      </div>
      <div style="margin-bottom:12px;">
        <label style="font-size:12px;color:#6b8cae;display:block;margin-bottom:5px;">Votre email</label>
        <input type="email" name="email" required placeholder="votre@email.fr"
          style="width:100%;padding:9px 12px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;outline:none;"/>
      </div>
      <% } else { %>
      <input type="hidden" name="nom"   value="<%= userConnecte.getNom() %>"/>
      <input type="hidden" name="email" value="<%= userConnecte.getEmail() %>"/>
      <div style="background:#f8fafc;border:0.5px solid #dde3eb;border-radius:8px;padding:10px 12px;margin-bottom:12px;font-size:12px;color:#6b8cae;">
        Message envoyé en tant que : <strong style="color:#1a2f4e;"><%= userConnecte.getNom() %></strong> · <%= userConnecte.getEmail() %>
      </div>
      <% } %>

      <div style="margin-bottom:12px;">
        <label style="font-size:12px;color:#6b8cae;display:block;margin-bottom:5px;">Sujet</label>
        <select name="sujet"
          style="width:100%;padding:9px 12px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;outline:none;background:white;">
          <option value="information">Demande d'information</option>
          <option value="ouverture">Ouverture de compte</option>
          <option value="rendez-vous">Prendre un rendez-vous</option>
          <option value="reclamation">Réclamation</option>
          <option value="autre">Autre</option>
        </select>
      </div>

      <div style="margin-bottom:18px;">
        <label style="font-size:12px;color:#6b8cae;display:block;margin-bottom:5px;">Votre message</label>
        <textarea name="message" rows="4" required placeholder="Écrivez votre message ici..."
          style="width:100%;padding:9px 12px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;outline:none;resize:vertical;"></textarea>
      </div>

      <div style="display:flex;gap:10px;">
        <button type="submit"
          style="flex:1;padding:10px;background:#27500a;color:white;border:none;border-radius:8px;font-size:13px;font-weight:600;cursor:pointer;">
          Envoyer le message
        </button>
        <button type="button" onclick="fermerContact()"
          style="padding:10px 18px;background:#f0f4f8;color:#1a2f4e;border:none;border-radius:8px;font-size:13px;cursor:pointer;">
          Annuler
        </button>
      </div>
    </form>
  </div>
</div>
          </div>
        </div>

        <h2>Informations générales</h2>
        <div class="info-row"><span class="info-label">Nom</span><span class="info-value"><%= banque.getNom() %></span></div>
        <div class="info-row"><span class="info-label">Catégorie</span><span class="info-value"><%= label %></span></div>
        <div class="info-row"><span class="info-label">Adresse</span><span class="info-value"><%= banque.getAdresse() %></span></div>
        <div class="info-row"><span class="info-label">Pays</span><span class="info-value">France</span></div>
        <div class="info-row"><span class="info-label">Référencement</span><span class="info-value" style="color:#27500a;">✓ Vérifié</span></div>
      </div>

      <div class="info-card" style="margin-bottom:20px;">
        <h2>Caractéristiques du compte</h2>
        <div class="info-row">
          <span class="info-label">Frais de tenue de compte</span>
          <span class="info-value"><% if(cat.equals("neobanque")||cat.equals("en ligne")){ %>Gratuit<% }else{ %>Selon offre<% } %></span>
        </div>
        <div class="info-row"><span class="info-label">Carte bancaire</span><span class="info-value">Visa / Mastercard</span></div>
        <div class="info-row"><span class="info-label">Application mobile</span><span class="info-value" style="color:#27500a;">✓ Disponible</span></div>
        <div class="info-row"><span class="info-label">Virement SEPA</span><span class="info-value" style="color:#27500a;">✓ Inclus</span></div>
        <div class="info-row">
          <span class="info-label">Découvert autorisé</span>
          <span class="info-value"><% if(cat.equals("neobanque")){ %>Non disponible<% }else{ %>Sur demande<% } %></span>
        </div>
        <div class="info-row">
          <span class="info-label">Épargne</span>
          <span class="info-value"><% if(cat.equals("neobanque")){ %>Limitée<% }else{ %>Livret A, LEP, PEL<% } %></span>
        </div>
      </div>

      <div class="info-card" style="margin-bottom:20px;">
        <h2>Points forts</h2>
        <ul class="feature-list">
          <li><div class="check-icon"><svg width="10" height="10" fill="none" stroke="#27500a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></div><span>Ouverture de compte 100% en ligne, rapide et sans paperasse</span></li>
          <li><div class="check-icon"><svg width="10" height="10" fill="none" stroke="#27500a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></div><span>Carte bancaire internationale incluse dans l'offre de base</span></li>
          <li><div class="check-icon"><svg width="10" height="10" fill="none" stroke="#27500a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></div><span>Application mobile intuitive avec notifications en temps réel</span></li>
          <% if(!cat.equals("neobanque")){ %>
          <li><div class="check-icon"><svg width="10" height="10" fill="none" stroke="#27500a" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><polyline points="20 6 9 17 4 12"/></svg></div><span>Réseau d'agences et de distributeurs partout en France</span></li>
          <% } %>
        </ul>
      </div>

      <div class="info-card">
        <h2>Avis des membres (<%= nbAvis %>)</h2>

        <% if(userConnecte != null && !dejaAvis){ %>
        <div style="background:#f8fafc;border:0.5px solid #dde3eb;border-radius:10px;padding:18px;margin-bottom:20px;">
          <div style="font-size:13px;font-weight:500;color:#1a2f4e;margin-bottom:12px;">Donnez votre avis</div>
          <form action="${pageContext.request.contextPath}/SoumettreAvis" method="POST">
            <input type="hidden" name="id_banque" value="<%= banque.getId() %>"/>
            <input type="hidden" name="note" id="note-value" value="0"/>
            <div style="margin-bottom:12px;">
              <div style="font-size:12px;color:#6b8cae;margin-bottom:6px;">Votre note</div>
              <div class="star-input" id="star-input">
                <span onclick="setNote(1)">★</span>
                <span onclick="setNote(2)">★</span>
                <span onclick="setNote(3)">★</span>
                <span onclick="setNote(4)">★</span>
                <span onclick="setNote(5)">★</span>
              </div>
            </div>
            <div style="margin-bottom:12px;">
              <div style="font-size:12px;color:#6b8cae;margin-bottom:6px;">Votre commentaire</div>
              <textarea name="commentaire" rows="3" required placeholder="Partagez votre expérience avec cette banque..."
                style="width:100%;padding:10px 14px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;color:#1a2f4e;outline:none;resize:vertical;background:white;"></textarea>
            </div>
            <button type="submit" style="padding:9px 20px;background:#1a2f4e;color:white;border:none;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;">
              Publier mon avis
            </button>
          </form>
        </div>
        <% } else if(userConnecte != null && dejaAvis){ %>
        <div style="background:#eaf3de;border:0.5px solid #c0dd97;border-radius:10px;padding:14px;margin-bottom:20px;font-size:13px;color:#27500a;">
          ✓ Vous avez déjà publié un avis pour cette banque.
        </div>
        <% } else { %>
        <div style="background:#f8fafc;border:0.5px solid #dde3eb;border-radius:10px;padding:14px;margin-bottom:20px;font-size:13px;color:#6b8cae;text-align:center;">
          <a href="${pageContext.request.contextPath}/pages/connexion.jsp" style="color:#2e6fb5;font-weight:500;">Connectez-vous</a> pour laisser un avis.
        </div>
        <% } %>

        <% if(lesAvis.isEmpty()){ %>
          <div style="text-align:center;padding:20px;color:#6b8cae;font-size:13px;">Aucun avis pour l'instant. Soyez le premier !</div>
        <% } else { %>
          <% for(String[] avis : lesAvis){ %>
          <div class="avis-card">
            <div class="avis-header">
              <div>
                <div class="avis-auteur"><%= avis[3] %></div>
                <div style="display:flex;gap:2px;margin-top:3px;">
                  <% int n = Integer.parseInt(avis[0]); %>
                  <% for(int s=1; s<=5; s++){ %>
                    <span style="font-size:13px;color:<%= s<=n ? "#f59e0b" : "#d1d5db" %>;">★</span>
                  <% } %>
                </div>
              </div>
              <div class="avis-date"><%= avis[2] != null ? avis[2].substring(0,10) : "" %></div>
            </div>
            <div class="avis-commentaire"><%= avis[1] %></div>
          </div>
          <% } %>
        <% } %>
      </div>
    </div>

    <div>
      <div class="action-card">
        <h3>Ouvrir un compte</h3>
        <p>Comparez et choisissez l'offre qui correspond le mieux à votre profil.</p>
        <a href="${pageContext.request.contextPath}/pages/agences.jsp" class="btn-white">Trouver une agence</a>
      </div>

      <div class="info-card" style="margin-bottom:16px;">
        <h2>Accès & contact</h2>
        <div class="info-row"><span class="info-label">Agences physiques</span>
          <span class="info-value">
            <% if(cat.equals("neobanque")||cat.equals("en ligne")){ %><span style="color:#c0392b;">✗ Non</span><% }else{ %><span style="color:#27500a;">✓ Oui</span><% } %>
          </span>
        </div>
        <div class="info-row"><span class="info-label">Service client</span><span class="info-value">Chat / Téléphone</span></div>
        <div class="info-row"><span class="info-label">Horaires</span><span class="info-value">Lun–Ven 8h–20h</span></div>
        <div class="info-row"><span class="info-label">Langue</span><span class="info-value">Français</span></div>
      </div>

      <div class="info-card">
        <h2>Adapté pour</h2>
        <div style="display:flex;flex-direction:column;gap:8px;margin-top:4px;">
          <% if(cat.equals("neobanque")||cat.equals("en ligne")){ %>
            <span style="font-size:12px;background:#eaf3de;color:#27500a;padding:6px 12px;border-radius:7px;">✓ Étudiants</span>
            <span style="font-size:12px;background:#eaf3de;color:#27500a;padding:6px 12px;border-radius:7px;">✓ Résidents étrangers</span>
            <span style="font-size:12px;background:#eaf3de;color:#27500a;padding:6px 12px;border-radius:7px;">✓ Voyageurs fréquents</span>
            <span style="font-size:12px;background:#f8fafc;color:#6b8cae;padding:6px 12px;border-radius:7px;">~ Salariés</span>
          <% } else { %>
            <span style="font-size:12px;background:#eaf3de;color:#27500a;padding:6px 12px;border-radius:7px;">✓ Salariés & familles</span>
            <span style="font-size:12px;background:#eaf3de;color:#27500a;padding:6px 12px;border-radius:7px;">✓ Professions libérales</span>
            <span style="font-size:12px;background:#eaf3de;color:#27500a;padding:6px 12px;border-radius:7px;">✓ Seniors</span>
            <span style="font-size:12px;background:#f8fafc;color:#6b8cae;padding:6px 12px;border-radius:7px;">~ Étudiants</span>
          <% } %>
        </div>
      </div>
    </div>
  </div>

  <% if(!similaires.isEmpty()){ %>
  <div style="margin-bottom:40px;">
    <h2 class="section-title">Banques similaires</h2>
    <div class="similar-grid">
      <% for(Banque s : similaires){ String si = s.getNom().substring(0,Math.min(3,s.getNom().length())).toUpperCase(); %>
      <div class="similar-card">
        <div class="similar-logo" style="background:<%= bg %>;color:<%= tx %>"><%= si %></div>
        <div>
          <div style="font-size:13px;font-weight:500;color:#1a2f4e;margin-bottom:3px;"><%= s.getNom() %></div>
          <div style="font-size:11px;color:#6b8cae;"><%= s.getAdresse() %></div>
        </div>
        <a href="${pageContext.request.contextPath}/pages/detail.jsp?id=<%= s.getId() %>"
           style="font-size:12px;color:#2e6fb5;padding:5px 12px;border:0.5px solid #b5d4f4;border-radius:6px;display:inline-block;margin-top:4px;">
           Voir détails →
        </a>
      </div>
      <% } %>
    </div>
  </div>
  <% } %>

</div>

<%@ include file="footer.jsp" %>

<script>
function setNote(n) {
  document.getElementById('note-value').value = n;
  var stars = document.querySelectorAll('#star-input span');
  for (var i = 0; i < stars.length; i++) {
    stars[i].className = (i < n) ? 'active' : '';
  }
}
function ouvrirContact() {
	  var modal = document.getElementById('modal-contact');
	  modal.style.display = 'flex';
	  document.body.style.overflow = 'hidden';
	}

	function fermerContact() {
	  var modal = document.getElementById('modal-contact');
	  modal.style.display = 'none';
	  document.body.style.overflow = '';
	}

	// Fermer en cliquant sur le fond
	document.getElementById('modal-contact').addEventListener('click', function(e) {
	  if (e.target === this) fermerContact();
	});
</script>
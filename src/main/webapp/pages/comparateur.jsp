<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<style>
.page-header{background:#1a2f4e;padding:36px 0;margin-bottom:32px;}
.page-header h1{font-size:24px;font-weight:500;color:white;margin-bottom:6px;}
.page-header p{font-size:13px;color:#a8c4d8;}
.filter-bar{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:18px 24px;margin-bottom:28px;display:flex;align-items:center;gap:16px;flex-wrap:wrap;}
.filter-bar label{font-size:12px;color:#6b8cae;font-weight:500;}
.filter-bar select{padding:8px 12px;border:0.5px solid #dde3eb;border-radius:7px;font-size:13px;color:#1a2f4e;background:white;outline:none;cursor:pointer;}
.filter-bar select:focus{border-color:#1a2f4e;}
.filter-chip{display:inline-flex;align-items:center;gap:6px;padding:6px 14px;border-radius:99px;font-size:12px;font-weight:500;cursor:pointer;border:1.5px solid transparent;transition:all 0.15s;}
.chip-all{background:#1a2f4e;color:white;border-color:#1a2f4e;}
.chip-inactive{background:white;color:#6b8cae;border-color:#dde3eb;}
.chip-inactive:hover{border-color:#1a2f4e;color:#1a2f4e;}
.bank-table{width:100%;border-collapse:collapse;background:white;border-radius:12px;overflow:hidden;border:0.5px solid #dde3eb;}
.bank-table thead tr{background:#f8fafc;border-bottom:0.5px solid #dde3eb;}
.bank-table thead th{padding:13px 16px;font-size:12px;font-weight:500;color:#6b8cae;text-align:left;}
.bank-table tbody tr{border-bottom:0.5px solid #f0f4f8;transition:background 0.1s;}
.bank-table tbody tr:last-child{border-bottom:none;}
.bank-table tbody tr:hover{background:#f8fafc;}
.bank-table td{padding:14px 16px;font-size:13px;color:#1a2f4e;vertical-align:middle;}
.bank-logo-sm{width:36px;height:36px;border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:600;}
.tag{display:inline-block;font-size:10px;padding:3px 9px;border-radius:99px;font-weight:500;}
.tag-trad{background:#e6f1fb;color:#0c447c;}
.tag-ligne{background:#eaf3de;color:#27500a;}
.tag-neo{background:#faeeda;color:#633806;}
.tag-pub{background:#f1efe8;color:#444441;}
.btn-detail{font-size:12px;color:#2e6fb5;padding:5px 12px;border:0.5px solid #b5d4f4;border-radius:6px;white-space:nowrap;}
.btn-detail:hover{background:#e6f1fb;}
.empty-state{text-align:center;padding:60px 20px;color:#6b8cae;}
.empty-state div{font-size:32px;margin-bottom:12px;}
.empty-state p{font-size:14px;}
.count-label{font-size:13px;color:#6b8cae;margin-bottom:12px;}
.count-label strong{color:#1a2f4e;}
</style>

<%
  String categorieFiltre = request.getParameter("categorie");
  String triFiltre = request.getParameter("tri");
  if(categorieFiltre == null) categorieFiltre = "";
  if(triFiltre == null) triFiltre = "nom";

  ArrayList<Banque> toutesLesBanques = new ArrayList<>();
  String[] cats = {"traditionnelle","en ligne","neobanque","publique"};
  for(String cat : cats){
    ArrayList<Banque> tmp = Controleur.selectBanquesByCategorie(cat);
    if(tmp != null) toutesLesBanques.addAll(tmp);
  }

  ArrayList<Banque> banquesFiltrees = new ArrayList<>();
  for(Banque b : toutesLesBanques){
    if(categorieFiltre.isEmpty() || b.getCategorie().equals(categorieFiltre)){
      banquesFiltrees.add(b);
    }
  }
%>

<div class="page-header">
  <div class="container">
    <h1>Comparateur de banques</h1>
    <p>Comparez toutes les banques disponibles en France selon vos critères</p>
  </div>
</div>

<div class="container">

  <div class="filter-bar">
    <label>Catégorie</label>
    <a href="comparateur.jsp" class="filter-chip <%= categorieFiltre.isEmpty() ? "chip-all" : "chip-inactive" %>">Toutes</a>
    <a href="comparateur.jsp?categorie=traditionnelle" class="filter-chip <%= "traditionnelle".equals(categorieFiltre) ? "chip-all" : "chip-inactive" %>">Traditionnelle</a>
    <a href="comparateur.jsp?categorie=en+ligne" class="filter-chip <%= "en ligne".equals(categorieFiltre) ? "chip-all" : "chip-inactive" %>">En ligne</a>
    <a href="comparateur.jsp?categorie=neobanque" class="filter-chip <%= "neobanque".equals(categorieFiltre) ? "chip-all" : "chip-inactive" %>">Néobanque</a>
    <a href="comparateur.jsp?categorie=publique" class="filter-chip <%= "publique".equals(categorieFiltre) ? "chip-all" : "chip-inactive" %>">Publique</a>

    <div style="margin-left:auto;display:flex;align-items:center;gap:10px;">
      <label>Trier par</label>
      <select onchange="window.location='comparateur.jsp?categorie=<%= categorieFiltre %>&tri='+this.value">
        <option value="nom" <%= "nom".equals(triFiltre) ? "selected" : "" %>>Nom</option>
        <option value="adresse" <%= "adresse".equals(triFiltre) ? "selected" : "" %>>Adresse</option>
      </select>
    </div>
  </div>

  <div class="count-label">
    <strong><%= banquesFiltrees.size() %></strong> banque<%= banquesFiltrees.size() > 1 ? "s" : "" %> trouvée<%= banquesFiltrees.size() > 1 ? "s" : "" %>
    <% if(!categorieFiltre.isEmpty()) { %> dans la catégorie <strong><%= categorieFiltre %></strong><% } %>
  </div>

  <% if(banquesFiltrees.isEmpty()) { %>
    <div class="empty-state">
      <div>🏦</div>
      <p>Aucune banque trouvée pour cette catégorie.</p>
    </div>
  <% } else { %>
  <table class="bank-table">
    <thead>
      <tr>
        <th>Banque</th>
        <th>Catégorie</th>
        <th>Adresse</th>
        <th>Type de compte</th>
        <th></th>
      </tr>
    </thead>
    <tbody>
    <% for(Banque b : banquesFiltrees) {
        String cat = b.getCategorie() != null ? b.getCategorie() : "";
        String tagClass = "tag-trad";
        String tagLabel = "Traditionnelle";
        if(cat.equals("en ligne")){ tagClass="tag-ligne"; tagLabel="En ligne"; }
        else if(cat.equals("neobanque")){ tagClass="tag-neo"; tagLabel="Néobanque"; }
        else if(cat.equals("publique")){ tagClass="tag-pub"; tagLabel="Publique"; }
        String initiales = b.getNom().substring(0,Math.min(3,b.getNom().length())).toUpperCase();
        String[] bgColors = {"#e6f1fb","#eaf3de","#faeeda","#f1efe8"};
        String[] txColors = {"#0c447c","#27500a","#633806","#444441"};
        int ci = cat.equals("en ligne")?1:cat.equals("neobanque")?2:cat.equals("publique")?3:0;
    %>
      <tr>
        <td>
          <div style="display:flex;align-items:center;gap:12px;">
            <div class="bank-logo-sm" style="background:<%= bgColors[ci] %>;color:<%= txColors[ci] %>"><%= initiales %></div>
            <div>
              <div style="font-weight:500;"><%= b.getNom() %></div>
            </div>
          </div>
        </td>
        <td><span class="tag <%= tagClass %>"><%= tagLabel %></span></td>
        <td style="color:#6b8cae;"><%= b.getAdresse() %></td>
        <td style="color:#6b8cae;">Compte courant</td>
        <td>
          <a href="${pageContext.request.contextPath}/pages/detail.jsp?id=<%= b.getId() %>" class="btn-detail">Voir détails →</a>
        </td>
      </tr>
    <% } %>
    </tbody>
  </table>
  <% } %>

  <div style="margin:40px 0 8px;background:#f8fafc;border:0.5px solid #dde3eb;border-radius:12px;padding:20px 24px;display:flex;align-items:center;gap:16px;">
    <div style="width:40px;height:40px;background:#e6f1fb;border-radius:9px;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
      <svg width="18" height="18" fill="none" stroke="#0c447c" stroke-width="1.8" stroke-linecap="round" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
    </div>
    <div>
      <div style="font-size:13px;font-weight:500;color:#1a2f4e;margin-bottom:3px;">Conseil du Guide Bancaire</div>
      <div style="font-size:12px;color:#6b8cae;line-height:1.6;">Pour choisir votre banque, comparez les frais de tenue de compte, les conditions d'ouverture et la qualité du service client. Cliquez sur "Voir détails" pour obtenir toutes les informations.</div>
    </div>
  </div>

</div>

<%@ include file="footer.jsp" %>
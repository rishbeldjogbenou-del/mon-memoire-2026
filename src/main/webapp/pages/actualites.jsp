<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<style>
.page-header{background:#1a2f4e;padding:36px 0;margin-bottom:32px;}
.page-header h1{font-size:24px;font-weight:500;color:white;margin-bottom:6px;}
.page-header p{font-size:13px;color:#a8c4d8;}
.actu-layout{display:grid;grid-template-columns:1fr 300px;gap:24px;margin-bottom:40px;}
.filter-bar{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:16px 20px;margin-bottom:20px;display:flex;align-items:center;gap:10px;flex-wrap:wrap;}
.chip{display:inline-flex;align-items:center;padding:6px 14px;border-radius:99px;font-size:12px;font-weight:500;cursor:pointer;border:1.5px solid transparent;transition:all 0.15s;}
.chip-active{background:#1a2f4e;color:white;border-color:#1a2f4e;}
.chip-inactive{background:white;color:#6b8cae;border-color:#dde3eb;}
.chip-inactive:hover{border-color:#1a2f4e;color:#1a2f4e;}
.actu-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:22px;margin-bottom:14px;display:flex;gap:18px;transition:box-shadow 0.2s;cursor:pointer;}
.actu-card:hover{box-shadow:0 4px 16px rgba(0,0,0,0.06);}
.actu-card-featured{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:24px;margin-bottom:20px;}
.actu-date{font-size:10px;color:#888;text-transform:uppercase;letter-spacing:1px;margin-bottom:6px;}
.actu-title{font-size:15px;font-weight:500;color:#1a2f4e;line-height:1.5;margin-bottom:8px;}
.actu-title-sm{font-size:13px;font-weight:500;color:#1a2f4e;line-height:1.5;margin-bottom:6px;}
.actu-excerpt{font-size:13px;color:#6b8cae;line-height:1.7;margin-bottom:12px;}
.actu-src{font-size:11px;color:#2e6fb5;font-weight:500;}
.actu-tag{display:inline-block;font-size:10px;padding:3px 9px;border-radius:99px;font-weight:500;margin-right:6px;}
.tag-reglementaire{background:#e6f1fb;color:#0c447c;}
.tag-marche{background:#eaf3de;color:#27500a;}
.tag-produit{background:#faeeda;color:#633806;}
.tag-international{background:#f1efe8;color:#444441;}
.tag-taux{background:#fbeaf0;color:#72243e;}
.sidebar-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:18px;margin-bottom:16px;}
.sidebar-card h3{font-size:14px;font-weight:500;color:#1a2f4e;margin-bottom:14px;padding-bottom:10px;border-bottom:0.5px solid #f0f4f8;}
.trending-item{display:flex;align-items:flex-start;gap:10px;padding:9px 0;border-bottom:0.5px solid #f8fafc;}
.trending-item:last-child{border-bottom:none;}
.trending-num{font-size:13px;font-weight:500;color:#dde3eb;min-width:18px;}
.trending-title{font-size:12px;color:#1a2f4e;line-height:1.5;font-weight:500;}
.trending-date{font-size:10px;color:#6b8cae;margin-top:2px;}
.newsletter-card{background:#1a2f4e;border-radius:12px;padding:20px;}
.newsletter-card h3{font-size:14px;font-weight:500;color:white;margin-bottom:8px;}
.newsletter-card p{font-size:12px;color:#a8c4d8;line-height:1.6;margin-bottom:14px;}
.newsletter-input{width:100%;padding:9px 12px;border:none;border-radius:8px;font-size:13px;margin-bottom:8px;outline:none;}
.newsletter-btn{width:100%;padding:9px;background:#2e6fb5;color:white;border:none;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;}
.newsletter-btn:hover{background:#1a5496;}
.pagination{display:flex;align-items:center;gap:6px;margin-bottom:40px;}
.page-btn{width:34px;height:34px;border-radius:7px;display:flex;align-items:center;justify-content:center;font-size:13px;cursor:pointer;border:0.5px solid #dde3eb;background:white;color:#1a2f4e;}
.page-btn:hover{background:#f8fafc;}
.page-btn.active{background:#1a2f4e;color:white;border-color:#1a2f4e;}
</style>

<div class="page-header">
  <div class="container">
    <h1>Actualités bancaires</h1>
    <p>Restez informé des dernières évolutions du secteur bancaire en France et en Europe</p>
  </div>
</div>

<div class="container">

  <div class="filter-bar">
    <span style="font-size:12px;color:#6b8cae;font-weight:500;margin-right:4px;">Thème</span>
    <span class="chip chip-active"      onclick="filtrerActu('')">Toutes</span>
    <span class="chip chip-inactive"    onclick="filtrerActu('reglementaire')">Réglementation</span>
    <span class="chip chip-inactive"    onclick="filtrerActu('marche')">Marché</span>
    <span class="chip chip-inactive"    onclick="filtrerActu('produit')">Produits</span>
    <span class="chip chip-inactive"    onclick="filtrerActu('taux')">Taux & épargne</span>
    <span class="chip chip-inactive"    onclick="filtrerActu('international')">International</span>
    <div style="margin-left:auto;">
      <input type="text" id="search-actu" placeholder="Rechercher..."
             onkeyup="rechercherActu(this.value)"
             style="padding:7px 12px;border:0.5px solid #dde3eb;border-radius:8px;font-size:12px;outline:none;width:180px;color:#1a2f4e;">
    </div>
  </div>

  <div class="actu-layout">

    <div>
      <div class="actu-card-featured">
        <div style="display:flex;gap:8px;margin-bottom:10px;">
          <span class="actu-tag tag-taux">Taux & épargne</span>
          <span style="font-size:10px;color:#888;display:flex;align-items:center;">A la une</span>
        </div>
        <div class="actu-date">24 mars 2026</div>
        <div style="font-size:18px;font-weight:500;color:#1a2f4e;line-height:1.4;margin-bottom:10px;">
          La BCE maintient ses taux directeurs pour le 2e trimestre 2026
        </div>
        <div style="font-size:13px;color:#6b8cae;line-height:1.7;margin-bottom:14px;">
          La Banque Centrale Europeenne a annonce le maintien de ses taux directeurs inchanges
          pour le deuxieme trimestre 2026. Cette decision vise a consolider la stabilite des prix
          dans la zone euro apres plusieurs mois de desinflation progressive.
        </div>
        <div style="display:flex;align-items:center;justify-content:space-between;">
          <span class="actu-src">Banque Centrale Europeenne</span>
          <span style="font-size:12px;color:#2e6fb5;font-weight:500;cursor:pointer;">Lire la suite →</span>
        </div>
      </div>

      <div id="liste-actus"></div>
      <div class="pagination" id="pagination"></div>
    </div>

    <div>
      <div class="sidebar-card">
        <h3>Tendances</h3>
        <div class="trending-item">
          <span class="trending-num">01</span>
          <div><div class="trending-title">Hausse des frais bancaires en 2026</div><div class="trending-date">21 mars 2026</div></div>
        </div>
        <div class="trending-item">
          <span class="trending-num">02</span>
          <div><div class="trending-title">Comparatif neobanques vs banques traditionnelles</div><div class="trending-date">18 mars 2026</div></div>
        </div>
        <div class="trending-item">
          <span class="trending-num">03</span>
          <div><div class="trending-title">Le Livret A reste plafonne a 3%</div><div class="trending-date">15 mars 2026</div></div>
        </div>
        <div class="trending-item">
          <span class="trending-num">04</span>
          <div><div class="trending-title">Nouvelles regles KYC pour les etrangers</div><div class="trending-date">10 mars 2026</div></div>
        </div>
        <div class="trending-item">
          <span class="trending-num">05</span>
          <div><div class="trending-title">Revolut obtient sa licence bancaire en France</div><div class="trending-date">5 mars 2026</div></div>
        </div>
      </div>

      <div class="sidebar-card">
        <h3>Par theme</h3>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <div style="display:flex;justify-content:space-between;align-items:center;">
            <span class="actu-tag tag-reglementaire">Reglementation</span>
            <span style="color:#6b8cae;font-size:11px;">12 articles</span>
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;">
            <span class="actu-tag tag-marche">Marche</span>
            <span style="color:#6b8cae;font-size:11px;">9 articles</span>
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;">
            <span class="actu-tag tag-produit">Produits</span>
            <span style="color:#6b8cae;font-size:11px;">7 articles</span>
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;">
            <span class="actu-tag tag-taux">Taux et epargne</span>
            <span style="color:#6b8cae;font-size:11px;">11 articles</span>
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;">
            <span class="actu-tag tag-international">International</span>
            <span style="color:#6b8cae;font-size:11px;">6 articles</span>
          </div>
        </div>
      </div>

      <div class="newsletter-card">
        <h3>Newsletter</h3>
        <p>Recevez chaque semaine les actualites bancaires dans votre boite mail.</p>
        <input type="email" class="newsletter-input" placeholder="votre@email.com"/>
        <button class="newsletter-btn">S'abonner</button>
      </div>
    </div>

  </div>
</div>

<%@ include file="footer.jsp" %>

<script>
var actus = [
  {date:"20 mars 2026", titre:"Nouvelles conditions d'ouverture de compte pour residents etrangers",    extrait:"Le ministere des Finances a publie de nouvelles directives simplifiant l'ouverture de compte pour les ressortissants etrangers residant en France.", source:"Ministere des Finances",    cat:"reglementaire", tag:"reglementaire"},
  {date:"18 mars 2026", titre:"Comparatif 2026 : neobanques vs banques traditionnelles",                extrait:"Notre analyse comparative annuelle revele que les neobanques gagnent des parts de marche significatives, notamment aupres des 18-35 ans.",           source:"Guide Bancaire",          cat:"marche",         tag:"marche"},
  {date:"15 mars 2026", titre:"Le taux du Livret A maintenu a 3% jusqu'en aout 2026",                  extrait:"La Banque de France confirme le maintien du taux du Livret A a 3% pour le premier semestre 2026, une bonne nouvelle pour les epargnants.",          source:"Banque de France",        cat:"taux",           tag:"taux"},
  {date:"12 mars 2026", titre:"Revolut obtient officiellement sa licence bancaire francaise",           extrait:"Apres deux ans de procedures, la neobanque Revolut a recu l'agrement de l'ACPR pour exercer en France en tant que banque a part entiere.",           source:"ACPR",                    cat:"international",  tag:"international"},
  {date:"10 mars 2026", titre:"BNP Paribas lance une nouvelle offre pour etudiants etrangers",         extrait:"La premiere banque francaise propose desormais un compte sans frais pendant 12 mois pour les etudiants etrangers inscrits dans une universite.",      source:"BNP Paribas",             cat:"produit",        tag:"produit"},
  {date:"7 mars 2026",  titre:"Hausse des frais de tenue de compte dans plusieurs etablissements",     extrait:"Credit Agricole, Caisse d'Epargne et LCL annoncent une revision de leurs tarifs bancaires a compter du 1er avril 2026.",                             source:"Le Monde Argent",         cat:"marche",         tag:"marche"},
  {date:"4 mars 2026",  titre:"Nouvelles regles KYC renforcees pour l'Union Europeenne",               extrait:"La directive europeenne anti-blanchiment impose de nouvelles verifications d'identite pour l'ouverture de comptes dans tous les Etats membres.",      source:"Commission Europeenne",   cat:"reglementaire",  tag:"reglementaire"},
  {date:"1 mars 2026",  titre:"N26 enrichit son offre premium avec une assurance voyage incluse",      extrait:"La neobanque allemande integre desormais une couverture voyage complete dans son abonnement N26 Metal, sans surcout pour les abonnes existants.",    source:"N26",                     cat:"produit",        tag:"produit"}
];

var tagBg = {
  "reglementaire": "#e6f1fb",
  "marche":        "#eaf3de",
  "produit":       "#faeeda",
  "taux":          "#fbeaf0",
  "international": "#f1efe8"
};
var tagTx = {
  "reglementaire": "#0c447c",
  "marche":        "#27500a",
  "produit":       "#633806",
  "taux":          "#72243e",
  "international": "#444441"
};
var tagLabels = {
  "reglementaire": "Reglementation",
  "marche":        "Marche",
  "produit":       "Produits",
  "taux":          "Taux et epargne",
  "international": "International"
};

var filtreCat = "";
var recherche = "";
var page = 1;
var PAR_PAGE = 4;

function filtrerActu(cat) {
  filtreCat = cat;
  page = 1;
  var chips = document.querySelectorAll('.chip');
  for (var i = 0; i < chips.length; i++) {
    chips[i].className = 'chip chip-inactive';
  }
  var labels = {"": "toutes", "reglementaire": "reglementation", "marche": "marche", "produit": "produits", "taux": "taux & epargne", "international": "international"};
  for (var i = 0; i < chips.length; i++) {
    var t = chips[i].textContent.trim().toLowerCase();
    if ((cat == "" && t == "toutes") ||
        (cat == "reglementaire" && t == "reglementation") ||
        (cat == "marche" && t == "marche") ||
        (cat == "produit" && t == "produits") ||
        (cat == "taux" && t == "taux & epargne") ||
        (cat == "international" && t == "international")) {
      chips[i].className = 'chip chip-active';
    }
  }
  rendreListe();
}

function rechercherActu(val) {
  recherche = val.toLowerCase();
  page = 1;
  rendreListe();
}

function getIconeSvg(tag) {
  var couleur = tagTx[tag] || "#444441";
  return '<svg width="24" height="24" fill="none" stroke="' + couleur + '" stroke-width="1.6" stroke-linecap="round" viewBox="0 0 24 24">' +
           '<path d="M4 22h16a2 2 0 002-2V4a2 2 0 00-2-2H8a2 2 0 00-2 2v16a2 2 0 01-2 2zm0 0a2 2 0 01-2-2v-9c0-1.1.9-2 2-2h2"/>' +
           '<path d="M18 14h-8M15 18h-5M10 6h8v4h-8z"/>' +
         '</svg>';
}

function rendreListe() {
  var liste = [];
  for (var i = 0; i < actus.length; i++) {
    var a = actus[i];
    var okCat = (!filtreCat || a.cat == filtreCat);
    var okRech = (!recherche || a.titre.toLowerCase().indexOf(recherche) >= 0 || a.extrait.toLowerCase().indexOf(recherche) >= 0);
    if (okCat && okRech) {
      liste.push(a);
    }
  }

  var total  = liste.length;
  var pages  = Math.ceil(total / PAR_PAGE);
  var debut  = (page - 1) * PAR_PAGE;
  var slice  = liste.slice(debut, debut + PAR_PAGE);

  var listeEl = document.getElementById('liste-actus');
  if (slice.length == 0) {
    listeEl.innerHTML = '<div style="text-align:center;padding:40px;color:#6b8cae;font-size:13px;">Aucune actualite trouvee.</div>';
  } else {
    var html = '';
    for (var i = 0; i < slice.length; i++) {
      var a   = slice[i];
      var bg  = tagBg[a.tag]  || "#f1efe8";
      var tx  = tagTx[a.tag]  || "#444441";
      var tl  = tagLabels[a.tag] || a.tag;
      var ext = a.extrait.substring(0, 100) + "...";
      html += '<div class="actu-card">' +
                '<div style="width:80px;height:64px;border-radius:9px;background:' + bg + ';flex-shrink:0;display:flex;align-items:center;justify-content:center;">' +
                  getIconeSvg(a.tag) +
                '</div>' +
                '<div style="flex:1;min-width:0;">' +
                  '<div style="display:flex;align-items:center;gap:8px;margin-bottom:5px;">' +
                    '<span class="actu-tag" style="background:' + bg + ';color:' + tx + ';">' + tl + '</span>' +
                    '<span class="actu-date" style="margin:0;">' + a.date + '</span>' +
                  '</div>' +
                  '<div class="actu-title-sm">' + a.titre + '</div>' +
                  '<div style="font-size:12px;color:#6b8cae;line-height:1.6;margin-bottom:8px;">' + ext + '</div>' +
                  '<div style="display:flex;align-items:center;justify-content:space-between;">' +
                    '<span class="actu-src">' + a.source + '</span>' +
                    '<span style="font-size:12px;color:#2e6fb5;cursor:pointer;">Lire &#x2192;</span>' +
                  '</div>' +
                '</div>' +
              '</div>';
    }
    listeEl.innerHTML = html;
  }

  var pagEl = document.getElementById('pagination');
  if (pages <= 1) {
    pagEl.innerHTML = '';
  } else {
    var pagHtml = '';
    for (var i = 1; i <= pages; i++) {
      pagHtml += '<div class="page-btn ' + (i == page ? 'active' : '') + '" onclick="allerPage(' + i + ')">' + i + '</div>';
    }
    pagEl.innerHTML = pagHtml;
  }
}

function allerPage(p) {
  page = p;
  rendreListe();
  window.scrollTo({top: 0, behavior: 'smooth'});
}

rendreListe();
</script>
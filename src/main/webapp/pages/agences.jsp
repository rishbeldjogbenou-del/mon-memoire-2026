<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/leaflet@1.9.4/dist/leaflet.css"/>
<script src="https://cdn.jsdelivr.net/npm/leaflet@1.9.4/dist/leaflet.js"></script>

<style>
.page-header{background:#1a2f4e;padding:36px 0;margin-bottom:32px;}
.page-header h1{font-size:24px;font-weight:500;color:white;margin-bottom:6px;}
.page-header p{font-size:13px;color:#a8c4d8;}
.map-layout{display:grid;grid-template-columns:300px 1fr;gap:20px;margin-bottom:40px;}
.sidebar{display:flex;flex-direction:column;gap:14px;}
.search-box{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:16px;}
.search-box label{font-size:12px;font-weight:500;color:#6b8cae;display:block;margin-bottom:6px;}
.search-box input, .search-box select{width:100%;padding:9px 12px;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;color:#1a2f4e;outline:none;margin-bottom:10px;background:white;}
.search-box input:focus, .search-box select:focus{border-color:#1a2f4e;}
.btn-search{width:100%;padding:10px;background:#1a2f4e;color:white;border:none;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;}
.btn-search:hover{background:#243f68;}
.btn-locate{width:100%;padding:10px;background:white;color:#1a2f4e;border:0.5px solid #dde3eb;border-radius:8px;font-size:13px;font-weight:500;cursor:pointer;margin-top:6px;}
.btn-locate:hover{background:#f8fafc;}
.agence-list{background:white;border:0.5px solid #dde3eb;border-radius:12px;overflow:hidden;max-height:420px;overflow-y:auto;}
.agence-item{padding:14px 16px;border-bottom:0.5px solid #f0f4f8;cursor:pointer;transition:background 0.15s;}
.agence-item:last-child{border-bottom:none;}
.agence-item:hover{background:#f8fafc;}
.agence-item.active{background:#e6f1fb;border-left:3px solid #1a2f4e;}
.agence-name{font-size:13px;font-weight:500;color:#1a2f4e;margin-bottom:3px;}
.agence-addr{font-size:11px;color:#6b8cae;margin-bottom:4px;}
.map-container{background:white;border:0.5px solid #dde3eb;border-radius:12px;overflow:hidden;height:540px;}
#map{height:100%;width:100%;}
.stats-row{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px;margin-bottom:32px;}
.stat-card{background:white;border:0.5px solid #dde3eb;border-radius:12px;padding:16px;text-align:center;}
.stat-card .num{font-size:22px;font-weight:500;color:#1a2f4e;}
.stat-card .lbl{font-size:11px;color:#6b8cae;margin-top:3px;}
</style>

<div class="page-header">
  <div class="container">
    <h1>Carte des agences</h1>
    <p>Localisez les agences bancaires et distributeurs automatiques partout en France</p>
  </div>
</div>

<div class="container">

  <div class="stats-row">
    <div class="stat-card"><div class="num">12 480</div><div class="lbl">Agences référencées</div></div>
    <div class="stat-card"><div class="num">48 200</div><div class="lbl">Distributeurs (DAB)</div></div>
    <div class="stat-card"><div class="num">96</div><div class="lbl">Départements couverts</div></div>
    <div class="stat-card"><div class="num">42</div><div class="lbl">Banques présentes</div></div>
  </div>

  <div class="map-layout">

    <div class="sidebar">
      <div class="search-box">
        <label>Rechercher par ville ou code postal</label>
        <input type="text" id="ville-input" placeholder="Ex: Paris, Lyon, 75001..."/>
        <label>Filtrer par banque</label>
        <select id="banque-filtre">
          <option value="">Toutes les banques</option>
          <option value="BNP Paribas">BNP Paribas</option>
          <option value="Société Générale">Société Générale</option>
          <option value="Crédit Agricole">Crédit Agricole</option>
          <option value="La Banque Postale">La Banque Postale</option>
          <option value="Boursorama">Boursorama</option>
          <option value="N26">N26</option>
          <option value="Revolut">Revolut</option>
        </select>
        <label>Type de point</label>
        <select id="type-filtre">
          <option value="">Tout</option>
          <option value="agence">Agences uniquement</option>
          <option value="dab">Distributeurs (DAB)</option>
        </select>
        <button class="btn-search" onclick="rechercherAgences()">Rechercher</button>
        <button class="btn-locate" onclick="maPosition()">
          <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2"
               stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"
               style="vertical-align:middle;margin-right:5px">
            <circle cx="12" cy="12" r="3"/>
            <path d="M12 1v4M12 19v4M1 12h4M19 12h4"/>
          </svg>
          Ma position
        </button>
      </div>

      <div class="agence-list" id="agence-list"></div>
    </div>

    <div class="map-container">
      <div id="map"></div>
    </div>

  </div>

</div>

<%@ include file="footer.jsp" %>

<script>
var agences = [
  {id:0, nom:"BNP Paribas - Opera",       banque:"BNP Paribas",       type:"agence", ville:"Paris",     adresse:"2 Rue de la Paix, 75002 Paris",              lat:48.8698, lng:2.3311},
  {id:1, nom:"BNP Paribas - Republique",  banque:"BNP Paribas",       type:"agence", ville:"Paris",     adresse:"10 Pl. de la Republique, 75011 Paris",       lat:48.8674, lng:2.3633},
  {id:2, nom:"Societe Generale - Louvre", banque:"Société Générale",  type:"agence", ville:"Paris",     adresse:"29 Rue de Rivoli, 75001 Paris",               lat:48.8603, lng:2.3435},
  {id:3, nom:"Societe Generale - Nation", banque:"Société Générale",  type:"agence", ville:"Paris",     adresse:"1 Cours de Vincennes, 75012 Paris",           lat:48.8482, lng:2.3954},
  {id:4, nom:"Credit Agricole - Champs",  banque:"Crédit Agricole",   type:"agence", ville:"Paris",     adresse:"56 Av. des Champs-Elysees, 75008 Paris",      lat:48.8729, lng:2.3070},
  {id:5, nom:"La Banque Postale - Bast",  banque:"La Banque Postale", type:"agence", ville:"Paris",     adresse:"8 Rue de la Roquette, 75011 Paris",           lat:48.8531, lng:2.3695},
  {id:6, nom:"DAB BNP - Chatelet",        banque:"BNP Paribas",       type:"dab",    ville:"Paris",     adresse:"Place du Chatelet, 75001 Paris",              lat:48.8582, lng:2.3470},
  {id:7, nom:"DAB SG - Montparnasse",     banque:"Société Générale",  type:"dab",    ville:"Paris",     adresse:"Gare Montparnasse, 75015 Paris",              lat:48.8413, lng:2.3210},
  {id:8, nom:"BNP Paribas - Marseille",   banque:"BNP Paribas",       type:"agence", ville:"Marseille", adresse:"15 La Canebiere, 13001 Marseille",            lat:43.2970, lng:5.3795},
  {id:9, nom:"Credit Agricole - Lyon",    banque:"Crédit Agricole",   type:"agence", ville:"Lyon",      adresse:"3 Pl. Bellecour, 69002 Lyon",                 lat:45.7578, lng:4.8320},
  {id:10,nom:"Societe Generale - Bx",     banque:"Société Générale",  type:"agence", ville:"Bordeaux",  adresse:"12 Cours de l'Intendance, 33000 Bordeaux",    lat:44.8401, lng:-0.5792},
  {id:11,nom:"La Banque Postale - Nice",  banque:"La Banque Postale", type:"agence", ville:"Nice",      adresse:"5 Av. Thiers, 06000 Nice",                    lat:43.7047, lng:7.2676}
];

var couleursBanques = {
  "BNP Paribas"      : "#0c447c",
  "Société Générale" : "#c0392b",
  "Crédit Agricole"  : "#27500a",
  "La Banque Postale": "#633806",
  "Boursorama"       : "#534AB7",
  "N26"              : "#444441",
  "Revolut"          : "#1a2f4e"
};

var map;
var markers = [];
var agencesFiltrees = agences.slice();

function creerIcone(banque, type) {
  var couleur = couleursBanques[banque] || "#1a2f4e";
  var rayon   = (type == "dab") ? "4px" : "50%";
  var initiales = banque.substring(0, 2).toUpperCase();
  return L.divIcon({
    className: '',
    html: '<div style="width:32px;height:32px;border-radius:' + rayon + ';background:' + couleur + ';color:white;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:700;border:2px solid white;box-shadow:0 2px 6px rgba(0,0,0,0.25);">' + initiales + '</div>',
    iconSize: [32, 32],
    iconAnchor: [16, 16],
    popupAnchor: [0, -16]
  });
}

function initialiserCarte() {
  map = L.map('map').setView([46.6, 2.3], 6);
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    attribution: '© OpenStreetMap',
    maxZoom: 19
  }).addTo(map);
  afficherMarkers(agences);
  afficherListe(agences);
}

function afficherMarkers(liste) {
  for (var i = 0; i < markers.length; i++) {
    map.removeLayer(markers[i]);
  }
  markers = [];
  for (var i = 0; i < liste.length; i++) {
    (function(a, index) {
      var typeLabel = (a.type == "dab") ? "Distributeur" : "Agence";
      var bgTag     = (a.type == "dab") ? "#faeeda" : "#e6f1fb";
      var txTag     = (a.type == "dab") ? "#633806" : "#0c447c";
      var m = L.marker([a.lat, a.lng], {icon: creerIcone(a.banque, a.type)})
        .addTo(map)
        .bindPopup(
          '<div style="font-family:Arial,sans-serif;min-width:180px;">' +
            '<div style="font-weight:600;font-size:13px;color:#1a2f4e;margin-bottom:4px;">' + a.nom + '</div>' +
            '<div style="font-size:11px;color:#6b8cae;margin-bottom:3px;">' + a.adresse + '</div>' +
            '<span style="display:inline-block;font-size:10px;padding:2px 8px;border-radius:99px;background:' + bgTag + ';color:' + txTag + ';margin-top:4px;">' + typeLabel + '</span>' +
          '</div>'
        );
      m.on('click', function() { surlignerItem(index); });
      markers.push(m);
    })(liste[i], i);
  }
}

function afficherListe(liste) {
  var el = document.getElementById('agence-list');
  if (liste.length == 0) {
    el.innerHTML = '<div style="padding:20px;text-align:center;font-size:13px;color:#6b8cae;">Aucune agence trouvée</div>';
    return;
  }
  var html = '';
  for (var i = 0; i < liste.length; i++) {
    var a = liste[i];
    var bgTag = (a.type == "dab") ? "#faeeda" : "#e6f1fb";
    var txTag = (a.type == "dab") ? "#633806" : "#0c447c";
    var typeLabel = (a.type == "dab") ? "DAB" : "Agence";
    html += '<div class="agence-item" id="item-' + i + '" onclick="centrerSur(' + i + ',' + a.lat + ',' + a.lng + ')">' +
              '<div class="agence-name">' + a.nom + '</div>' +
              '<div class="agence-addr">' + a.adresse + '</div>' +
              '<span style="display:inline-block;font-size:10px;padding:2px 8px;border-radius:99px;background:' + bgTag + ';color:' + txTag + ';">' + typeLabel + '</span>' +
            '</div>';
  }
  el.innerHTML = html;
}

function centrerSur(i, lat, lng) {
  map.setView([lat, lng], 15);
  markers[i].openPopup();
  surlignerItem(i);
}

function surlignerItem(i) {
  var items = document.querySelectorAll('.agence-item');
  for (var j = 0; j < items.length; j++) {
    items[j].classList.remove('active');
  }
  var el = document.getElementById('item-' + i);
  if (el) {
    el.classList.add('active');
    el.scrollIntoView({behavior: 'smooth', block: 'nearest'});
  }
}

function rechercherAgences() {
  var ville  = document.getElementById('ville-input').value.trim().toLowerCase();
  var banque = document.getElementById('banque-filtre').value;
  var type   = document.getElementById('type-filtre').value;

  agencesFiltrees = [];
  for (var i = 0; i < agences.length; i++) {
    var a = agences[i];
    var okVille  = !ville  || a.ville.toLowerCase().indexOf(ville) >= 0 || a.adresse.toLowerCase().indexOf(ville) >= 0;
    var okBanque = !banque || a.banque == banque;
    var okType   = !type   || a.type == type;
    if (okVille && okBanque && okType) {
      agencesFiltrees.push(a);
    }
  }

  afficherMarkers(agencesFiltrees);
  afficherListe(agencesFiltrees);

  if (agencesFiltrees.length > 0) {
    var coords = [];
    for (var i = 0; i < agencesFiltrees.length; i++) {
      coords.push([agencesFiltrees[i].lat, agencesFiltrees[i].lng]);
    }
    map.fitBounds(L.latLngBounds(coords), {padding: [40, 40]});
  }
}

function maPosition() {
  if (!navigator.geolocation) {
    alert("Géolocalisation non supportée par votre navigateur.");
    return;
  }
  navigator.geolocation.getCurrentPosition(
    function(pos) {
      var lat = pos.coords.latitude;
      var lng = pos.coords.longitude;
      map.setView([lat, lng], 13);
      L.marker([lat, lng], {
        icon: L.divIcon({
          className: '',
          html: '<div style="width:16px;height:16px;border-radius:50%;background:#2e6fb5;border:3px solid white;box-shadow:0 0 0 3px rgba(46,111,181,0.3);"></div>',
          iconSize: [16, 16],
          iconAnchor: [8, 8]
        })
      }).addTo(map).bindPopup("Vous êtes ici").openPopup();
    },
    function() {
      alert("Impossible d'obtenir votre position.");
    }
  );
}

window.addEventListener('load', initialiserCarte);
</script>
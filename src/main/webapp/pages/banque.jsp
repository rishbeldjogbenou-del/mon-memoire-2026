<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<meta charset="UTF-8">
<title>Guide Bancaire Étudiants Étrangers</title>
<style>
    body { font-family: Arial,sans-serif; background:#e3eef7; margin:0; padding:0; color:#1d2f44; }
    header { background:#2f4b70; color:white; padding:10px 30px; display:flex; justify-content:space-between; align-items:center; border-radius:10px; width:70%; margin:20px auto; }
    .brand { display:flex; align-items:center; gap:12px; }
    .brand-logo { background:#3a78c2; width:42px; height:42px; border-radius:8px; color:white; font-weight:bold; font-size:18px; display:flex; justify-content:center; align-items:center; }
    .brand-title { font-size:20px; font-weight:bold; }
    .brand-sub { font-size:13px; opacity:0.9; }
    nav a { color:white; margin-left:20px; font-size:16px; }
    nav a:hover { text-decoration:underline; }
    .hero { text-align:center; padding:60px 20px; }
    .hero h1 { font-size:32px; margin-bottom:15px; }
    .hero p { font-size:18px; color:#2a3b4f; }
    .btn { margin-top:25px; padding:12px 25px; background:#3a78c2; color:white; border-radius:6px; font-size:17px; transition:0.3s; }
    .btn:hover { background:#2e5f96; }
    .section-title { text-align:center; font-size:26px; font-weight:bold; margin:50px 0 15px; color:#1d2f44; }
    .bank-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(260px,1fr)); gap:20px; padding:20px 40px; }
    .bank-card { background:white; padding:20px; border-radius:10px; box-shadow:0 3px 8px rgba(0,0,0,0.1); transition:0.3s; text-align:center; }
    .bank-card:hover { transform:scale(1.05); }
    .bank-card h3 { margin-top:0; font-size:20px; color:#1d2f44; }
    .bank-card p { color:#444; margin:8px 0; }
    .see-more { color:#3a78c2; font-weight:bold; text-decoration:none; }
    .see-more:hover { text-decoration:underline; }
</style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="hero">
    <h1>Les Banques recommandées pour les étudiants étrangers en France.</h1>
    <p>Taux de change, sécurité, frais adaptés – trouvez la banque idéale.</p>
    <a href="#" class="btn">Commencer</a>
</div>

<%
    String[] categories = {"traditionnelle", "en ligne", "neobanque", "publique"};
    String[] nomsCategories = {"Banques Traditionnelles", "Banques en ligne", "Néobanques", "Banques Publiques"};

    for(int i=0; i<categories.length; i++){
        ArrayList<Banque> banques = Controleur.selectBanquesByCategorie(categories[i]);
%>
<h2 class="section-title"><%= nomsCategories[i] %></h2>
<div class="bank-grid">
<%
        for(Banque b : banques){
%>
    <div class="bank-card">
        <h3><%= b.getNom() %></h3>
        <p><%= b.getAdresse() %></p>
        <a href="detail.jsp?id=<%= b.getId() %>" class="see-more">Voir détails →</a>
    </div>
<%
        }
%>
</div>
<%
    }
%>

</body>
</html>

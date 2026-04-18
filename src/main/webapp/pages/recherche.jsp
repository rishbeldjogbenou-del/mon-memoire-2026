<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="controleur.*" %>
<%@ page import="java.util.ArrayList" %>

<%
    String filtre = request.getParameter("q");
    if (filtre == null) filtre = "";
    filtre = filtre.trim();

    ArrayList<Banque> resultats = new ArrayList<>();
    if (!filtre.isEmpty()) {
        resultats = Controleur.selectLikeBanques(filtre);
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <meta charset="UTF-8">
    <title>Recherche – Guide Bancaire</title>
    <style>
        body { font-family: Arial, sans-serif; background:#e3eef7; margin:0; padding:0; color:#1d2f44; }

        header {
            background:#2f4b70; color:white; padding:10px 30px;
            display:flex; justify-content:space-between; align-items:center;
            border-radius:10px; width:90%; margin:20px auto;
        }
        .brand { display:flex; align-items:center; gap:12px; }
        .brand-logo { background:#3a78c2; width:42px; height:42px; border-radius:8px; color:white; font-weight:bold; font-size:18px; display:flex; justify-content:center; align-items:center; }
        .brand-title { font-size:20px; font-weight:bold; }
        .brand-sub { font-size:13px; opacity:0.9; }
        nav a { color:white; margin-left:20px; font-size:16px; text-decoration:none; }
        nav a:hover { text-decoration:underline; }

        .page { max-width: 1000px; margin: auto; padding: 20px; }

        /* Barre de recherche */
        .search-bar {
            display:flex; justify-content:center; gap:0; margin: 30px 0;
        }
        .search-bar input {
            width:400px; padding:12px 15px;
            border:1px solid #c7d2e1; border-right:none;
            border-radius:8px 0 0 8px; font-size:16px; outline:none;
        }
        .search-bar input:focus { border-color:#3a78c2; }
        .search-bar button {
            padding:12px 20px; background:#3a78c2; color:white;
            font-size:18px; border:none; border-radius:0 8px 8px 0; cursor:pointer;
        }
        .search-bar button:hover { background:#2e5f96; }

        /* Résultats */
        .results-title {
            text-align:center; font-size:22px; font-weight:bold;
            margin-bottom:20px; color:#1d2f44;
        }

        .results-count {
            text-align:center; color:#3a78c2; font-size:15px;
            margin-bottom:25px; font-weight:bold;
        }

        .bank-grid {
            display:grid; grid-template-columns:repeat(auto-fit, minmax(260px,1fr));
            gap:20px; padding:10px;
        }

        .bank-card {
            background:white; padding:20px; border-radius:10px;
            box-shadow:0 3px 8px rgba(0,0,0,0.1); transition:0.3s; text-align:center;
        }
        .bank-card:hover { transform:scale(1.05); }
        .bank-card h3 { margin-top:0; font-size:20px; color:#1d2f44; }
        .bank-card p { color:#444; margin:8px 0; }

        .bank-tag {
            display:inline-block; background:#e8f0fb; color:#3a78c2;
            padding:4px 10px; border-radius:12px; font-size:12px;
            font-weight:bold; text-transform:uppercase; margin-bottom:8px;
        }

        .see-more { color:#3a78c2; font-weight:bold; text-decoration:none; }
        .see-more:hover { text-decoration:underline; }

        /* Aucun résultat */
        .no-result {
            text-align:center; padding:50px 20px; color:#666;
        }
        .no-result .icon { font-size:50px; margin-bottom:15px; }
        .no-result p { font-size:18px; }

        footer { text-align:center; padding:20px; color:#1d2f44; opacity:0.7; margin-top:30px; }
    </style>
</head>
<body>

<!-- HEADER -->
<%@ include file="header.jsp" %>

<div class="page">

    <!-- BARRE DE RECHERCHE -->
    <form action="recherche.jsp" method="GET" class="search-bar">
        <input type="text" name="q" value="<%= filtre %>" placeholder="Rechercher une banque..." required>
        <button type="submit">🔍</button>
    </form>

    <!-- RÉSULTATS -->
    <% if (!filtre.isEmpty()) { %>

        <p class="results-title">Résultats pour : "<%= filtre %>"</p>
        <p class="results-count"><%= resultats.size() %> banque(s) trouvée(s)</p>

        <% if (resultats.isEmpty()) { %>
            <div class="no-result">
                <div class="icon">🏦</div>
                <p>Aucune banque trouvée pour "<%= filtre %>".</p>
                <p>Essayez un autre mot-clé ou <a href="banque.jsp" style="color:#3a78c2">parcourez toutes les banques</a>.</p>
            </div>
        <% } else { %>
            <div class="bank-grid">
                <% for (Banque b : resultats) { %>
                <div class="bank-card">
                    <span class="bank-tag"><%= b.getCategorie() %></span>
                    <h3><%= b.getNom() %></h3>
                    <p><%= b.getAdresse() %></p>
                    <a href="detail.jsp?id=<%= b.getId() %>" class="see-more">Voir détails →</a>
                </div>
                <% } %>
            </div>
        <% } %>

    <% } else { %>
        <div class="no-result">
            <div class="icon">🔍</div>
            <p>Tapez le nom d'une banque pour commencer la recherche.</p>
        </div>
    <% } %>

</div>

<footer>© 2025 Guide Bancaire – Étudiants Étrangers</footer>

</body>
</html>

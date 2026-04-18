<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    // Si déjà connecté, rediriger vers l'accueil
    if (session.getAttribute("utilisateur") != null) {
        response.sendRedirect("accueil.jsp");
        return;
    }

    String erreur = (String) session.getAttribute("erreurInscription");
    String succes = (String) session.getAttribute("succesInscription");
    session.removeAttribute("erreurInscription");
    session.removeAttribute("succesInscription");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription – Guide Bancaire</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e3eef7;
            margin: 0; padding: 0;
            display: flex; flex-direction: column;
            min-height: 100vh;
        }

        .page {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .card {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 420px;
        }

        .card-logo {
            text-align: center;
            margin-bottom: 25px;
        }

        .brand-logo {
            background: #3a78c2; width: 55px; height: 55px;
            border-radius: 10px; color: white; font-weight: bold;
            font-size: 22px; display: inline-flex;
            justify-content: center; align-items: center;
            margin-bottom: 10px;
        }

        .card-logo h2 {
            font-size: 22px;
            color: #1d2f44;
            margin: 0;
        }

        .card-logo p {
            color: #666;
            font-size: 14px;
            margin-top: 5px;
        }

        label {
            font-weight: bold;
            font-size: 14px;
            color: #1d2f44;
            display: block;
            margin-bottom: 5px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #c7d2e1;
            border-radius: 8px;
            font-size: 15px;
            margin-bottom: 18px;
            box-sizing: border-box;
            outline: none;
        }

        input:focus { border-color: #3a78c2; }

        .btn-inscription {
            width: 100%;
            padding: 12px;
            background-color: #3a78c2;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-inscription:hover { background-color: #2e5f96; }

        .erreur {
            background: #fdecea;
            color: #c0392b;
            padding: 10px 14px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 14px;
            text-align: center;
        }

        .succes {
            background: #eafaf1;
            color: #1e8449;
            padding: 10px 14px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-size: 14px;
            text-align: center;
        }

        .connexion-link {
            text-align: center;
            margin-top: 18px;
            font-size: 14px;
            color: #666;
        }

        .connexion-link a {
            color: #3a78c2;
            font-weight: bold;
            text-decoration: none;
        }

        .connexion-link a:hover { text-decoration: underline; }

        .password-hint {
            font-size: 12px;
            color: #888;
            margin-top: -14px;
            margin-bottom: 18px;
        }

        footer {
            text-align: center;
            padding: 15px;
            color: #1d2f44;
            opacity: 0.6;
            font-size: 13px;
        }
    </style>
</head>
<body>

<div class="page">
    <div class="card">

        <!-- Logo -->
        <div class="card-logo">
            <div class="brand-logo">GB</div>
            <h2>Guide Bancaire</h2>
            <p>Créez votre compte gratuitement</p>
        </div>

        <!-- Messages -->
        <% if (erreur != null) { %>
            <div class="erreur">❌ <%= erreur %></div>
        <% } %>
        <% if (succes != null) { %>
            <div class="succes">✅ <%= succes %></div>
        <% } %>

        <!-- Formulaire -->
       <form action="${pageContext.request.contextPath}/TraitementInscription" method="POST">

            <label for="nom">Nom complet</label>
            <input type="text" id="nom" name="nom" placeholder="Jean Dupont" required>

            <label for="email">Email</label>
            <input type="email" id="email" name="email" placeholder="votre@email.com" required>

            <label for="mot_de_passe">Mot de passe</label>
            <input type="password" id="mot_de_passe" name="mot_de_passe" placeholder="••••••••" required minlength="6">
            <p class="password-hint">Minimum 6 caractères</p>

            <label for="confirmer_mdp">Confirmer le mot de passe</label>
            <input type="password" id="confirmer_mdp" name="confirmer_mdp" placeholder="••••••••" required>

            <button type="submit" class="btn-inscription">Créer mon compte</button>
        </form>

        <div class="connexion-link">
            Déjà un compte ? <a href="connexion.jsp">Se connecter</a>
        </div>

    </div>
</div>

<footer>© 2025 Guide Bancaire – Étudiants Étrangers</footer>

</body>
</html>

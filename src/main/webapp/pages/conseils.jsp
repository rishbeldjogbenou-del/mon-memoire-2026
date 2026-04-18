<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<meta charset="UTF-8">
<title>Guide Bancaire Étudiants Étrangers</title>

<style>
    /* ----------- GLOBAL ----------- */
    body {
        font-family: Arial, sans-serif;
        background-color: #e3eef7;
        margin: 0;
        padding: 0;
        color: #1d2f44;
    }

    a {
        text-decoration: none;
        color: inherit;
    }

    /* ----------- HEADER ----------- */
    header {
    background-color: #2f4b70;
    color: white;
    padding: 10px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-radius: 10px;

    width: 70%;           /* 👈 longueur réduite */
    margin: 20px auto;    /* 👈 centre le header */
}

    .brand {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .brand-logo {
        background-color: #3a78c2;
        width: 42px;
        height: 42px;
        border-radius: 8px;
        color: white;
        font-weight: bold;
        font-size: 18px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .brand-title {
        font-size: 20px;
        font-weight: bold;
    }

    .brand-sub {
        font-size: 13px;
        opacity: 0.9;
    }

    nav a {
        color: white;
        margin-left: 20px;
        font-size: 16px;
    }

    nav a:hover {
        text-decoration: underline;
    }

    /* ----------- CONTAINER ----------- */
    .container {
        width: 90%;
        max-width: 1000px;
        margin: 40px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    h1 {
        text-align: center;
        color: #1d2f44;
        margin-bottom: 20px;
    }

    h2 {
        color: #1d2f44;
        margin-top: 30px;
        margin-bottom: 15px;
    }

    .content-wrapper {
        display: flex;
        align-items: flex-start;
        gap: 30px;
    }
    
    .left-block {
        width: 60%;
    }
    
    .right-block {
        width: 30%;
        text-align: center;
    }
    
    .right-block img {
        width: 100%;
        border-radius: 8px;
    }

    .btn {
        display: block;
        margin: 20px auto 0 auto;
        padding: 12px 25px;
        background-color: #3a78c2;
        color: white;
        border-radius: 6px;
        text-decoration: none;
        font-size: 16px;
        transition: 0.3s;
        width: fit-content;
    }

    .btn:hover {
        background-color: #2e5f96;
    }

    /* ----------- RESPONSIVE ----------- */
    @media (max-width: 760px) {
        .content-wrapper {
            flex-direction: column;
        }

        .left-block, .right-block {
            width: 100%;
        }
    }
</style>

</head>
<body>

<!-- HEADER -->
<%@ include file="header.jsp" %>

<!-- CONTAINER -->
<div class="container">
    <h1>Guide</h1>

    <div class="content-wrapper">

        <!-- TEXTE A GAUCHE -->
        <div class="left-block">
            <p>Tout ce que vous devez savoir sur la gestion bancaire en tant qu'étudiant étranger en France.</p>

            <h2>Sommaire</h2>
            <ul>
                <li>Pourquoi une banque est indispensable.</li>
                <li>Banques recommandées.</li>
                <li>Comment ouvrir un compte.</li>
                <li>Conseils pour gérer son compte.</li>
            </ul>
        </div>

        <!-- IMAGE + BOUTON A DROITE -->
        <div class="right-block">
            <img src="images/guide.jpg" alt="Guide bancaire">
            <a href="lireguide.jsp" class="btn">Lire le guide</a>
        </div>

    </div>
</div>

</body>
</html>

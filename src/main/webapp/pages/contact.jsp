<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<meta charset="UTF-8">
<title>Contacts - Guide Bancaire</title>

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
        width: 36px;
        height: 36px;
        border-radius: 8px;
        color: white;
        font-weight: bold;
        font-size: 16px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .brand-title {
        font-size: 18px;
        font-weight: bold;
    }

    .brand-sub {
        font-size: 12px;
        opacity: 0.9;
    }

    nav a {
        color: white;
        margin-left: 15px;
        font-size: 14px;
    }

    nav a:hover {
        text-decoration: underline;
    }

    /* ----------- CONTAINER ----------- */
    .container {
        width: 90%;
        max-width: 900px;
        margin: 40px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    }

    h1 {
        text-align: center;
        color: #1d2f44;
        margin-bottom: 25px;
    }

    /* ----------- FORMULAIRE ----------- */
    form {
        display: flex;
        flex-direction: column;
        gap: 15px;
        margin-bottom: 40px;
    }

    label {
        font-weight: bold;
        margin-bottom: 5px;
    }

    input[type="text"],
    input[type="email"],
    textarea {
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #c7d2e1;
        font-size: 14px;
        width: 100%;
        box-sizing: border-box;
    }

    textarea {
        resize: vertical;
        min-height: 120px;
    }

    .btn-submit {
        padding: 12px 25px;
        background-color: #3a78c2;
        color: white;
        border-radius: 6px;
        font-size: 16px;
        border: none;
        cursor: pointer;
        width: fit-content;
    }

    .btn-submit:hover {
        background-color: #2e5f96;
    }

    /* ----------- CARTES CONTACT ----------- */
    .contact-cards {
        display: flex;
        justify-content: space-between;
        gap: 20px;
        flex-wrap: wrap;
    }

    .contact-card {
        background: #f5f9ff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 3px 8px rgba(0,0,0,0.1);
        flex: 1 1 28%;
        text-align: center;
    }

    .contact-card h3 {
        margin-top: 0;
        margin-bottom: 10px;
        font-size: 18px;
        color: #1d2f44;
    }

    .contact-card p {
        margin: 0;
        color: #2a3b4f;
        font-size: 14px;
        line-height: 1.4;
    }

    /* ----------- FOOTER ----------- */
    footer {
        margin-top: 40px;
        text-align: center;
        padding: 20px 0;
        color: #1d2f44;
        opacity: 0.7;
    }

    /* ----------- RESPONSIVE ----------- */
    @media (max-width: 760px) {
        .container {
            width: 95%;
            padding: 20px;
        }

        nav a {
            font-size: 12px;
            margin-left: 10px;
        }

        .contact-cards {
            flex-direction: column;
        }

        .contact-card {
            flex: 1 1 100%;
        }
    }
</style>
</head>

<body>

<!-- HEADER -->
<%@ include file="header.jsp" %>
<!-- CONTAINER -->
<div class="container">
    <h1>Contactez-nous</h1>

  <form action="envoyercontact.jsp" method="post">
    <div>
        <label for="nom">Nom complet:</label>
        <input type="text" id="nom_complet" name="nom_complet">
    </div>

    <div>
        <label for="email">Email :</label>
        <input type="email" id="email" name="email" required>
    </div>

    <div>
        <label for="objet">Objet :</label>
        <input type="text" id="objet" name="objet" required>
    </div>

    <div>
        <label for="message">Message :</label>
        <textarea id="message" name="message" required></textarea>
    </div>

   <button type="submit" class="btn-submit">Envoyer</button>
</form>

    <!-- CARTES CONTACT -->
    <div class="contact-cards">
        <div class="contact-card">
            <h3>Téléphone</h3>
            <p>+33 1 44 01 86 70</p>
        </div>

        <div class="contact-card">
            <h3>Email</h3>
            <p>contact@guidebancaire.fr</p>
        </div>

        <div class="contact-card">
            <h3>Adresse</h3>
            <p>6 imp Deux Cousins, 75017 Paris, France</p>
        </div>
    </div>
</div>

<!-- FOOTER -->
<footer>
    MENTIONS LÉGALES-POLITIQUE DE CONFIDENTIALITÉ
</footer>

</body>
</html>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <meta charset="UTF-8">
    <title>Connexion</title>
</head>

<style>
/* ton CSS */
body {
    font-family: Arial, sans-serif;
    background: #e3eef7;
    margin: 0;
    padding: 0;
}
h1, h2 {
    text-align: center;
    color: #333;
}
form {
    background: white;
    width: 390px;
    margin: 30px auto;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}
input {
    width: 90%;
    padding: 10px;
    margin-top: 5px;
    border-radius: 5px;
    border: 1px solid #ccc;
}
button {
    width: 100%;
    padding: 10px;
    background: #5c80bc;
    color: white;
    border: none;
    border-radius: 5px;
}
button:hover {
    background: #3d5a80;
}
</style>

<body>

<h1>Bienvenue sur notre site </h1>

<%
    // Récupérer les valeurs envoyées par le formulaire
    String nom = request.getParameter("nom");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if (nom != null && email != null && password != null) {

        try {
            // Connexion MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost",   // ← Mets ici le nom de ta base
                "root",                                  // ← ton utilisateur MySQL
                ""                                       // ← ton mot de passe MySQL
            );

            // Préparation de l'insertion
            String sql = "INSERT INTO utilisateurs (nom, email, password) VALUES (?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);

            pst.setString(1, nom);
            pst.setString(2, email);
            pst.setString(3, password);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                // Redirection si l'insertion réussit
                response.sendRedirect("accueil.jsp");
                return;
            } else {
                out.println("<p style='color:red; text-align:center;'>Erreur lors de l'insertion.</p>");
            }

            pst.close();
            con.close();

        } catch (Exception e) {
            out.println("<p style='color:red; text-align:center;'>Erreur : " + e.getMessage() + "</p>");
        }
    }
%>

<h2>Connexion</h2>

<form action="accueil.jsp" method="post">
    Nom :<br>
    <input type="text" name="nom" required><br><br>

    Email :<br>
    <input type="email" name="email" required><br><br>

    Mot de passe :<br>
    <input type="password" name="password" required><br><br>

    <button type="submit">Se connecter</button>
</form>

</body>
</html>

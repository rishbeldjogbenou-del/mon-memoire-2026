<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Récupérer les données du formulaire
   String nom = request.getParameter("nom_complet"); // correspond à nom_complet
    String email = request.getParameter("email");
    String objet = request.getParameter("objet");
    String message = request.getParameter("message");

    // Connexion MySQL
    String url = "jdbc:mysql://localhost:3306/guide_bancaire?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String pass = "";

    Connection con = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);

        // Requête SQL : nom_complet au lieu de nom
        String sql = "INSERT INTO MESSAGE (id_user, nom_complet, email, objet, message) VALUES (?, ?, ?, ?, ?)";
        ps = con.prepareStatement(sql);

        ps.setNull(1, java.sql.Types.INTEGER); // id_user = NULL
        ps.setString(2, nom);                  // nom_complet
        ps.setString(3, email);
        ps.setString(4, objet);
        ps.setString(5, message);

        ps.executeUpdate();
%>

<div style="text-align:center; margin-top:40px; font-family:Arial;">
    <h2>Votre message a été envoyé avec succès 😊</h2>
    <a href="contact.jsp">Retour</a>
</div>

<%
    } catch (Exception e) {
        out.println("<p style='color:red;'>Erreur : " + e.getMessage() + "</p>");
    } finally {
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>

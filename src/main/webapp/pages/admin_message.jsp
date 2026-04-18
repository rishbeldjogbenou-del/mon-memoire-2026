<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
    <title>Admin - Messages</title>
    <style>
        table { width: 90%; margin: 20px auto; border-collapse: collapse; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .non-lu { color: red; font-weight: bold; }
        .lu { color: green; font-weight: bold; }
        a.btn { padding: 5px 10px; background: #3a78c2; color: white; border-radius: 5px; text-decoration: none; }
    </style>
</head>
<body>
<h2 style="text-align:center;">Messages des utilisateurs</h2>

<%
    String url = "jdbc:mysql://localhost:3306/guide_bancaire?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String pass = "";

    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);
        stmt = con.createStatement();

        // Changer le statut si demandé
        String idToUpdate = request.getParameter("id_message");
        if(idToUpdate != null) {
            PreparedStatement psUpdate = con.prepareStatement(
                "UPDATE MESSAGE SET statut='lu' WHERE id_message=?"
            );
            psUpdate.setInt(1, Integer.parseInt(idToUpdate));
            psUpdate.executeUpdate();
            psUpdate.close();
        }

        // Récupérer tous les messages
        rs = stmt.executeQuery("SELECT * FROM MESSAGE ORDER BY date_message DESC");
%>

<table>
    <tr>
        <th>ID</th>
        <th>Nom complet</th>
        <th>Email</th>
        <th>Objet</th>
        <th>Message</th>
        <th>Date</th>
        <th>Statut</th>
        <th>Action</th>
    </tr>

<%
        while(rs.next()) {
            String statut = rs.getString("statut");
%>
    <tr>
        <td><%= rs.getInt("id_message") %></td>
        <td><%= rs.getString("nom_complet") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("objet") %></td>
        <td><%= rs.getString("message") %></td>
        <td><%= rs.getTimestamp("date_message") %></td>
        <td class="<%= statut.equals("non lu") ? "non-lu" : "lu" %>"><%= statut %></td>
        <td>
            <% if(statut.equals("non lu")) { %>
                <a class="btn" href="admin_message.jsp?id_message=<%= rs.getInt("id_message") %>">Marquer comme lu</a>
            <% } else { %>
                -
            <% } %>
        </td>
    </tr>
<%
        }

    } catch(Exception e) {
        out.println("<p style='color:red;'>Erreur : " + e.getMessage() + "</p>");
    } finally {
        if(rs != null) rs.close();
        if(stmt != null) stmt.close();
        if(con != null) con.close();
    }
%>
</table>
</body>
</html>

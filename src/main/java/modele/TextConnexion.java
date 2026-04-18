package modele;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class TextConnexion {
    public static void main(String[] args) {
        try {
            // 1️⃣ Tester le chargement du driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver MySQL chargé !");

            // 2️⃣ Tester la connexion
            String url = "jdbc:mysql://localhost:3306/guide_bancaire?useSSL=false&serverTimezone=UTC";
            String user = "root";
            String password = ""; // ou ton mot de passe
            Connection con = DriverManager.getConnection(url, user, password);

            System.out.println("Connexion réussie : " + con);

            con.close();
        } catch (ClassNotFoundException e) {
            System.out.println("Driver MySQL introuvable !");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Impossible de se connecter à la base !");
            e.printStackTrace();
        }
    }
}

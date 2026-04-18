package controleur;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ContactBanque")
public class ContactBanque extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Utilisateur u = (session != null) ? (Utilisateur) session.getAttribute("utilisateur") : null;

        String idBanqueStr = request.getParameter("id_banque");
        String nom         = request.getParameter("nom");
        String email       = request.getParameter("email");
        String sujet       = request.getParameter("sujet");
        String message     = request.getParameter("message");
        String ctx         = request.getContextPath();

        // Validation basique
        if (idBanqueStr == null || message == null || message.trim().isEmpty()
                || email == null || email.trim().isEmpty()) {
            response.sendRedirect(ctx + "/pages/detail.jsp?id=" + idBanqueStr + "&contact=erreur");
            return;
        }

        // Si connecté, on pré-remplit depuis la session
        if (u != null) {
            nom   = u.getNom();
            email = u.getEmail();
        }

        // Ici on simule l'envoi (pas de serveur mail en dev)
        // En production : ajouter JavaMail ou une table "messages" en BDD
        System.out.println("=== NOUVEAU MESSAGE CONTACT ===");
        System.out.println("Banque ID : " + idBanqueStr);
        System.out.println("De        : " + nom + " <" + email + ">");
        System.out.println("Sujet     : " + sujet);
        System.out.println("Message   : " + message);
        System.out.println("================================");

        // Redirection avec confirmation
        response.sendRedirect(ctx + "/pages/detail.jsp?id=" + idBanqueStr + "&contact=ok");
    }
}

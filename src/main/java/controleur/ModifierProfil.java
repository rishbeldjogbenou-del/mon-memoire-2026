package controleur;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ModifierProfil")
public class ModifierProfil extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        Utilisateur u = (Utilisateur) session.getAttribute("utilisateur");

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/pages/connexion.jsp");
            return;
        }

        String nom = request.getParameter("nom");

        if (nom == null || nom.trim().isEmpty()) {
            session.setAttribute("erreurProfil", "Le nom ne peut pas être vide.");
        } else {
            boolean ok = Controleur.modifierNom(u.getId(), nom.trim());
            if (ok) {
                u.setNom(nom.trim());
                session.setAttribute("utilisateur", u);
                session.setAttribute("succesProfil", "Profil mis à jour avec succès.");
            } else {
                session.setAttribute("erreurProfil", "Erreur lors de la mise à jour.");
            }
        }

        response.sendRedirect(request.getContextPath() + "/pages/profil.jsp");
    }
}
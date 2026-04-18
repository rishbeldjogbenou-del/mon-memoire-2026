package controleur;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ModifierMotDePasse")
public class ModifierMotDePasse extends HttpServlet {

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

        String ancienMdp  = request.getParameter("ancien_mdp");
        String nouveauMdp = request.getParameter("nouveau_mdp");
        String confirmer  = request.getParameter("confirmer_mdp");

        if (ancienMdp == null || nouveauMdp == null || confirmer == null ||
            ancienMdp.isEmpty() || nouveauMdp.isEmpty() || confirmer.isEmpty()) {
            session.setAttribute("erreurProfil", "Veuillez remplir tous les champs.");

        } else if (nouveauMdp.length() < 6) {
            session.setAttribute("erreurProfil", "Le nouveau mot de passe doit contenir au moins 6 caractères.");

        } else if (!nouveauMdp.equals(confirmer)) {
            session.setAttribute("erreurProfil", "Les mots de passe ne correspondent pas.");

        } else {
            boolean ok = Controleur.modifierMotDePasse(u.getId(), ancienMdp, nouveauMdp);
            if (ok) {
                session.setAttribute("succesProfil", "Mot de passe modifié avec succès.");
            } else {
                session.setAttribute("erreurProfil", "Mot de passe actuel incorrect.");
            }
        }

        response.sendRedirect(request.getContextPath() + "/pages/profil.jsp");
    }
}
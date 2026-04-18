package controleur;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/GererFavori")
public class GererFavori extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Utilisateur u = (session != null) ? (Utilisateur) session.getAttribute("utilisateur") : null;

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/pages/connexion.jsp");
            return;
        }

        String action  = request.getParameter("action");
        String idParam = request.getParameter("id");
        String retour  = request.getParameter("retour");

        if (idParam != null && action != null) {
            try {
                int idBanque = Integer.parseInt(idParam);
                if ("ajouter".equals(action)) {
                    Controleur.ajouterFavori(u.getId(), idBanque);
                } else if ("supprimer".equals(action)) {
                    Controleur.supprimerFavori(u.getId(), idBanque);
                }
            } catch (NumberFormatException e) {}
        }

        if ("profil".equals(retour)) {
            response.sendRedirect(request.getContextPath() + "/pages/profil.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/pages/detail.jsp?id=" + idParam);
        }
    }
}
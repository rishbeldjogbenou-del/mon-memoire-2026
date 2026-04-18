package controleur;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SoumettreAvis")
public class SoumettreAvis extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        Utilisateur u = (session != null) ? (Utilisateur) session.getAttribute("utilisateur") : null;

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/pages/connexion.jsp");
            return;
        }

        String idParam     = request.getParameter("id_banque");
        String noteParam   = request.getParameter("note");
        String commentaire = request.getParameter("commentaire");

        if (idParam != null && noteParam != null) {
            try {
                int idBanque = Integer.parseInt(idParam);
                int note     = Integer.parseInt(noteParam);
                if (note >= 1 && note <= 5 && commentaire != null && !commentaire.trim().isEmpty()) {
                    Controleur.ajouterAvis(u.getId(), idBanque, note, commentaire.trim());
                } else {
                    session.setAttribute("erreurAvis", "Veuillez choisir une note et écrire un commentaire.");
                }
                response.sendRedirect(request.getContextPath() + "/pages/detail.jsp?id=" + idBanque);
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/pages/comparateur.jsp");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/pages/comparateur.jsp");
        }
    }
}
package controleur;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminAction")
public class AdminAction extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Utilisateur u = (session != null) ? (Utilisateur) session.getAttribute("utilisateur") : null;

        if (u == null || !u.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/pages/accueil.jsp");
            return;
        }

        String action  = request.getParameter("action");
        String idParam = request.getParameter("id");

        if (action != null && idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                if ("supprimerBanque".equals(action)) {
                    Controleur.supprimerBanque(id);
                } else if ("supprimerUser".equals(action)) {
                    Controleur.supprimerUtilisateur(id);
                } else if ("supprimerAvis".equals(action)) {
                    Controleur.supprimerAvis(id);
                }
            } catch (NumberFormatException e) {}
        }

        response.sendRedirect(request.getContextPath() + "/pages/admin.jsp");
    }
}

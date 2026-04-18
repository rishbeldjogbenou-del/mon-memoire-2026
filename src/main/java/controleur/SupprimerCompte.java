package controleur;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SupprimerCompte")
public class SupprimerCompte extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            Utilisateur u = (Utilisateur) session.getAttribute("utilisateur");
            if (u != null) {
                Controleur.supprimerCompte(u.getId());
            }
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/pages/inscription.jsp");
    }
}
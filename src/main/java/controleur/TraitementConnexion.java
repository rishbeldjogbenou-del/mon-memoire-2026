package controleur;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/TraitementConnexion")
public class TraitementConnexion extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        String email      = request.getParameter("email");
        String motDePasse = request.getParameter("mot_de_passe");

        if (email == null || motDePasse == null || email.isEmpty() || motDePasse.isEmpty()) {
            session.setAttribute("erreurConnexion", "Veuillez remplir tous les champs.");
            response.sendRedirect(request.getContextPath() + "/pages/connexion.jsp");
            return;
        }

        Utilisateur u = Controleur.connecterUtilisateur(email, motDePasse);
        if (u != null) {
            session.setAttribute("utilisateur", u);
            String redirect = (String) session.getAttribute("redirectApresConnexion");
            session.removeAttribute("redirectApresConnexion");
            if (redirect != null && !redirect.isEmpty()) {
                response.sendRedirect(redirect);
            } else {
                response.sendRedirect(request.getContextPath() + "/pages/accueil.jsp");
            }
        } else {
            session.setAttribute("erreurConnexion", "Email ou mot de passe incorrect.");
            response.sendRedirect(request.getContextPath() + "/pages/connexion.jsp");
        }
    }
}
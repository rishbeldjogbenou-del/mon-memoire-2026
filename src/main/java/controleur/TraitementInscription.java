package controleur;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/TraitementInscription")
public class TraitementInscription extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        String nom          = request.getParameter("nom");
        String email        = request.getParameter("email");
        String motDePasse   = request.getParameter("mot_de_passe");
        String confirmerMdp = request.getParameter("confirmer_mdp");
        String ctx = request.getContextPath();

        if (nom == null || email == null || motDePasse == null || confirmerMdp == null
                || nom.isEmpty() || email.isEmpty() || motDePasse.isEmpty() || confirmerMdp.isEmpty()) {
            session.setAttribute("erreurInscription", "Veuillez remplir tous les champs.");
            response.sendRedirect(ctx + "/pages/inscription.jsp");
            return;
        }

        if (motDePasse.length() < 6) {
            session.setAttribute("erreurInscription", "Le mot de passe doit contenir au moins 6 caracteres.");
            response.sendRedirect(ctx + "/pages/inscription.jsp");
            return;
        }

        if (!motDePasse.equals(confirmerMdp)) {
            session.setAttribute("erreurInscription", "Les mots de passe ne correspondent pas.");
            response.sendRedirect(ctx + "/pages/inscription.jsp");
            return;
        }

        if (Controleur.emailDejaUtilise(email)) {
            session.setAttribute("erreurInscription", "Cet email est deja associe a un compte.");
            response.sendRedirect(ctx + "/pages/inscription.jsp");
            return;
        }

        boolean succes = Controleur.inscrireUtilisateur(nom, email, motDePasse);
        if (succes) {
            session.setAttribute("succesInscription", "Compte cree avec succes ! Vous pouvez maintenant vous connecter.");
            response.sendRedirect(ctx + "/pages/connexion.jsp");
        } else {
            session.setAttribute("erreurInscription", "Une erreur est survenue. Veuillez reessayer.");
            response.sendRedirect(ctx + "/pages/inscription.jsp");
        }
    }
}
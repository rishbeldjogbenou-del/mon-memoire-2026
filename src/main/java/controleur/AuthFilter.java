package controleur;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        String uri = req.getRequestURI();
        String ctx = req.getContextPath();

        boolean connecte = (session != null && session.getAttribute("utilisateur") != null);

        boolean estProtegee =
        	    uri.contains("/profil.jsp")         ||
        	    uri.contains("/admin.jsp")          ||
        	    uri.contains("/ModifierProfil")     ||
        	    uri.contains("/ModifierMotDePasse") ||
        	    uri.contains("/SupprimerCompte")    ||
        	    uri.contains("/AdminAction")        ||
        	    uri.contains("/SoumettreAvis")      ||
        	    uri.contains("/GererFavori")        ||
        	    uri.contains("/ContactBanque")      ||  // ← ajouter||
        	    uri.contains("/ViderHistorique")    || // ← ajouter
        	    uri.contains("/Deconnexion");

        if (estProtegee && !connecte) {
            session = req.getSession(true);
            session.setAttribute("redirectApresConnexion", uri);
            resp.sendRedirect(ctx + "/pages/connexion.jsp");
            return;
        }

        boolean estPageAuth =
            uri.contains("/connexion.jsp") ||
            uri.contains("/inscription.jsp");

        if (estPageAuth && connecte) {
            resp.sendRedirect(ctx + "/pages/accueil.jsp");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
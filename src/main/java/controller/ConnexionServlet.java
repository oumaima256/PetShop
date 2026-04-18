package controller;

import model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ConnexionServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/connexion.jsp")
           .forward(req, res);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String nom     = req.getParameter("nom");
        String contact = req.getParameter("contact");
        Role   role    = Role.valueOf(req.getParameter("role"));

        // Réutiliser le compte si même nom + même rôle
        Utilisateur u = GestionnaireDonnees.trouverParNomEtRole(nom, role);
        if (u == null) {
            u = new Utilisateur(nom, contact, role);
            GestionnaireDonnees.ajouterUtilisateur(u);
        }
        req.getSession().setAttribute("utilisateurConnecte", u);
        res.sendRedirect(req.getContextPath() + "/animaux");
    }
}
package controller;

import model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AnimalServlet extends HttpServlet {

    // GET : afficher le tableau de bord selon le rôle
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Utilisateur connecte = (Utilisateur)
            req.getSession().getAttribute("utilisateurConnecte");
        if (connecte == null) {
            res.sendRedirect(req.getContextPath() + "/connexion");
            return;
        }

        if (connecte.getRole() == Role.VENDEUR) {
            req.setAttribute("animaux",
                GestionnaireDonnees.getAnimauxParVendeur(connecte.getId()));
        } else {
            req.setAttribute("vendeurs", GestionnaireDonnees.getVendeurs());
            req.setAttribute("animaux",  GestionnaireDonnees.getAnimaux());
        }
        req.getRequestDispatcher("/WEB-INF/views/tableau-bord.jsp")
           .forward(req, res);
    }

    // POST : vendeur ajoute un animal
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Utilisateur connecte = (Utilisateur)
            req.getSession().getAttribute("utilisateurConnecte");

        String nom  = req.getParameter("nom");
        String type = req.getParameter("type");
        double prix = Double.parseDouble(req.getParameter("prix"));

        GestionnaireDonnees.ajouterAnimal(
            new Animal(nom, type, prix, connecte.getId())
        );
        res.sendRedirect(req.getContextPath() + "/animaux");
    }
}
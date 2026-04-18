package controller;

import model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AchatServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Utilisateur connecte = (Utilisateur)
            req.getSession().getAttribute("utilisateurConnecte");
        if (connecte == null) {
            res.sendRedirect(req.getContextPath() + "/connexion");
            return;
        }
        int idAnimal = Integer.parseInt(req.getParameter("idAnimal"));
        GestionnaireDonnees.acheterAnimal(idAnimal, connecte.getId());
        res.sendRedirect(req.getContextPath() + "/animaux");
    }
}
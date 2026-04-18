package controller;

import model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class SupprimerServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        GestionnaireDonnees.supprimerAnimal(id);
        res.sendRedirect(req.getContextPath() + "/animaux");
    }
}
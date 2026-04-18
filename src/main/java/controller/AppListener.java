package controller;

import model.GestionnaireDonnees;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class AppListener implements ServletContextListener {

    public void contextInitialized(ServletContextEvent sce) {
        // Appelé au démarrage de Tomcat : charge les données du fichier
        String chemin = sce.getServletContext()
                           .getRealPath("/WEB-INF/petshop.ser");
        GestionnaireDonnees.charger(chemin);
    }

    public void contextDestroyed(ServletContextEvent sce) {
        // Appelé à l'arrêt : déjà sauvegardé après chaque opération
    }
}
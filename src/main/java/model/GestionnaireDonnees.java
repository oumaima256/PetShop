package model;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class GestionnaireDonnees {

    private static List<Utilisateur> utilisateurs = new ArrayList<>();
    private static List<Animal>      animaux      = new ArrayList<>();
    private static String            cheminFichier;

    // ── Utilisateurs ──────────────────────────────────────────────────
    public static void ajouterUtilisateur(Utilisateur u) {
        utilisateurs.add(u);
        sauvegarder();
    }
    public static List<Utilisateur> getUtilisateurs() { return utilisateurs; }
    public static Utilisateur trouverParNomEtRole(String nom, Role role) {
        for (Utilisateur u : utilisateurs)
            if (u.getNom().equalsIgnoreCase(nom) && u.getRole() == role)
                return u;
        return null;
    }
    public static List<Utilisateur> getVendeurs() {
        List<Utilisateur> v = new ArrayList<>();
        for (Utilisateur u : utilisateurs)
            if (u.getRole() == Role.VENDEUR) v.add(u);
        return v;
    }

    // ── Animaux ───────────────────────────────────────────────────────
    public static void ajouterAnimal(Animal a) {
        animaux.add(a);
        sauvegarder();
    }
    public static List<Animal> getAnimaux() { return animaux; }
    public static List<Animal> getAnimauxParVendeur(int idVendeur) {
        List<Animal> result = new ArrayList<>();
        for (Animal a : animaux)
            if (a.getIdVendeur() == idVendeur) result.add(a);
        return result;
    }
    public static void supprimerAnimal(int id) {
        animaux.removeIf(a -> a.getId() == id);
        sauvegarder();
    }
    public static void acheterAnimal(int idAnimal, int idAcheteur) {
        for (Animal a : animaux) {
            if (a.getId() == idAnimal) {
                a.setAchete(true);
                a.setIdAcheteur(idAcheteur);
                break;
            }
        }
        sauvegarder();
    }

    // ── Persistance ───────────────────────────────────────────────────
    public static void sauvegarder() {
        if (cheminFichier == null) return;
        try (ObjectOutputStream oos = new ObjectOutputStream(
                new FileOutputStream(cheminFichier))) {
            oos.writeObject(utilisateurs);
            oos.writeObject(animaux);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @SuppressWarnings("unchecked")
    public static void charger(String chemin) {
        cheminFichier = chemin;
        File f = new File(chemin);
        if (!f.exists()) return;
        try (ObjectInputStream ois = new ObjectInputStream(
                new FileInputStream(chemin))) {
            utilisateurs = (List<Utilisateur>) ois.readObject();
            animaux      = (List<Animal>)      ois.readObject();

            // Recalculer les compteurs pour éviter les doublons d'ID
            int maxUser = 0;
            for (Utilisateur u : utilisateurs)
                if (u.getId() > maxUser) maxUser = u.getId();
            Utilisateur.setCompteur(maxUser + 1);

            int maxAnimal = 0;
            for (Animal a : animaux)
                if (a.getId() > maxAnimal) maxAnimal = a.getId();
            Animal.setCompteur(maxAnimal + 1);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
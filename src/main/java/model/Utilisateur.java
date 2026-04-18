package model;

import java.io.Serializable;

public class Utilisateur implements Serializable {
    private static final long serialVersionUID = 1L;
    private static int compteur = 1;
    private int id;
    private String nom;
    private String contact;
    private Role role;

    // ── Constructeur no-arg (Bean) ────────────────────────────────────
    public Utilisateur() {
        this.id = compteur++;
    }

    // ── Constructeur existant (utilisé par ConnexionServlet) ──────────
    public Utilisateur(String nom, String contact, Role role) {
        this.id      = compteur++;
        this.nom     = nom;
        this.contact = contact;
        this.role    = role;
    }

    // ── Getters existants ─────────────────────────────────────────────
    public int    getId()      { return id; }
    public String getNom()     { return nom; }
    public String getContact() { return contact; }
    public Role   getRole()    { return role; }

    // ── Setters ajoutés (Bean) ────────────────────────────────────────
    public void setNom(String nom)         { this.nom = nom; }
    public void setContact(String contact) { this.contact = contact; }
    public void setRole(Role role)         { this.role = role; }

    // ── Utilisé par GestionnaireDonnees.charger() ─────────────────────
    public static void setCompteur(int val) { compteur = val; }
}
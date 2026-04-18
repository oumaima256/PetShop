package model;

import java.io.Serializable;

public class Animal implements Serializable {
    private static final long serialVersionUID = 1L;
    private static int compteur = 1;
    private int id;
    private String nom;
    private String type;
    private double prix;
    private int idVendeur;
    private boolean achete;
    private int idAcheteur;

    // ── Constructeur no-arg (Bean) ────────────────────────────────────
    public Animal() {
        this.id = compteur++;
    }

    // ── Constructeur existant (utilisé par AnimalServlet) ─────────────
    public Animal(String nom, String type, double prix, int idVendeur) {
        this.id         = compteur++;
        this.nom        = nom;
        this.type       = type;
        this.prix       = prix;
        this.idVendeur  = idVendeur;
        this.achete     = false;
        this.idAcheteur = 0;
    }

    // ── Getters existants ─────────────────────────────────────────────
    public int     getId()         { return id; }
    public String  getNom()        { return nom; }
    public String  getType()       { return type; }
    public double  getPrix()       { return prix; }
    public int     getIdVendeur()  { return idVendeur; }
    public boolean isAchete()      { return achete; }
    public int     getIdAcheteur() { return idAcheteur; }

    // ── Setters existants ─────────────────────────────────────────────
    public void setAchete(boolean achete)     { this.achete = achete; }
    public void setIdAcheteur(int idAcheteur) { this.idAcheteur = idAcheteur; }

    // ── Setters ajoutés (Bean) ────────────────────────────────────────
    public void setNom(String nom)        { this.nom = nom; }
    public void setType(String type)      { this.type = type; }
    public void setPrix(double prix)      { this.prix = prix; }
    public void setIdVendeur(int id)      { this.idVendeur = id; }

    // ── Utilisé par GestionnaireDonnees.charger() ─────────────────────
    public static void setCompteur(int val) { compteur = val; }
}
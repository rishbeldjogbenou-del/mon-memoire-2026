package controleur;

public class Banque {

    private int id_banque;
    private String nom;
    private String url;
    private String adresse;
    private String presentation;
    private String services;
    private String avantages;
    private String inconvenients;
    private String lien;
    private String categorie;

    // -------- Constructeur complet (10 paramètres) --------
    public Banque(int id_banque, String nom, String url, String adresse,
                  String presentation, String services, String avantages,
                  String inconvenients, String lien, String categorie) {
        this.id_banque    = id_banque;
        this.nom          = nom;
        this.url          = url;
        this.adresse      = adresse;
        this.presentation = presentation;
        this.services     = services;
        this.avantages    = avantages;
        this.inconvenients = inconvenients;
        this.lien         = lien;
        this.categorie    = categorie;
    }

    // -------- Getters --------
    public int    getId()            { return id_banque; }
    public String getNom()           { return nom; }
    public String getUrl()           { return url; }
    public String getAdresse()       { return adresse; }
    public String getPresentation()  { return presentation; }
    public String getService()       { return services; }   // nom utilisé dans Modele.java
    public String getServices()      { return services; }
    public String getAvantages()     { return avantages; }
    public String getInconvenients() { return inconvenients; }
    public String getLien()          { return lien; }
    public String getCategorie()     { return categorie; }
    public String getDescription()   { return presentation; } // alias pour detail.jsp

    // -------- Setters --------
    public void setId(int id)                  { this.id_banque = id; }
    public void setNom(String nom)             { this.nom = nom; }
    public void setUrl(String url)             { this.url = url; }
    public void setAdresse(String adresse)     { this.adresse = adresse; }
    public void setPresentation(String p)      { this.presentation = p; }
    public void setServices(String s)          { this.services = s; }
    public void setAvantages(String a)         { this.avantages = a; }
    public void setInconvenients(String i)     { this.inconvenients = i; }
    public void setLien(String lien)           { this.lien = lien; }
    public void setCategorie(String categorie) { this.categorie = categorie; }
}
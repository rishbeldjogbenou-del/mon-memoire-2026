package controleur;
import java.util.ArrayList;
import modele.Modele;

public class Controleur {

    public static void insertBanque(Banque uneBanque) {
        Modele.insertBanque(uneBanque);
    }

    public static ArrayList<Banque> selectBanques() {
        return Modele.selectBanques();
    }

    public static ArrayList<Banque> selectLikeBanques(String filtre) {
        return Modele.selectLikeBanques(filtre);
    }

    public static ArrayList<Banque> selectBanquesByCategorie(String categorie) {
        return Modele.selectBanquesByCategorie(categorie);
    }

    public static Banque selectBanqueById(int id) {
        return Modele.selectBanqueById(id);
    }

    public static Utilisateur connecterUtilisateur(String email, String motDePasse) {
        return Modele.connecterUtilisateur(email, motDePasse);
    }

    public static boolean inscrireUtilisateur(String nom, String email, String motDePasse) {
        return Modele.inscrireUtilisateur(nom, email, motDePasse);
    }

    public static boolean emailDejaUtilise(String email) {
        return Modele.emailDejaUtilise(email);
    }

    public static boolean modifierNom(int id, String nouveauNom) {
        return Modele.modifierNom(id, nouveauNom);
    }

    public static boolean modifierMotDePasse(int id, String ancienMdp, String nouveauMdp) {
        return Modele.modifierMotDePasse(id, ancienMdp, nouveauMdp);
    }

    public static boolean supprimerCompte(int id) {
        return Modele.supprimerCompte(id);
    }
    public static boolean ajouterFavori(int idUser, int idBanque) {
        return Modele.ajouterFavori(idUser, idBanque);
    }

    public static boolean supprimerFavori(int idUser, int idBanque) {
        return Modele.supprimerFavori(idUser, idBanque);
    }

    public static boolean estFavori(int idUser, int idBanque) {
        return Modele.estFavori(idUser, idBanque);
    }

    public static ArrayList<Banque> getFavoris(int idUser) {
        return Modele.getFavoris(idUser);
    }
    public static boolean ajouterAvis(int idUser, int idBanque, int note, String commentaire) {
        return Modele.ajouterAvis(idUser, idBanque, note, commentaire);
    }

    public static double getNoteMoyenne(int idBanque) {
        return Modele.getNoteMoyenne(idBanque);
    }

    public static boolean aDejaAvis(int idUser, int idBanque) {
        return Modele.aDejaAvis(idUser, idBanque);
    }

    public static ArrayList<String[]> getAvisComplets(int idBanque) {
        return Modele.getAvisComplets(idBanque);
    }
    public static ArrayList<Utilisateur> getAllUtilisateurs() {
        return Modele.getAllUtilisateurs();
    }

    public static boolean supprimerBanque(int id) {
        return Modele.supprimerBanque(id);
    }

    public static int getNbAvis() {
        return Modele.getNbAvis();
    }

    public static int getNbFavoris() {
        return Modele.getNbFavoris();
    }

    public static boolean supprimerUtilisateur(int id) {
        return Modele.supprimerUtilisateur(id);
    }

    public static ArrayList<String[]> getTousLesAvis() {
        return Modele.getTousLesAvis();
    }

    public static boolean supprimerAvis(int idAvis) {
        return Modele.supprimerAvis(idAvis);
    }
    public static void ajouterHistorique(int idUser, int idBanque) {
        Modele.ajouterHistorique(idUser, idBanque);
    }

    public static ArrayList<String[]> getHistorique(int idUser) {
        return Modele.getHistorique(idUser);
    }

    public static void viderHistorique(int idUser) {
        Modele.viderHistorique(idUser);
    }

}
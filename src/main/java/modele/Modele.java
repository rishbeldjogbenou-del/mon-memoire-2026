package modele;

import java.sql.*;
import java.security.MessageDigest;
import java.util.ArrayList;
import controleur.Banque;
import controleur.Utilisateur;

public class Modele {
    private static BDD uneBdd = new BDD("localhost", "guide_bancaire", "root", "");

    // ============================================================
    // METHODE UTILITAIRE - Hashage SHA-256
    // ============================================================
    private static String hasherMotDePasse(String motDePasse) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(motDePasse.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            e.printStackTrace();
            return motDePasse;
        }
    }

    // ============================================================
    // BANQUES
    // ============================================================
    public static void insertBanque(Banque uneBanque) {
        String req = "INSERT INTO banque VALUES (null, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(req);
            ps.setString(1, uneBanque.getNom());
            ps.setString(2, uneBanque.getAdresse());
            ps.setString(3, uneBanque.getUrl());
            ps.setString(4, uneBanque.getPresentation());
            ps.setString(5, uneBanque.getService());
            ps.setString(6, uneBanque.getAvantages());
            ps.setString(7, uneBanque.getInconvenients());
            ps.setString(8, uneBanque.getLien());
            ps.setString(9, uneBanque.getCategorie());
            ps.executeUpdate();
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + req);
            exp.printStackTrace();
        }
    }

    public static ArrayList<Banque> selectBanques() {
        String requete = "SELECT * FROM banque";
        ArrayList<Banque> lesBanques = new ArrayList<>();
        try {
            uneBdd.seConnecter();
            Statement st = uneBdd.getConnexion().createStatement();
            ResultSet rs = st.executeQuery(requete);
            while (rs.next()) {
                Banque b = new Banque(
                    rs.getInt("id_banque"),
                    rs.getString("nom"),
                    rs.getString("url"),
                    rs.getString("adresse"),
                    rs.getString("presentation"),
                    rs.getString("services"),
                    rs.getString("avantages"),
                    rs.getString("inconvenients"),
                    rs.getString("lien"),
                    rs.getString("categorie")
                );
                lesBanques.add(b);
            }
            st.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return lesBanques;
    }

    public static ArrayList<Banque> selectLikeBanques(String filtre) {
        String requete = "SELECT * FROM banque WHERE nom LIKE ? OR presentation LIKE ? OR adresse LIKE ?";
        ArrayList<Banque> lesBanques = new ArrayList<>();
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            String filt = "%" + filtre + "%";
            ps.setString(1, filt);
            ps.setString(2, filt);
            ps.setString(3, filt);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Banque b = new Banque(
                    rs.getInt("id_banque"),
                    rs.getString("nom"),
                    rs.getString("url"),
                    rs.getString("adresse"),
                    rs.getString("presentation"),
                    rs.getString("services"),
                    rs.getString("avantages"),
                    rs.getString("inconvenients"),
                    rs.getString("lien"),
                    rs.getString("categorie")
                );
                lesBanques.add(b);
            }
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return lesBanques;
    }

    public static ArrayList<Banque> selectBanquesByCategorie(String categorie) {
        String requete = "SELECT * FROM banque WHERE categorie = ?";
        ArrayList<Banque> lesBanques = new ArrayList<>();
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setString(1, categorie);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Banque b = new Banque(
                    rs.getInt("id_banque"),
                    rs.getString("nom"),
                    rs.getString("url"),
                    rs.getString("adresse"),
                    rs.getString("presentation"),
                    rs.getString("services"),
                    rs.getString("avantages"),
                    rs.getString("inconvenients"),
                    rs.getString("lien"),
                    rs.getString("categorie")
                );
                lesBanques.add(b);
            }
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return lesBanques;
    }

    public static Banque selectBanqueById(int id) {
        String requete = "SELECT * FROM banque WHERE id_banque = ?";
        Banque b = null;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                b = new Banque(
                    rs.getInt("id_banque"),
                    rs.getString("nom"),
                    rs.getString("url"),
                    rs.getString("adresse"),
                    rs.getString("presentation"),
                    rs.getString("services"),
                    rs.getString("avantages"),
                    rs.getString("inconvenients"),
                    rs.getString("lien"),
                    rs.getString("categorie")
                );
            }
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return b;
    }

    // ============================================================
    // UTILISATEURS
    // ============================================================
    public static Utilisateur connecterUtilisateur(String email, String motDePasse) {
        String requete = "SELECT * FROM utilisateur WHERE email = ? AND mot_de_passe = ?";
        Utilisateur u = null;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setString(1, email);
            ps.setString(2, hasherMotDePasse(motDePasse));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                u = new Utilisateur(
                    rs.getInt("id_user"),
                    rs.getString("nom"),
                    rs.getString("email"),
                    rs.getString("mot_de_passe"),
                    rs.getString("role")  // ← rôle récupéré
                );
            }
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return u;
    }
    public static boolean emailDejaUtilise(String email) {
        String requete = "SELECT id_user FROM utilisateur WHERE email = ?";
        boolean existe = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) existe = true;
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return existe;
    }

    public static boolean inscrireUtilisateur(String nom, String email, String motDePasse) {
        String requete = "INSERT INTO utilisateur (nom, email, mot_de_passe) VALUES (?, ?, ?)";
        boolean succes = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setString(1, nom);
            ps.setString(2, email);
            ps.setString(3, hasherMotDePasse(motDePasse)); // hashé
            int lignes = ps.executeUpdate();
            succes = (lignes > 0);
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return succes;
    }

    public static boolean modifierNom(int id, String nouveauNom) {
        String requete = "UPDATE utilisateur SET nom = ? WHERE id_user = ?";
        boolean succes = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setString(1, nouveauNom);
            ps.setInt(2, id);
            int lignes = ps.executeUpdate();
            succes = (lignes > 0);
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return succes;
    }

    public static boolean modifierMotDePasse(int id, String ancienMdp, String nouveauMdp) {
        String requeteVerif  = "SELECT id_user FROM utilisateur WHERE id_user = ? AND mot_de_passe = ?";
        String requeteUpdate = "UPDATE utilisateur SET mot_de_passe = ? WHERE id_user = ?";
        boolean succes = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement psVerif = uneBdd.getConnexion().prepareStatement(requeteVerif);
            psVerif.setInt(1, id);
            psVerif.setString(2, hasherMotDePasse(ancienMdp)); // hashé
            ResultSet rs = psVerif.executeQuery();
            if (rs.next()) {
                psVerif.close();
                PreparedStatement psUpdate = uneBdd.getConnexion().prepareStatement(requeteUpdate);
                psUpdate.setString(1, hasherMotDePasse(nouveauMdp)); // hashé
                psUpdate.setInt(2, id);
                int lignes = psUpdate.executeUpdate();
                succes = (lignes > 0);
                psUpdate.close();
            } else {
                psVerif.close();
            }
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete");
            exp.printStackTrace();
        }
        return succes;
    }

    public static boolean supprimerCompte(int id) {
        String requete = "DELETE FROM utilisateur WHERE id_user = ?";
        boolean succes = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setInt(1, id);
            int lignes = ps.executeUpdate();
            succes = (lignes > 0);
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return succes;
    }

    // ============================================================
    // FAVORIS
    // ============================================================
    public static boolean ajouterFavori(int idUser, int idBanque) {
        String requete = "INSERT IGNORE INTO favori (id_user, id_banque) VALUES (?, ?)";
        boolean succes = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setInt(1, idUser);
            ps.setInt(2, idBanque);
            int lignes = ps.executeUpdate();
            succes = (lignes > 0);
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return succes;
    }

    public static boolean supprimerFavori(int idUser, int idBanque) {
        String requete = "DELETE FROM favori WHERE id_user = ? AND id_banque = ?";
        boolean succes = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setInt(1, idUser);
            ps.setInt(2, idBanque);
            int lignes = ps.executeUpdate();
            succes = (lignes > 0);
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return succes;
    }

    public static boolean estFavori(int idUser, int idBanque) {
        String requete = "SELECT id_favori FROM favori WHERE id_user = ? AND id_banque = ?";
        boolean existe = false;
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setInt(1, idUser);
            ps.setInt(2, idBanque);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) existe = true;
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return existe;
    }

    public static ArrayList<Banque> getFavoris(int idUser) {
        String requete = "SELECT b.* FROM banque b INNER JOIN favori f ON b.id_banque = f.id_banque WHERE f.id_user = ? ORDER BY f.date_ajout DESC";
        ArrayList<Banque> lesBanques = new ArrayList<>();
        try {
            uneBdd.seConnecter();
            PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
            ps.setInt(1, idUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Banque b = new Banque(
                    rs.getInt("id_banque"),
                    rs.getString("nom"),
                    rs.getString("url"),
                    rs.getString("adresse"),
                    rs.getString("presentation"),
                    rs.getString("services"),
                    rs.getString("avantages"),
                    rs.getString("inconvenients"),
                    rs.getString("lien"),
                    rs.getString("categorie")
                );
                lesBanques.add(b);
            }
            ps.close();
            uneBdd.seDeConnecter();
        } catch (SQLException exp) {
            System.out.println("Impossible d'executer la requete : " + requete);
            exp.printStackTrace();
        }
        return lesBanques;
    }
 // ============================================================
 // AVIS
 // ============================================================
 public static boolean ajouterAvis(int idUser, int idBanque, int note, String commentaire) {
     String requete = "INSERT INTO avis (id_user, id_banque, note, commentaire) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE note=VALUES(note), commentaire=VALUES(commentaire), date_avis=NOW()";
     boolean succes = false;
     try {
         uneBdd.seConnecter();
         PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
         ps.setInt(1, idUser);
         ps.setInt(2, idBanque);
         ps.setInt(3, note);
         ps.setString(4, commentaire);
         int lignes = ps.executeUpdate();
         succes = (lignes > 0);
         ps.close();
         uneBdd.seDeConnecter();
     } catch (SQLException exp) {
         System.out.println("Impossible d'executer la requete : " + requete);
         exp.printStackTrace();
     }
     return succes;
 }

 public static ArrayList<int[]> getAvisByBanque(int idBanque) {
     String requete = "SELECT a.note, a.commentaire, a.date_avis, u.nom FROM avis a INNER JOIN utilisateur u ON a.id_user = u.id_user WHERE a.id_banque = ? ORDER BY a.date_avis DESC";
     ArrayList<int[]> resultats = new ArrayList<>();
     try {
         uneBdd.seConnecter();
         PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
         ps.setInt(1, idBanque);
         ResultSet rs = ps.executeQuery();
         while(rs.next()) {
             int[] row = new int[]{rs.getInt("note")};
             resultats.add(row);
         }
         ps.close();
         uneBdd.seDeConnecter();
     } catch (SQLException exp) {
         exp.printStackTrace();
     }
     return resultats;
 }

 public static double getNoteMoyenne(int idBanque) {
     String requete = "SELECT AVG(note) as moyenne FROM avis WHERE id_banque = ?";
     double moyenne = 0;
     try {
         uneBdd.seConnecter();
         PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
         ps.setInt(1, idBanque);
         ResultSet rs = ps.executeQuery();
         if(rs.next()) moyenne = rs.getDouble("moyenne");
         ps.close();
         uneBdd.seDeConnecter();
     } catch (SQLException exp) {
         exp.printStackTrace();
     }
     return moyenne;
 }

 public static boolean aDejaAvis(int idUser, int idBanque) {
     String requete = "SELECT id_avis FROM avis WHERE id_user = ? AND id_banque = ?";
     boolean existe = false;
     try {
         uneBdd.seConnecter();
         PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
         ps.setInt(1, idUser);
         ps.setInt(2, idBanque);
         ResultSet rs = ps.executeQuery();
         if(rs.next()) existe = true;
         ps.close();
         uneBdd.seDeConnecter();
     } catch (SQLException exp) {
         exp.printStackTrace();
     }
     return existe;
 }

 public static ArrayList<String[]> getAvisComplets(int idBanque) {
     String requete = "SELECT a.note, a.commentaire, a.date_avis, u.nom FROM avis a INNER JOIN utilisateur u ON a.id_user = u.id_user WHERE a.id_banque = ? ORDER BY a.date_avis DESC";
     ArrayList<String[]> resultats = new ArrayList<>();
     try {
         uneBdd.seConnecter();
         PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
         ps.setInt(1, idBanque);
         ResultSet rs = ps.executeQuery();
         while(rs.next()) {
             String[] row = new String[]{
                 String.valueOf(rs.getInt("note")),
                 rs.getString("commentaire"),
                 rs.getString("date_avis"),
                 rs.getString("nom")
             };
             resultats.add(row);
         }
         ps.close();
         uneBdd.seDeConnecter();
     } catch (SQLException exp) {
         exp.printStackTrace();
     }
     return resultats;
 }
//============================================================
//ADMIN
//============================================================
public static ArrayList<Utilisateur> getAllUtilisateurs() {
  String requete = "SELECT * FROM utilisateur ORDER BY id_user DESC";
  ArrayList<Utilisateur> liste = new ArrayList<>();
  try {
      uneBdd.seConnecter();
      Statement st = uneBdd.getConnexion().createStatement();
      ResultSet rs = st.executeQuery(requete);
      while (rs.next()) {
          liste.add(new Utilisateur(
              rs.getInt("id_user"),
              rs.getString("nom"),
              rs.getString("email"),
              rs.getString("mot_de_passe"),
              rs.getString("role")
          ));
      }
      st.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return liste;
}

public static boolean supprimerBanque(int id) {
  String requete = "DELETE FROM banque WHERE id_banque = ?";
  boolean succes = false;
  try {
      uneBdd.seConnecter();
      PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
      ps.setInt(1, id);
      int lignes = ps.executeUpdate();
      succes = (lignes > 0);
      ps.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return succes;
}

public static int getNbAvis() {
  String requete = "SELECT COUNT(*) FROM avis";
  int nb = 0;
  try {
      uneBdd.seConnecter();
      Statement st = uneBdd.getConnexion().createStatement();
      ResultSet rs = st.executeQuery(requete);
      if (rs.next()) nb = rs.getInt(1);
      st.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return nb;
}

public static int getNbFavoris() {
  String requete = "SELECT COUNT(*) FROM favori";
  int nb = 0;
  try {
      uneBdd.seConnecter();
      Statement st = uneBdd.getConnexion().createStatement();
      ResultSet rs = st.executeQuery(requete);
      if (rs.next()) nb = rs.getInt(1);
      st.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return nb;
}

public static boolean supprimerUtilisateur(int id) {
  String requete = "DELETE FROM utilisateur WHERE id_user = ?";
  boolean succes = false;
  try {
      uneBdd.seConnecter();
      PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
      ps.setInt(1, id);
      int lignes = ps.executeUpdate();
      succes = (lignes > 0);
      ps.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return succes;
}

public static ArrayList<String[]> getTousLesAvis() {
  String requete = "SELECT a.id_avis, a.note, a.commentaire, a.date_avis, u.nom, b.nom as banque FROM avis a INNER JOIN utilisateur u ON a.id_user = u.id_user INNER JOIN banque b ON a.id_banque = b.id_banque ORDER BY a.date_avis DESC";
  ArrayList<String[]> liste = new ArrayList<>();
  try {
      uneBdd.seConnecter();
      Statement st = uneBdd.getConnexion().createStatement();
      ResultSet rs = st.executeQuery(requete);
      while (rs.next()) {
          liste.add(new String[]{
              String.valueOf(rs.getInt("id_avis")),
              String.valueOf(rs.getInt("note")),
              rs.getString("commentaire"),
              rs.getString("date_avis"),
              rs.getString("nom"),
              rs.getString("banque")
          });
      }
      st.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return liste;
}

public static boolean supprimerAvis(int idAvis) {
  String requete = "DELETE FROM avis WHERE id_avis = ?";
  boolean succes = false;
  try {
      uneBdd.seConnecter();
      PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
      ps.setInt(1, idAvis);
      int lignes = ps.executeUpdate();
      succes = (lignes > 0);
      ps.close();
      uneBdd.seDeConnecter();
  } catch (SQLException exp) {
      exp.printStackTrace();
  }
  return succes;
}
//============================================================
//HISTORIQUE
//============================================================
public static void ajouterHistorique(int idUser, int idBanque) {
 String requete = "INSERT INTO historique (id_user, id_banque) VALUES (?, ?)";
 try {
     uneBdd.seConnecter();
     PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
     ps.setInt(1, idUser);
     ps.setInt(2, idBanque);
     ps.executeUpdate();
     ps.close();
     uneBdd.seDeConnecter();
 } catch (SQLException exp) {
     System.out.println("Impossible d'executer la requete : " + requete);
     exp.printStackTrace();
 }
}

public static ArrayList<String[]> getHistorique(int idUser) {
 String requete = "SELECT b.id_banque, b.nom, b.categorie, b.adresse, h.date_visite " +
                  "FROM historique h " +
                  "INNER JOIN banque b ON h.id_banque = b.id_banque " +
                  "WHERE h.id_user = ? " +
                  "ORDER BY h.date_visite DESC " +
                  "LIMIT 10";
 ArrayList<String[]> liste = new ArrayList<>();
 try {
     uneBdd.seConnecter();
     PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
     ps.setInt(1, idUser);
     ResultSet rs = ps.executeQuery();
     while (rs.next()) {
         liste.add(new String[]{
             String.valueOf(rs.getInt("id_banque")),
             rs.getString("nom"),
             rs.getString("categorie"),
             rs.getString("adresse"),
             rs.getString("date_visite")
         });
     }
     ps.close();
     uneBdd.seDeConnecter();
 } catch (SQLException exp) {
     System.out.println("Impossible d'executer la requete : " + requete);
     exp.printStackTrace();
 }
 return liste;
}

public static void viderHistorique(int idUser) {
 String requete = "DELETE FROM historique WHERE id_user = ?";
 try {
     uneBdd.seConnecter();
     PreparedStatement ps = uneBdd.getConnexion().prepareStatement(requete);
     ps.setInt(1, idUser);
     ps.executeUpdate();
     ps.close();
     uneBdd.seDeConnecter();
 } catch (SQLException exp) {
     System.out.println("Impossible d'executer la requete : " + requete);
     exp.printStackTrace();
 }
}

} // fin de la classe
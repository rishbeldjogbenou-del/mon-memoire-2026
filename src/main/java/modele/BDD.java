package modele;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
public class BDD {
	private String serveur, bdd, user, mdp;
	
	private Connection uneConnexion;

	public BDD(String serveur, String bdd, String user, String mdp) {
		this.serveur = serveur;
		this.bdd = bdd;
		this.user = user;
		this.mdp = mdp;
		this.uneConnexion = null;
	}

	public void chargerPilote () {
		try {
			Class.forName("com.mysql.jdbc.Driver"); 
		}
		catch(ClassNotFoundException exp) {
			System.out.println("Absence du pilote.");
		}
	}
	public void seConnecter () {
		String url= "jdbc:mysql://" + this.serveur +"/"+this.bdd;
		this.chargerPilote();
		try {
			this.uneConnexion = DriverManager.getConnection(url, this.user, this.mdp); 
		}
		catch(SQLException exp) {
			System.out.println("Impossible d'ouvrir une connexion.");
		}
	}
	public void seDeConnecter () {
		try {
			if (this.uneConnexion != null) {
				this.uneConnexion.close();
			}
		}
		catch(SQLException exp) {
			System.out.println("Impossible de fermer la connexion.");
		}
	}
	public Connection getConnexion () {
		return this.uneConnexion;
	}

	

}

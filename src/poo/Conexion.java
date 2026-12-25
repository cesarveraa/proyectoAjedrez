package poo;



import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class Conexion {
	static final String DB_URl=variable("AJEDREZ_DB_URL","jdbc:postgresql://localhost/ajedrez");
	static final String USER=variable("AJEDREZ_DB_USER","postgres");
	static final String PASS=variable("AJEDREZ_DB_PASSWORD","");
	private static String variable(String nombre,String porDefecto) {
		String valor=System.getenv(nombre);
		return valor==null ? porDefecto : valor;
	}
	public Connection getConexionPostgres() throws SQLException {
		return DriverManager.getConnection(DB_URl,USER,PASS);
	}
}

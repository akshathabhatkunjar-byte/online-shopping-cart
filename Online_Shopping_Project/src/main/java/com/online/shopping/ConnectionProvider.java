package com.online.shopping;


import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionProvider {
	public static Connection getConnection() {
		Connection con=null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=(Connection) DriverManager.getConnection("jdbc:mysql://localhost:3307/ospjsp","root","admin");
		}
		catch(Exception e) {
			System.out.println(e);
		}
		return con;
		
	}

}

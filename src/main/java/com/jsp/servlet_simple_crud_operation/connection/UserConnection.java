package com.jsp.servlet_simple_crud_operation.connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import com.mysql.cj.jdbc.Driver;

public class UserConnection {
	public static Connection getUserConnection()
	{
		try {
			//Driver driver=new Driver();
			DriverManager.registerDriver(new Driver());
			return DriverManager.getConnection("jdbc:mysql://localhost:3306/jdbc-a6","root","root");
			
			}
		catch(SQLException e)
		{
			e.printStackTrace();
			return null;
		}
		
		
		
	}


}

package com.jsp.servlet_simple_crud_operation.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import com.jsp.servlet_simple_crud_operation.connection.UserConnection;
import com.jsp.servlet_simple_crud_operation.entity.User;

public class UserDao {
	Connection connection=UserConnection.getUserConnection();
	
	final String INSERT_USER_QUERY="INSERT INTO USER(id,name,email,password,dob,gender) values(?,?,?,?,?,?)";
	final String SELECT_USER_WITH_EMAIL_QUERY="SELECT EMAIL,PASSWORD FROM USER WHERE EMAIL=?";
	
	public User saveUserDao(User user)
	{
		try
		{
			PreparedStatement ps=connection.prepareStatement(INSERT_USER_QUERY);
			ps.setInt(1,user.getId());
			ps.setString(2,user.getName());
			ps.setString(3, user.getEmail());
			ps.setString(4, user.getPassword());
			ps.setObject(5, user.getDob());
			ps.setString(6, user.getGender());
			int a=ps.executeUpdate();
			if(a!=0)
			{
			System.out.println(a+" number of row affected");
			return user;
			
			}
			
		else
		{
			return null;
		}
			}
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return null;
			
		}
	}
	public User getUserByEmailDao(String email)
	{
		try
		{
			PreparedStatement ps=connection.prepareStatement(SELECT_USER_WITH_EMAIL_QUERY);
			ps.setString(1,email);
			ResultSet resultset=ps.executeQuery();
			if(resultset.next())
			{
			String email1=resultset.getString("email");
			String password=resultset.getString("password");
			return new User(email1,password);
			}
			
		else
		{
			return null;
		}
			}
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return null;
			
		}
		
	}
	public List<User> getAllUserDao()//conrtol+shift+O(omega) multipal import
	{
		List<User> users=new ArrayList<User>();
		String sql="select * from user";
		try {
			Statement statement=connection.createStatement();
			ResultSet resultset=statement.executeQuery(sql);
			
			while(resultset.next())
			{	
				int id=resultset.getInt("id");
				String name=resultset.getString("name");
				String email=resultset.getString("email");
				String password=resultset.getString("password");
				LocalDate dob=resultset.getDate("dob").toLocalDate();
				String gender=resultset.getString("gender");
				
				User user=new User(id,name,email,password,dob,gender);
				users.add(user);
				
			}
			
		}
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			//return null;
			
		}
		return users;
	}
	
	public boolean deleteUserByIdDao(int id)
	{
		try
		{
			PreparedStatement ps=connection.prepareStatement("delete from user where id=?");
			ps.setInt(1,id);
			
			int a=ps.executeUpdate();
			if(a!=0)
			{
				return true;
			}
			else
			{
				return false;
			}
		}
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return 	false;
			
		}
		
	}
	// 07 -jan-2025
	
	public User getUserByIdDao(int id)
	{
		try
		{
			PreparedStatement preparedStatement=connection.prepareStatement("select * from user where id=?");
			preparedStatement.setInt(1,id);
			//int a=ps.executeUpdate();
			
			ResultSet resultset=preparedStatement.executeQuery();
			
			if(resultset.next())
			{	
				int id1=resultset.getInt("id");
				String name=resultset.getString("name");
				String email=resultset.getString("email");
				String password=resultset.getString("password");
				LocalDate dob=resultset.getDate("dob").toLocalDate();
				String gender=resultset.getString("gender");
				
				return new  User(id,name,email,password,dob,gender);
			}
			else
			{
				return null;
			}
		}
		catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return null;
			
		}
		
	}
	
	//update the data from database
	public User updateUserColumnsByUserIdDao(User user)
	{
		try
		{
			PreparedStatement ps=connection.prepareStatement("update user set name=?, email=? , password=?, dob=?, gender=? where id=?");
			ps.setInt(6,user.getId());
			ps.setString(1,user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setObject(4, user.getDob());
			ps.setString(5, user.getGender());
			
			System.out.println("this is the update method");
			
			int a=ps.executeUpdate();
			System.out.println("the value of a is "+a);
			if(a!=0)
			{
				System.out.println(a+" number of row affected");
				return user;
			
			}else{
			System.out.println("some thing wrong ");
			return null;
		}
	}catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			return null;
			
		}
		
	}
	}

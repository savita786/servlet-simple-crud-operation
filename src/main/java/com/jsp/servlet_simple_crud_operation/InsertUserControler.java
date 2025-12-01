package com.jsp.servlet_simple_crud_operation;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;

import com.jsp.servlet_simple_crud_operation.dao.UserDao;
import com.jsp.servlet_simple_crud_operation.entity.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.Servlet;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;

public class InsertUserControler implements Servlet {
//servlet is interface 
	@Override
	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
		
	}

	@Override
	public ServletConfig getServletConfig() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void service(ServletRequest req, ServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		res.setContentType("text/html");
		UserDao dao = new UserDao();

		//String id=req.getParameter("userid");
		int id=Integer.parseInt(req.getParameter("userid"));//we need to convert for math operations not perform on this
		String name=req.getParameter("username");
		String email=req.getParameter("useremail");
		LocalDate dob=LocalDate.parse(req.getParameter("userdob"));
		String password=req.getParameter("userpassword");
		String gender=req.getParameter("gender");
		PrintWriter printWriter=res.getWriter();
		User user= new User(id,name,email,password,dob,gender);
		User user2=dao.saveUserDao(user);
		if(user2!=null) {
			req.setAttribute("msg", "data registered");
			//printWriter.write("<html><body><h5 style='color:green;'>Data registered!!!</h5></body></html>");
			RequestDispatcher dispatcher=req.getRequestDispatcher("Login.jsp");
			dispatcher.include(req, res);
		}else {
			req.setAttribute("msg", "data not registered");
			//printWriter.write("<html><body><h5 style='color:red;'>Not Registered</h5></body></html>");
			RequestDispatcher dispatcher=req.getRequestDispatcher("Register.jsp");
			dispatcher.include(req,res);
		}
		System.out.println("Your id is : "+id);
		System.out.println("Your name is: "+name);
		System.out.println("Your email is: "+email);
		System.out.println("Your password is: "+password);
		System.out.println("Your date of birth: "+dob);
		System.out.println("Your gender is: " +gender);
		//System.out.println(printWriter.write(id));
//		printWriter.write(name);
//		printWriter.write(password);
//		printWriter.write(dob);
//		printWriter.write(gender);
		printWriter.write("<html><body><h4> id :"+id+"</h4></body></html>");//html code writen in java then used printwitreer used
		printWriter.write("<html><body><h4>name :"+name+"</h4></body></html>");
		printWriter.write("<html><body><h4> email: "+email+"</h4></body></html>");
		printWriter.write("<html><body><h4>password :"+password+"</h4></body></html>");
		printWriter.write("<html><body><h4> dob: "+dob+"</h4></body></html>");
		printWriter.write("<html><body><h4> gender : "+gender+"</h4></body></html>");
	}
	//bse 64 java 8 feature endcodin and decongi

	@Override
	public String getServletInfo() {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public void destroy() {
		// TODO Auto-generated method stub
		
	}

}

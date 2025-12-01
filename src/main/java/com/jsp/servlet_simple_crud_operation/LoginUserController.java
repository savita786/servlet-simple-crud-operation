package com.jsp.servlet_simple_crud_operation;

import java.io.IOException;

import com.jsp.servlet_simple_crud_operation.dao.UserDao;
import com.jsp.servlet_simple_crud_operation.entity.User;

import jakarta.servlet.GenericServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;

public class LoginUserController extends GenericServlet {
	
	public void service(ServletRequest req, ServletResponse res) throws ServletException, IOException {
		UserDao dao=new UserDao();
		String email =req.getParameter("useremail") ;
		String password =req.getParameter("userpassword");
		User user=dao.getUserByEmailDao(email);
		if(user!=null)
		{
			if(user.getPassword().equals(password))
			{
				req.getRequestDispatcher("Display.jsp").forward(req, res);
				
			}
			else
			{
				req.setAttribute("msg", "passwod is wrong");
				
				req.getRequestDispatcher("Login.jsp").forward(req, res);
			}
			}
		else
		{
			req.setAttribute("msg", "email is wrong");
			req.getRequestDispatcher("Login.jsp").forward(req, res);
		}
	}
}

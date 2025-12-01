<%@page import="com.jsp.servlet_simple_crud_operation.dao.UserDao"%>
<%@page import="com.jsp.servlet_simple_crud_operation.entity.User"%>
<%@page import="com.jsp.servlet_simple_crud_operation.connection.UserConnection"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<% int id=Integer.parseInt(request.getParameter("id"));
	User user=new UserDao().getUserByIdDao(id);	
%>
<h3>this is the edit page<%=id%></h3>
<form action="userUpdate" method="post">
<label>USERID:</label><br>
<input type="number"  name="userid" value="<%=user.getId()%>" readonly="readonly"> </input><br>
<label>USER NAME:</label><br>
<input type="text"  name="username" value="<%=user.getName()%>"></input><br>
<label>USER EMAIL:</label><br>
<input type="text"  name="useremail" value="<%=user.getEmail()%>"></input><br>
<label>USER PASSWORD:</label><br>
<input type="text"  name="password" value="<%=user.getPassword()%>"></input><br>
<label>USER DOB:</label><br>
<input type="date"  name="userdob" value="<%=user.getDob()%>"></input><br>
<label>USERGENDER:</label><br>
<input type="radio" name="gender" value="MALE" value="<%if(user.getGender().equalsIgnoreCase("male")){%>checked="checked"<% }%>">MALE</input><br>
<input type="radio" name="gender" value="FEMALE" value="<%if(user.getGender().equalsIgnoreCase("female")){%>checked="checked"<% }%>">FEMALE</input><br>
<label></label>
<input type="submit" value="Update" ></input>
<h5>If you are already register </h5>
<button><a href="Display.jsp" >Login</a></button>
<button><a href="Login.jsp" >Login</a></button>
</form>
</body>
</html>
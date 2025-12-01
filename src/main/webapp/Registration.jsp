<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<% String message =(String)request.getAttribute("msg");
if(message!=null){
%>
<h4 style="color:red;"><%= message %></h4>
<% }%>
<form action="userRegister" method="get">
<label>USERID:</label><br>
<input type="number" placeholder="enter your id" name="userid"></input><br>
<label>USER NAME:</label><br>
<input type="text" placeholder="enter your name" name="username"></input><br>
<label>USER EMAIL:</label><br>
<input type="text" placeholder="enter your email" name="useremail"></input><br>
<label>USER PASSWORD:</label><br>
<input type="password" placeholder="enter your password" name="userpassword"></input><br>
<label>USER DOB:</label><br>
<input type="date" placeholder="enter your dob" name="userdob"></input><br>
<label>USERGENDER:</label><br>
<input type="radio" name="gender" value="MALE">MALE</input>
<input type="radio" name="gender" value="FEMALE">FEMALE</input><br>
<label></label>
<input type="submit" value="Register" ></input>
<h5>If you are already register </h5>
<button><a href="Login.jsp" >Login</a></button>
</form>
</body>
</html>
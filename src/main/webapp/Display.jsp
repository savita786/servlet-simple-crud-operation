<%@page import="com.jsp.servlet_simple_crud_operation.dao.UserDao"%>
<%@page import="java.util.List"%>
<%@page import="com.jsp.servlet_simple_crud_operation.entity.User"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<h4>welcome to dispay page</h4>
	<%
	List<User> users = new UserDao().getAllUserDao();
	%>
	<table border="2">
		<tr>
			<th>ID:</th>
			<th>NAME:</th>
			<th>EMAIL:</th>
			<th>DOB</th>
			<th>GENDER</th>
			<th colspan="4">ACTION</th>_
		</tr>
		<%
		for (User user : users) {
		%><tr>
			<td><%=user.getId()%></td>
			<td><%=user.getName()%></td>
			<td><%=user.getEmail()%></td>
			<td><%=user.getDob()%></td>
			<td><%=user.getGender()%></td>
			<td><button>
					<a href="Registration.jsp">Registration</a>
				</button></td>
				<td><button>
					<a href="Login.jsp">Login</a>
				</button></td>
			<td><button>
					<a href="delete?id=<%=user.getId()%>">DELETE</a>
				</button></td>
			<td><button>
					<a href="edit.jsp?id=<%=user.getId()%>">EDIT</a>
				</button></td>
				
		</tr>
		<%
		}
		%>

	</table>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Interactive Site</title>
    <link rel="stylesheet" href="../css/styles.css">
</head>
<body>
    <header>
        <h1>User Interactive Site</h1>
    </header>
    <nav>
        <a href="#">Home</a>
        <a href="#">Services</a>
        <a href="#">About</a>
        <a href="#">Contact</a>
    </nav>
    <main>
        <h2>Register Here</h2>
        <p>Sign up to access exclusive features</p>
        <div class="form-container">
            <form action="/userRegister.jsp" method="post">
    <label>USERID:</label><br>
    <input type="number" name="userid" placeholder="Enter your ID" required><br>
    
    <label>USER NAME:</label><br>
    <input type="text" name="username" placeholder="Enter your name" required><br>
    
    <label>USER EMAIL:</label><br>
    <input type="email" name="useremail" placeholder="Enter your email" required><br>
    
    <label>USER PASSWORD:</label><br>
    <input type="password" name="userpassword" placeholder="Enter your password" required><br>
    
    <label>USER DOB:</label><br>
    <input type="date" name="userdob" required><br>
    
    <label>USER GENDER:</label><br>
    <input type="radio" name="gender" value="MALE"> Male
    <input type="radio" name="gender" value="FEMALE"> Female<br>

    <input type="submit" value="Register">
</form>
<h5>If you are already registered</h5>
            <button><a href="Login.jsp" style="text-decoration: none; color: white;">Login</a></button>
        </div>
    </main>
    <footer>
        <p>&copy; 2025 User Interactive Site. All rights reserved.</p>
    </footer>
</body>
</html>

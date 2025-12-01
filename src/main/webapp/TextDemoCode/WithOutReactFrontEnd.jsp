<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management</title>
    <link rel="stylesheet" type="text/css" href="wowslider/style.css" />
    <script type="text/javascript" src="wowslider/wowslider.js"></script>
    <script type="text/javascript" src="wowslider/script.js"></script>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f9fafb; }
        .header { background-color: #1e3a8a; color: white; padding: 15px; display: flex; justify-content: space-between; align-items: center; }
        .nav a { color: white; text-decoration: none; margin: 0 10px; }
        .main { text-align: center; padding: 40px; }
        .main h2 { color: #1e3a8a; }
        .btn { background-color: #1e3a8a; color: white; padding: 10px 20px; border: none; cursor: pointer; margin-top: 10px; }
        .form-container { max-width: 400px; margin: 20px auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.1); }
        .form-container input { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ccc; border-radius: 5px; }
        .footer { background-color: #1e3a8a; color: white; text-align: center; padding: 10px; margin-top: 20px; }
    </style>
</head>
<body>
    <header class="header">
        <h1>Library Management</h1>
        <nav class="nav">
            <a href="#">Home</a>
            <a href="#">Books</a>
            <a href="#">About</a>
            <a href="#">Contact</a>
        </nav>
    </header>

    <!-- WOW Slider -->
    <div id="wowslider-container">
        <div class="ws_images">
            <ul>
                <li><img src="images/c+.jpg" alt="Library 1" /></li>
                
            </ul>
        </div>
    </div>
    
    <main class="main">
        <h2>Welcome to Library Management</h2>
        <p>Your gateway to a world of knowledge!</p>
        <button class="btn">Explore Books</button>
    </main>

    <section class="form-container">
        <h3>Register</h3>
        <form action="userRegister" method="get">
            <label>USERID:</label><br>
            <input type="number" placeholder="Enter your ID" name="userid" required><br>
            <label>USER NAME:</label><br>
            <input type="text" placeholder="Enter your name" name="username" required><br>
            <label>USER EMAIL:</label><br>
            <input type="email" placeholder="Enter your email" name="useremail" required><br>
            <label>USER PASSWORD:</label><br>
            <input type="password" placeholder="Enter your password" name="userpassword" required><br>
            <label>USER DOB:</label><br>
            <input type="date" name="userdob" required><br>
            <label>USER GENDER:</label><br>
            <input type="radio" name="gender" value="MALE" required> MALE
            <input type="radio" name="gender" value="FEMALE" required> FEMALE<br>
            <input type="submit" value="Register" class="btn">
        </form>
        <h5>If you are already registered</h5>
        <button class="btn"><a href="Login.jsp" style="color: white; text-decoration: none;">Login</a></button>
    </section>

    <footer class="footer">
        <p>&copy; 2025 Library Management. All rights reserved.</p>
    </footer>
</body>
</html>

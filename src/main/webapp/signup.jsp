<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account - AnandHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-box">
            <div class="logo">
                <h1>AnandHub</h1>
            </div>
            
            <div class="auth-form-container">
                <h2>Create Account</h2>
                
                <% if (request.getAttribute("error") != null) { %>
                    <div class="alert alert-error">
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <form action="signup" method="post" class="auth-form">
                    <div class="form-group">
                        <label for="fullName">Your name</label>
                        <input type="text" id="fullName" name="fullName" placeholder="First and last name" required autofocus>
                    </div>
                    
                    <div class="form-group">
                        <label for="username">Username</label>
                        <input type="text" id="username" name="username" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" placeholder="At least 6 characters" required>
                        <small>Passwords must be at least 6 characters.</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone Number</label>
                        <input type="tel" id="phone" name="phone" placeholder="Mobile number for order updates" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="address">Address</label>
                        <textarea id="address" name="address" rows="3" placeholder="Street address, city, state, zip code" required></textarea>
                    </div>
                    
                    <button type="submit" class="btn btn-primary btn-block">Create your AnandHub account</button>
                    
                    <p class="terms-text">
                        By creating an account, you agree to AnandHub's 
                        <a href="#">Conditions of Use</a> and <a href="#">Privacy Notice</a>.
                    </p>
                </form>
                
                <div class="divider">
                    <span>Already have an account?</span>
                </div>
                
                <a href="login" class="btn btn-secondary btn-block">Sign in</a>
            </div>
        </div>
        
        <div class="auth-footer">
            <div class="footer-links">
                <a href="#">Conditions of Use</a>
                <a href="#">Privacy Notice</a>
                <a href="#">Help</a>
            </div>
            <p class="copyright">© 2026, AnandHub.com</p>
        </div>
    </div>
</body>
</html>

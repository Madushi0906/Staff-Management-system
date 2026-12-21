<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login | HR Management System</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>
    :root {
        --primary-color: #4361ee;
        --secondary-color: #3f37c9;
        --accent-color: #4895ef;
        --dark-color: #2b2d42;
        --light-color: #f8f9fa;
        --danger-color: #ef233c;
        --success-color: #4cc9f0;
    }
    
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
        background: linear-gradient(135deg, #2c3e50 0%, #4b4b4b 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100vh;
        margin: 0;
        padding: 20px;
        color: var(--dark-color);
    }
    
    .login-container {
        background: rgba(255, 255, 255, 0.95);
        padding: 2.5rem;
        border-radius: 16px;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
        width: 100%;
        max-width: 400px;
        text-align: center;
        position: relative;
        overflow: hidden;
        transition: all 0.3s ease;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }
    
    .login-container:hover {
        transform: translateY(-5px);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
    }
    
    .login-container::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: linear-gradient(45deg, transparent, rgba(255, 255, 255, 0.1), transparent);
        transform: rotate(45deg);
        animation: shine 3s infinite;
    }
    
    @keyframes shine {
        0% { left: -100%; }
        20% { left: 100%; }
        100% { left: 100%; }
    }
    
    .logo {
        margin-bottom: 1.5rem;
        color: var(--primary-color);
        font-size: 2.5rem;
    }
    
    .login-container h2 {
        margin-bottom: 1.5rem;
        color: var(--dark-color);
        font-weight: 600;
        position: relative;
        display: inline-block;
    }
    
    .login-container h2::after {
        content: '';
        position: absolute;
        bottom: -8px;
        left: 50%;
        transform: translateX(-50%);
        width: 50px;
        height: 3px;
        background: var(--accent-color);
        border-radius: 3px;
    }
    
    .input-group {
        position: relative;
        margin-bottom: 1.5rem;
        text-align: left;
    }
    
    .input-group i {
        position: absolute;
        top: 50%;
        left: 15px;
        transform: translateY(-50%);
        color: var(--primary-color);
        font-size: 1.1rem;
    }
    
    .login-container input[type="text"],
    .login-container input[type="password"],
    .login-container input[type="email"] {
        width: 100%;
        padding: 12px 15px 12px 45px;
        margin: 5px 0;
        border-radius: 8px;
        border: 2px solid #e0e0e0;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background-color: rgba(255, 255, 255, 0.8);
    }
    
    .login-container input:focus {
        border-color: var(--primary-color);
        box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.2);
        outline: none;
    }
    
    .login-container input::placeholder {
        color: #aaa;
    }
    
    .login-btn {
        width: 100%;
        padding: 12px;
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        border: none;
        border-radius: 8px;
        color: white;
        font-weight: 600;
        font-size: 1rem;
        cursor: pointer;
        margin-top: 10px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        position: relative;
        overflow: hidden;
    }
    
    .login-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
    }
    
    .login-btn:active {
        transform: translateY(0);
    }
    
    .login-btn::after {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
        transition: 0.5s;
    }
    
    .login-btn:hover::after {
        left: 100%;
    }
    
    .bottom-links {
        margin-top: 1.5rem;
        display: flex;
        justify-content: space-between;
        font-size: 0.9rem;
    }
    
    .bottom-links a {
        color: var(--primary-color);
        text-decoration: none;
        transition: all 0.2s ease;
        font-weight: 500;
    }
    
    .bottom-links a:hover {
        color: var(--secondary-color);
        text-decoration: underline;
    }
    
    .error-message {
        color: var(--danger-color);
        font-size: 0.85rem;
        margin-top: 5px;
        text-align: left;
        display: none;
        animation: shake 0.5s ease;
    }
    
    @keyframes shake {
        0%, 100% { transform: translateX(0); }
        20%, 60% { transform: translateX(-5px); }
        40%, 80% { transform: translateX(5px); }
    }
    
    .social-login {
        margin: 1.5rem 0;
    }
    
    .social-login p {
        color: #666;
        font-size: 0.9rem;
        margin-bottom: 1rem;
        position: relative;
    }
    
    .social-login p::before,
    .social-login p::after {
        content: '';
        position: absolute;
        top: 50%;
        width: 30%;
        height: 1px;
        background: #ddd;
    }
    
    .social-login p::before {
        left: 0;
    }
    
    .social-login p::after {
        right: 0;
    }
    
    .social-icons {
        display: flex;
        justify-content: center;
        gap: 15px;
    }
    
    .social-icon {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.2rem;
        transition: all 0.3s ease;
    }
    
    .social-icon:hover {
        transform: translateY(-3px);
    }
    
    .facebook { background-color: #3b5998; }
    .google { background-color: #db4437; }
    .linkedin { background-color: #0077b5; }
    
    /* Responsive adjustments */
    @media (max-width: 480px) {
        .login-container {
            padding: 1.5rem;
        }
        
        .logo {
            font-size: 2rem;
        }
        
        .bottom-links {
            flex-direction: column;
            gap: 10px;
        }
    }
    
    /* Loading spinner */
    .spinner {
        display: none;
        width: 20px;
        height: 20px;
        border: 3px solid rgba(255, 255, 255, 0.3);
        border-radius: 50%;
        border-top-color: white;
        animation: spin 1s ease-in-out infinite;
        margin: 0 auto;
    }
    
    @keyframes spin {
        to { transform: rotate(360deg); }
    }
</style>
</head>
<body>
<div class="login-container">
    <div class="logo">
        <i class="fas fa-user-shield"></i>
    </div>
    <h2>Welcome Back</h2>
    
    <form action="login" method="post" id="loginForm">
        <div class="input-group">
            <i class="fas fa-envelope"></i>
            <input type="email" name="useremail" placeholder="Email" required>
        </div>
        
        <div class="input-group">
            <i class="fas fa-lock"></i>
            <input type="password" name="pass" placeholder="Password" required>
        </div>
        
        <div id="errorMessage" class="error-message"></div>
        
        <button type="submit" class="login-btn" id="loginBtn">
            <span id="btnText">Login</span>
            <div class="spinner" id="spinner"></div>
        </button>
    </form>
    
    <div class="bottom-links">
        <a href="forgot-password.jsp">Forgot password?</a>
        <a href="register.jsp">Create an account</a>
    </div>
    
    <div class="social-login">
        <p>Or login with</p>
        <div class="social-icons">
            <a href="#" class="social-icon facebook"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="social-icon google"><i class="fab fa-google"></i></a>
            <a href="#" class="social-icon linkedin"><i class="fab fa-linkedin-in"></i></a>
        </div>
    </div>
</div>

<script>
    document.getElementById("loginForm").addEventListener("submit", function (e) {
        const email = document.querySelector('input[name="useremail"]').value.trim();
        const password = document.querySelector('input[name="pass"]').value;
        const errorDiv = document.getElementById("errorMessage");
        const loginBtn = document.getElementById("loginBtn");
        const btnText = document.getElementById("btnText");
        const spinner = document.getElementById("spinner");
        let errorMessage = "";

        const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        // Show loading state
        btnText.style.display = "none";
        spinner.style.display = "block";
        loginBtn.disabled = true;

        if (!emailPattern.test(email)) {
            errorMessage = "Please enter a valid email address.";
        } else if (password.length < 6) {
            errorMessage = "Password must be at least 6 characters long.";
        }

        if (errorMessage !== "") {
            // Hide loading state
            btnText.style.display = "inline";
            spinner.style.display = "none";
            loginBtn.disabled = false;
            
            errorDiv.style.display = "block";
            errorDiv.textContent = errorMessage;
            e.preventDefault();
        } else {
            errorDiv.style.display = "none";
            // In a real application, you would proceed with form submission
            // setTimeout is used here just for demo purposes
            setTimeout(() => {
                btnText.style.display = "inline";
                spinner.style.display = "none";
                loginBtn.disabled = false;
            }, 2000);
        }
    });

    // Add focus effects
    const inputs = document.querySelectorAll('input');
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentNode.querySelector('i').style.color = '#4361ee';
        });
        
        input.addEventListener('blur', function() {
            this.parentNode.querySelector('i').style.color = '#4361ee';
        });
    });
</script>
</body>
</html>
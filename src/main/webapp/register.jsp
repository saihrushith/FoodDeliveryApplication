<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - CraveCart</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .auth-container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 400px;
        }
        .auth-container h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #1c1c1c;
        }
        .form-group {
            margin-bottom: 15px;
            position: relative;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: #333;
        }
        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }
        .form-group input:focus {
            border-color: #ef4f5f;
            outline: none;
        }
        .password-container {
            position: relative;
        }
        .toggle-password {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #888;
            font-size: 14px;
            user-select: none;
        }
        .error-msg {
            color: #e03546;
            font-size: 12px;
            margin-top: 5px;
            display: none;
        }
        .submit-btn {
            width: 100%;
            background-color: #ef4f5f;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 10px;
        }
        .submit-btn:hover {
            background-color: #e03546;
        }
        .submit-btn:disabled {
            background-color: #f5a3ab;
            cursor: not-allowed;
        }
        .login-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }
        .login-link a {
            color: #ef4f5f;
            text-decoration: none;
            font-weight: 600;
        }
    </style>
</head>
<body>

    <div class="auth-container">
        <h2>Create an Account</h2>
        <form action="UserSignupServlet" method="POST" id="registerForm">
            
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required autocomplete="off">
                <div id="usernameError" class="error-msg">Username is already taken.</div>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required autocomplete="off">
                <div id="emailError" class="error-msg">Email already exists.</div>
            </div>

            <div class="form-group">
                <label for="address">Delivery Address</label>
                <input type="text" id="address" name="address" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <div class="password-container">
                    <input type="password" id="password" name="password" required>
                    <span class="toggle-password" onclick="togglePassword()">Show</span>
                </div>
            </div>

            <button type="submit" class="submit-btn" id="submitBtn">Register</button>

            <div class="login-link">
                Already have an account? <a href="login.jsp">Log in here</a>
            </div>
        </form>
    </div>

    <script>
        // Toggle Password Visibility
        function togglePassword() {
            const passwordField = document.getElementById("password");
            const toggleBtn = document.querySelector(".toggle-password");
            
            if (passwordField.type === "password") {
                passwordField.type = "text";
                toggleBtn.textContent = "Hide";
            } else {
                passwordField.type = "password";
                toggleBtn.textContent = "Show";
            }
        }

        // Real-time Validation for Username
        const usernameInput = document.getElementById('username');
        const usernameError = document.getElementById('usernameError');
        const emailInput = document.getElementById('email');
        const emailError = document.getElementById('emailError');
        const submitBtn = document.getElementById('submitBtn');

        let isUsernameValid = false;
        let isEmailValid = false;

        function checkFormValidity() {
            if (usernameInput.value.length > 0 && emailInput.value.length > 0 && isUsernameValid && isEmailValid) {
                submitBtn.disabled = false;
            } else {
                submitBtn.disabled = true;
            }
        }

        usernameInput.addEventListener('keyup', () => {
            const val = usernameInput.value.trim();
            if(val.length === 0) {
                usernameError.style.display = 'none';
                isUsernameValid = false;
                checkFormValidity();
                return;
            }

            fetch('CheckUserServlet?type=username&value=' + encodeURIComponent(val))
                .then(response => response.json())
                .then(data => {
                    if (data.exists) {
                        usernameError.style.display = 'block';
                        isUsernameValid = false;
                    } else {
                        usernameError.style.display = 'none';
                        isUsernameValid = true;
                    }
                    checkFormValidity();
                });
        });

        emailInput.addEventListener('keyup', () => {
            const val = emailInput.value.trim();
            if(val.length === 0) {
                emailError.style.display = 'none';
                isEmailValid = false;
                checkFormValidity();
                return;
            }

            fetch('CheckUserServlet?type=email&value=' + encodeURIComponent(val))
                .then(response => response.json())
                .then(data => {
                    if (data.exists) {
                        emailError.style.display = 'block';
                        isEmailValid = false;
                    } else {
                        emailError.style.display = 'none';
                        isEmailValid = true;
                    }
                    checkFormValidity();
                });
        });
    </script>
</body>
</html>

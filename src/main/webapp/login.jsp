<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f2f5;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .wrapper {
            display: flex;
            width: 900px;
            min-height: 550px;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0,0,0,0.15);
        }
        /* Left Side - Form */
        .left {
            background: white;
            flex: 1;
            padding: 60px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .left h2 {
            font-size: 32px;
            color: #1a1a2e;
            margin-bottom: 8px;
            font-weight: 700;
        }
        .left p {
            color: #888;
            font-size: 14px;
            margin-bottom: 35px;
        }
        .error {
            background: #fee;
            color: #c00;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
            font-size: 14px;
        }
        .success {
            background: #efe;
            color: #060;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 15px;
            text-align: center;
            font-size: 14px;
        }
        .input-group {
            position: relative;
            margin-bottom: 20px;
        }
        .input-group input {
            width: 100%;
            padding: 14px 14px 14px 45px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s;
            background: #fafafa;
        }
        .input-group input:focus {
            outline: none;
            border-color: #4361ee;
            background: white;
        }
        .input-group .icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #aaa;
            font-size: 16px;
        }
        .forgot {
            text-align: right;
            margin-top: -10px;
            margin-bottom: 20px;
        }
        .forgot a {
            color: #4361ee;
            font-size: 13px;
            text-decoration: none;
        }
        .signin-btn {
            width: 100%;
            padding: 14px;
            background: #4361ee;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }
        .signin-btn:hover { background: #3451d1; }
        .divider {
            text-align: center;
            color: #aaa;
            font-size: 13px;
            margin: 20px 0;
            position: relative;
        }
        .divider::before, .divider::after {
            content: '';
            position: absolute;
            top: 50%;
            width: 38%;
            height: 1px;
            background: #e0e0e0;
        }
        .divider::before { left: 0; }
        .divider::after { right: 0; }
        .social-btns {
            display: flex;
            gap: 12px;
            margin-bottom: 25px;
        }
        .social-btn {
            flex: 1;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            background: white;
            cursor: pointer;
            font-size: 18px;
            transition: border-color 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .social-btn:hover { border-color: #4361ee; }
        .register-link {
            text-align: center;
            font-size: 14px;
            color: #666;
        }
        .register-link a {
            color: #4361ee;
            font-weight: 600;
            text-decoration: none;
        }
        /* Right Side */
        .right {
            background: #1a1a2e;
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 60px 40px;
            position: relative;
            overflow: hidden;
        }
        .right::before {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
            top: -80px;
            left: -80px;
        }
        .right::after {
            content: '';
            position: absolute;
            width: 200px;
            height: 200px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
            bottom: -50px;
            right: -50px;
        }
        .right h2 {
            color: white;
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 15px;
            text-align: center;
        }
        .right p {
            color: rgba(255,255,255,0.6);
            font-size: 15px;
            text-align: center;
            line-height: 1.6;
        }
    </style>
</head>
<body>
<div class="wrapper">
    <!-- Left Side -->
    <div class="left">
        <h2>Welcome Back</h2>
        <p>Sign in to your account to continue your journey</p>

        <% if(request.getAttribute("error") != null) { %>
        <div class="error">${error}</div>
        <% } %>
        <% if(request.getAttribute("success") != null) { %>
        <div class="success">${success}</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/auth/login" method="post">
            <div class="input-group">
                <span class="icon">✉</span>
                <input type="email" name="email" placeholder="Email address" required/>
            </div>
            <div class="input-group">
                <span class="icon">🔒</span>
                <input type="password" name="password" placeholder="Password" required/>
            </div>
            <div class="forgot">
                <a href="#">Forgot Password?</a>
            </div>
            <button type="submit" class="signin-btn">Sign In</button>
        </form>

        <div class="divider">Or continue with</div>

        <div class="social-btns">
            <button class="social-btn">G</button>
            <button class="social-btn">f</button>
            <button class="social-btn">🐦</button>
        </div>

        <div class="register-link">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/auth/register">Create one</a>
        </div>
    </div>

    <!-- Right Side -->
    <div class="right">
        <h2>Hello, Friend</h2>
        <p>Enter your personal details and start your journey with us today</p>
    </div>
</div>
</body>
</html>
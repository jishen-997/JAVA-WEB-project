<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 获取传递过来的消息，如果没有则使用默认消息
    String message = request.getParameter("message");
    String username = request.getParameter("username");
    
    if (message == null || message.trim().isEmpty()) {
        message = "注册成功！";
    }
    
    // 设置3秒后自动跳转到登录页面
    String redirectUrl = "login.jsp";
    if (username != null && !username.trim().isEmpty()) {
        redirectUrl += "?username=" + java.net.URLEncoder.encode(username, "UTF-8");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>注册成功 - 膳食营养管理系统</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta http-equiv="refresh" content="3;url=<%= redirectUrl %>">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Arial', 'Microsoft YaHei', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .success-container {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 50px;
            text-align: center;
            max-width: 500px;
            width: 100%;
            animation: fadeIn 0.5s ease-out;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .success-icon {
            width: 80px;
            height: 80px;
            background-color: #4CAF50;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0 auto 30px;
            animation: scaleIn 0.5s 0.2s both;
        }
        
        @keyframes scaleIn {
            from { transform: scale(0); }
            to { transform: scale(1); }
        }
        
        .success-icon svg {
            width: 40px;
            height: 40px;
            fill: white;
        }
        
        h1 {
            color: #333;
            margin-bottom: 15px;
            font-size: 28px;
        }
        
        .message {
            color: #666;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 25px;
        }
        
        .username {
            color: #2196F3;
            font-weight: bold;
            font-size: 20px;
            margin: 10px 0;
        }
        
        .countdown {
            color: #FF9800;
            font-size: 24px;
            font-weight: bold;
            margin: 20px 0;
        }
        
        .progress-bar {
            width: 100%;
            height: 6px;
            background-color: #f0f0f0;
            border-radius: 3px;
            margin: 25px 0;
            overflow: hidden;
        }
        
        .progress {
            height: 100%;
            background: linear-gradient(90deg, #4CAF50, #8BC34A);
            width: 100%;
            animation: progress 3s linear forwards;
        }
        
        @keyframes progress {
            from { width: 100%; }
            to { width: 0%; }
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        
        .btn {
            padding: 12px 30px;
            border-radius: 50px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
        }
        
        .btn-primary {
            background-color: #2196F3;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #1976D2;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(33, 150, 243, 0.3);
        }
        
        .btn-secondary {
            background-color: #f5f5f5;
            color: #666;
            border: 2px solid #e0e0e0;
        }
        
        .btn-secondary:hover {
            background-color: #e0e0e0;
            transform: translateY(-2px);
        }
        
        .tips {
            margin-top: 30px;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 8px;
            border-left: 4px solid #4CAF50;
            text-align: left;
        }
        
        .tips h3 {
            color: #333;
            margin-bottom: 10px;
            font-size: 16px;
        }
        
        .tips p {
            color: #666;
            font-size: 14px;
            line-height: 1.5;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <div class="success-icon">
            <svg viewBox="0 0 24 24">
                <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/>
            </svg>
        </div>
        
        <h1>恭喜您！</h1>
        
        <div class="message">
            <%= message %>
        </div>
        
        <% if (username != null && !username.trim().isEmpty()) { %>
            <div class="username">
                用户名：<%= username %>
            </div>
        <% } %>
        
        <div class="countdown" id="countdown">3</div>
        
        <div class="progress-bar">
            <div class="progress"></div>
        </div>
        
        <p style="color: #999; margin-bottom: 20px;">
            页面将在 <span id="seconds">3</span> 秒后自动跳转到登录页面
        </p>
        
        <div class="action-buttons">
            <a href="<%= redirectUrl %>" class="btn btn-primary">
                立即登录
            </a>
            <a href="register.jsp" class="btn btn-secondary">
                再注册一个
            </a>
        </div>
        
        <div class="tips">
            <h3>💡 温馨提示：</h3>
            <p>1. 请记住您的用户名和密码</p>
            <p>2. 登录后可以完善个人健康信息</p>
            <p>3. 系统将为您提供个性化的膳食建议</p>
        </div>
    </div>
    
    <script>
        // 倒计时显示
        let seconds = 3;
        const countdownElement = document.getElementById('countdown');
        const secondsElement = document.getElementById('seconds');
        
        const countdownInterval = setInterval(() => {
            seconds--;
            if (seconds <= 0) {
                clearInterval(countdownInterval);
                countdownElement.textContent = '0';
                secondsElement.textContent = '0';
            } else {
                countdownElement.textContent = seconds;
                secondsElement.textContent = seconds;
            }
        }, 1000);
        
        // 如果用户点击了"立即登录"，清除倒计时
        document.querySelector('.btn-primary').addEventListener('click', function() {
            clearInterval(countdownInterval);
        });
    </script>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>膳食营养管理系统 - 登录</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        
        .login-container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            width: 350px;
        }
        
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: bold;
        }
        
        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }
        
        .checkbox-group {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .checkbox-group input {
            margin-right: 8px;
        }
        
        .btn {
            width: 100%;
            padding: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .btn:hover {
            background-color: #45a049;
        }
        
        .register-link {
            text-align: center;
            margin-top: 20px;
        }
        
        .register-link a {
            color: #4CAF50;
            text-decoration: none;
        }
        
        .register-link a:hover {
            text-decoration: underline;
        }
        
        .error-message {
            background-color: #ffebee;
            color: #c62828;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .success-message {
    		background-color: #d4edda;
    		color: #155724;
   			padding: 12px;
    		border: 1px solid #c3e6cb;
   		 	border-radius: 4px;
    		margin-bottom: 20px;
    		text-align: center;
		}
    </style>
</head>
<body>
    <div class="login-container">
        <h2>膳食营养管理系统</h2>
        
        <c:if test="${not empty param.message}">
    		<div class="success-message">
        <c:out value="${param.message}" />
    		</div>
		</c:if>

		<c:if test="${not empty error}">
    		<div class="error-message">${error}</div>
		</c:if>
        
        <form action="login" method="post">
            <div class="form-group">
                <label for="username">用户名：</label>
                <input type="text" id="username" name="username" 
                       value="${cookie.username.value}" 
                       placeholder="请输入用户名" required>
            </div>
            
            <div class="form-group">
                <label for="password">密码：</label>
                <input type="password" id="password" name="password" 
                       placeholder="请输入密码" required>
            </div>
            
            <div class="checkbox-group">
                <input type="checkbox" id="remember" name="remember" 
                       ${not empty cookie.username ? 'checked' : ''}>
                <label for="remember">记住用户名</label>
            </div>
            
            <button type="submit" class="btn">登录</button>
        </form>
        
        <div class="register-link">
            还没有账户？<a href="register.jsp">立即注册</a>
        </div>
    </div>
</body>
</html>
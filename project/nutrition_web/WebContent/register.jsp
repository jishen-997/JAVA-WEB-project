<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>膳食营养管理系统 - 注册</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        
        .register-container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            width: 450px;
            max-width: 100%;
        }
        
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: bold;
            font-size: 14px;
        }
        
        input[type="text"],
        input[type="password"],
        input[type="email"],
        input[type="number"],
        select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }
        
        .form-row {
            display: flex;
            gap: 15px;
        }
        
        .form-row .form-group {
            flex: 1;
        }
        
        .btn {
            width: 100%;
            padding: 12px;
            background-color: #2196F3;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-top: 10px;
        }
        
        .btn:hover {
            background-color: #1976D2;
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
        }
        
        .login-link a {
            color: #2196F3;
            text-decoration: none;
        }
        
        .login-link a:hover {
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
        
        .required::after {
            content: " *";
            color: red;
        }
        
        .form-note {
            font-size: 12px;
            color: #777;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h2>用户注册</h2>
        
        <%-- 显示错误信息 --%>
        <c:if test="${not empty error}">
            <div class="error-message">${error}</div>
        </c:if>
        
        <form action="register" method="post">
            <%-- 基础信息 --%>
    		<div class="form-group">
        		<label for="username">用户名：</label>
        		<input type="text" id="username" name="username" required 
              	 placeholder="3-20位字母、数字或下划线">
    		</div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="password" class="required">密码：</label>
                    <input type="password" id="password" name="password" 
                           placeholder="至少6位字符" 
                           minlength="6" required>
                </div>
                
                <div class="form-group">
                    <label for="confirmPassword" class="required">确认密码：</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" 
                           placeholder="再次输入密码" 
                           minlength="6" required>
                </div>
            </div>
            
            <div class="form-group">
                <label for="email" class="required">邮箱：</label>
                <input type="email" id="email" name="email" 
                       placeholder="请输入有效邮箱地址" required>
            </div>
            
            <%-- 个人信息（可选） --%>
            <div class="form-row">
                <div class="form-group">
                    <label for="age">年龄：</label>
                    <input type="number" id="age" name="age" 
                           min="1" max="150" 
                           placeholder="岁">
                </div>
                
                <div class="form-group">
                    <label for="gender">性别：</label>
                    <select id="gender" name="gender">
                        <option value="">请选择</option>
                        <option value="男">男</option>
                        <option value="女">女</option>
                        <option value="其他">其他</option>
                    </select>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="height">身高：</label>
                    <input type="number" id="height" name="height" 
                           step="0.1" min="50" max="300" 
                           placeholder="厘米">
                    <div class="form-note">例如：175.5</div>
                </div>
                
                <div class="form-group">
                    <label for="weight">体重：</label>
                    <input type="number" id="weight" name="weight" 
                           step="0.1" min="20" max="300" 
                           placeholder="公斤">
                    <div class="form-note">例如：65.2</div>
                </div>
            </div>
            
            <div class="form-group">
                <label for="activityLevel">活动水平：</label>
                <select id="activityLevel" name="activityLevel">
                    <option value="久坐">久坐（办公室工作，很少运动）</option>
                    <option value="轻度活动" selected>轻度活动（每周1-3次轻度运动）</option>
                    <option value="中度活动">中度活动（每周3-5次中等强度运动）</option>
                    <option value="重度活动">重度活动（每天运动或重体力劳动）</option>
                    <option value="极重度活动">极重度活动（专业运动员或高强度训练）</option>
                </select>
            </div>
            
            <button type="submit" class="btn">注册</button>
        </form>
        
        <div class="login-link">
            已有账户？<a href="login.jsp">立即登录</a>
        </div>
    </div>
</body>
</html>
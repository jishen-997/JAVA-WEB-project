<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // 检查用户是否已登录
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    bean.User user = (bean.User) session.getAttribute("user");
%>
<html>
<head>
    <title>膳食营养管理系统 - 仪表盘</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        
        .header {
            background-color: #4CAF50;
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .logout-btn {
            background-color: #f44336;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
        }
        
        .logout-btn:hover {
            background-color: #d32f2f;
        }
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        
        .welcome-section {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .card {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .card h3 {
            color: #333;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
            margin-top: 0;
        }
        
        .info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .info-label {
            color: #666;
            font-weight: bold;
        }
        
        .info-value {
            color: #333;
        }
        
        .bmi-indicator {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
        }
        
        .bmi-underweight { background-color: #ffcc80; color: #e65100; }
        .bmi-normal { background-color: #a5d6a7; color: #2e7d32; }
        .bmi-overweight { background-color: #ffab91; color: #d84315; }
        .bmi-obese { background-color: #ef9a9a; color: #c62828; }
        
        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-top: 20px;
        }
        
        .action-btn {
            background-color: #2196F3;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
            display: inline-block;
            text-align: center;
        }
        
        .action-btn:hover {
            background-color: #1976D2;
        }
        
        .action-btn.secondary {
            background-color: #757575;
        }
        
        .action-btn.secondary:hover {
            background-color: #616161;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>膳食营养管理系统</h1>
        <div class="user-info">
            <span>欢迎，<strong>${sessionScope.username}</strong></span>
            <a href="logout" class="logout-btn">退出登录</a>
        </div>
    </div>
    
    <div class="container">
        <div class="welcome-section">
            <h2>欢迎使用膳食营养管理系统</h2>
            <p>记录您的每日膳食，管理营养摄入，保持健康生活</p>
        </div>
        
        <div class="dashboard-grid">
            <%-- 个人信息卡片 --%>
            <div class="card">
                <h3>个人信息</h3>
                <div class="info-item">
                    <span class="info-label">用户名：</span>
                    <span class="info-value">${user.username}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">邮箱：</span>
                    <span class="info-value">${user.email}</span>
                </div>
                <c:if test="${not empty user.age}">
                    <div class="info-item">
                        <span class="info-label">年龄：</span>
                        <span class="info-value">${user.age} 岁</span>
                    </div>
                </c:if>
                <c:if test="${not empty user.gender}">
                    <div class="info-item">
                        <span class="info-label">性别：</span>
                        <span class="info-value">${user.gender}</span>
                    </div>
                </c:if>
                <c:if test="${not empty user.height and not empty user.weight}">
                    <div class="info-item">
                        <span class="info-label">身高/体重：</span>
                        <span class="info-value">${user.height} cm / ${user.weight} kg</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">BMI指数：</span>
                        <span class="info-value">
                            <c:set var="bmi" value="${user.calculateBMI()}" />
                            <c:if test="${not empty bmi}">
                                ${String.format('%.1f', bmi)}
                                <span class="bmi-indicator bmi-${user.getBMICategory().replace('偏瘦', 'underweight').replace('正常', 'normal').replace('超重', 'overweight').replace('肥胖', 'obese')}">
                                    ${user.getBMICategory()}
                                </span>
                            </c:if>
                            <c:if test="${empty bmi}">--</c:if>
                        </span>
                    </div>
                </c:if>
                <c:if test="${not empty user.activityLevel}">
                    <div class="info-item">
                        <span class="info-label">活动水平：</span>
                        <span class="info-value">${user.activityLevel}</span>
                    </div>
                </c:if>
                <c:if test="${not empty user.createdAt}">
                    <div class="info-item">
                        <span class="info-label">注册时间：</span>
                        <span class="info-value">${user.createdAt}</span>
                    </div>
                </c:if>
            </div>
            
            <%-- 今日营养概览卡片 --%>
            <div class="card">
                <h3>今日营养概览</h3>
                <div class="info-item">
                    <span class="info-label">目标热量：</span>
                    <span class="info-value">${not empty user.dailyCalorieTarget ? user.dailyCalorieTarget : '2000'} 千卡</span>
                </div>
                <div class="info-item">
                    <span class="info-label">已摄入：</span>
                    <span class="info-value">-- 千卡</span>
                </div>
                <div class="info-item">
                    <span class="info-label">剩余：</span>
                    <span class="info-value">-- 千卡</span>
                </div>
                <div class="info-item">
                    <span class="info-label">完成度：</span>
                    <span class="info-value">-- %</span>
                </div>
                <div class="info-item">
                    <span class="info-label">记录餐数：</span>
                    <span class="info-value">0 餐</span>
                </div>
                <a href="diet.jsp" class="action-btn" style="margin-top: 15px; display: block; text-align: center;">
                    开始记录今日膳食
                </a>
            </div>
            
            <%-- 系统功能卡片 --%>
            <div class="card">
                <h3>系统功能</h3>
                <div class="action-buttons">
                    <a href="food.jsp" class="action-btn" style="text-align: center; display: block;">
                        食物数据库查询
                    </a>
                    <a href="diet.jsp" class="action-btn" style="text-align: center; display: block;">
                        记录今日膳食
                    </a>
                    <a href="profile.jsp" class="action-btn secondary" style="text-align: center; display: block;">
                        编辑个人资料
                    </a>
                    <a href="target.jsp" class="action-btn secondary" style="text-align: center; display: block;">
                        设置营养目标
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
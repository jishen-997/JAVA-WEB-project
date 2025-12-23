<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // 检查用户是否已登录
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>食物数据库 - 膳食营养管理系统</title>
    <meta charset="UTF-8">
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
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        
        .content-wrapper {
            display: flex;
            gap: 30px;
        }
        
        .sidebar {
            width: 200px;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .sidebar h3 {
            margin-top: 0;
            color: #333;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
        }
        
        .category-list {
            list-style: none;
            padding: 0;
        }
        
        .category-item {
            margin-bottom: 10px;
        }
        
        .category-link {
            display: block;
            padding: 10px;
            color: #333;
            text-decoration: none;
            border-radius: 4px;
            transition: background-color 0.3s;
        }
        
        .category-link:hover {
            background-color: #f0f0f0;
        }
        
        .category-link.active {
            background-color: #4CAF50;
            color: white;
            font-weight: bold;
        }
        
        .main-content {
            flex: 1;
        }
        
        .search-box {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .search-form {
            display: flex;
            gap: 10px;
        }
        
        .search-input {
            flex: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }
        
        .search-btn {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        
        .search-btn:hover {
            background-color: #45a049;
        }
        
        .stats {
            background: white;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            text-align: center;
            font-size: 14px;
            color: #666;
        }
        
        .highlight {
            color: #4CAF50;
            font-weight: bold;
            font-size: 18px;
        }
        
        .food-table {
            width: 100%;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            border-collapse: collapse;
        }
        
        .food-table th {
            background-color: #4CAF50;
            color: white;
            padding: 15px;
            text-align: left;
        }
        
        .food-table td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }
        
        .food-table tr:hover {
            background-color: #f9f9f9;
        }
        
        .nutrient-badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
            margin-right: 5px;
        }
        
        .protein-badge { background-color: #2196F3; color: white; }
        .fat-badge { background-color: #FF9800; color: white; }
        .carb-badge { background-color: #4CAF50; color: white; }
        
        .action-btns {
            display: flex;
            gap: 10px;
        }
        
        .btn {
            padding: 5px 10px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .btn-detail {
            background-color: #2196F3;
            color: white;
        }
        
        .btn-detail:hover {
            background-color: #1976D2;
        }
        
        .btn-add {
            background-color: #FF9800;
            color: white;
        }
        
        .btn-add:hover {
            background-color: #F57C00;
        }
        
        .no-data {
            text-align: center;
            padding: 50px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            color: #666;
        }
        
        .error-message {
            background-color: #ffebee;
            color: #c62828;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- 顶部导航 -->
    <div class="header">
        <h1>膳食营养管理系统</h1>
        <div>
            <span style="margin-right: 20px;">欢迎，${sessionScope.username}</span>
            <a href="dashboard.jsp" style="color: white; margin-right: 15px;">仪表盘</a>
            <a href="food" style="color: white; margin-right: 15px;">食物查询</a>
            <a href="logout" style="color: white;">退出</a>
        </div>
    </div>
    
    <div class="container">
        <div class="content-wrapper">
            <!-- 侧边栏 -->
            <div class="sidebar">
                <h3>食物分类</h3>
                <ul class="category-list">
                    <li class="category-item">
                        <a href="food" class="category-link ${empty param.category ? 'active' : ''}">
                            全部食物
                        </a>
                    </li>
                    <c:forEach var="category" items="${categories}">
                        <li class="category-item">
                            <a href="food?category=${category}" 
                               class="category-link ${param.category == category ? 'active' : ''}">
                                ${category}
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>
            
            <!-- 主要内容 -->
            <div class="main-content">
                <div class="stats">
                    共 <span class="highlight">${foodCount}</span> 种食物
                </div>
                
                <div class="search-box">
                    <form action="food" method="get" class="search-form">
                        <input type="hidden" name="action" value="search">
                        <input type="text" 
                               name="keyword" 
                               class="search-input" 
                               placeholder="输入食物名称搜索..."
                               value="${searchKeyword}">
                        <button type="submit" class="search-btn">搜索</button>
                    </form>
                </div>
                
                <!-- 错误提示 -->
                <c:if test="${not empty error}">
                    <div class="error-message">${error}</div>
                </c:if>
                
                <!-- 食物列表 -->
                <c:choose>
                    <c:when test="${not empty foodList && foodList.size() > 0}">
                        <table class="food-table">
                            <thead>
                                <tr>
                                    <th>食物名称</th>
                                    <th>分类</th>
                                    <th>热量(千卡)</th>
                                    <th>营养素</th>
                                    <th>操作</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="food" items="${foodList}">
                                    <tr>
                                        <td>
                                            <strong>${food.foodName}</strong>
                                            <c:if test="${not empty food.unit && food.unit != '克'}">
                                                <br><small>单位: ${food.unit}</small>
                                            </c:if>
                                        </td>
                                        <td>${food.category}</td>
                                        <td>
                                            <strong style="color: #4CAF50; font-size: 16px;">
                                                ${food.calories}
                                            </strong>
                                        </td>
                                        <td>
                                            <span class="nutrient-badge protein-badge">蛋白质: ${food.protein}g</span>
                                            <span class="nutrient-badge fat-badge">脂肪: ${food.fat}g</span>
                                            <span class="nutrient-badge carb-badge">碳水: ${food.carbohydrate}g</span>
                                        </td>
                                        <td>
                                            <div class="action-btns">
                                                <a href="foodDetail?id=${food.id}" class="btn btn-detail">查看详情</a>
                                                <a href="diet.jsp?foodId=${food.id}" class="btn btn-add">添加到膳食</a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:when>
                    
                    <c:otherwise>
                        <div class="no-data">
                            <h3>没有找到食物</h3>
                            <p>${not empty searchKeyword ? '请尝试其他搜索关键词' : '该分类暂时没有食物'}</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // 检查用户是否已登录
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // 检查是否有食物数据
    if (request.getAttribute("food") == null) {
        response.sendRedirect("food");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>食物详情 - 膳食营养管理系统</title>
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
            max-width: 1000px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: #2196F3;
            text-decoration: none;
        }
        
        .back-link:hover {
            text-decoration: underline;
        }
        
        .food-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .food-header {
            background: linear-gradient(135deg, #4CAF50, #8BC34A);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .food-title {
            font-size: 28px;
            margin: 0 0 10px 0;
        }
        
        .food-category {
            font-size: 18px;
            opacity: 0.9;
            margin-bottom: 20px;
        }
        
        .calorie-display {
            display: inline-block;
            background: white;
            color: #4CAF50;
            padding: 10px 25px;
            border-radius: 25px;
            font-size: 24px;
            font-weight: bold;
        }
        
        .food-content {
            padding: 30px;
        }
        
        .content-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
        }
        
        @media (max-width: 768px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
        }
        
        .section {
            margin-bottom: 30px;
        }
        
        .section-title {
            color: #333;
            font-size: 20px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #4CAF50;
        }
        
        .nutrient-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
            gap: 15px;
        }
        
        .nutrient-item {
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
        }
        
        .nutrient-label {
            display: block;
            color: #666;
            font-size: 14px;
            margin-bottom: 5px;
        }
        
        .nutrient-value {
            display: block;
            color: #333;
            font-size: 20px;
            font-weight: bold;
        }
        
        .nutrient-unit {
            font-size: 12px;
            color: #999;
        }
        
        .macro-bars {
            margin-top: 20px;
        }
        
        .macro-item {
            margin-bottom: 15px;
        }
        
        .macro-label {
            display: flex;
            justify-content: space-between;
            margin-bottom: 5px;
            font-size: 14px;
            color: #666;
        }
        
        .macro-bar {
            height: 10px;
            background-color: #f0f0f0;
            border-radius: 5px;
            overflow: hidden;
        }
        
        .macro-fill {
            height: 100%;
            border-radius: 5px;
        }
        
        .protein-fill { background-color: #2196F3; }
        .fat-fill { background-color: #FF9800; }
        .carb-fill { background-color: #4CAF50; }
        
        .food-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 30px;
            border-top: 1px solid #eee;
        }
        
        .action-btn {
            padding: 12px 30px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            transition: all 0.3s;
        }
        
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #45a049;
        }
        
        .btn-secondary {
            background-color: #f5f5f5;
            color: #666;
            border: 2px solid #e0e0e0;
        }
        
        .btn-secondary:hover {
            background-color: #e0e0e0;
        }
        
        .error-message {
            background-color: #ffebee;
            color: #c62828;
            padding: 20px;
            border-radius: 8px;
            text-align: center;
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
        <a href="food" class="back-link">← 返回食物列表</a>
        
        <c:choose>
            <c:when test="${not empty error}">
                <div class="error-message">${error}</div>
            </c:when>
            
            <c:when test="${not empty food}">
                <div class="food-card">
                    <div class="food-header">
                        <h1 class="food-title">${food.foodName}</h1>
                        <div class="food-category">
                            分类：${food.category} | 单位：${not empty food.unit ? food.unit : '克'}
                        </div>
                        <div class="calorie-display">${food.calories} 千卡/100g</div>
                    </div>
                    
                    <div class="food-content">
                        <div class="content-grid">
                            <!-- 左侧：核心营养素 -->
                            <div class="section">
                                <h2 class="section-title">核心营养素</h2>
                                <div class="nutrient-grid">
                                    <div class="nutrient-item">
                                        <span class="nutrient-label">热量</span>
                                        <span class="nutrient-value">${food.calories}</span>
                                        <span class="nutrient-unit">千卡</span>
                                    </div>
                                    <div class="nutrient-item">
                                        <span class="nutrient-label">蛋白质</span>
                                        <span class="nutrient-value">${food.protein}</span>
                                        <span class="nutrient-unit">克</span>
                                    </div>
                                    <div class="nutrient-item">
                                        <span class="nutrient-label">脂肪</span>
                                        <span class="nutrient-value">${food.fat}</span>
                                        <span class="nutrient-unit">克</span>
                                    </div>
                                    <div class="nutrient-item">
                                        <span class="nutrient-label">碳水化合物</span>
                                        <span class="nutrient-value">${food.carbohydrate}</span>
                                        <span class="nutrient-unit">克</span>
                                    </div>
                                    <c:if test="${food.fiber > 0}">
                                        <div class="nutrient-item">
                                            <span class="nutrient-label">膳食纤维</span>
                                            <span class="nutrient-value">${food.fiber}</span>
                                            <span class="nutrient-unit">克</span>
                                        </div>
                                    </c:if>
                                    <c:if test="${food.vitaminC > 0}">
                                        <div class="nutrient-item">
                                            <span class="nutrient-label">维生素C</span>
                                            <span class="nutrient-value">${food.vitaminC}</span>
                                            <span class="nutrient-unit">毫克</span>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                            
                            <!-- 右侧：热量比例 -->
                            <div class="section">
                                <h2 class="section-title">热量构成比例</h2>
                                <div class="macro-bars">
                                    <div class="macro-item">
                                        <div class="macro-label">
                                            <span>蛋白质</span>
                                            <span>${String.format('%.1f', food.getProteinCalorieRatio())}%</span>
                                        </div>
                                        <div class="macro-bar">
                                            <div class="macro-fill protein-fill" 
                                                 style="width: ${food.getProteinCalorieRatio()}%"></div>
                                        </div>
                                    </div>
                                    <div class="macro-item">
                                        <div class="macro-label">
                                            <span>脂肪</span>
                                            <span>${String.format('%.1f', food.getFatCalorieRatio())}%</span>
                                        </div>
                                        <div class="macro-bar">
                                            <div class="macro-fill fat-fill" 
                                                 style="width: ${food.getFatCalorieRatio()}%"></div>
                                        </div>
                                    </div>
                                    <div class="macro-item">
                                        <div class="macro-label">
                                            <span>碳水化合物</span>
                                            <span>${String.format('%.1f', food.getCarbCalorieRatio())}%</span>
                                        </div>
                                        <div class="macro-bar">
                                            <div class="macro-fill carb-fill" 
                                                 style="width: ${food.getCarbCalorieRatio()}%"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- 操作按钮 -->
                        <div class="food-actions">
                            <a href="diet.jsp?foodId=${food.id}" class="action-btn btn-primary">
                                🍽️ 添加到今日膳食
                            </a>
                            <a href="food" class="action-btn btn-secondary">
                                🔍 查看其他食物
                            </a>
                        </div>
                    </div>
                </div>
            </c:when>
            
            <c:otherwise>
                <div style="text-align: center; padding: 50px; background: white; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1);">
                    <h3>正在加载食物详情...</h3>
                    <p>如果长时间未显示，请返回食物列表重试</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
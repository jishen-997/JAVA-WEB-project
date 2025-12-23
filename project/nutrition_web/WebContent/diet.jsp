<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page isELIgnored="false" %>
<%
    // 检查用户是否已登录
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    bean.User user = (bean.User) session.getAttribute("user");
    Integer userId = (Integer) session.getAttribute("userId");
    
    // 格式化日期
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    String today = sdf.format(new java.util.Date());
%>
<!DOCTYPE html>
<html>
<head>
    <title>膳食记录 - 膳食营养管理系统</title>
    <meta charset="UTF-8">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
        }
        
        /* 顶部导航 */
        .header {
            background-color: #4CAF50;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .nav-brand {
            font-size: 24px;
            font-weight: bold;
        }
        
        .nav-user {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .nav-link {
            color: white;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        
        .nav-link:hover {
            background-color: rgba(255,255,255,0.1);
        }
        
        .nav-link.active {
            background-color: rgba(255,255,255,0.2);
        }
        
        /* 主要内容 */
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .page-title {
            color: #333;
            font-size: 28px;
        }
        
        .today-date {
            font-size: 16px;
            color: #666;
            background: white;
            padding: 10px 20px;
            border-radius: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        /* 营养概览卡片 */
        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .summary-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        
        .summary-card:hover {
            transform: translateY(-5px);
        }
        
        .card-title {
            color: #666;
            font-size: 14px;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .card-value {
            font-size: 28px;
            font-weight: bold;
            color: #333;
        }
        
        .calorie-value {
            color: #4CAF50;
        }
        
        .protein-value {
            color: #2196F3;
        }
        
        .fat-value {
            color: #FF9800;
        }
        
        .carb-value {
            color: #9C27B0;
        }
        
        .progress-bar {
            height: 8px;
            background-color: #f0f0f0;
            border-radius: 4px;
            margin-top: 15px;
            overflow: hidden;
        }
        
        .progress-fill {
            height: 100%;
            border-radius: 4px;
            transition: width 0.5s ease;
        }
        
        .calorie-progress {
            background: linear-gradient(90deg, #4CAF50, #8BC34A);
        }
        
        .protein-progress {
            background-color: #2196F3;
        }
        
        .fat-progress {
            background-color: #FF9800;
        }
        
        .carb-progress {
            background-color: #9C27B0;
        }
        
        /* 快速添加表单 */
        .quick-add-form {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .form-title {
            color: #333;
            font-size: 20px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #4CAF50;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-label {
            margin-bottom: 8px;
            color: #555;
            font-weight: bold;
            font-size: 14px;
        }
        
        .form-select, .form-input {
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-select:focus, .form-input:focus {
            outline: none;
            border-color: #4CAF50;
        }
        
        .form-textarea {
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            resize: vertical;
            min-height: 80px;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        .btn {
            padding: 12px 30px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            border: none;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #45a049;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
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
        
        /* 今日膳食记录 */
        .diet-records {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .section-title {
            color: #333;
            font-size: 22px;
        }
        
        .meal-tabs {
            display: flex;
            gap: 5px;
            background: #f5f5f5;
            padding: 5px;
            border-radius: 8px;
        }
        
        .meal-tab {
            padding: 10px 20px;
            border: none;
            background: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            color: #666;
            transition: all 0.3s;
        }
        
        .meal-tab:hover {
            background-color: #e0e0e0;
        }
        
        .meal-tab.active {
            background-color: #4CAF50;
            color: white;
        }
        
        .records-table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .records-table th {
            background-color: #f8f9fa;
            color: #666;
            padding: 15px;
            text-align: left;
            font-weight: bold;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .records-table td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .records-table tr:hover {
            background-color: #f9f9f9;
        }
        
        .food-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .food-icon {
            width: 40px;
            height: 40px;
            background-color: #e8f5e9;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #4CAF50;
            font-size: 18px;
        }
        
        .food-details {
            flex: 1;
        }
        
        .food-name {
            font-weight: bold;
            margin-bottom: 3px;
        }
        
        .food-quantity {
            font-size: 14px;
            color: #666;
        }
        
        .nutrient-badges {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }
        
        .nutrient-badge {
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
        }
        
        .calorie-badge {
            background-color: #e8f5e9;
            color: #4CAF50;
        }
        
        .protein-badge {
            background-color: #e3f2fd;
            color: #2196F3;
        }
        
        .fat-badge {
            background-color: #fff3e0;
            color: #FF9800;
        }
        
        .carb-badge {
            background-color: #f3e5f5;
            color: #9C27B0;
        }
        
        .record-actions {
            display: flex;
            gap: 8px;
        }
        
        .action-btn {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 14px;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .edit-btn {
            background-color: #e3f2fd;
            color: #2196F3;
        }
        
        .edit-btn:hover {
            background-color: #bbdefb;
        }
        
        .delete-btn {
            background-color: #ffebee;
            color: #f44336;
        }
        
        .delete-btn:hover {
            background-color: #ffcdd2;
        }
        
        /* 无数据提示 */
        .no-records {
            text-align: center;
            padding: 50px;
            color: #999;
        }
        
        .no-records-icon {
            font-size: 48px;
            margin-bottom: 20px;
            opacity: 0.3;
        }
        
        /* 消息提示 */
        .message-container {
            margin-bottom: 20px;
        }
        
        .success-message {
            background-color: #e8f5e8;
            color: #2e7d32;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #4CAF50;
        }
        
        .error-message {
            background-color: #ffebee;
            color: #c62828;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #f44336;
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .summary-cards {
                grid-template-columns: 1fr;
            }
            
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .records-table {
                display: block;
                overflow-x: auto;
            }
            
            .page-header {
                flex-direction: column;
                align-items: stretch;
            }
        }
        
        /* 食物选择器 */
        .food-selector {
            position: relative;
        }
        
        .food-search-results {
            position: absolute;
            top: 100%;
            left: 0;
            right: 0;
            background: white;
            border: 2px solid #e0e0e0;
            border-top: none;
            border-radius: 0 0 8px 8px;
            max-height: 300px;
            overflow-y: auto;
            z-index: 1000;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            display: none;
        }
        
        .food-search-item {
            padding: 12px;
            cursor: pointer;
            border-bottom: 1px solid #f0f0f0;
            transition: background-color 0.3s;
        }
        
        .food-search-item:hover {
            background-color: #f5f5f5;
        }
        
        .food-search-item.selected {
            background-color: #e8f5e9;
            border-left: 4px solid #4CAF50;
        }
        
        .food-search-name {
            font-weight: bold;
            margin-bottom: 3px;
        }
        
        .food-search-info {
            font-size: 12px;
            color: #666;
            display: flex;
            gap: 10px;
        }
    </style>
</head>
<body>
    <!-- 顶部导航 -->
    <div class="header">
        <div class="nav-brand">膳食营养管理系统</div>
        <div class="nav-user">
            <span>欢迎，${sessionScope.username}</span>
            <a href="dashboard.jsp" class="nav-link">仪表盘</a>
            <a href="food" class="nav-link">食物查询</a>
            <a href="diet" class="nav-link active">膳食记录</a>
            <a href="logout" class="nav-link">退出</a>
        </div>
    </div>
    
    <div class="container">
        <!-- 消息提示 -->
        <div class="message-container">
            <c:if test="${not empty param.success}">
                <div class="success-message">${param.success}</div>
            </c:if>
            <c:if test="${not empty param.error}">
                <div class="error-message">${param.error}</div>
            </c:if>
        </div>
        
        <!-- 页面标题 -->
        <div class="page-header">
            <h1 class="page-title">今日膳食记录</h1>
            <div class="today-date">
                📅 <%= today %>
                <c:if test="${not empty todaySummary}">
                    | 已记录 ${recordCount} 条
                </c:if>
            </div>
        </div>
        
        <!-- 营养概览 -->
        <c:if test="${not empty todaySummary}">
            <div class="summary-cards">
                <div class="summary-card">
                    <div class="card-title">
                        <span>今日热量</span>
                        <span>${String.format('%.0f', todaySummary.getCalorieCompletion())}%</span>
                    </div>
                    <div class="card-value calorie-value">
                        ${String.format('%.0f', todaySummary.getTotalCalories())} / ${String.format('%.0f', todaySummary.getTargetCalories())} 千卡
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill calorie-progress" 
                             style="width: ${todaySummary.getCalorieCompletion() > 100 ? 100 : todaySummary.getCalorieCompletion()}%"></div>
                    </div>
                    <div style="margin-top: 10px; font-size: 14px; color: #666;">
                        剩余: ${String.format('%.0f', todaySummary.getRemainingCalories())} 千卡
                    </div>
                </div>
                
                <div class="summary-card">
                    <div class="card-title">
                        <span>蛋白质</span>
                        <span>${String.format('%.0f', todaySummary.getProteinCompletion())}%</span>
                    </div>
                    <div class="card-value protein-value">
                        ${String.format('%.1f', todaySummary.getTotalProtein())} g
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill protein-progress" 
                             style="width: ${todaySummary.getProteinCompletion() > 100 ? 100 : todaySummary.getProteinCompletion()}%"></div>
                    </div>
                    <div style="margin-top: 10px; font-size: 14px; color: #666;">
                        目标: ${String.format('%.0f', todaySummary.getTargetProtein())} g
                    </div>
                </div>
                
                <div class="summary-card">
                    <div class="card-title">
                        <span>脂肪</span>
                        <span>${String.format('%.0f', todaySummary.getFatCompletion())}%</span>
                    </div>
                    <div class="card-value fat-value">
                        ${String.format('%.1f', todaySummary.getTotalFat())} g
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill fat-progress" 
                             style="width: ${todaySummary.getFatCompletion() > 100 ? 100 : todaySummary.getFatCompletion()}%"></div>
                    </div>
                    <div style="margin-top: 10px; font-size: 14px; color: #666;">
                        目标: ${String.format('%.0f', todaySummary.getTargetFat())} g
                    </div>
                </div>
                
                <div class="summary-card">
                    <div class="card-title">
                        <span>碳水化合物</span>
                        <span>${String.format('%.0f', todaySummary.getCarbohydrateCompletion())}%</span>
                    </div>
                    <div class="card-value carb-value">
                        ${String.format('%.1f', todaySummary.getTotalCarbohydrate())} g
                    </div>
                    <div class="progress-bar">
                        <div class="progress-fill carb-progress" 
                             style="width: ${todaySummary.getCarbohydrateCompletion() > 100 ? 100 : todaySummary.getCarbohydrateCompletion()}%"></div>
                    </div>
                    <div style="margin-top: 10px; font-size: 14px; color: #666;">
                        目标: ${String.format('%.0f', todaySummary.getTargetCarbohydrate())} g
                    </div>
                </div>
            </div>
        </c:if>
        
        <!-- 快速添加表单 -->
        <div class="quick-add-form">
            <h2 class="form-title">添加食物到今日膳食</h2>
            <form id="addDietForm" action="diet" method="post">
                <input type="hidden" name="action" value="add">
                
                <div class="form-grid">
                    <div class="form-group">
                        <label class="form-label">选择食物</label>
                        <select name="foodId" class="form-select" required>
                            <option value="">-- 请选择食物 --</option>
                            <c:forEach var="food" items="${foodList}">
                                <option value="${food.id}" 
                                        <c:if test="${selectedFood != null && selectedFood.id == food.id}">selected</c:if>>
                                    ${food.foodName} (${food.calories}千卡/100${food.unit})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">餐次</label>
                        <select name="mealType" class="form-select" required>
                            <option value="早餐">早餐</option>
                            <option value="午餐">午餐</option>
                            <option value="晚餐">晚餐</option>
                            <option value="加餐">加餐</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">摄入量</label>
                        <div style="display: flex; gap: 10px;">
                            <input type="number" 
                                   name="quantity" 
                                   class="form-input" 
                                   value="${defaultQuantity != null ? defaultQuantity : 100}"
                                   min="1" 
                                   max="10000" 
                                   step="1"
                                   required
                                   style="flex: 1;">
                            <span style="padding: 12px; color: #666;">克</span>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label class="form-label">备注（可选）</label>
                    <textarea name="note" class="form-textarea" placeholder="例如：烹饪方式、特殊说明等"></textarea>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <span>➕</span> 添加记录
                    </button>
                    <a href="food" class="btn btn-secondary">
                        <span>🔍</span> 查找更多食物
                    </a>
                </div>
            </form>
        </div>
        
        <!-- 今日膳食记录 -->
        <div class="diet-records">
            <div class="section-header">
                <h2 class="section-title">今日膳食记录</h2>
                <div class="meal-tabs">
                    <button class="meal-tab active" data-meal="all">全部</button>
                    <button class="meal-tab" data-meal="早餐">早餐</button>
                    <button class="meal-tab" data-meal="午餐">午餐</button>
                    <button class="meal-tab" data-meal="晚餐">晚餐</button>
                    <button class="meal-tab" data-meal="加餐">加餐</button>
                </div>
            </div>
            
            <c:choose>
                <c:when test="${not empty todayRecords && todayRecords.size() > 0}">
                    <table class="records-table">
                        <thead>
                            <tr>
                                <th style="width: 30%;">食物</th>
                                <th style="width: 15%;">餐次</th>
                                <th style="width: 25%;">营养素</th>
                                <th style="width: 15%;">时间</th>
                                <th style="width: 15%;">操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="record" items="${todayRecords}">
                                <tr class="diet-record" data-meal="${record.mealType}">
                                    <td>
                                        <div class="food-info">
                                            <div class="food-icon">
                                                <c:choose>
                                                    <c:when test="${record.mealType == '早餐'}">🌅</c:when>
                                                    <c:when test="${record.mealType == '午餐'}">🌞</c:when>
                                                    <c:when test="${record.mealType == '晚餐'}">🌙</c:when>
                                                    <c:otherwise>🍎</c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="food-details">
                                                <div class="food-name">${record.foodName}</div>
                                                <div class="food-quantity">
                                                    ${record.quantity} ${record.foodUnit}
                                                    <c:if test="${not empty record.note}"> | ${record.note}</c:if>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="meal-badge" style="
                                            display: inline-block;
                                            padding: 5px 12px;
                                            border-radius: 15px;
                                            font-size: 14px;
                                            font-weight: bold;
                                            <c:choose>
                                                <c:when test="${record.mealType == '早餐'}">
                                                    background-color: #fff3e0; color: #f57c00;
                                                </c:when>
                                                <c:when test="${record.mealType == '午餐'}">
                                                    background-color: #e8f5e9; color: #4CAF50;
                                                </c:when>
                                                <c:when test="${record.mealType == '晚餐'}">
                                                    background-color: #e3f2fd; color: #1976d2;
                                                </c:when>
                                                <c:otherwise>
                                                    background-color: #f3e5f5; color: #7b1fa2;
                                                </c:otherwise>
                                            </c:choose>
                                        ">
                                            ${record.mealType}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="nutrient-badges">
                                            <span class="nutrient-badge calorie-badge">
                                                ${String.format('%.0f', record.calories)}千卡
                                            </span>
                                            <span class="nutrient-badge protein-badge">
                                                蛋${String.format('%.1f', record.protein)}g
                                            </span>
                                            <span class="nutrient-badge fat-badge">
                                                脂${String.format('%.1f', record.fat)}g
                                            </span>
                                            <span class="nutrient-badge carb-badge">
                                                碳${String.format('%.1f', record.carbohydrate)}g
                                            </span>
                                        </div>
                                    </td>
                                    <td>
    									<c:if test="${not empty record.createdAt}">
        									<fmt:formatDate value="${record.createdAt}" pattern="HH:mm" />
    									</c:if>
									</td>
                                    <td>
                                        <div class="record-actions">
                                            <button class="action-btn edit-btn" 
                                                    onclick="editRecord(${record.id})">
                                                编辑
                                            </button>
                                            <form action="diet" method="post" style="display: inline;">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="recordId" value="${record.id}">
                                                <button type="submit" class="action-btn delete-btn" 
                                                        onclick="return confirm('确定要删除这条记录吗？')">
                                                    删除
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    
                    <!-- 今日营养小结 -->
                    <c:if test="${not empty todaySummary}">
                        <div style="margin-top: 30px; padding: 20px; background-color: #f8f9fa; border-radius: 8px;">
                            <h3 style="margin-bottom: 15px; color: #333;">📊 今日营养小结</h3>
                            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                                <div>
                                    <div style="font-size: 12px; color: #666; margin-bottom: 5px;">热量构成</div>
                                    <div style="display: flex; align-items: center; gap: 10px;">
                                        <div style="display: flex; gap: 5px;">
                                            <span style="display: inline-block; width: 12px; height: 12px; background-color: #2196F3; border-radius: 2px;"></span>
                                            <span style="font-size: 12px;">蛋白质 ${String.format('%.1f', todaySummary.getProteinCalorieRatio())}%</span>
                                        </div>
                                        <div style="display: flex; gap: 5px;">
                                            <span style="display: inline-block; width: 12px; height: 12px; background-color: #FF9800; border-radius: 2px;"></span>
                                            <span style="font-size: 12px;">脂肪 ${String.format('%.1f', todaySummary.getFatCalorieRatio())}%</span>
                                        </div>
                                        <div style="display: flex; gap: 5px;">
                                            <span style="display: inline-block; width: 12px; height: 12px; background-color: #4CAF50; border-radius: 2px;"></span>
                                            <span style="font-size: 12px;">碳水 ${String.format('%.1f', todaySummary.getCarbCalorieRatio())}%</span>
                                        </div>
                                    </div>
                                </div>
                                <div>
                                    <div style="font-size: 12px; color: #666; margin-bottom: 5px;">各餐热量分布</div>
                                    <div style="display: flex; gap: 15px; font-size: 12px;">
                                        <span>早餐: ${String.format('%.0f', todaySummary.getMealCalories().get('早餐'))}千卡</span>
                                        <span>午餐: ${String.format('%.0f', todaySummary.getMealCalories().get('午餐'))}千卡</span>
                                        <span>晚餐: ${String.format('%.0f', todaySummary.getMealCalories().get('晚餐'))}千卡</span>
                                        <span>加餐: ${String.format('%.0f', todaySummary.getMealCalories().get('加餐'))}千卡</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:if>
                </c:when>
                
                <c:otherwise>
                    <div class="no-records">
                        <div class="no-records-icon">🥗</div>
                        <h3>今日还没有膳食记录</h3>
                        <p>使用上面的表单添加你的第一餐吧！</p>
                        <a href="food" class="btn btn-primary" style="margin-top: 20px;">
                            <span>🔍</span> 去食物库选择食物
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <!-- 近期记录（可选） -->
        <c:if test="${not empty recentRecords && recentRecords.size() > 0}">
            <div class="diet-records">
                <div class="section-header">
                    <h2 class="section-title">近期膳食记录</h2>
                </div>
                <div style="overflow-x: auto;">
                    <table class="records-table" style="min-width: 800px;">
                        <thead>
                            <tr>
                                <th>日期</th>
                                <th>食物</th>
                                <th>餐次</th>
                                <th>摄入量</th>
                                <th>热量</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="record" items="${recentRecords}" begin="0" end="9">
                                <tr>
                                   <td>
    									<c:if test="${not empty record.recordDate}">
        									<fmt:formatDate value="${record.recordDate}" pattern="MM-dd" />
    									</c:if>
									</td>
                                    <td>${record.foodName}</td>
                                    <td>${record.mealType}</td>
                                    <td>${record.quantity} ${record.foodUnit}</td>
                                    <td>${String.format('%.0f', record.calories)}千卡</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>
    </div>
    
    <script>
        // 餐次标签切换
        document.querySelectorAll('.meal-tab').forEach(tab => {
            tab.addEventListener('click', function() {
                const mealType = this.getAttribute('data-meal');
                
                // 更新激活状态
                document.querySelectorAll('.meal-tab').forEach(t => t.classList.remove('active'));
                this.classList.add('active');
                
                // 筛选记录
                document.querySelectorAll('.diet-record').forEach(row => {
                    if (mealType === 'all' || row.getAttribute('data-meal') === mealType) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            });
        });
        
        // 自动计算功能
        document.querySelector('select[name="foodId"]').addEventListener('change', function() {
            const foodId = this.value;
            if (foodId) {
                // 这里可以扩展：根据选择的食物自动填充推荐摄入量
                fetchFoodDetails(foodId);
            }
        });
        
        function fetchFoodDetails(foodId) {
            // 这里可以添加AJAX请求获取食物详情
            console.log('选择了食物ID:', foodId);
        }
        
        function editRecord(recordId) {
            // 这里可以扩展编辑功能
            alert('编辑功能开发中... 记录ID: ' + recordId);
        }
        
        // 实时更新营养概览
        function updateNutritionSummary() {
            fetch('dietAjax?action=getTodaySummary')
                .then(response => response.json())
                .then(data => {
                    if (!data.error) {
                        // 更新页面上的营养数据
                        const calorieElement = document.querySelector('.calorie-value');
                        if (calorieElement) {
                            calorieElement.textContent = 
                                Math.round(data.totalCalories) + ' / ' + 
                                Math.round(data.targetCalories) + ' 千卡';
                        }
                        
                        // 更新进度条
                        const progressFill = document.querySelector('.calorie-progress');
                        const completion = Math.min(data.completion, 100);
                        if (progressFill) {
                            progressFill.style.width = completion + '%';
                        }
                        
                        // 更新完成百分比
                        const percentElement = document.querySelector('.card-title span:last-child');
                        if (percentElement) {
                            percentElement.textContent = Math.round(completion) + '%';
                        }
                    }
                })
                .catch(error => console.error('更新营养数据失败:', error));
        }
        
        // 页面加载完成后，定期更新营养数据（可选）
        document.addEventListener('DOMContentLoaded', function() {
            // 每30秒更新一次（如果需要实时性）
            // setInterval(updateNutritionSummary, 30000);
        });
    </script>
</body>
</html>
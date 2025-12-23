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
    <title>编辑个人资料</title>
    <style>
        /* 复用注册页面的样式，这里简化显示 */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
        }
        
        .profile-container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        
        h2 {
            color: #333;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: bold;
        }
        
        input, select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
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
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        
        .btn:hover {
            background-color: #45a049;
        }
        
        .back-link {
            display: inline-block;
            margin-top: 15px;
            color: #2196F3;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <h2>编辑个人资料</h2>
        
        <c:if test="${not empty param.message}">
            <div style="background-color: #e8f5e8; color: #2e7d32; padding: 10px; border-radius: 4px; margin-bottom: 20px;">
                ${param.message}
            </div>
        </c:if>
        
        <c:if test="${not empty param.error}">
            <div style="background-color: #ffebee; color: #c62828; padding: 10px; border-radius: 4px; margin-bottom: 20px;">
                ${param.error}
            </div>
        </c:if>
        
        <form action="updateProfile" method="post">
            <div class="form-group">
                <label>用户名：</label>
                <input type="text" value="${user.username}" readonly>
                <small style="color: #777;">用户名不可修改</small>
            </div>
            
            <div class="form-group">
                <label for="email">邮箱：</label>
                <input type="email" id="email" name="email" value="${user.email}" required>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="age">年龄：</label>
                    <input type="number" id="age" name="age" value="${user.age}" min="1" max="150">
                </div>
                
                <div class="form-group">
                    <label for="gender">性别：</label>
                    <select id="gender" name="gender">
                        <option value="">请选择</option>
                        <option value="男" ${user.gender == '男' ? 'selected' : ''}>男</option>
                        <option value="女" ${user.gender == '女' ? 'selected' : ''}>女</option>
                        <option value="其他" ${user.gender == '其他' ? 'selected' : ''}>其他</option>
                    </select>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label for="height">身高(cm)：</label>
                    <input type="number" id="height" name="height" value="${user.height}" step="0.1" min="50" max="300">
                </div>
                
                <div class="form-group">
                    <label for="weight">体重(kg)：</label>
                    <input type="number" id="weight" name="weight" value="${user.weight}" step="0.1" min="20" max="300">
                </div>
            </div>
            
            <div class="form-group">
                <label for="activityLevel">活动水平：</label>
                <select id="activityLevel" name="activityLevel">
                    <option value="久坐" ${user.activityLevel == '久坐' ? 'selected' : ''}>久坐（办公室工作，很少运动）</option>
                    <option value="轻度活动" ${user.activityLevel == '轻度活动' ? 'selected' : ''}>轻度活动（每周1-3次轻度运动）</option>
                    <option value="中度活动" ${user.activityLevel == '中度活动' ? 'selected' : ''}>中度活动（每周3-5次中等强度运动）</option>
                    <option value="重度活动" ${user.activityLevel == '重度活动' ? 'selected' : ''}>重度活动（每天运动或重体力劳动）</option>
                    <option value="极重度活动" ${user.activityLevel == '极重度活动' ? 'selected' : ''}>极重度活动（专业运动员或高强度训练）</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="calorieTarget">每日热量目标(千卡)：</label>
                <input type="number" id="calorieTarget" name="calorieTarget" 
                       value="${empty user.dailyCalorieTarget ? 2000 : user.dailyCalorieTarget}" 
                       step="1" min="500" max="10000">
            </div>
            
            <button type="submit" class="btn">保存更改</button>
            <a href="dashboard.jsp" class="back-link">返回仪表盘</a>
        </form>
        
        <%-- 显示BMI信息（如果有身高体重） --%>
        <c:if test="${not empty user.height and not empty user.weight}">
            <div style="margin-top: 30px; padding: 15px; background-color: #f9f9f9; border-radius: 4px;">
                <h3>健康指标</h3>
                <c:set var="bmi" value="${user.calculateBMI()}" />
                <c:if test="${not empty bmi}">
                    <p>BMI指数：${String.format('%.1f', bmi)} (${user.getBMICategory()})</p>
                    
                    <c:choose>
                        <c:when test="${user.getBMICategory() == '偏瘦'}">
                            <p style="color: #e65100;">建议：您的体重偏轻，建议适当增加营养摄入</p>
                        </c:when>
                        <c:when test="${user.getBMICategory() == '正常'}">
                            <p style="color: #2e7d32;">良好：您的体重在正常范围，请保持健康生活习惯</p>
                        </c:when>
                        <c:when test="${user.getBMICategory() == '超重'}">
                            <p style="color: #d84315;">注意：您的体重超重，建议适当控制饮食并增加运动</p>
                        </c:when>
                        <c:when test="${user.getBMICategory() == '肥胖'}">
                            <p style="color: #c62828;">警告：您的体重属于肥胖范围，建议咨询医生并制定减重计划</p>
                        </c:when>
                    </c:choose>
                </c:if>
            </div>
        </c:if>
    </div>
</body>
</html>
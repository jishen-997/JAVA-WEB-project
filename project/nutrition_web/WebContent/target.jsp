<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>营养素目标设置 - 膳食营养管理系统</title>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        h1 {
            color: #333;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 10px;
        }
        
        .form-section {
            margin-bottom: 30px;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
        }
        
        .form-section h3 {
            color: #4CAF50;
            margin-top: 0;
        }
        
        .form-group {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        
        .form-group label {
            width: 200px;
            font-weight: bold;
            color: #555;
        }
        
        .form-group input {
            flex: 1;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        
        .unit {
            margin-left: 10px;
            color: #666;
        }
        
        .btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        
        .btn:hover {
            background-color: #45a049;
        }
        
        .message {
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 20px;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .info-box {
            background-color: #e3f2fd;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #2196F3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>营养素目标设置</h1>
        
        <c:if test="${not empty param.message}">
            <div class="message success">${param.message}</div>
        </c:if>
        
        <c:if test="${not empty param.error}">
            <div class="message error">${param.error}</div>
        </c:if>
        
        <div class="info-box">
            <strong>💡 提示：</strong> 
            设置每日营养素摄入目标。当实际摄入量超过目标的 ${target.warningThreshold}% 时，系统会给出警告。
        </div>
        
        <form action="target" method="post">
            <!-- 宏量营养素 -->
            <div class="form-section">
                <h3>宏量营养素</h3>
                <div class="form-group">
                    <label for="calorieTarget">热量目标：</label>
                    <input type="number" id="calorieTarget" name="calorieTarget" 
                           value="${target.calorieTarget}" step="1" min="500" max="10000" required>
                    <span class="unit">千卡/天</span>
                </div>
                
                <div class="form-group">
                    <label for="proteinTarget">蛋白质目标：</label>
                    <input type="number" id="proteinTarget" name="proteinTarget" 
                           value="${target.proteinTarget}" step="0.1" min="0" max="500" required>
                    <span class="unit">克/天</span>
                </div>
                
                <div class="form-group">
                    <label for="fatTarget">脂肪目标：</label>
                    <input type="number" id="fatTarget" name="fatTarget" 
                           value="${target.fatTarget}" step="0.1" min="0" max="500" required>
                    <span class="unit">克/天</span>
                </div>
                
                <div class="form-group">
                    <label for="carbTarget">碳水化合物目标：</label>
                    <input type="number" id="carbTarget" name="carbTarget" 
                           value="${target.carbohydrateTarget}" step="0.1" min="0" max="1000" required>
                    <span class="unit">克/天</span>
                </div>
                
                <div class="form-group">
                    <label for="fiberTarget">膳食纤维目标：</label>
                    <input type="number" id="fiberTarget" name="fiberTarget" 
                           value="${target.fiberTarget}" step="0.1" min="0" max="100" required>
                    <span class="unit">克/天</span>
                </div>
            </div>
            
            <!-- 微量营养素 -->
            <div class="form-section">
                <h3>微量营养素</h3>
                <div class="form-group">
                    <label for="vitaminCTarget">维生素C目标：</label>
                    <input type="number" id="vitaminCTarget" name="vitaminCTarget" 
                           value="${target.vitaminCTarget}" step="0.1" min="0" max="2000" required>
                    <span class="unit">毫克/天</span>
                </div>
                
                <div class="form-group">
                    <label for="vitaminATarget">维生素A目标：</label>
                    <input type="number" id="vitaminATarget" name="vitaminATarget" 
                           value="${target.vitaminATarget}" step="0.1" min="0" max="5000" required>
                    <span class="unit">微克/天</span>
                </div>
                
                <div class="form-group">
                    <label for="calciumTarget">钙目标：</label>
                    <input type="number" id="calciumTarget" name="calciumTarget" 
                           value="${target.calciumTarget}" step="0.1" min="0" max="5000" required>
                    <span class="unit">毫克/天</span>
                </div>
                
                <div class="form-group">
                    <label for="ironTarget">铁目标：</label>
                    <input type="number" id="ironTarget" name="ironTarget" 
                           value="${target.ironTarget}" step="0.1" min="0" max="100" required>
                    <span class="unit">毫克/天</span>
                </div>
            </div>
            
            <!-- 警告设置 -->
            <div class="form-section">
                <h3>警告设置</h3>
                <div class="form-group">
                    <label for="warningThreshold">警告阈值：</label>
                    <input type="number" id="warningThreshold" name="warningThreshold" 
                           value="${target.warningThreshold}" step="1" min="100" max="200" required>
                    <span class="unit">%（超过目标的百分比时警告）</span>
                </div>
            </div>
            
            <div style="text-align: center; margin-top: 30px;">
                <button type="submit" class="btn">保存设置</button>
                <a href="dashboard.jsp" style="margin-left: 20px; color: #2196F3;">返回仪表盘</a>
            </div>
        </form>
    </div>
</body>
</html>
package servlet;

import bean.User;
import dao.UserDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 重要：避免任何处理，直接转发到注册页面
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 设置字符编码
        request.setCharacterEncoding("UTF-8");
        
        // 获取参数
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = request.getParameter("email");
        
        // 1. 基本验证
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            forwardWithError(request, response, "用户名和密码不能为空");
            return;  // ✅ 必须立即返回
        }
        
        // 2. 验证密码匹配
        if (!password.equals(confirmPassword)) {
            forwardWithError(request, response, "两次输入的密码不一致");
            return;  // ✅ 必须立即返回
        }
        
        // 3. 检查用户名是否存在
        if (userDAO.isUsernameExists(username)) {
            forwardWithError(request, response, "用户名已存在");
            return;  // ✅ 必须立即返回
        }
        
        // 4. 检查邮箱是否存在
        if (userDAO.isEmailExists(email)) {
            forwardWithError(request, response, "邮箱已被注册");
            return;  // ✅ 必须立即返回
        }
        
        // 5. 创建用户对象
        User user = new User(username, password, email);
        
        // 可选字段处理
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String heightStr = request.getParameter("height");
        String weightStr = request.getParameter("weight");
        String activityLevel = request.getParameter("activityLevel");
        
        try {
            if (ageStr != null && !ageStr.trim().isEmpty()) {
                user.setAge(Integer.parseInt(ageStr));
            }
            
            user.setGender(gender != null && !gender.trim().isEmpty() ? gender : "其他");
            
            if (heightStr != null && !heightStr.trim().isEmpty()) {
                user.setHeight(Double.parseDouble(heightStr));
            }
            
            if (weightStr != null && !weightStr.trim().isEmpty()) {
                user.setWeight(Double.parseDouble(weightStr));
            }
            
            user.setActivityLevel(activityLevel != null && !activityLevel.trim().isEmpty() ? 
                                 activityLevel : "中度活动");
        } catch (NumberFormatException e) {
            forwardWithError(request, response, "数字格式错误: " + e.getMessage());
            return;  // ✅ 必须立即返回
        }
        
        // 6. 保存用户
        boolean success = false;
        try {
            success = userDAO.register(user);
        } catch (Exception e) {
            e.printStackTrace();
            forwardWithError(request, response, "数据库错误: " + e.getMessage());
            return;  // ✅ 必须立即返回
        }
        
        // 7. 关键：注册成功后的处理
        if (success) {
            // ✅ 备用方案：转发到成功页面，然后自动跳转
            // 这样能确保用户看到明确的成功反馈
            
            // 传递用户名和成功消息到成功页面
            request.setAttribute("username", username);
            request.setAttribute("successMessage", "注册成功！");
            
            // 使用请求转发到成功页面
            RequestDispatcher dispatcher = request.getRequestDispatcher("register_success.jsp");
            dispatcher.forward(request, response);
            
            // ⚠️ 重要：这里不需要return，因为forward会处理整个响应
            // 但forward之后代码不应该再执行，所以实际上这里应该不会执行到
            
        } else {
            forwardWithError(request, response, "注册失败，请稍后重试");
            // 这里forwardWithError中已经包含return
        }
    }
    
    // ✅ 添加缺失的辅助方法
    private void forwardWithError(HttpServletRequest request, 
                                  HttpServletResponse response, 
                                  String errorMessage) throws ServletException, IOException {
        request.setAttribute("error", errorMessage);
        RequestDispatcher dispatcher = request.getRequestDispatcher("register.jsp");
        dispatcher.forward(request, response);
    }
}
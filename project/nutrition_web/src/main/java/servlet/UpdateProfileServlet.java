package servlet;

import bean.User;
import dao.UserDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 显示个人资料编辑页面
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");
        
        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // 获取表单参数
        String email = request.getParameter("email");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String heightStr = request.getParameter("height");
        String weightStr = request.getParameter("weight");
        String activityLevel = request.getParameter("activityLevel");
        String calorieTargetStr = request.getParameter("calorieTarget");
        
        // 更新用户对象
        currentUser.setEmail(email);
        
        if (ageStr != null && !ageStr.trim().isEmpty()) {
            currentUser.setAge(Integer.parseInt(ageStr));
        } else {
            currentUser.setAge(null);
        }
        
        if (gender != null && !gender.trim().isEmpty()) {
            currentUser.setGender(gender);
        }
        
        if (heightStr != null && !heightStr.trim().isEmpty()) {
            currentUser.setHeight(Double.parseDouble(heightStr));
        } else {
            currentUser.setHeight(null);
        }
        
        if (weightStr != null && !weightStr.trim().isEmpty()) {
            currentUser.setWeight(Double.parseDouble(weightStr));
        } else {
            currentUser.setWeight(null);
        }
        
        if (activityLevel != null && !activityLevel.trim().isEmpty()) {
            currentUser.setActivityLevel(activityLevel);
        }
        
        if (calorieTargetStr != null && !calorieTargetStr.trim().isEmpty()) {
            currentUser.setDailyCalorieTarget(Double.parseDouble(calorieTargetStr));
        } else {
            currentUser.setDailyCalorieTarget(null);
        }
        
        // 更新数据库
        boolean success = userDAO.updateUserDetail(currentUser);
        
        if (success) {
            // 更新session中的用户对象
            session.setAttribute("user", currentUser);
            response.sendRedirect("dashboard.jsp?message=个人资料更新成功");
        } else {
            response.sendRedirect("profile.jsp?error=更新失败，请重试");
        }
    }
}
// servlet/TargetServlet.java
package servlet;

import bean.NutrientTarget;
import dao.NutrientTargetDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/target")
public class TargetServlet extends HttpServlet {
    private NutrientTargetDAO targetDAO = new NutrientTargetDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // 获取用户的营养素目标
        NutrientTarget target = targetDAO.getTargetByUserId(userId);
        if (target == null) {
            // 如果没有目标，创建默认目标
            targetDAO.createDefaultTarget(userId);
            target = targetDAO.getTargetByUserId(userId);
        }
        
        request.setAttribute("target", target);
        request.getRequestDispatcher("target.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            NutrientTarget target = new NutrientTarget();
            target.setUserId(userId);
            target.setCalorieTarget(Double.parseDouble(request.getParameter("calorieTarget")));
            target.setProteinTarget(Double.parseDouble(request.getParameter("proteinTarget")));
            target.setFatTarget(Double.parseDouble(request.getParameter("fatTarget")));
            target.setCarbohydrateTarget(Double.parseDouble(request.getParameter("carbTarget")));
            target.setFiberTarget(Double.parseDouble(request.getParameter("fiberTarget")));
            target.setVitaminCTarget(Double.parseDouble(request.getParameter("vitaminCTarget")));
            target.setVitaminATarget(Double.parseDouble(request.getParameter("vitaminATarget")));
            target.setCalciumTarget(Double.parseDouble(request.getParameter("calciumTarget")));
            target.setIronTarget(Double.parseDouble(request.getParameter("ironTarget")));
            target.setWarningThreshold(Double.parseDouble(request.getParameter("warningThreshold")));
            
            boolean success = targetDAO.updateTarget(target);
            
            if (success) {
                response.sendRedirect("target?message=营养素目标更新成功");
            } else {
                response.sendRedirect("target?error=更新失败");
            }
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("target?error=请输入有效的数字");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("target?error=服务器错误: " + e.getMessage());
        }
    }
}
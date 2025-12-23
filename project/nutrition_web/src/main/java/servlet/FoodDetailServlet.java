package servlet;

import bean.Food;
import dao.FoodDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/foodDetail")
public class FoodDetailServlet extends HttpServlet {
    private FoodDAO foodDAO = new FoodDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("food");
            return;
        }
        
        try {
            int foodId = Integer.parseInt(idParam);
            Food food = foodDAO.getFoodById(foodId);
            
            if (food == null) {
                request.setAttribute("error", "未找到指定的食物");
                request.getRequestDispatcher("food.jsp").forward(request, response);
                return;
            }
            
            request.setAttribute("food", food);
            request.getRequestDispatcher("food_detail.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "食物ID格式不正确");
            request.getRequestDispatcher("food.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "获取食物详情时出错: " + e.getMessage());
            request.getRequestDispatcher("food.jsp").forward(request, response);
        }
    }
}
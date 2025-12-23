package servlet;

import bean.Food;
import dao.FoodDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import java.util.Set;

@WebServlet("/food")
public class FoodServlet extends HttpServlet {
    private FoodDAO foodDAO = new FoodDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String keyword = request.getParameter("keyword");
        String category = request.getParameter("category");
        
        try {
            if ("search".equals(action) && keyword != null && !keyword.trim().isEmpty()) {
                // 搜索食物
                List<Food> foodList = foodDAO.searchFoodsByName(keyword);
                request.setAttribute("foodList", foodList);
                request.setAttribute("searchKeyword", keyword);
                
            } else if (category != null && !category.trim().isEmpty()) {
                // 按分类筛选
                List<Food> foodList = foodDAO.getFoodsByCategory(category);
                request.setAttribute("foodList", foodList);
                request.setAttribute("currentCategory", category);
                
            } else {
                // 显示所有食物
                List<Food> foodList = foodDAO.getAllFoods();
                request.setAttribute("foodList", foodList);
            }
            
            // 获取所有分类（用于侧边栏）
            Set<String> categories = foodDAO.getAllCategories();
            request.setAttribute("categories", categories);
            
            // 获取食物总数
            int foodCount = foodDAO.getFoodCount();
            request.setAttribute("foodCount", foodCount);
            
            // 转发到食物列表页面
            request.getRequestDispatcher("food.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "加载食物数据时出错: " + e.getMessage());
            request.getRequestDispatcher("food.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response); // POST也调用GET方法
    }
}
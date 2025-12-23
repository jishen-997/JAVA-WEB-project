package servlet;

import bean.DietRecord;
import bean.Food;
import bean.DailyNutritionSummary;
import dao.DietDAO;
import dao.FoodDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet("/diet")
public class DietServlet extends HttpServlet {
    private DietDAO dietDAO = new DietDAO();
    private FoodDAO foodDAO = new FoodDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
    	HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        System.out.println("=== DietServlet 开始执行 ===");
        System.out.println("1. 用户ID: " + userId);
        
        if (userId == null) {
            System.out.println("2. 用户未登录，重定向到登录页面");
            response.sendRedirect("login.jsp");
            return;
        }
        
        // ========== 强制获取食物列表 ==========
        List<Food> foodList = null;
        try {
            System.out.println("3. 强制获取食物列表...");
            foodList = foodDAO.getAllFoods();
            System.out.println("4. 查询到食物数量: " + (foodList != null ? foodList.size() : "null"));
            
            // 立即设置到request
            request.setAttribute("foodList", foodList);
            
            // 输出前3个食物作为验证
            if (foodList != null && !foodList.isEmpty()) {
                for (int i = 0; i < Math.min(foodList.size(), 3); i++) {
                    Food f = foodList.get(i);
                    System.out.println("   食物" + (i+1) + ": " + f.getFoodName() + 
                                     " (ID:" + f.getId() + ", 热量:" + f.getCalories() + ")");
                }
            } else {
                System.out.println("⚠️ 警告：foodList为空或没有数据！");
                // 创建一个空的foodList，避免JSP页面报错
                foodList = new ArrayList<>();
                request.setAttribute("foodList", foodList);
            }
        } catch (Exception e) {
            System.out.println("❌ 获取食物列表异常: " + e.getMessage());
            e.printStackTrace();
            // 创建空的foodList避免JSP页面报错
            foodList = new ArrayList<>();
            request.setAttribute("foodList", foodList);
        }
        
        String action = request.getParameter("action");
        String dateParam = request.getParameter("date");
        String foodIdParam = request.getParameter("foodId");
        
        try {
            // 处理日期参数
            Date date = new Date(); // 默认今天
            if (dateParam != null && !dateParam.trim().isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                date = sdf.parse(dateParam);
            }
            
            if ("add".equals(action) && foodIdParam != null) {
                // 添加食物到膳食的页面
                int foodId = Integer.parseInt(foodIdParam);
                Food food = foodDAO.getFoodById(foodId);
                
                if (food != null) {
                    request.setAttribute("selectedFood", food);
                    request.setAttribute("defaultQuantity", 100); // 默认100克
                }
            }
            
            // 获取今日膳食记录
            List<DietRecord> todayRecords = dietDAO.getTodayDietRecords(userId);
            request.setAttribute("todayRecords", todayRecords);
            System.out.println("5. 今日膳食记录数: " + todayRecords.size());
            
            // 获取今日营养汇总
            DailyNutritionSummary todaySummary = dietDAO.getTodayNutritionSummary(userId);
            request.setAttribute("todaySummary", todaySummary);
            
            // 获取最近7天记录（用于历史）
            List<DietRecord> recentRecords = dietDAO.getRecentDietRecords(userId, 7);
            request.setAttribute("recentRecords", recentRecords);
            
            // 获取膳食记录总数
            int recordCount = dietDAO.getDietRecordCount(userId);
            request.setAttribute("recordCount", recordCount);
            
        } catch (Exception e) {
            System.out.println("❌ DietServlet处理异常: " + e.getMessage());
            e.printStackTrace();
            // 注意：即使有异常，foodList也已经设置了！
            request.setAttribute("error", "部分数据加载失败: " + e.getMessage());
        }
        
        // ========== 关键：转发前验证所有属性 ==========
        System.out.println("6. 转发前request所有属性:");
        java.util.Enumeration<String> attrNames = request.getAttributeNames();
        int attrCount = 0;
        while (attrNames.hasMoreElements()) {
            attrCount++;
            String name = attrNames.nextElement();
            Object value = request.getAttribute(name);
            System.out.println("   " + name + " = " + 
                (value instanceof List ? "List[" + ((List<?>)value).size() + "]" : value));
        }
        System.out.println("   共 " + attrCount + " 个属性");
        
        // 转发到膳食记录页面
        System.out.println("7. 转发到diet.jsp");
        request.getRequestDispatcher("diet.jsp").forward(request, response);
        System.out.println("8. 转发完成");
        
        System.out.println("=== DietServlet 执行结束 ===");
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
        
        String action = request.getParameter("action");
        
        try {
            if ("add".equals(action)) {
                // 添加膳食记录
                int foodId = Integer.parseInt(request.getParameter("foodId"));
                String mealType = request.getParameter("mealType");
                double quantity = Double.parseDouble(request.getParameter("quantity"));
                String note = request.getParameter("note");
                
                DietRecord record = new DietRecord(userId, foodId, mealType, quantity);
                record.setNote(note);
                
                boolean success = dietDAO.addDietRecord(record);
                
                if (success) {
                    response.sendRedirect("diet?success=添加成功");
                } else {
                    response.sendRedirect("diet?error=添加失败");
                }
                
            } else if ("delete".equals(action)) {
                // 删除膳食记录
                int recordId = Integer.parseInt(request.getParameter("recordId"));
                
                boolean success = dietDAO.deleteDietRecord(recordId, userId);
                
                if (success) {
                    response.sendRedirect("diet?success=删除成功");
                } else {
                    response.sendRedirect("diet?error=删除失败");
                }
                
            } else if ("update".equals(action)) {
                // 更新膳食记录
                int recordId = Integer.parseInt(request.getParameter("recordId"));
                int foodId = Integer.parseInt(request.getParameter("foodId"));
                String mealType = request.getParameter("mealType");
                double quantity = Double.parseDouble(request.getParameter("quantity"));
                String note = request.getParameter("note");
                
                DietRecord record = new DietRecord(userId, foodId, mealType, quantity);
                record.setId(recordId);
                record.setNote(note);
                
                boolean success = dietDAO.updateDietRecord(record);
                
                if (success) {
                    response.sendRedirect("diet?success=更新成功");
                } else {
                    response.sendRedirect("diet?error=更新失败");
                }
                
            } else {
                response.sendRedirect("diet");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("diet?error=操作失败: " + e.getMessage());
        }
    }
}
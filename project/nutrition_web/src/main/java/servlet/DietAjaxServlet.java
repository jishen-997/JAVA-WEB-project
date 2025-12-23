package servlet;

import bean.DailyNutritionSummary;
import dao.DietDAO;
import com.google.gson.Gson;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/dietAjax")
public class DietAjaxServlet extends HttpServlet {
    private DietDAO dietDAO = new DietDAO();
    private Gson gson = new Gson();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        
        if (userId == null) {
            sendJsonError(response, "未登录");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("getTodaySummary".equals(action)) {
                // 获取今日营养汇总
                DailyNutritionSummary summary = dietDAO.getTodayNutritionSummary(userId);
                
                Map<String, Object> result = new HashMap<>();
                result.put("totalCalories", summary.getTotalCalories());
                result.put("targetCalories", summary.getTargetCalories());
                result.put("completion", summary.getCalorieCompletion());
                result.put("remaining", summary.getRemainingCalories());
                result.put("protein", summary.getTotalProtein());
                result.put("fat", summary.getTotalFat());
                result.put("carbohydrate", summary.getTotalCarbohydrate());
                
                sendJsonResponse(response, result);
                
            } else if ("getDateSummary".equals(action)) {
                // 获取指定日期的营养汇总
                String dateParam = request.getParameter("date");
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date date = sdf.parse(dateParam);
                
                DailyNutritionSummary summary = dietDAO.getDailyNutritionSummary(userId, date);
                
                Map<String, Object> result = new HashMap<>();
                result.put("totalCalories", summary.getTotalCalories());
                result.put("targetCalories", summary.getTargetCalories());
                result.put("completion", summary.getCalorieCompletion());
                
                sendJsonResponse(response, result);
                
            } else {
                sendJsonError(response, "无效的操作");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            sendJsonError(response, "服务器错误: " + e.getMessage());
        }
    }
    
    // 发送JSON响应
    private void sendJsonResponse(HttpServletResponse response, Object data) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(data));
        out.flush();
    }
    
    // 发送JSON错误
    private void sendJsonError(HttpServletResponse response, String message) throws IOException {
        Map<String, Object> error = new HashMap<>();
        error.put("error", true);
        error.put("message", message);
        sendJsonResponse(response, error);
    }
}
package dao;

import bean.DietRecord;
import bean.DailyNutritionSummary;
import bean.NutrientTarget;
import dao.NutrientTargetDAO;
import bean.Food;
import dao.DBUtil;
import java.sql.*;
import java.util.*;
import java.util.Date;

public class DietDAO {
    private FoodDAO foodDAO = new FoodDAO();
    
    // 添加膳食记录
    public boolean addDietRecord(DietRecord record) {
        // 先获取食物信息来计算营养素
        Food food = foodDAO.getFoodById(record.getFoodId());
        if (food == null) {
            return false;
        }
        
        // 计算营养素
        record.calculateNutrition(food);
        
        String sql = "INSERT INTO diet_records (user_id, food_id, meal_type, record_date, quantity, " +
                    "calories, protein, fat, carbohydrate, note) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, record.getUserId());
            pstmt.setInt(2, record.getFoodId());
            pstmt.setString(3, record.getMealType());
            
            // 处理日期
            if (record.getRecordDate() != null) {
                pstmt.setDate(4, new java.sql.Date(record.getRecordDate().getTime()));
            } else {
                pstmt.setDate(4, new java.sql.Date(System.currentTimeMillis()));
            }
            
            pstmt.setDouble(5, record.getQuantity());
            pstmt.setDouble(6, record.getCalories());
            pstmt.setDouble(7, record.getProtein());
            pstmt.setDouble(8, record.getFat());
            pstmt.setDouble(9, record.getCarbohydrate());
            pstmt.setString(10, record.getNote());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 获取用户某天的所有膳食记录（带食物信息）
    public List<DietRecord> getDietRecordsByDate(int userId, Date date) {
        List<DietRecord> records = new ArrayList<>();
        String sql = "SELECT dr.*, f.food_name, f.category, f.unit " +
                    "FROM diet_records dr " +
                    "JOIN foods f ON dr.food_id = f.id " +
                    "WHERE dr.user_id = ? AND dr.record_date = ? " +
                    "ORDER BY " +
                    "CASE dr.meal_type " +
                    "  WHEN '早餐' THEN 1 " +
                    "  WHEN '午餐' THEN 2 " +
                    "  WHEN '晚餐' THEN 3 " +
                    "  WHEN '加餐' THEN 4 " +
                    "END, dr.created_at";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setDate(2, new java.sql.Date(date.getTime()));
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                records.add(resultSetToDietRecord(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return records;
    }
    
    // 获取用户今日的膳食记录
    public List<DietRecord> getTodayDietRecords(int userId) {
        return getDietRecordsByDate(userId, new Date());
    }
    
    // 获取用户最近N天的膳食记录
    public List<DietRecord> getRecentDietRecords(int userId, int days) {
        List<DietRecord> records = new ArrayList<>();
        String sql = "SELECT dr.*, f.food_name, f.category, f.unit " +
                    "FROM diet_records dr " +
                    "JOIN foods f ON dr.food_id = f.id " +
                    "WHERE dr.user_id = ? AND dr.record_date >= DATE_SUB(CURDATE(), INTERVAL ? DAY) " +
                    "ORDER BY dr.record_date DESC, " +
                    "CASE dr.meal_type " +
                    "  WHEN '早餐' THEN 1 " +
                    "  WHEN '午餐' THEN 2 " +
                    "  WHEN '晚餐' THEN 3 " +
                    "  WHEN '加餐' THEN 4 " +
                    "END";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, days);
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                records.add(resultSetToDietRecord(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return records;
    }
    
    // 获取用户某天的营养汇总
    public DailyNutritionSummary getDailyNutritionSummary(int userId, Date date) {
        DailyNutritionSummary summary = new DailyNutritionSummary(date, userId);
        
        String sql = "SELECT " +
                    "SUM(calories) as total_calories, " +
                    "SUM(protein) as total_protein, " +
                    "SUM(fat) as total_fat, " +
                    "SUM(carbohydrate) as total_carbohydrate, " +
                    "meal_type " +
                    "FROM diet_records " +
                    "WHERE user_id = ? AND record_date = ? " +
                    "GROUP BY meal_type";
        
        Map<String, Double> mealCalories = new HashMap<>();
        mealCalories.put("早餐", 0.0);
        mealCalories.put("午餐", 0.0);
        mealCalories.put("晚餐", 0.0);
        mealCalories.put("加餐", 0.0);
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setDate(2, new java.sql.Date(date.getTime()));
            
            ResultSet rs = pstmt.executeQuery();
            double totalCalories = 0;
            double totalProtein = 0;
            double totalFat = 0;
            double totalCarb = 0;
            
            while (rs.next()) {
                double calories = rs.getDouble("total_calories");
                String mealType = rs.getString("meal_type");
                
                totalCalories += calories;
                totalProtein += rs.getDouble("total_protein");
                totalFat += rs.getDouble("total_fat");
                totalCarb += rs.getDouble("total_carbohydrate");
                
                mealCalories.put(mealType, calories);
            }
            
            summary.setTotalCalories(totalCalories);
            summary.setTotalProtein(totalProtein);
            summary.setTotalFat(totalFat);
            summary.setTotalCarbohydrate(totalCarb);
            summary.setMealCalories(mealCalories);
            
            // 设置目标值（这里可以扩展从用户表获取）
            summary.setTargetCalories(2000);
            summary.setTargetProtein(60); // 假设目标蛋白质60克
            summary.setTargetFat(65);     // 假设目标脂肪65克
            summary.setTargetCarbohydrate(300); // 假设目标碳水300克
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        NutrientTargetDAO targetDAO = new NutrientTargetDAO();
        NutrientTarget target = targetDAO.getTargetByUserId(userId);
        
        if (target != null) {
            summary.setTargetCalories(target.getCalorieTarget());
            summary.setTargetProtein(target.getProteinTarget());
            summary.setTargetFat(target.getFatTarget());
            summary.setTargetCarbohydrate(target.getCarbohydrateTarget());
            summary.setWarningThreshold(target.getWarningThreshold());
        } else {
            // 使用默认值
            summary.setTargetCalories(2000);
            summary.setTargetProtein(60);
            summary.setTargetFat(65);
            summary.setTargetCarbohydrate(300);
            summary.setWarningThreshold(110);
        }
        
        return summary;
    }
    
    // 获取用户今日营养汇总
    public DailyNutritionSummary getTodayNutritionSummary(int userId) {
        return getDailyNutritionSummary(userId, new Date());
    }
    
    // 删除膳食记录
    public boolean deleteDietRecord(int recordId, int userId) {
        String sql = "DELETE FROM diet_records WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, recordId);
            pstmt.setInt(2, userId);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 更新膳食记录
    public boolean updateDietRecord(DietRecord record) {
        // 重新计算营养素
        Food food = foodDAO.getFoodById(record.getFoodId());
        if (food == null) {
            return false;
        }
        record.calculateNutrition(food);
        
        String sql = "UPDATE diet_records SET " +
                    "food_id = ?, meal_type = ?, quantity = ?, " +
                    "calories = ?, protein = ?, fat = ?, carbohydrate = ?, note = ? " +
                    "WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, record.getFoodId());
            pstmt.setString(2, record.getMealType());
            pstmt.setDouble(3, record.getQuantity());
            pstmt.setDouble(4, record.getCalories());
            pstmt.setDouble(5, record.getProtein());
            pstmt.setDouble(6, record.getFat());
            pstmt.setDouble(7, record.getCarbohydrate());
            pstmt.setString(8, record.getNote());
            pstmt.setInt(9, record.getId());
            pstmt.setInt(10, record.getUserId());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 统计用户膳食记录数量
    public int getDietRecordCount(int userId) {
        String sql = "SELECT COUNT(*) FROM diet_records WHERE user_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    // 将ResultSet转换为DietRecord对象
    private DietRecord resultSetToDietRecord(ResultSet rs) throws SQLException {
        DietRecord record = new DietRecord();
        
        record.setId(rs.getInt("id"));
        record.setUserId(rs.getInt("user_id"));
        record.setFoodId(rs.getInt("food_id"));
        record.setMealType(rs.getString("meal_type"));
        record.setRecordDate(rs.getDate("record_date"));
        record.setQuantity(rs.getDouble("quantity"));
        
        record.setCalories(rs.getDouble("calories"));
        record.setProtein(rs.getDouble("protein"));
        record.setFat(rs.getDouble("fat"));
        record.setCarbohydrate(rs.getDouble("carbohydrate"));
        
        record.setNote(rs.getString("note"));
        record.setCreatedAt(rs.getTimestamp("created_at"));
        
        // 食物信息
        record.setFoodName(rs.getString("food_name"));
        record.setFoodCategory(rs.getString("category"));
        record.setFoodUnit(rs.getString("unit"));
        
        return record;
    }
}
package dao;

import bean.Food;
import dao.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class FoodDAO {
    
    // 获取所有食物
	public List<Food> getAllFoods() {
	    List<Food> foodList = new ArrayList<>();
	    String sql = "SELECT * FROM foods ORDER BY food_name";
	    
	    System.out.println("📋 FoodDAO.getAllFoods() 执行SQL: " + sql);  // 添加这行日志
	    
	    try (Connection conn = DBUtil.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql);
	         ResultSet rs = pstmt.executeQuery()) {
	        
	        System.out.println("✅ FoodDAO: 数据库连接和查询成功");  // 添加这行日志
	        
	        int count = 0;
	        while (rs.next()) {
	            count++;
	            Food food = new Food();
	            
	            // 特别注意：数据库字段名必须完全匹配
	            food.setId(rs.getInt("id"));
	            food.setFoodName(rs.getString("food_name"));  // 注意是food_name，不是foodName
	            food.setCategory(rs.getString("category"));
	            food.setCalories(rs.getDouble("calories"));
	            food.setProtein(rs.getDouble("protein"));
	            food.setFat(rs.getDouble("fat"));
	            food.setCarbohydrate(rs.getDouble("carbohydrate"));
	            food.setFiber(rs.getDouble("fiber"));
	            food.setVitaminC(rs.getDouble("vitamin_c"));  // 注意是vitamin_c，不是vitaminC
	            food.setUnit(rs.getString("unit"));
	            
	            foodList.add(food);
	        }
	        
	        System.out.println("📊 FoodDAO: 从数据库读取了 " + count + " 条记录");  // 添加这行日志
	        
	    } catch (SQLException e) {
	        System.out.println("❌ FoodDAO: SQL查询错误: " + e.getMessage());  // 添加这行日志
	        e.printStackTrace();
	    }
	    
	    System.out.println("📦 FoodDAO: 返回列表大小 = " + foodList.size());  // 添加这行日志
	    return foodList;
	}
    
    // 根据ID获取食物
    public Food getFoodById(int id) {
        String sql = "SELECT * FROM foods WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return resultSetToFood(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // 根据分类获取食物
    public List<Food> getFoodsByCategory(String category) {
        List<Food> foodList = new ArrayList<>();
        String sql = "SELECT * FROM foods WHERE category = ? ORDER BY food_name";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, category);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                foodList.add(resultSetToFood(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return foodList;
    }
    
    // 搜索食物（按名称）
    public List<Food> searchFoodsByName(String keyword) {
        List<Food> foodList = new ArrayList<>();
        String sql = "SELECT * FROM foods WHERE food_name LIKE ? ORDER BY food_name";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, "%" + keyword + "%");
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                foodList.add(resultSetToFood(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return foodList;
    }
    
    // 获取所有食物分类（去重）
    public Set<String> getAllCategories() {
        Set<String> categories = new HashSet<>();
        String sql = "SELECT DISTINCT category FROM foods WHERE category IS NOT NULL AND category != '' ORDER BY category";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                String category = rs.getString("category");
                if (category != null && !category.trim().isEmpty()) {
                    categories.add(category);
                }
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return categories;
    }
    
    // 添加新食物
    public boolean addFood(Food food) {
        String sql = "INSERT INTO foods (food_name, category, calories, protein, fat, carbohydrate, fiber, vitamin_c, unit) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, food.getFoodName());
            pstmt.setString(2, food.getCategory());
            pstmt.setDouble(3, food.getCalories());
            pstmt.setDouble(4, food.getProtein());
            pstmt.setDouble(5, food.getFat());
            pstmt.setDouble(6, food.getCarbohydrate());
            pstmt.setDouble(7, food.getFiber());
            pstmt.setDouble(8, food.getVitaminC());
            pstmt.setString(9, food.getUnit() != null ? food.getUnit() : "克");
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 更新食物信息
    public boolean updateFood(Food food) {
        String sql = "UPDATE foods SET food_name = ?, category = ?, calories = ?, protein = ?, fat = ?, " +
                    "carbohydrate = ?, fiber = ?, vitamin_c = ?, unit = ? WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, food.getFoodName());
            pstmt.setString(2, food.getCategory());
            pstmt.setDouble(3, food.getCalories());
            pstmt.setDouble(4, food.getProtein());
            pstmt.setDouble(5, food.getFat());
            pstmt.setDouble(6, food.getCarbohydrate());
            pstmt.setDouble(7, food.getFiber());
            pstmt.setDouble(8, food.getVitaminC());
            pstmt.setString(9, food.getUnit());
            pstmt.setInt(10, food.getId());
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 删除食物
    public boolean deleteFood(int id) {
        String sql = "DELETE FROM foods WHERE id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 统计食物数量
    public int getFoodCount() {
        String sql = "SELECT COUNT(*) FROM foods";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    // 将ResultSet转换为Food对象
    private Food resultSetToFood(ResultSet rs) throws SQLException {
        Food food = new Food();
        
        food.setId(rs.getInt("id"));
        food.setFoodName(rs.getString("food_name"));
        food.setCategory(rs.getString("category"));
        food.setCalories(rs.getDouble("calories"));
        food.setProtein(rs.getDouble("protein"));
        food.setFat(rs.getDouble("fat"));
        food.setCarbohydrate(rs.getDouble("carbohydrate"));
        food.setFiber(rs.getDouble("fiber"));
        food.setVitaminC(rs.getDouble("vitamin_c"));
        food.setUnit(rs.getString("unit"));
        
        return food;
    }
}
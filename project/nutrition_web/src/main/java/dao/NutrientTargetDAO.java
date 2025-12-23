package dao;

import bean.NutrientTarget;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NutrientTargetDAO {
    
    // 创建用户营养素目标（默认值）
    public boolean createDefaultTarget(int userId) {
        String sql = "INSERT INTO nutrient_targets (user_id, calorie_target, protein_target, fat_target, " +
                    "carbohydrate_target, fiber_target, vitamin_c_target, vitamin_a_target, " +
                    "calcium_target, iron_target, warning_threshold) " +
                    "VALUES (?, 2000, 60, 65, 300, 25, 100, 800, 800, 15, 110)";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 获取用户的营养素目标
    public NutrientTarget getTargetByUserId(int userId) {
        String sql = "SELECT * FROM nutrient_targets WHERE user_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return resultSetToNutrientTarget(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // 更新营养素目标
    public boolean updateTarget(NutrientTarget target) {
        String sql = "UPDATE nutrient_targets SET " +
                    "calorie_target = ?, protein_target = ?, fat_target = ?, " +
                    "carbohydrate_target = ?, fiber_target = ?, vitamin_c_target = ?, " +
                    "vitamin_a_target = ?, calcium_target = ?, iron_target = ?, " +
                    "warning_threshold = ?, updated_at = CURRENT_TIMESTAMP " +
                    "WHERE user_id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setDouble(1, target.getCalorieTarget());
            pstmt.setDouble(2, target.getProteinTarget());
            pstmt.setDouble(3, target.getFatTarget());
            pstmt.setDouble(4, target.getCarbohydrateTarget());
            pstmt.setDouble(5, target.getFiberTarget());
            pstmt.setDouble(6, target.getVitaminCTarget());
            pstmt.setDouble(7, target.getVitaminATarget());
            pstmt.setDouble(8, target.getCalciumTarget());
            pstmt.setDouble(9, target.getIronTarget());
            pstmt.setDouble(10, target.getWarningThreshold());
            pstmt.setInt(11, target.getUserId());
            
            return pstmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 创建营养素目标表（如果不存在）
    public boolean createTableIfNotExists() {
        String sql = "CREATE TABLE IF NOT EXISTS nutrient_targets (" +
                    "id INT PRIMARY KEY AUTO_INCREMENT, " +
                    "user_id INT UNIQUE NOT NULL, " +
                    "calorie_target DECIMAL(8,2) DEFAULT 2000.00, " +
                    "protein_target DECIMAL(8,2) DEFAULT 60.00, " +
                    "fat_target DECIMAL(8,2) DEFAULT 65.00, " +
                    "carbohydrate_target DECIMAL(8,2) DEFAULT 300.00, " +
                    "fiber_target DECIMAL(8,2) DEFAULT 25.00, " +
                    "vitamin_c_target DECIMAL(8,2) DEFAULT 100.00, " +
                    "vitamin_a_target DECIMAL(8,2) DEFAULT 800.00, " +
                    "calcium_target DECIMAL(8,2) DEFAULT 800.00, " +
                    "iron_target DECIMAL(8,2) DEFAULT 15.00, " +
                    "warning_threshold DECIMAL(5,2) DEFAULT 110.00, " +
                    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, " +
                    "updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, " +
                    "FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE" +
                    ")";
        
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement()) {
            
            stmt.execute(sql);
            return true;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private NutrientTarget resultSetToNutrientTarget(ResultSet rs) throws SQLException {
        NutrientTarget target = new NutrientTarget();
        
        target.setId(rs.getInt("id"));
        target.setUserId(rs.getInt("user_id"));
        target.setCalorieTarget(rs.getDouble("calorie_target"));
        target.setProteinTarget(rs.getDouble("protein_target"));
        target.setFatTarget(rs.getDouble("fat_target"));
        target.setCarbohydrateTarget(rs.getDouble("carbohydrate_target"));
        target.setFiberTarget(rs.getDouble("fiber_target"));
        target.setVitaminCTarget(rs.getDouble("vitamin_c_target"));
        target.setVitaminATarget(rs.getDouble("vitamin_a_target"));
        target.setCalciumTarget(rs.getDouble("calcium_target"));
        target.setIronTarget(rs.getDouble("iron_target"));
        target.setWarningThreshold(rs.getDouble("warning_threshold"));
        target.setCreatedAt(rs.getTimestamp("created_at"));
        target.setUpdatedAt(rs.getTimestamp("updated_at"));
        
        return target;
    }
}
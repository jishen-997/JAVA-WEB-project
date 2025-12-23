package dao;

import bean.User;
import dao.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    
    // 用户注册 - 现在需要操作两个表
    public boolean register(User user) {
        Connection conn = null;
        PreparedStatement pstmtUser = null;
        PreparedStatement pstmtDetail = null;
        
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false); // 开始事务
            
            // 1. 插入 users 表
            String sqlUser = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";
            pstmtUser = conn.prepareStatement(sqlUser, Statement.RETURN_GENERATED_KEYS);
            pstmtUser.setString(1, user.getUsername());
            pstmtUser.setString(2, user.getPassword());
            pstmtUser.setString(3, user.getEmail());
            
            int affectedRows = pstmtUser.executeUpdate();
            if (affectedRows == 0) {
                throw new SQLException("创建用户失败，未插入任何行");
            }
            
            // 获取生成的用户ID
            int userId;
            try (ResultSet generatedKeys = pstmtUser.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    userId = generatedKeys.getInt(1);
                } else {
                    throw new SQLException("创建用户失败，未获取到ID");
                }
            }
            
            // 2. 插入 user_detail 表（只有用户提供了详细信息时才插入）
            boolean hasDetailInfo = user.getAge() != null || user.getGender() != null || 
                                   user.getHeight() != null || user.getWeight() != null || 
                                   user.getActivityLevel() != null;
            
            if (hasDetailInfo) {
                String sqlDetail = "INSERT INTO user_detail (user_id, age, gender, height, weight, activity_level) VALUES (?, ?, ?, ?, ?, ?)";
                pstmtDetail = conn.prepareStatement(sqlDetail);
                pstmtDetail.setInt(1, userId);
                
                if (user.getAge() != null) {
                    pstmtDetail.setInt(2, user.getAge());
                } else {
                    pstmtDetail.setNull(2, Types.INTEGER);
                }
                
                pstmtDetail.setString(3, user.getGender());
                
                if (user.getHeight() != null) {
                    pstmtDetail.setDouble(4, user.getHeight());
                } else {
                    pstmtDetail.setNull(4, Types.DECIMAL);
                }
                
                if (user.getWeight() != null) {
                    pstmtDetail.setDouble(5, user.getWeight());
                } else {
                    pstmtDetail.setNull(5, Types.DECIMAL);
                }
                
                pstmtDetail.setString(6, user.getActivityLevel());
                
                pstmtDetail.executeUpdate();
            }
            
            conn.commit(); // 提交事务
            
            NutrientTargetDAO targetDAO = new NutrientTargetDAO();
            targetDAO.createDefaultTarget(userId);

            System.out.println("✅ 为用户 " + userId + " 创建了默认营养素目标");
            return true;
            
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback(); // 回滚事务
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return false;
        } finally {
            // 关闭资源
            try {
                if (pstmtDetail != null) pstmtDetail.close();
                if (pstmtUser != null) pstmtUser.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    // 用户登录验证 - 现在需要联合查询两个表
    public User login(String username, String password) {
        String sql = "SELECT u.*, ud.* FROM users u LEFT JOIN user_detail ud ON u.id = ud.user_id WHERE u.username = ? AND u.password = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                User user = resultSetToUser(rs);
                
                // 更新最后登录时间（如果需要的话，可以添加到users表）
                // updateLastLogin(user.getId());
                
                return user;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // 检查用户名是否存在
    public boolean isUsernameExists(String username) {
        String sql = "SELECT COUNT(*) FROM users WHERE username = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // 检查邮箱是否存在
    public boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    // 根据ID获取用户（联合查询）
    public User getUserById(int id) {
        String sql = "SELECT u.*, ud.* FROM users u LEFT JOIN user_detail ud ON u.id = ud.user_id WHERE u.id = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return resultSetToUser(rs);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    // 更新用户详细信息
    public boolean updateUserDetail(User user) {
        Connection conn = null;
        PreparedStatement pstmtCheck = null;
        PreparedStatement pstmtInsert = null;
        PreparedStatement pstmtUpdate = null;
        
        try {
            conn = DBUtil.getConnection();
            
            // 1. 检查是否已存在用户详情记录
            String sqlCheck = "SELECT COUNT(*) FROM user_detail WHERE user_id = ?";
            pstmtCheck = conn.prepareStatement(sqlCheck);
            pstmtCheck.setInt(1, user.getId());
            ResultSet rs = pstmtCheck.executeQuery();
            
            boolean detailExists = false;
            if (rs.next()) {
                detailExists = rs.getInt(1) > 0;
            }
            
            if (detailExists) {
                // 2. 更新现有记录
                String sqlUpdate = "UPDATE user_detail SET age = ?, gender = ?, height = ?, weight = ?, activity_level = ?, daily_calorie_target = ? WHERE user_id = ?";
                pstmtUpdate = conn.prepareStatement(sqlUpdate);
                
                if (user.getAge() != null) {
                    pstmtUpdate.setInt(1, user.getAge());
                } else {
                    pstmtUpdate.setNull(1, Types.INTEGER);
                }
                
                pstmtUpdate.setString(2, user.getGender());
                
                if (user.getHeight() != null) {
                    pstmtUpdate.setDouble(3, user.getHeight());
                } else {
                    pstmtUpdate.setNull(3, Types.DECIMAL);
                }
                
                if (user.getWeight() != null) {
                    pstmtUpdate.setDouble(4, user.getWeight());
                } else {
                    pstmtUpdate.setNull(4, Types.DECIMAL);
                }
                
                pstmtUpdate.setString(5, user.getActivityLevel());
                
                if (user.getDailyCalorieTarget() != null) {
                    pstmtUpdate.setDouble(6, user.getDailyCalorieTarget());
                } else {
                    pstmtUpdate.setNull(6, Types.DECIMAL);
                }
                
                pstmtUpdate.setInt(7, user.getId());
                
                return pstmtUpdate.executeUpdate() > 0;
            } else {
                // 3. 插入新记录
                String sqlInsert = "INSERT INTO user_detail (user_id, age, gender, height, weight, activity_level, daily_calorie_target) VALUES (?, ?, ?, ?, ?, ?, ?)";
                pstmtInsert = conn.prepareStatement(sqlInsert);
                pstmtInsert.setInt(1, user.getId());
                
                if (user.getAge() != null) {
                    pstmtInsert.setInt(2, user.getAge());
                } else {
                    pstmtInsert.setNull(2, Types.INTEGER);
                }
                
                pstmtInsert.setString(3, user.getGender());
                
                if (user.getHeight() != null) {
                    pstmtInsert.setDouble(4, user.getHeight());
                } else {
                    pstmtInsert.setNull(4, Types.DECIMAL);
                }
                
                if (user.getWeight() != null) {
                    pstmtInsert.setDouble(5, user.getWeight());
                } else {
                    pstmtInsert.setNull(5, Types.DECIMAL);
                }
                
                pstmtInsert.setString(6, user.getActivityLevel());
                
                if (user.getDailyCalorieTarget() != null) {
                    pstmtInsert.setDouble(7, user.getDailyCalorieTarget());
                } else {
                    pstmtInsert.setNull(7, Types.DECIMAL);
                }
                
                return pstmtInsert.executeUpdate() > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            // 关闭资源
            try {
                if (pstmtUpdate != null) pstmtUpdate.close();
                if (pstmtInsert != null) pstmtInsert.close();
                if (pstmtCheck != null) pstmtCheck.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    // 将联合查询的ResultSet转换为User对象
    private User resultSetToUser(ResultSet rs) throws SQLException {
        User user = new User();
        
        // 设置 users 表的字段
        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setPassword(rs.getString("password"));
        user.setEmail(rs.getString("email"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        
        // 设置 user_detail 表的字段（可能为null）
        try {
            user.setAge(rs.getInt("age"));
            if (rs.wasNull()) user.setAge(null);
            
            user.setGender(rs.getString("gender"));
            
            user.setHeight(rs.getDouble("height"));
            if (rs.wasNull()) user.setHeight(null);
            
            user.setWeight(rs.getDouble("weight"));
            if (rs.wasNull()) user.setWeight(null);
            
            user.setActivityLevel(rs.getString("activity_level"));
            
            user.setDailyCalorieTarget(rs.getDouble("daily_calorie_target"));
            if (rs.wasNull()) user.setDailyCalorieTarget(null);
            
            user.setDetailCreatedAt(rs.getTimestamp("user_detail.created_at"));
            user.setUpdatedAt(rs.getTimestamp("updated_at"));
        } catch (SQLException e) {
            // 如果没有user_detail记录，这些字段保持null
        }
        
        return user;
    }
    
    // 获取所有用户（联合查询）
    public List<User> getAllUsers() {
        List<User> userList = new ArrayList<>();
        String sql = "SELECT u.*, ud.* FROM users u LEFT JOIN user_detail ud ON u.id = ud.user_id ORDER BY u.created_at DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                userList.add(resultSetToUser(rs));
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return userList;
    }
}
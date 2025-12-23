package bean;

import java.io.Serializable;
import java.util.Date;

public class User implements Serializable {
    // 来自 users 表的基本信息
    private int id;
    private String username;
    private String password;
    private String email;
    private Date createdAt;
    
    // 来自 user_detail 表的详细信息
    private Integer age;
    private String gender;
    private Double height;
    private Double weight;
    private String activityLevel;
    private Double dailyCalorieTarget;
    private Date detailCreatedAt;
    private Date updatedAt;
    
    // 无参构造方法
    public User() {}
    
    // 注册用构造方法
    public User(String username, String password, String email) {
        this.username = username;
        this.password = password;
        this.email = email;
    }
    
    // Getter 和 Setter 方法
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
    
    // user_detail 表的 Getter 和 Setter
    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }
    
    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }
    
    public Double getHeight() { return height; }
    public void setHeight(Double height) { this.height = height; }
    
    public Double getWeight() { return weight; }
    public void setWeight(Double weight) { this.weight = weight; }
    
    public String getActivityLevel() { return activityLevel; }
    public void setActivityLevel(String activityLevel) { this.activityLevel = activityLevel; }
    
    public Double getDailyCalorieTarget() { return dailyCalorieTarget; }
    public void setDailyCalorieTarget(Double dailyCalorieTarget) { this.dailyCalorieTarget = dailyCalorieTarget; }
    
    public Date getDetailCreatedAt() { return detailCreatedAt; }
    public void setDetailCreatedAt(Date detailCreatedAt) { this.detailCreatedAt = detailCreatedAt; }
    
    public Date getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Date updatedAt) { this.updatedAt = updatedAt; }
    
    // 判断是否有详细信息的便捷方法
    public boolean hasDetailInfo() {
        return age != null || height != null || weight != null;
    }
    
    // 计算BMI（身体质量指数）的方法
    public Double calculateBMI() {
        if (height != null && weight != null && height > 0) {
            double heightInMeter = height / 100.0;
            return weight / (heightInMeter * heightInMeter);
        }
        return null;
    }
    
    // 获取BMI分类
    public String getBMICategory() {
        Double bmi = calculateBMI();
        if (bmi == null) return "未知";
        
        if (bmi < 18.5) return "偏瘦";
        else if (bmi < 24) return "正常";
        else if (bmi < 28) return "超重";
        else return "肥胖";
    }
}
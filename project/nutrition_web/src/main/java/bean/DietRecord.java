package bean;

import java.io.Serializable;
import java.util.Date;

public class DietRecord implements Serializable {
    private int id;
    private int userId;
    private int foodId;
    private String mealType; // 早餐、午餐、晚餐、加餐
    private Date recordDate;
    private double quantity; // 摄入量
    
    // 营养素计算值
    private double calories;
    private double protein;
    private double fat;
    private double carbohydrate;
    
    private String note;
    private Date createdAt;
    
    // 关联的食物信息（用于显示）
    private String foodName;
    private String foodCategory;
    private String foodUnit;
    
    // 构造方法
    public DietRecord() {}
    
    public DietRecord(int userId, int foodId, String mealType, double quantity) {
        this.userId = userId;
        this.foodId = foodId;
        this.mealType = mealType;
        this.quantity = quantity;
        this.recordDate = new Date();
    }
    
    // Getter 和 Setter 方法
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public int getFoodId() { return foodId; }
    public void setFoodId(int foodId) { this.foodId = foodId; }
    
    public String getMealType() { return mealType; }
    public void setMealType(String mealType) { this.mealType = mealType; }
    
    public Date getRecordDate() { return recordDate; }
    public void setRecordDate(Date recordDate) { this.recordDate = recordDate; }
    
    public double getQuantity() { return quantity; }
    public void setQuantity(double quantity) { this.quantity = quantity; }
    
    public double getCalories() { return calories; }
    public void setCalories(double calories) { this.calories = calories; }
    
    public double getProtein() { return protein; }
    public void setProtein(double protein) { this.protein = protein; }
    
    public double getFat() { return fat; }
    public void setFat(double fat) { this.fat = fat; }
    
    public double getCarbohydrate() { return carbohydrate; }
    public void setCarbohydrate(double carbohydrate) { this.carbohydrate = carbohydrate; }
    
    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }
    
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
    
    public String getFoodName() { return foodName; }
    public void setFoodName(String foodName) { this.foodName = foodName; }
    
    public String getFoodCategory() { return foodCategory; }
    public void setFoodCategory(String foodCategory) { this.foodCategory = foodCategory; }
    
    public String getFoodUnit() { return foodUnit; }
    public void setFoodUnit(String foodUnit) { this.foodUnit = foodUnit; }
    
    // 计算营养素的方法（根据食物营养含量和摄入量）
    public void calculateNutrition(Food food) {
        if (food != null) {
            double ratio = quantity / 100.0; // 默认食物表是每100克的含量
            this.calories = food.getCalories() * ratio;
            this.protein = food.getProtein() * ratio;
            this.fat = food.getFat() * ratio;
            this.carbohydrate = food.getCarbohydrate() * ratio;
        }
    }
    
    @Override
    public String toString() {
        return mealType + ": " + foodName + " " + quantity + foodUnit + 
               " (" + calories + "千卡)";
    }
}
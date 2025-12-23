package bean;

import java.io.Serializable;
import java.util.Date;

public class Food implements Serializable {
    private int id;
    private String foodName;
    private String category;
    private double calories;
    private double protein;
    private double fat;
    private double carbohydrate;
    private double fiber;
    private double vitaminC;
    private String unit;
    
    // 构造方法
    public Food() {}
    
    public Food(String foodName, String category, double calories, double protein, double fat, double carbohydrate) {
        this.foodName = foodName;
        this.category = category;
        this.calories = calories;
        this.protein = protein;
        this.fat = fat;
        this.carbohydrate = carbohydrate;
    }
    
    // Getter 和 Setter 方法
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getFoodName() { return foodName; }
    public void setFoodName(String foodName) { this.foodName = foodName; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public double getCalories() { return calories; }
    public void setCalories(double calories) { this.calories = calories; }
    
    public double getProtein() { return protein; }
    public void setProtein(double protein) { this.protein = protein; }
    
    public double getFat() { return fat; }
    public void setFat(double fat) { this.fat = fat; }
    
    public double getCarbohydrate() { return carbohydrate; }
    public void setCarbohydrate(double carbohydrate) { this.carbohydrate = carbohydrate; }
    
    public double getFiber() { return fiber; }
    public void setFiber(double fiber) { this.fiber = fiber; }
    
    public double getVitaminC() { return vitaminC; }
    public void setVitaminC(double vitaminC) { this.vitaminC = vitaminC; }
    
    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }
    
    // 计算总热量（三大营养素的热量）
    public double calculateTotalCalories() {
        // 蛋白质: 4千卡/克, 脂肪: 9千卡/克, 碳水化合物: 4千卡/克
        return (protein * 4) + (fat * 9) + (carbohydrate * 4);
    }
    
    // 获取营养素比例
    public double getProteinCalorieRatio() {
        double total = calculateTotalCalories();
        return total > 0 ? (protein * 4) / total * 100 : 0;
    }
    
    public double getFatCalorieRatio() {
        double total = calculateTotalCalories();
        return total > 0 ? (fat * 9) / total * 100 : 0;
    }
    
    public double getCarbCalorieRatio() {
        double total = calculateTotalCalories();
        return total > 0 ? (carbohydrate * 4) / total * 100 : 0;
    }
    
    @Override
    public String toString() {
        return foodName + " (" + calories + "千卡)";
    }
}
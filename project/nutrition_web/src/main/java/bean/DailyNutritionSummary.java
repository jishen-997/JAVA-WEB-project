package bean;

import java.io.Serializable;
import java.util.Date;
import java.util.Map;

public class DailyNutritionSummary implements Serializable {
    private Date date;
    private int userId;
    
    // 总摄入量
    private double totalCalories;
    private double totalProtein;
    private double totalFat;
    private double totalCarbohydrate;
    
    // 目标摄入量
    private double targetCalories = 2000; // 默认2000千卡
    private double targetProtein;
    private double targetFat;
    private double targetCarbohydrate;
    
    // 各餐摄入量
    private Map<String, Double> mealCalories; // 早餐、午餐、晚餐、加餐
    
    // 构造方法
    public DailyNutritionSummary() {}
    
    public DailyNutritionSummary(Date date, int userId) {
        this.date = date;
        this.userId = userId;
    }
    
    // Getter 和 Setter 方法
    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public double getTotalCalories() { return totalCalories; }
    public void setTotalCalories(double totalCalories) { this.totalCalories = totalCalories; }
    
    public double getTotalProtein() { return totalProtein; }
    public void setTotalProtein(double totalProtein) { this.totalProtein = totalProtein; }
    
    public double getTotalFat() { return totalFat; }
    public void setTotalFat(double totalFat) { this.totalFat = totalFat; }
    
    public double getTotalCarbohydrate() { return totalCarbohydrate; }
    public void setTotalCarbohydrate(double totalCarbohydrate) { this.totalCarbohydrate = totalCarbohydrate; }
    
    public double getTargetCalories() { return targetCalories; }
    public void setTargetCalories(double targetCalories) { this.targetCalories = targetCalories; }
    
    public double getTargetProtein() { return targetProtein; }
    public void setTargetProtein(double targetProtein) { this.targetProtein = targetProtein; }
    
    public double getTargetFat() { return targetFat; }
    public void setTargetFat(double targetFat) { this.targetFat = targetFat; }
    
    public double getTargetCarbohydrate() { return targetCarbohydrate; }
    public void setTargetCarbohydrate(double targetCarbohydrate) { this.targetCarbohydrate = targetCarbohydrate; }
    
    public Map<String, Double> getMealCalories() { return mealCalories; }
    public void setMealCalories(Map<String, Double> mealCalories) { this.mealCalories = mealCalories; }
    
    // 计算完成百分比
    public double getCalorieCompletion() {
        return targetCalories > 0 ? (totalCalories / targetCalories) * 100 : 0;
    }
    
    public double getProteinCompletion() {
        return targetProtein > 0 ? (totalProtein / targetProtein) * 100 : 0;
    }
    
    public double getFatCompletion() {
        return targetFat > 0 ? (totalFat / targetFat) * 100 : 0;
    }
    
    public double getCarbohydrateCompletion() {
        return targetCarbohydrate > 0 ? (totalCarbohydrate / targetCarbohydrate) * 100 : 0;
    }
    
    // 获取状态（用于CSS样式）
    public String getCalorieStatus() {
        double percent = getCalorieCompletion();
        if (percent < 80) return "good";
        else if (percent <= 100) return "warning";
        else return "danger";
    }
    
    // 获取剩余热量
    public double getRemainingCalories() {
        return targetCalories - totalCalories;
    }
    
    // 获取三大营养素热量比例
    public double getProteinCalorieRatio() {
        double total = totalProtein * 4 + totalFat * 9 + totalCarbohydrate * 4;
        return total > 0 ? (totalProtein * 4) / total * 100 : 0;
    }
    
    public double getFatCalorieRatio() {
        double total = totalProtein * 4 + totalFat * 9 + totalCarbohydrate * 4;
        return total > 0 ? (totalFat * 9) / total * 100 : 0;
    }
    
    public double getCarbCalorieRatio() {
        double total = totalProtein * 4 + totalFat * 9 + totalCarbohydrate * 4;
        return total > 0 ? (totalCarbohydrate * 4) / total * 100 : 0;
    }
    
    public void setTargetFromNutrientTarget(NutrientTarget target) {
        if (target != null) {
            this.targetCalories = target.getCalorieTarget();
            this.targetProtein = target.getProteinTarget();
            this.targetFat = target.getFatTarget();
            this.targetCarbohydrate = target.getCarbohydrateTarget();
        }
    }

    // 添加检查警告的方法
    public boolean isCalorieExceedWarning() {
        return getCalorieCompletion() > warningThreshold;
    }

    public boolean isProteinExceedWarning() {
        return getProteinCompletion() > warningThreshold;
    }

    public boolean isFatExceedWarning() {
        return getFatCompletion() > warningThreshold;
    }

    public boolean isCarbExceedWarning() {
        return getCarbohydrateCompletion() > warningThreshold;
    }

    // 添加字段
    private double warningThreshold = 110;

    public double getWarningThreshold() { return warningThreshold; }
    public void setWarningThreshold(double warningThreshold) { 
        this.warningThreshold = warningThreshold; 
    }
}
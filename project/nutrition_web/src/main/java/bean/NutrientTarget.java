// bean/NutrientTarget.java
package bean;

import java.io.Serializable;
import java.util.Date;

public class NutrientTarget implements Serializable {
    private int id;
    private int userId;
    private double calorieTarget;
    private double proteinTarget;
    private double fatTarget;
    private double carbohydrateTarget;
    private double fiberTarget;
    private double vitaminCTarget;
    private double vitaminATarget;
    private double calciumTarget;
    private double ironTarget;
    private double warningThreshold; // 警告阈值，默认110%
    private Date createdAt;
    private Date updatedAt;
    
    public NutrientTarget() {
        // 默认值
        this.calorieTarget = 2000;
        this.proteinTarget = 60;       // 60克
        this.fatTarget = 65;           // 65克
        this.carbohydrateTarget = 300; // 300克
        this.fiberTarget = 25;         // 25克
        this.vitaminCTarget = 100;     // 100毫克
        this.vitaminATarget = 800;     // 800微克
        this.calciumTarget = 800;      // 800毫克
        this.ironTarget = 15;          // 15毫克
        this.warningThreshold = 110;   // 110%
    }
    
    // Getter 和 Setter 方法
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public double getCalorieTarget() { return calorieTarget; }
    public void setCalorieTarget(double calorieTarget) { this.calorieTarget = calorieTarget; }
    
    public double getProteinTarget() { return proteinTarget; }
    public void setProteinTarget(double proteinTarget) { this.proteinTarget = proteinTarget; }
    
    public double getFatTarget() { return fatTarget; }
    public void setFatTarget(double fatTarget) { this.fatTarget = fatTarget; }
    
    public double getCarbohydrateTarget() { return carbohydrateTarget; }
    public void setCarbohydrateTarget(double carbohydrateTarget) { this.carbohydrateTarget = carbohydrateTarget; }
    
    public double getFiberTarget() { return fiberTarget; }
    public void setFiberTarget(double fiberTarget) { this.fiberTarget = fiberTarget; }
    
    public double getVitaminCTarget() { return vitaminCTarget; }
    public void setVitaminCTarget(double vitaminCTarget) { this.vitaminCTarget = vitaminCTarget; }
    
    public double getVitaminATarget() { return vitaminATarget; }
    public void setVitaminATarget(double vitaminATarget) { this.vitaminATarget = vitaminATarget; }
    
    public double getCalciumTarget() { return calciumTarget; }
    public void setCalciumTarget(double calciumTarget) { this.calciumTarget = calciumTarget; }
    
    public double getIronTarget() { return ironTarget; }
    public void setIronTarget(double ironTarget) { this.ironTarget = ironTarget; }
    
    public double getWarningThreshold() { return warningThreshold; }
    public void setWarningThreshold(double warningThreshold) { this.warningThreshold = warningThreshold; }
    
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
    
    public Date getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Date updatedAt) { this.updatedAt = updatedAt; }
}
# 📱 Realtime BMI Calculator

A Flutter app to calculate **Body Mass Index (BMI)** in real-time with sliders for height and weight.  
The app also shows **BMI categories**, changes colors, and displays **stage images** dynamically.

---

## 🧠 Logic Used
- **BMI Formula**:  
  \[
  \text{BMI} = \frac{\text{Weight (kg)}}{(\text{Height (m)})^2}
  \]
- **Category Logic**:
    - BMI < 16 → Severely Underweight ❗ (extreme.png)
    - 16 ≤ BMI < 18.5 → Underweight 🥗 (underweight.png)
    - 18.5 ≤ BMI < 25 → Normal ✅ (normal.png)
    - 25 ≤ BMI < 30 → Overweight ⚠️ (overweight.png)
    - BMI ≥ 30 → Obese 🚨 / Extremely Obese 🛑 (obese.png)

- Uses **AnimatedContainer** and **AnimatedSwitcher** for smooth UI updates.
- Reset button restores default height & weight.
- Dark-themed UI with colored borders representing BMI stage.

---

## 📸 Screenshots
| Normal BMI                              | Underweight                                  | Obese                                  |
|-----------------------------------------|----------------------------------------------|----------------------------------------|
| ![Normal](screenshots/Screenshot_1.png) | ![Underweight](screenshots/Screenshot_2.png) | ![Obese](screenshots/Screenshot_3.png) |


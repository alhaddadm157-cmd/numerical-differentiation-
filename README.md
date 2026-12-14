# Numerical Differentiation — Finite Differences, Higher-Order Derivatives & Richardson Extrapolation

A comprehensive Numerical Methods project (Chapter 6) covering first-order finite difference approximations, higher-order derivative formulas, truncation error analysis, and Richardson extrapolation with MATLAB implementations.

## أعضاء الفريق — Team Contributors

| # | الاسم بالكامل |
| :---: | :--- |
| 1 | محمد عبدالعاطي أحمد عبدالفتاح سالم |
| 2 | موريس جرجس إبراهيم |
| 3 | حمدي مصطفى دراج |
| 4 | حسن أحمد حسن أبوشنب |
| 5 | أكرم أسامة حمدي رشدان |
| 6 | أبانوب مراد كرم |
| 7 | إبراهيم محمد عبدالحميد شحاتة |
| 8 | وسيم السيد السنهوري |

## Key Formulas & Relations

### 1. First-Order Finite Differences
- **Forward Difference** — Error O(h):
  f'(x) ≈ [ f(x + h) - f(x) ] / h

- **Backward Difference** — Error O(h): 
  f'(x) ≈ [ f(x) - f(x - h) ] / h

- **Centered Difference** — Error O(h²):
  f'(x) ≈ [ f(x + h) - f(x - h) ] / (2h)

### 2. Higher-Order Central Derivatives — Error O(h²)
- **Second Derivative**:
  f''(x) ≈ [ f(x + h) - 2f(x) + f(x - h) ] / h²

- **Third Derivative**:
  f'''(x) ≈ [ f(x + 2h) - 2f(x + h) + 2f(x - h) - f(x - 2h) ] / (2h³)

- **Fourth Derivative**:
  f⁽⁴⁾(x) ≈ [ f(x + 2h) - 4f(x + h) + 6f(x) - 4f(x - h) + f(x - 2h) ] / h⁴

### 3. Richardson Extrapolation
- **Two-Step Formula** — Error O(h⁴):
  f'(x) ≈ [ 4φ(h/2) - φ(h) ] / 3

- **Richardson Table Recurrence Formulas**:
  D(n,0) = φ(h / 2ⁿ)
  D(n,m) = [ 4ᵐ D(n,m-1) - D(n-1,m-1) ] / (4ᵐ - 1)

## Repository Overview

1. **Lecture Presentation** (`Numerical_Differentiation_Chapter_6.pptx`)
2. **MATLAB Source Codes**
   - `codes/numerical_differentiation.m` — First-order finite differences (forward, backward, centered) with error analysis
   - `codes/richardson_two_step.m` — Two-step Richardson extrapolation comparison
   - `codes/richardson_table.m` — Richardson extrapolation table for x^cos(x)
1. **Lecture Presentation** (`Numerical_Differentiation_Chapter_6.pptx`)
2. **MATLAB Source Codes** (`codes/numerical_differentiation.m`)

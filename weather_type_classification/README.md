# Weather Type Classification (ML)

Мультиклассовая классификация типа погоды на синтетическом датасете с шумом и выбросами.
Проект включает EDA, обработку выбросов, препроцессинг, обучение моделей и сравнение результатов.

## Problem / Objective
Датасет синтетически сгенерирован и содержит нереалистичные экстремальные значения (например, влажность > 100%, температура > 100°C),
что делает его удобным для практики:
- обнаружения и обработки выбросов
- подготовки признаков
- сравнения классификаторов

**Research question:**  
How accurately can various classification models predict weather conditions using noisy and outlier-rich synthetic data?

## Dataset
**Rows:** 13,200  
**Features:** 10 + target  
**Target classes:** Rainy, Sunny, Cloudy, Snowy (сбалансированы: 3,300 каждой)

### Features
- Temperature (°C)
- Humidity (%)
- Wind Speed (km/h)
- Precipitation (%)
- Cloud Cover (categorical)
- Atmospheric Pressure (hPa)
- UV Index
- Season (categorical)
- Visibility (km)
- Location (categorical)

## Project Pipeline
1. **EDA**
   - распределения числовых признаков, countplots для категорий
   - корреляционная матрица
   - pairplot / violinplot
2. **Outlier Handling**
   - IQR-based clipping через кастомный трансформер `OutlierRemover`
   - цель: сохранить строки, но “сжать” экстремальные значения
3. **Preprocessing**
   - OneHotEncoding для категориальных признаков
   - StandardScaler для числовых признаков
   - Pipeline + ColumnTransformer
4. **Models**
   - KNN
   - Logistic Regression
   - Decision Tree
   - Random Forest
5. **Evaluation**
   - train/test split (stratified)
   - classification report (precision/recall/F1)
   - confusion matrices
   - 5-fold cross-validation
   - hyperparameter tuning (GridSearchCV)
   - learning curves
6. **Visualization**
   - PCA (2 компоненты) + decision boundaries (для интерпретации)
   - сравнение моделей по ошибкам и стабильности

## Results (Test set)
- **KNN:** ~0.90 accuracy  
- **Logistic Regression:** ~0.87 accuracy  
- **Decision Tree:** ~0.91 accuracy  
- **Random Forest:** ~0.91 accuracy (лучшее и наиболее стабильное качество)

**Best model:** Random Forest  
(наиболее стабильная точность и лучшая обобщающая способность по CV)

## Key Findings
- Данные хорошо разделимы для **Snowy** (температура) и **Sunny** (UV + отсутствие осадков).
- Самая сложная граница — **Rainy vs Cloudy** (похожие условия при слабых осадках).
- Logistic Regression даёт underfitting (линейная модель недостаточно гибкая).
- KNN и одиночное дерево склонны к overfitting (видно по learning curves и границам решений).
- Random Forest снижает variance и остаётся наиболее надёжным вариантом.


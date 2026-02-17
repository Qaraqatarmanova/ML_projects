# Прогнозирование успеваемости студентов (классификация + регрессия)

Проект по классическому машинному обучению, который решает две задачи на одном датасете:
1) **Классификация** — предсказать факт сдачи экзамена (`pass_exam`, 1/0)  
2) **Регрессия** — предсказать точный балл экзамена (`exam_score`)

## Данные
CSV-датасет на **20 000** наблюдений. Признаки включают возраст, учебные часы, посещаемость, сон, курс, доступ к интернету и др.

## Что сделано
- Проведён первичный анализ данных (EDA): распределения, баланс классов, пропуски, выбросы  
- Подготовлен пайплайн предобработки через `ColumnTransformer`:
  - Ordinal encoding для упорядоченных признаков (`sleep_quality`, `facility_rating`, `exam_difficulty`)
  - One-Hot encoding для номинальных категорий (`gender`, `course`, `internet_access`, `study_method`)
  - Масштабирование числовых признаков (`StandardScaler`)
- Сравнены модели **baseline** (простая обработка) и **улучшенные** (с предобработкой)
- Добавлен feature engineering:
  - признак взаимодействия `study_sleep_score = study_hours * sleep_hours`
  - возрастные группы (teen / 20–22 / 23+)

## Модели
**Классификация:** Logistic Regression, KNN, Decision Tree, Random Forest, XGBoost  
**Регрессия:** Linear Regression, Ridge, Decision Tree, Random Forest, XGBoost

## Результаты
**Лучшая модель (классификация): Logistic Regression**
- Accuracy: ~0.831  
- F1-score: ~0.814  
- ROC-AUC: ~0.918  

**Лучшая модель (регрессия): Linear Regression**
- R²: ~0.733  
- MAE: ~7.862  
- RMSE: ~9.770  

## Технологии
Python, Pandas, NumPy, Scikit-learn, Matplotlib/Seaborn, XGBoost

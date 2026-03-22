# 🚀 SimpleGym 2.0 - Быстрый старт для разработчика

## 📁 Структура проекта

```
SimpleGym/
├── ViewController.swift              # ✅ Основной экран с улучшениями
├── Workout.swift                    # Модель тренировки
├── ExerciseEntry.swift              # Модель упражнения
├── ExerciseStorage.swift            # Хранение упражнений
├── WorkoutDetailViewController.swift # Детали тренировки
├── HistoryCalendarViewController.swift # История
│
├── 🆕 ExerciseDatabase.swift        # База упражнений
├── 🆕 TrainingCalculations.swift    # Утилиты расчета
├── 🆕 UIStyleHelper.swift           # Система дизайна
├── 🆕 ExerciseLibraryViewController.swift # Библиотека
│
├── README_RU.md                     # 📖 Документация пользователя
└── IMPROVEMENTS_SUMMARY.md          # 📖 Резюме улучшений
```

## 🔧 Установка и запуск

### Требования
- Xcode 12+
- iOS 14+
- Swift 5.5+

### Зависимости
```
pod 'FSCalendar'
```

### Запуск
```bash
1. cd /Users/olegpodrez/Documents/XCode/Project/SimpleGym
2. pod install
3. Открыть SimpleGym.xcworkspace
4. Запустить на симуляторе или устройстве
```

## 🎯 Основные компоненты

### 1. ExerciseDatabase.swift (450 строк)
**Назначение**: Централизованная база упражнений

**Ключевые компоненты**:
```swift
struct ExerciseInfo {
    let name: String              // "Жим лежа"
    let category: ExerciseCategory
    let description: String
    let videoURL: String          // YouTube ссылка
    let difficulty: Int           // 1-5 звезд
    let targetMuscles: [String]   // ["Грудь", "Трицепс"]
    let tips: [String]            // Рекомендации техники
}

enum ExerciseCategory: String {
    case chest = "Грудь"
    case back = "Спина"
    case legs = "Ноги"
    case shoulders = "Плечи"
    case arms = "Руки"
    case core = "Пресс"
    case glutes = "Ягодицы"
    case cardio = "Кардио"
}
```

**Методы**:
- `getExercisesByCategory()` - Фильтр по категориям
- `getExerciseByName()` - Поиск по названию
- `getAllExerciseNames()` - Все названия для picker'а
- `getCategories()` - Список категорий

**Использование**:
```swift
// В ViewController.swift
let exerciseNames = ExerciseDatabase.shared.getAllExerciseNames()

// В ExerciseLibraryViewController.swift
let exercises = ExerciseDatabase.shared.exercises
```

### 2. TrainingCalculations.swift (280 строк)
**Назначение**: Утилиты для анализа прогресса

**Ключевые функции**:

```swift
// Расчет объема (вес × повторения)
TrainingCalculations.calculateVolume(weight: 50, reps: 10) // 500

// Максимальный вес
let maxWeight = TrainingCalculations.maxWeight(for: workouts)

// Средний объем
let avgVolume = TrainingCalculations.averageVolume(for: workouts)

// Прогресс веса между периодами
let (diff, desc) = TrainingCalculations.weightProgress(
    current: thisMonth,
    previous: lastMonth
)
// Возвращает: (diff: Int, "📈 +5kg (+10%)")

// Распределение подходов по дням
let (daily, dates, total) = TrainingCalculations
    .dailySetsDistribution(
        for: workouts,
        exerciseName: nil,
        range: .week
    )

// Сравнение периодов
let result = TrainingCalculations.compareWithPreviousPeriod(
    current: thisMonth,
    previous: lastMonth
)
// ComparisonResult {
//   currentValue: 45
//   previousValue: 40
//   difference: 5
//   percentageDifference: 12
//   trend: .improving
// }
```

**Перечисления**:
```swift
enum TimeRange: CaseIterable {
    case week
    case month
    case threeMonths
    case sixMonths
    case year
    
    var displayName: String // "Неделя", "Месяц", etc.
    var previousPeriodLabel: String // "прошлой неделей", etc.
}

enum ProgressTrend {
    case improving      // 📈
    case declining      // 📉
    case stable         // ➡️
}
```

### 3. UIStyleHelper.swift (250 строк)
**Назначение**: Единая система дизайна

**Цветовая палитра**:
```swift
let primaryColor = UIColor.systemPurple     // 🟣
let accentColor = UIColor.systemOrange      // 🟠
let successColor = UIColor.systemGreen      // 🟢
let warningColor = UIColor.systemOrange     // 🟠
let dangerColor = UIColor.systemRed         // 🔴
```

**Функции**:

```swift
// Создать красивую карточку статистики
let card = UIStyleHelper.shared.createStatCard(
    title: "Объем",
    value: "1500",
    emoji: "💪"
)

// Создать кнопку
let button = UIStyleHelper.shared.createPrimaryButton(
    title: "Сохранить",
    target: self,
    action: #selector(save)
)

// Стилизовать view
UIStyleHelper.shared.styleCard(myView, 
                              cornerRadius: 12,
                              shadowOpacity: 0.1)

// Создать прогресс-бар
let progress = UIStyleHelper.shared.createProgressView(
    progress: 0.75
)
```

**Расширения**:
```swift
// UIView
myView.addCornerRadius(12)
myView.addShadow(opacity: 0.1, radius: 4)

// UIColor
let color = UIColor(hex: "#7C3AED")
```

### 4. ExerciseLibraryViewController.swift (400 строк)
**Назначение**: Экран библиотеки упражнений

**Компоненты**:

#### ExerciseLibraryViewController
- Список упражнений в table view
- Search controller для поиска
- Segmented control для фильтра по категориям
- Real-time фильтрация

**Методы**:
```swift
// Открыть библиотеку из основного экрана
@objc func openExerciseLibrary() {
    let libraryVC = ExerciseLibraryViewController()
    let navController = UINavigationController(rootViewController: libraryVC)
    present(navController, animated: true)
}

// Закрыть библиотеку
@objc func closeLibrary() {
    dismiss(animated: true)
}
```

#### ExerciseDetailViewController
- Красивый header с gradient
- Описание упражнения
- Целевые мышцы (зеленые badge'ы)
- Рекомендации техники
- Кнопка YouTube видео
- Animations при открытии

**Использование**:
```swift
let exercise = ExerciseDatabase.shared.getExerciseByName("Жим лежа")!
let detailVC = ExerciseDetailViewController(exercise: exercise)
navigationController?.pushViewController(detailVC, animated: true)
```

## 🎨 Улучшения ViewController.swift

### До (v1.0)
```swift
// Неправильные расчеты
let totalReps = workouts.reduce(0) { $0 + $1.reps }
statsLabel.text = "Total reps: \(totalReps)"

// Простые графики
func simpleChart() { /* ... */ }
```

### После (v2.0)
```swift
// Правильные расчеты объема
let totalVolume = workouts.reduce(0) { 
    $0 + TrainingCalculations.calculateVolume(
        weight: $1.weight, 
        reps: $1.reps
    )
}

// Красивые карточки статистики
var statCards: [UIView] = []
func setupStatsLabel() {
    let stack = UIStackView()
    stack.distribution = .fillEqually
    
    let volumeCard = createStatCard(title: "Объем", value: "0", emoji: "💪")
    let maxCard = createStatCard(title: "Макс", value: "0kg", emoji: "⚡")
    let weekCard = createStatCard(title: "Неделя", value: "0", emoji: "📅")
    let streakCard = createStatCard(title: "Стрик", value: "0", emoji: "🔥")
    
    stack.addArrangedSubview(volumeCard)
    stack.addArrangedSubview(maxCard)
    stack.addArrangedSubview(weekCard)
    stack.addArrangedSubview(streakCard)
}

// Улучшенные графики с цветовой кодировкой
func setsChartDataWithProgress(for range: TimeRange, 
                               exercise: String?) -> ... {
    let (daily, dates, currentTotal) = 
        TrainingCalculations.dailySetsDistribution(
            for: filteredWorkouts,
            exerciseName: exercise,
            range: range
        )
    
    // Цветовое кодирование
    var barColors: [UIColor] = []
    for i in 0..<daily.count {
        if i == 0 {
            barColors.append(.systemPurple)
        } else if daily[i] > daily[i-1] {
            barColors.append(.systemGreen)    // Прогресс
        } else if daily[i] < daily[i-1] {
            barColors.append(.systemRed)      // Регресс
        } else {
            barColors.append(.systemPurple)   // Стабильно
        }
    }
    
    // Сравнение с предыдущим периодом
    let diff = currentTotal - previousTotal
    let percentage = previousTotal > 0 ? 
        (diff * 100) / previousTotal : 0
    
    let progressText: String
    if diff > 0 {
        progressText = "📈 +\(diff) подходов (+\(percentage)%)"
    } else if diff < 0 {
        progressText = "📉 \(abs(diff)) подходов (\(percentage)%)"
    } else {
        progressText = "➡️ Без изменений"
    }
}
```

## 📊 Поток данных

```
Пользователь
    ↓
[+] Добавить тренировку
    ↓
Выбрать упражнение (из ExerciseDatabase)
    ↓
Ввести вес, повторения, дату
    ↓
Workout создается
    ↓
ExerciseStorage.save()
    ↓
← Данные сохранены →
    ↓
ViewController.updateStats()
    ↓
TrainingCalculations.calculateVolume()
    ↓
Обновить UI (карточки, графики)
    ↓
← Результат показан пользователю →
```

## 🔄 Обновление статистики

```swift
// В ViewController.swift

func updateStats() {
    // 1. Расчет объема
    let totalVolume = workouts.reduce(0) { 
        $0 + TrainingCalculations.calculateVolume(
            weight: $1.weight, 
            reps: $1.reps
        )
    }
    
    // 2. Вычисления за неделю
    let weeklySets = workouts.filter { workout in
        let calendar = Calendar.current
        guard let weekInterval = calendar.dateInterval(
            of: .weekOfYear, 
            for: Date()
        ) else { return false }
        return weekInterval.contains(workout.date)
    }.count
    
    // 3. Максимальный вес
    let maxWeight = TrainingCalculations.maxWeight(for: workouts)
    
    // 4. Текущий стрик
    let streak = currentStreak()
    
    // 5. Обновить карточки
    updateStatCards(
        volume: String(totalVolume),
        maxWeight: String(maxWeight),
        weeklySets: String(weeklySets),
        streak: String(streak)
    )
}
```

## 🧪 Тестирование новых функций

### Тест 1: ExerciseDatabase
```swift
let exercises = ExerciseDatabase.shared.exercises
XCTAssertGreaterThan(exercises.count, 0)
XCTAssertEqual(exercises[0].category, .chest)
```

### Тест 2: TrainingCalculations
```swift
let workout = Workout(name: "Жим", reps: 10, weight: 50, date: Date())
let volume = TrainingCalculations.calculateVolume(weight: 50, reps: 10)
XCTAssertEqual(volume, 500)
```

### Тест 3: UI Components
```swift
let card = UIStyleHelper.shared.createStatCard(
    title: "Test", 
    value: "100", 
    emoji: "🎯"
)
XCTAssertNotNil(card)
XCTAssertEqual(card.layer.cornerRadius, 12)
```

## 🚨 Возможные проблемы и решения

| Проблема | Причина | Решение |
|----------|---------|---------|
| Графики не обновляются | Кеш UIView | `setNeedsDisplay()` |
| Видео не открывается | Неверная URL | Проверить `videoURL` |
| Данные не сохраняются | Ошибка FileManager | Проверить права на документы |
| Карточки не видны | Constraint проблема | Проверить `translatesAutoresizingMaskIntoConstraints` |

## 📚 Дополнительные ресурсы

- [Apple HIG](https://developer.apple.com/design/human-interface-guidelines/)
- [Swift Documentation](https://docs.swift.org/)
- [FSCalendar](https://github.com/WenchaoD/FSCalendar)

---

**Автор**: Oleg Podrez  
**Версия**: 2.0  
**Дата**: 23.03.2026

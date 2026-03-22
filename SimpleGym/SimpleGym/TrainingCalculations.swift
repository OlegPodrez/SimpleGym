//
//  TrainingCalculations.swift
//  SimpleGym
//
//  Created by Oleg Podrez on 23.03.26.
//

import Foundation

/// Улучшенный класс для расчета метрик тренировок
class TrainingCalculations {
    
    /// Расчет тренировочного объема (вес × повторения)
    static func calculateVolume(weight: Int, reps: Int) -> Int {
        return weight * reps
    }
    
    /// Средний объем за период
    static func averageVolume(for workouts: [Workout]) -> Int {
        guard !workouts.isEmpty else { return 0 }
        let totalVolume = workouts.reduce(0) { $0 + calculateVolume(weight: $1.weight, reps: $1.reps) }
        return totalVolume / workouts.count
    }
    
    /// Максимальный вес за упражнение
    static func maxWeight(for workouts: [Workout]) -> Int {
        return workouts.max(by: { $0.weight < $1.weight })?.weight ?? 0
    }
    
    /// Максимальное количество повторений
    static func maxReps(for workouts: [Workout]) -> Int {
        return workouts.max(by: { $0.reps < $1.reps })?.reps ?? 0
    }
    
    /// Прогресс веса между двумя периодами
    static func weightProgress(current: [Workout], previous: [Workout]) -> (Int, String) {
        let currentMax = maxWeight(for: current)
        let previousMax = maxWeight(for: previous)
        let diff = currentMax - previousMax
        let percentage = previousMax > 0 ? (diff * 100) / previousMax : 0
        
        let emoji = diff > 0 ? "📈" : (diff < 0 ? "📉" : "➡️")
        let text = diff > 0 ? "+\(diff)kg (+\(percentage)%)" : (diff < 0 ? "\(diff)kg (\(percentage)%)" : "No change")
        
        return (diff, "\(emoji) \(text)")
    }
    
    /// Прогресс объема
    static func volumeProgress(current: [Workout], previous: [Workout]) -> (Int, String) {
        let currentAvg = averageVolume(for: current)
        let previousAvg = averageVolume(for: previous)
        let diff = currentAvg - previousAvg
        let percentage = previousAvg > 0 ? (diff * 100) / previousAvg : 0
        
        let emoji = diff > 0 ? "📈" : (diff < 0 ? "📉" : "➡️")
        let text = diff > 0 ? "+\(diff) (+\(percentage)%)" : (diff < 0 ? "\(diff) (\(percentage)%)" : "No change")
        
        return (diff, "\(emoji) \(text)")
    }
    
    /// Расчет количества подходов за упражнение по дате
    static func countSets(for workouts: [Workout], exerciseName: String?, in range: TimeRange) -> Int {
        let calendar = Calendar.current
        let now = Date()
        
        let cutoffDate: Date = {
            switch range {
            case .week:
                return calendar.date(byAdding: .day, value: -7, to: now)!
            case .month:
                return calendar.date(byAdding: .month, value: -1, to: now)!
            case .threeMonths:
                return calendar.date(byAdding: .month, value: -3, to: now)!
            case .sixMonths:
                return calendar.date(byAdding: .month, value: -6, to: now)!
            case .year:
                return calendar.date(byAdding: .year, value: -1, to: now)!
            }
        }()
        
        let filtered = workouts.filter { workout in
            guard workout.date >= cutoffDate else { return false }
            if let exerciseName = exerciseName {
                return workout.name == exerciseName
            }
            return true
        }
        
        return filtered.count
    }
    
    /// Дневное распределение подходов
    static func dailySetsDistribution(
        for workouts: [Workout],
        exerciseName: String?,
        range: TimeRange
    ) -> (daily: [Int], dates: [Date], totalSets: Int) {
        let calendar = Calendar.current
        let now = Date()
        
        let (startDate, dayCount) = calculateDateRange(range, from: now, calendar: calendar)
        
        var dates: [Date] = []
        var daily: [Int] = Array(repeating: 0, count: dayCount)
        
        for i in 0..<dayCount {
            let date = calendar.date(byAdding: .day, value: i, to: startDate)!
            dates.append(date)
        }
        
        let filtered = workouts.filter { workout in
            guard workout.date >= startDate else { return false }
            if let exerciseName = exerciseName {
                return workout.name == exerciseName
            }
            return true
        }
        
        // Подсчет подходов по дням
        for workout in filtered {
            for (index, date) in dates.enumerated() {
                if calendar.isDate(workout.date, inSameDayAs: date) {
                    daily[index] += 1
                }
            }
        }
        
        let totalSets = daily.reduce(0, +)
        return (daily, dates, totalSets)
    }
    
    /// Расчет периода времени
    private static func calculateDateRange(
        _ range: TimeRange,
        from date: Date,
        calendar: Calendar
    ) -> (startDate: Date, dayCount: Int) {
        switch range {
        case .week:
            let startDate = calendar.date(byAdding: .day, value: -6, to: date)!
            return (startDate, 7)
        case .month:
            let startDate = calendar.date(byAdding: .month, value: -1, to: date)!
            let components = calendar.dateComponents([.day], from: startDate, to: date)
            let days = (components.day ?? 30) + 1
            return (startDate, days)
        case .threeMonths:
            let startDate = calendar.date(byAdding: .month, value: -3, to: date)!
            let components = calendar.dateComponents([.day], from: startDate, to: date)
            let days = (components.day ?? 90) + 1
            return (startDate, days)
        case .sixMonths:
            let startDate = calendar.date(byAdding: .month, value: -6, to: date)!
            let components = calendar.dateComponents([.day], from: startDate, to: date)
            let days = (components.day ?? 180) + 1
            return (startDate, days)
        case .year:
            let startDate = calendar.date(byAdding: .year, value: -1, to: date)!
            let components = calendar.dateComponents([.day], from: startDate, to: date)
            let days = (components.day ?? 365) + 1
            return (startDate, days)
        }
    }
    
    /// Сравнение текущего периода с предыдущим
    static func compareWithPreviousPeriod(
        current: [Workout],
        previous: [Workout]
    ) -> ComparisonResult {
        let currentSets = current.count
        let previousSets = previous.count
        let diff = currentSets - previousSets
        let percentage = previousSets > 0 ? (diff * 100) / previousSets : 0
        
        let trend: ProgressTrend = diff > 0 ? .improving : (diff < 0 ? .declining : .stable)
        
        return ComparisonResult(
            currentValue: currentSets,
            previousValue: previousSets,
            difference: diff,
            percentageDifference: percentage,
            trend: trend
        )
    }
}

enum ProgressTrend {
    case improving
    case declining
    case stable
    
    var emoji: String {
        switch self {
        case .improving: return "📈"
        case .declining: return "📉"
        case .stable: return "➡️"
        }
    }
}

struct ComparisonResult {
    let currentValue: Int
    let previousValue: Int
    let difference: Int
    let percentageDifference: Int
    let trend: ProgressTrend
    
    var description: String {
        let diffStr = difference > 0 ? "+\(difference)" : "\(difference)"
        let percentStr = percentageDifference > 0 ? "+\(percentageDifference)%" : "\(percentageDifference)%"
        return "\(trend.emoji) \(diffStr) подходов (\(percentStr))"
    }
}

enum TimeRange: CaseIterable {
    case week, month, threeMonths, sixMonths, year
    
    var displayName: String {
        switch self {
        case .week: return "Неделя"
        case .month: return "Месяц"
        case .threeMonths: return "3 месяца"
        case .sixMonths: return "6 месяцев"
        case .year: return "Год"
        }
    }
    
    var previousPeriodLabel: String {
        switch self {
        case .week: return "прошлой неделей"
        case .month: return "прошлым месяцем"
        case .threeMonths: return "3 месяца назад"
        case .sixMonths: return "6 месяцев назад"
        case .year: return "годом назад"
        }
    }
}

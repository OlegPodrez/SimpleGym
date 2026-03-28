//
//  ExerciseDatabase.swift
//  SimpleGym
//
//  Created by Oleg Podrez on 23.03.26.
//

import Foundation

struct ExerciseInfo: Codable {
    let name: String
    let category: ExerciseCategory
    let description: String
    let videoURL: String
    let difficulty: Int // 1 - легко, 5 - сложно
    let targetMuscles: [String]
    let tips: [String]
}

enum ExerciseCategory: String, Codable {
    case chest = "Грудь"
    case back = "Спина"
    case legs = "Ноги"
    case shoulders = "Плечи"
    case arms = "Руки"
    case core = "Пресс"
    case glutes = "Ягодицы"
    case cardio = "Кардио"
}

@MainActor
class ExerciseDatabase {
    static let shared = ExerciseDatabase()
    
    private init() {}
    
    let exercises: [ExerciseInfo] = [
        // ГРУДЬ
        ExerciseInfo(
            name: "Жим лежа",
            category: .chest,
            description: "Классическое базовое упражнение для развития грудных мышц",
            videoURL: "https://www.youtube.com/watch?v=vcorNLj3QjU",
            difficulty: 3,
            targetMuscles: ["Большая грудная мышца", "Передняя дельта", "Трицепс"],
            tips: [
                "Держите спину прижатой к скамье",
                "Опускайте штангу к груди контролируемо",
                "Не разводите локти слишком широко",
                "Используйте полный диапазон движения"
            ]
        ),
        ExerciseInfo(
            name: "Отжимания",
            category: .chest,
            description: "Упражнение с собственным весом для развития груди",
            videoURL: "https://www.youtube.com/watch?v=IODxDxX7oi4",
            difficulty: 2,
            targetMuscles: ["Большая грудная мышца", "Трицепс", "Передняя дельта"],
            tips: [
                "Держите тело в прямой линии",
                "Опускайтесь до прямого угла в локтях",
                "Дышите: вниз - вдох, вверх - выдох",
                "Не прогибайте спину"
            ]
        ),
        ExerciseInfo(
            name: "Разводка гантелей лежа",
            category: .chest,
            description: "Изолирующее упражнение для пика сокращения грудных мышц",
            videoURL: "https://www.youtube.com/watch?v=eoND6KEcGWc",
            difficulty: 2,
            targetMuscles: ["Большая грудная мышца"],
            tips: [
                "Держите легкий изгиб в локтях",
                "Опускайте гантели в широком диапазоне",
                "Чувствуйте растяжение грудных мышц",
                "Не допускайте чрезмерного растяжения"
            ]
        ),
        
        // СПИНА
        ExerciseInfo(
            name: "Т-гриф",
            category: .back,
            description: "Мощное упражнение для развития широчайших и спины",
            videoURL: "https://www.youtube.com/watch?v=dFs_qqGpqFM",
            difficulty: 2,
            targetMuscles: ["Широчайшие", "Ромбовидная мышца", "Средние трапеции"],
            tips: [
                "Тяните гриф к груди, не к поясу",
                "Выполняйте движение грудью, а не руками",
                "Держите спину прямой",
                "Сделайте паузу в верхней точке"
            ]
        ),
        ExerciseInfo(
            name: "Тяга верхнего блока",
            category: .back,
            description: "Изолирующее упражнение для развития широчайших мышц",
            videoURL: "https://www.youtube.com/watch?v=LR37N_SGxWo",
            difficulty: 2,
            targetMuscles: ["Широчайшие", "Средние трапеции", "Бицепс"],
            tips: [
                "Тяните блок к груди",
                "Избегайте использования спины и раскачивания",
                "Полностью вытягивайте руки в верхней точке",
                "Держите грудь поднятой"
            ]
        ),
        ExerciseInfo(
            name: "Тяга гантелей к поясу",
            category: .back,
            description: "Эффективное упражнение для развития спины и бицепса",
            videoURL: "https://www.youtube.com/watch?v=ZlRrW2kLJMw",
            difficulty: 2,
            targetMuscles: ["Широчайшие", "Ромбовидная мышца", "Бицепс"],
            tips: [
                "Тяните гантель к поясу, а не вверх",
                "Избегайте разворота плеч",
                "Держите спину прямой",
                "Контролируйте фазу опускания"
            ]
        ),
        
        // НОГИ
        ExerciseInfo(
            name: "Жим ногами",
            category: .legs,
            description: "Базовое упражнение для развития всех мышц ног",
            videoURL: "https://www.youtube.com/watch?v=IZxyjW7MIAI",
            difficulty: 2,
            targetMuscles: ["Квадрицепс", "Ягодицы", "Задняя поверхность бедра"],
            tips: [
                "Ставьте ноги на ширине плеч",
                "Опускайтесь до 90 градусов в коленях",
                "Не выходите за пределы положения коленей",
                "Не опускайтесь слишком низко"
            ]
        ),
        ExerciseInfo(
            name: "Сгибание ног лежа",
            category: .legs,
            description: "Изолирующее упражнение для задней поверхности бедра",
            videoURL: "https://www.youtube.com/watch?v=1Grc5bh64Ik",
            difficulty: 1,
            targetMuscles: ["Задняя поверхность бедра", "Ягодицы"],
            tips: [
                "Удерживайте верхнюю часть тела неподвижной",
                "Сгибайте ноги контролируемо",
                "Сделайте паузу в верхней точке",
                "Не рывками возвращайте ноги"
            ]
        ),
        ExerciseInfo(
            name: "Гиперэкстензия",
            category: .back,
            description: "Упражнение для развития мышц спины и ягодиц",
            videoURL: "https://www.youtube.com/watch?v=3SexQr3K_3M",
            difficulty: 2,
            targetMuscles: ["Разгибатели спины", "Ягодицы", "Задняя поверхность бедра"],
            tips: [
                "Держите спину прямой",
                "Не переразгибайте позвоночник",
                "Опускайтесь до параллели с полом",
                "Контролируйте движение"
            ]
        ),
        ExerciseInfo(
            name: "Икры стоя",
            category: .legs,
            description: "Упражнение для развития икроножной мышцы",
            videoURL: "https://www.youtube.com/watch?v=hxw8t5aBAKc",
            difficulty: 1,
            targetMuscles: ["Икроножная мышца", "Камбаловидная мышца"],
            tips: [
                "Встаньте на полную стопу",
                "Поднимайтесь на носки максимально высоко",
                "Делайте паузу в верхней точке",
                "Выполняйте движение медленно и контролируемо"
            ]
        ),
        
        // ПЛЕЧИ
        ExerciseInfo(
            name: "Жим сидя гантелей",
            category: .shoulders,
            description: "Базовое упражнение для развития передних дельт",
            videoURL: "https://www.youtube.com/watch?v=lpwYvTYy8CU",
            difficulty: 2,
            targetMuscles: ["Передняя дельта", "Средняя дельта", "Трицепс"],
            tips: [
                "Сидите прямо со спиной у спинки",
                "Поднимайте гантели до уровня глаз",
                "Полностью вытягивайте руки в верхней точке",
                "Контролируйте опускание"
            ]
        ),
        ExerciseInfo(
            name: "Разводка гантелей в стороны",
            category: .shoulders,
            description: "Изолирующее упражнение для боковых дельт",
            videoURL: "https://www.youtube.com/watch?v=DCPGQ1Pxpt8",
            difficulty: 1,
            targetMuscles: ["Средняя дельта"],
            tips: [
                "Держите легкий изгиб в локтях",
                "Поднимайте гантели в стороны до уровня плеч",
                "Избегайте рывков и раскачивания",
                "Делайте акцент на ощущение целевой мышцы"
            ]
        ),
        
        // РУКИ
        ExerciseInfo(
            name: "Сгибание рук со штангой",
            category: .arms,
            description: "Классическое базовое упражнение для бицепса",
            videoURL: "https://www.youtube.com/watch?v=AVvFHWvN8UI",
            difficulty: 1,
            targetMuscles: ["Бицепс"],
            tips: [
                "Держите локти неподвижными по бокам",
                "Сгибайте руки только в локтевом суставе",
                "Опускайте штангу контролируемо",
                "Не раскачивайте туловище"
            ]
        ),
        ExerciseInfo(
            name: "Отжимания на брусьях",
            category: .arms,
            description: "Мощное упражнение для развития трицепса и груди",
            videoURL: "https://www.youtube.com/watch?v=4_gXIKD-HEE",
            difficulty: 3,
            targetMuscles: ["Трицепс", "Грудная мышца", "Передняя дельта"],
            tips: [
                "Наклоняйтесь вперед для акцента на трицепс",
                "Держите локти близко к туловищу",
                "Опускайтесь до 90 градусов",
                "Медленно поднимайтесь"
            ]
        ),
        
        // ПРЕСС
        ExerciseInfo(
            name: "Скручивания",
            category: .core,
            description: "Упражнение для развития прямой мышцы живота",
            videoURL: "https://www.youtube.com/watch?v=sYoB_xzTz7I",
            difficulty: 1,
            targetMuscles: ["Прямая мышца живота"],
            tips: [
                "Руки за головой, не тяните за шею",
                "Движение происходит только в позвоночнике",
                "Опускайтесь медленно и контролируемо",
                "Не полностью ложитесь на пол"
            ]
        ),
        ExerciseInfo(
            name: "Планка",
            category: .core,
            description: "Изометрическое упражнение для развития кора",
            videoURL: "https://www.youtube.com/watch?v=pSHjTRCQxIw",
            difficulty: 2,
            targetMuscles: ["Прямая мышца живота", "Косые мышцы", "Поперечная мышца живота"],
            tips: [
                "Держите тело в прямой линии",
                "Не поднимайте таз выше уровня спины",
                "Дышите ровно",
                "Начните с 20-30 секунд и прогрессируйте"
            ]
        ),
        
        // ЯГОДИЦЫ
        ExerciseInfo(
            name: "Приседания",
            category: .legs,
            description: "Королевское упражнение для развития ног и ягодиц",
            videoURL: "https://www.youtube.com/watch?v=Dy28eq2PjlE",
            difficulty: 3,
            targetMuscles: ["Квадрицепс", "Ягодицы", "Задняя поверхность бедра"],
            tips: [
                "Ставьте ноги на ширине плеч",
                "Опускайтесь параллелью полу или ниже",
                "Держите спину прямой",
                "Вес на пятках"
            ]
        ),
        ExerciseInfo(
            name: "Становая тяга",
            category: .back,
            description: "Базовое упражнение для развития спины, ног и ягодиц",
            videoURL: "https://www.youtube.com/watch?v=VL5Ab0T5f6M",
            difficulty: 4,
            targetMuscles: ["Спина", "Ягодицы", "Квадрицепс", "Предплечья"],
            tips: [
                "Спина прямая на протяжении всего движения",
                "Штанга близко к ногам",
                "Начинайте с подъема таза",
                "Поднимайте плечи одновременно с ягодицами"
            ]
        )
    ]
    
    func getExercisesByCategory(_ category: ExerciseCategory) -> [ExerciseInfo] {
        return exercises.filter { $0.category == category }.sorted { $0.name < $1.name }
    }
    
    func getExerciseByName(_ name: String) -> ExerciseInfo? {
        return exercises.first { $0.name == name }
    }
    
    func getAllExerciseNames() -> [String] {
        return exercises.map { $0.name }.sorted()
    }
    
    func getCategories() -> [ExerciseCategory] {
        let categories = Set(exercises.map { $0.category })
        return Array(categories).sorted { $0.rawValue < $1.rawValue }
    }
}

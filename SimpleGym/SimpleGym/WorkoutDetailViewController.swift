//
//  WorkoutDetailViewController.swift
//  SimpleGym
//
//  Created by Oleg Podrez on 7.06.25.
//

import UIKit
import FSCalendar
import UniformTypeIdentifiers

@MainActor
class WorkoutDetailViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, FSCalendarDelegate, FSCalendarDataSource {
    lazy var adaptivePurple: UIColor = {
        return UIColor { trait in
            return trait.userInterfaceStyle == .dark
                ? UIColor(red: 0.22, green: 0.18, blue: 0.40, alpha: 1.0)
                : UIColor.purple
        }
    }()
    let popularExerciseNames: [String] = [
        "Жим лежа", "Приседания со штангой", "Становая тяга", "Армейский жим",
        "Подтягивания", "Отжимания", "Сгибание рук со штангой", "Французский жим",
        "Тяга штанги в наклоне", "Тяга верхнего блока", "Тяга нижнего блока",
        "Разводка гантелей лёжа", "Пуловер", "Жим гантелей на наклонной",
        "Разгибание ног", "Сгибание ног лёжа", "Махи в стороны", "Махи назад",
        "Планка", "Скручивания", "Обратные скручивания", "Подъем ног в висе",
        "Жим платформы", "Подъем на носки сидя", "Гиперэкстензия",
        "Тяга гантели одной рукой", "Тяга Т-грифа", "Жим штанги узким хватом",
        "Шраги", "Отведение ноги назад в тренажёре"
    ]
    var dateLabel = UILabel()
    let tableView = UITableView()
    var exercises: [ExerciseEntry] = []
    var currentDate: Date = Date()
    let weekCalendar = FSCalendar()
    
    var savedExerciseNames: [String] {
        get {
            UserDefaults.standard.stringArray(forKey: "savedExerciseNames") ?? []
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "savedExerciseNames")
        }
    }

    func updateDateLabel(for date: Date) {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        formatter.locale = Locale(identifier: "ru_RU")
        if Calendar.current.isDateInToday(date) {
            dateLabel.text = "Сегодня: \(formatter.string(from: date))"
            dateLabel.textColor = .label
            dateLabel.font = UIFont.preferredFont(forTextStyle: .headline)
            dateLabel.backgroundColor = .secondarySystemBackground
        } else {
            dateLabel.text = "Тренировка: \(formatter.string(from: date))"
            dateLabel.textColor = .systemRed
            dateLabel.font = UIFont.preferredFont(forTextStyle: .headline)
            dateLabel.backgroundColor = .secondarySystemBackground
        }
        dateLabel.adjustsFontForContentSizeCategory = true
        dateLabel.accessibilityLabel = dateLabel.text
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadExercises(for: currentDate)
        if savedExerciseNames.isEmpty {
            savedExerciseNames = defaultExercises().map { $0.name }
        }
        saveExercises(for: currentDate)
        title = "Workout"
        view.backgroundColor = UIColor(named: "CustomBackground") ?? .systemBackground
        
        updateDateLabel(for: currentDate)
        dateLabel.textAlignment = .center
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.isUserInteractionEnabled = true
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(showDatePicker))
        dateLabel.addGestureRecognizer(tapGesture)
        dateLabel.accessibilityTraits = .button
        dateLabel.accessibilityHint = "Нажмите чтобы изменить дату"
        view.addSubview(dateLabel)
        NSLayoutConstraint.activate([
            dateLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            dateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            dateLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 44)
        ])
        
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        tableView.dataSource = self
        tableView.delegate = self
        tableView.estimatedRowHeight = 100
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addExercise))
        navigationItem.rightBarButtonItem?.tintColor = .systemPurple
        navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Популярные", style: .plain, target: self, action: #selector(showPopularExercises))
        navigationItem.leftBarButtonItem?.tintColor = .systemPurple
    }
    
    @objc func showDatePicker() {
        let alert = UIAlertController(title: "Выберите дату", message: nil, preferredStyle: .alert)

        let calendar = FSCalendar()
        calendar.delegate = self
        calendar.dataSource = self
        calendar.scope = .week
        calendar.select(currentDate)
        calendar.locale = Locale(identifier: "ru_RU")
        calendar.appearance.titleDefaultColor = adaptivePurple
        calendar.appearance.weekdayTextColor = adaptivePurple
        calendar.appearance.selectionColor = adaptivePurple
        // Ensure calendar intercepts touches
        calendar.isUserInteractionEnabled = true

        // Add calendar before setting height constraint
        alert.view.addSubview(calendar)

        let heightConstraint = NSLayoutConstraint(item: alert.view!,
                                                  attribute: .height,
                                                  relatedBy: .equal,
                                                  toItem: nil,
                                                  attribute: .notAnAttribute,
                                                  multiplier: 1,
                                                  constant: 350)
        alert.view.addConstraint(heightConstraint)

        calendar.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            calendar.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 8),
            calendar.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -8),
            calendar.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 50),
            calendar.heightAnchor.constraint(equalToConstant: 240)
        ])

        alert.addAction(UIAlertAction(title: "Выбрать", style: .default, handler: { [weak self, weak alert] _ in
            guard let self = self else { return }
            if let selectedDate = calendar.selectedDate {
                self.calendar(calendar, didSelect: selectedDate, at: .current)
            }
            alert?.dismiss(animated: true)
        }))
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel, handler: nil))

        present(alert, animated: true)
        // Ensure alert view is tappable
        alert.view.isUserInteractionEnabled = true
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if exercises.isEmpty {
            let emptyLabel = UILabel()
            emptyLabel.text = "Нет упражнений\nНажмите + чтобы добавить"
            emptyLabel.font = UIFont.preferredFont(forTextStyle: .headline)
            emptyLabel.adjustsFontForContentSizeCategory = true
            emptyLabel.textColor = .tertiaryLabel
            emptyLabel.textAlignment = .center
            emptyLabel.numberOfLines = 0
            tableView.backgroundView = emptyLabel
        } else {
            tableView.backgroundView = nil
        }
        return exercises.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        cell.backgroundColor = .secondarySystemBackground
        cell.textLabel?.numberOfLines = 0
        cell.detailTextLabel?.numberOfLines = 0
        let entry = exercises[indexPath.row]
        cell.textLabel?.text = entry.name
        cell.textLabel?.font = UIFont.preferredFont(forTextStyle: .body)
        cell.textLabel?.adjustsFontForContentSizeCategory = true
        cell.textLabel?.textColor = .label
        let totalSets = entry.sets.enumerated().map { index, set in
            "Подход \(index + 1): \(set.weight)кг x \(set.reps)"
        }.joined(separator: "\n")
        cell.detailTextLabel?.text = totalSets
        cell.detailTextLabel?.font = UIFont.preferredFont(forTextStyle: .subheadline)
        cell.detailTextLabel?.adjustsFontForContentSizeCategory = true
        cell.detailTextLabel?.textColor = .secondaryLabel
        cell.accessibilityLabel = entry.name
        cell.accessibilityValue = "\(entry.sets.count) подходов"
        cell.accessibilityHint = "Нажмите чтобы редактировать"
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let entry = exercises[indexPath.row]
        
        let editorVC = SetEditorViewController()
        editorVC.exerciseName = entry.name
        editorVC.sets = entry.sets
        editorVC.exerciseIndex = indexPath.row
        editorVC.onSave = { updatedSets in
            if updatedSets.isEmpty {
                self.exercises.remove(at: indexPath.row) // ❗️Удаляем упражнение
            } else {
                self.exercises[indexPath.row].sets = updatedSets
            }
            self.tableView.reloadData() // ✅ Обновляем таблицу
            self.saveExercises(for: self.currentDate)
        }
        navigationController?.pushViewController(editorVC, animated: true)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func formattedDateKey(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return "exercises-\(formatter.string(from: date))"
    }
    
    func saveExercises(for date: Date) {
        let key = formattedDateKey(for: date)
        ExerciseStorage.shared.update(for: key, exercises: exercises)
    }
    
    func loadExercises(for date: Date) {
        let key = formattedDateKey(for: date)
        exercises = ExerciseStorage.shared.load(for: key)
    }
    
    func defaultExercises() -> [ExerciseEntry] {
        return [
            ExerciseEntry(name: "Жим лежа", sets: [ExerciseSet(weight: "10", reps: "20"), ExerciseSet(weight: "15", reps: "15")]),
            ExerciseEntry(name: "Т-гриф", sets: [ExerciseSet(weight: "4", reps: "15"), ExerciseSet(weight: "5", reps: "10"), ExerciseSet(weight: "6", reps: "6")]),
            ExerciseEntry(name: "Жим ногами", sets: [ExerciseSet(weight: "-", reps: "15"), ExerciseSet(weight: "20", reps: "20"), ExerciseSet(weight: "30", reps: "15")]),
            ExerciseEntry(name: "Жим сидя гантелей", sets: [ExerciseSet(weight: "4", reps: "15"), ExerciseSet(weight: "6", reps: "15"), ExerciseSet(weight: "6", reps: "10"), ExerciseSet(weight: "7", reps: "15")]),
            ExerciseEntry(name: "Тяга верх блока", sets: [ExerciseSet(weight: "4", reps: "15"), ExerciseSet(weight: "5", reps: "20"), ExerciseSet(weight: "6", reps: "10")]),
            ExerciseEntry(name: "Гиперэкстензия (7 выс.)", sets: [ExerciseSet(weight: "0", reps: "15"), ExerciseSet(weight: "10", reps: "20"), ExerciseSet(weight: "10", reps: "20")]),
            ExerciseEntry(name: "Икры стоя", sets: [ExerciseSet(weight: "-", reps: "20"), ExerciseSet(weight: "-", reps: "15")]),
            ExerciseEntry(name: "Тяга гантелей к поясу", sets: [ExerciseSet(weight: "6", reps: "20"), ExerciseSet(weight: "7", reps: "20")]),
            ExerciseEntry(name: "Сгибание ног лёжа", sets: [ExerciseSet(weight: "4", reps: "15"), ExerciseSet(weight: "5", reps: "15"), ExerciseSet(weight: "6", reps: "7")])
        ]
    }
    
    @objc func addExercise() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        let alert = UIAlertController(title: "Новое упражнение", message: "Выберите или введите", preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "Название"
            textField.autocorrectionType = .no
            textField.autocapitalizationType = .sentences
            textField.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: .editingChanged)
        }
        alert.addAction(UIAlertAction(title: "Добавить", style: .default, handler: { _ in
            guard let name = alert.textFields?.first?.text, !name.isEmpty else { return }
            if !self.savedExerciseNames.contains(name) {
                self.savedExerciseNames.append(name)
            }
            self.exercises.append(ExerciseEntry(name: name, sets: [ExerciseSet(weight: "0", reps: "0")]))
            self.tableView.reloadData()
            self.saveExercises(for: self.currentDate)
        }))
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        present(alert, animated: true)
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        guard let input = textField.text, !input.isEmpty else { return }
        if let match = savedExerciseNames.first(where: { $0.localizedStandardContains(input) }) {
            let currentText = textField.text ?? ""
            if match != currentText {
                textField.text = match
                if let startPosition = textField.position(from: textField.beginningOfDocument, offset: input.count),
                   let endPosition = textField.position(from: startPosition, offset: match.count - input.count) {
                    textField.selectedTextRange = textField.textRange(from: startPosition, to: endPosition)
                }
            }
        }
    }
    
    @objc func showPopularExercises() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        let alert = UIAlertController(title: "Популярные упражнения", message: "Выберите одно", preferredStyle: .actionSheet)
        for name in self.popularExerciseNames {
            alert.addAction(UIAlertAction(title: name, style: .default, handler: { _ in
                if !self.savedExerciseNames.contains(name) {
                    self.savedExerciseNames.append(name)
                }
                self.exercises.append(ExerciseEntry(name: name, sets: [ExerciseSet(weight: "0", reps: "0")]))
                self.tableView.reloadData()
                self.saveExercises(for: self.currentDate)
            }))
        }
        alert.addAction(UIAlertAction(title: "Отмена", style: .cancel))
        self.present(alert, animated: true)
    }
}

extension WorkoutDetailViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return savedExerciseNames.count
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return savedExerciseNames[row]
    }
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView.tag == 999,
           let alert = presentedViewController as? UIAlertController,
           let textField = alert.textFields?.first {
            textField.text = savedExerciseNames[row]
        }
    }
}

extension WorkoutDetailViewController {
    func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
        currentDate = date
        loadExercises(for: currentDate)
        tableView.reloadData()
        updateDateLabel(for: currentDate)
    }
}

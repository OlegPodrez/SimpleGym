//
//  HistoryCalendarViewController.swift
//  SimpleGym
//
//  Created by Oleg Podrez on 7.06.25.
//

import UIKit
import FSCalendar

class HistoryCalendarViewController: UIViewController, FSCalendarDataSource, FSCalendarDelegate, FSCalendarDelegateAppearance, UITableViewDataSource {

    let calendar = FSCalendar()
    let tableView = UITableView()
    var selectedDate: Date = Date()
    var exercises: [ExerciseEntry] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "История"
        view.backgroundColor = UIColor(named: "CustomBackground") ?? .systemBackground

        calendar.dataSource = self
        calendar.delegate = self

        // Calendar appearance — semantic colors
        calendar.appearance.eventDefaultColor = .systemPurple
        calendar.appearance.todayColor = .systemPurple.withAlphaComponent(0.2)
        calendar.appearance.selectionColor = .systemPurple
        calendar.appearance.titleTodayColor = .label
        calendar.appearance.titleDefaultColor = .label
        calendar.appearance.titleWeekendColor = .secondaryLabel
        calendar.appearance.borderRadius = 0.9
        calendar.appearance.caseOptions = [.weekdayUsesSingleUpperCase, .headerUsesUpperCase]
        calendar.appearance.headerDateFormat = "MMMM yyyy"
        calendar.appearance.weekdayTextColor = .systemPurple
        calendar.appearance.headerTitleColor = .systemPurple
        // Dynamic Type для calendar
        calendar.appearance.titleFont = UIFont.preferredFont(forTextStyle: .body)
        calendar.appearance.weekdayFont = UIFont.preferredFont(forTextStyle: .subheadline)
        calendar.appearance.headerTitleFont = UIFont.preferredFont(forTextStyle: .headline)
        calendar.firstWeekday = 2

        calendar.translatesAutoresizingMaskIntoConstraints = false
        tableView.translatesAutoresizingMaskIntoConstraints = false

        tableView.dataSource = self

        view.addSubview(calendar)
        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            calendar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            calendar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            calendar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            calendar.heightAnchor.constraint(equalToConstant: 300),

            tableView.topAnchor.constraint(equalTo: calendar.bottomAnchor, constant: 8),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -8)
        ])

        loadExercises(for: selectedDate)
    }

    func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
        selectedDate = date
        loadExercises(for: date)
    }

    func calendar(_ calendar: FSCalendar, numberOfEventsFor date: Date) -> Int {
        let key = formattedDateKey(for: date)
        let stored = ExerciseStorage.shared.load(for: key)
        return stored.isEmpty ? 0 : 1
    }

    func loadExercises(for date: Date) {
        let key = formattedDateKey(for: date)
        exercises = ExerciseStorage.shared.loadExercises(forKey: key)
        self.tableView.reloadData()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if exercises.isEmpty {
            let emptyLabel = UILabel()
            emptyLabel.text = "Нет записей на этот день"
            emptyLabel.font = UIFont.preferredFont(forTextStyle: .headline)
            emptyLabel.adjustsFontForContentSizeCategory = true
            emptyLabel.textColor = .tertiaryLabel
            emptyLabel.textAlignment = .center
            tableView.backgroundView = emptyLabel
        } else {
            tableView.backgroundView = nil
        }
        return exercises.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        let exercise = exercises[indexPath.row]
        cell.textLabel?.text = exercise.name
        cell.textLabel?.font = UIFont.preferredFont(forTextStyle: .body)
        cell.textLabel?.adjustsFontForContentSizeCategory = true
        cell.textLabel?.textColor = .label
        let totalSets = exercise.sets.map { "\($0.weight)кг x \($0.reps)" }.joined(separator: ", ")
        cell.detailTextLabel?.text = totalSets
        cell.detailTextLabel?.font = UIFont.preferredFont(forTextStyle: .caption1)
        cell.detailTextLabel?.adjustsFontForContentSizeCategory = true
        cell.detailTextLabel?.textColor = .secondaryLabel
        cell.backgroundColor = .secondarySystemBackground
        cell.accessibilityLabel = exercise.name
        cell.accessibilityValue = "\(exercise.sets.count) подходов"
        cell.accessibilityHint = "Нажмите чтобы посмотреть детали"
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let exercise = exercises[indexPath.row]
        let message = exercise.sets.map { "\($0.weight) кг x \($0.reps)" }.joined(separator: "\n")
        
        let alert = UIAlertController(title: exercise.name, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func formattedDateKey(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return "exercises-\(formatter.string(from: date))"
    }

    func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, fillDefaultColorFor date: Date) -> UIColor? {
        let key = formattedDateKey(for: date)
        let stored = ExerciseStorage.shared.load(for: key)
        return stored.isEmpty ? nil : UIColor.systemGreen.withAlphaComponent(0.3)
    }
}

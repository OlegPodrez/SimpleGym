import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

func_def = 'func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {'
new_func = """func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if workouts.isEmpty {
            let emptyLabel = UILabel()
            emptyLabel.text = "🤷‍♂️ Нет тренировок"
            emptyLabel.font = UIFont.preferredFont(forTextStyle: .headline)
            emptyLabel.textAlignment = .center
            emptyLabel.textColor = .systemGray
            tableView.backgroundView = emptyLabel
        } else {
            tableView.backgroundView = nil
        }
"""
text = text.replace(func_def, new_func)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

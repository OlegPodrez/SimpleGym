with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/HistoryCalendarViewController.swift', 'r') as f:
    text = f.read()

old_color = """        view.backgroundColor = UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor(red: 0.3, green: 0.2, blue: 0.4, alpha: 1.0) // фиолетовый для тёмной темы
                : UIColor(red: 1.0, green: 0.94, blue: 0.94, alpha: 1.0) // светло-розовый для светлой
        }"""
new_color = "        view.backgroundColor = UIColor(named: \"CustomBackground\")"
if old_color in text:
    text = text.replace(old_color, new_color)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/HistoryCalendarViewController.swift', 'w') as f:
    f.write(text)

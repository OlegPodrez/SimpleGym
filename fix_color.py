with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

old_color = """        view.backgroundColor = UIColor { trait in
            trait.userInterfaceStyle == .dark
                ? UIColor(red: 0.2, green: 0.0, blue: 0.3, alpha: 1.0) // dark purple
                : UIColor(red: 1.0, green: 0.9, blue: 0.9, alpha: 1.0) // warm pink
        }"""
new_color = "        view.backgroundColor = UIColor(named: \"CustomBackground\")"
if old_color in text:
    text = text.replace(old_color, new_color)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

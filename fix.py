with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

old_block = """        let alert = UIAlertController(title: "🎉 Ты крутыха!", message: "Как будешь жать 25кг, приложение можно удалять)))", preferredStyle: .alert)
        DispatchQueue.main.async {
            self.present(alert, animated: true) {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    alert.dismiss(animated: true, completion: nil)
                }
            }
        }"""

new_block = """        let alert = UIAlertController(title: "🎉 Ты крутыха!", message: "Как будешь жать 25кг, приложение можно удалять)))", preferredStyle: .alert)
        self.present(alert, animated: true) {
            Task {
                if #available(iOS 16.0, *) {
                    try? await Task.sleep(for: .seconds(3))
                } else {
                    try? await Task.sleep(nanoseconds: 3_000_000_000)
                }
                alert.dismiss(animated: true, completion: nil)
            }
        }"""

text = text.replace(old_block, new_block)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

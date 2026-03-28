with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

text = text.replace(
    'alert.dismiss(animated: true, completion: nil)',
    'let shouldAnimate = !UIAccessibility.isReduceMotionEnabled\n                alert.dismiss(animated: shouldAnimate, completion: nil)'
)

text = text.replace(
    'self.present(alert, animated: true)',
    'let shouldAnimate = !UIAccessibility.isReduceMotionEnabled\n        self.present(alert, animated: shouldAnimate)'
)

text = text.replace(
    'self.present(alert, animated: true) {',
    'let shouldAnimate = !UIAccessibility.isReduceMotionEnabled\n        self.present(alert, animated: shouldAnimate) {'
)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

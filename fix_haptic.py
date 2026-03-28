import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

text = text.replace(
    'workouts.remove(at: indexPath.row)',
    'let generator = UIImpactFeedbackGenerator(style: .light)\n            generator.impactOccurred()\n            workouts.remove(at: indexPath.row)'
)

text = text.replace(
    '@objc func addWorkout() {',
    '@objc func addWorkout() {\n        let generator = UIImpactFeedbackGenerator(style: .medium)\n        generator.impactOccurred()'
)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

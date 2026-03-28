import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

# Add accessibility to emojiLabel
text = text.replace(
    "emojiLabel.translatesAutoresizingMaskIntoConstraints = false\n        card.addSubview(emojiLabel)",
    "emojiLabel.translatesAutoresizingMaskIntoConstraints = false\n        emojiLabel.isAccessibilityElement = false\n        card.addSubview(emojiLabel)"
)

# Replace card accessibility
text = text.replace(
    "card.addSubview(valueLabel)",
    "card.addSubview(valueLabel)\n        \n        card.isAccessibilityElement = true\n        card.accessibilityLabel = title\n        card.accessibilityValue = value"
)

# Update chart accessibility
text = text.replace(
    "chartView.translatesAutoresizingMaskIntoConstraints = false",
    "chartView.translatesAutoresizingMaskIntoConstraints = false\n        chartView.isAccessibilityElement = true\n        chartView.accessibilityLabel = \"График прогресса\"\n        chartView.accessibilityHint = \"Показывает статистику за выбранный период\""
)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

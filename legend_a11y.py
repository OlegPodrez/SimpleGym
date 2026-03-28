import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

text = text.replace(
    "legendStack.addArrangedSubview(greenLabel)\n        container.addSubview(legendStack)",
    "legendStack.addArrangedSubview(greenLabel)\n        legendStack.isAccessibilityElement = true\n        legendStack.accessibilityLabel = \"Фиолетовый цвет — вес, зелёный — повторения\"\n        container.addSubview(legendStack)"
)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

# Fix spacing grid
text = text.replace('constant: 2', 'constant: 4')
text = text.replace('constant: 30', 'constant: 32')
text = text.replace('spacing: 2', 'spacing: 4')

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/ViewController_spacing_fixed.swift', 'w') as f:
    f.write(text)


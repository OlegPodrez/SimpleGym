import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/HistoryCalendarViewController.swift', 'r') as f:
    text = f.read()

text = text.replace(
    'UIFont.systemFont(ofSize: 18, weight: .medium)',
    'UIFont.preferredFont(forTextStyle: .headline)'
)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/HistoryCalendarViewController.swift', 'w') as f:
    f.write(text)

import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'r') as f:
    text = f.read()

replacements = [
    (r"UIFont\.systemFont\(ofSize: 12, weight: \.bold\)", r"UIFont.preferredFont(forTextStyle: .caption1)"),
    (r"UIFont\.boldSystemFont\(ofSize: 16\)", r"UIFont.preferredFont(forTextStyle: .headline)"),
    (r"UIFont\.systemFont\(ofSize: 24\)", r"UIFont.preferredFont(forTextStyle: .title1)"),
    (r"UIFont\.systemFont\(ofSize: 11, weight: \.medium\)", r"UIFont.preferredFont(forTextStyle: .caption2)"),
    (r"UIFont\.boldSystemFont\(ofSize: 18\)", r"UIFont.preferredFont(forTextStyle: .title3)"),
    (r"UIFont\.systemFont\(ofSize: 14\)", r"UIFont.preferredFont(forTextStyle: .subheadline)"),
    (r"UIFont\.systemFont\(ofSize: 10\)", r"UIFont.preferredFont(forTextStyle: .caption2)"),
    (r"UIFont\.systemFont\(ofSize: 12\)", r"UIFont.preferredFont(forTextStyle: .caption1)"),
    (r"UIFont\.systemFont\(ofSize: 14, weight: \.medium\)", r"UIFont.preferredFont(forTextStyle: .subheadline)")
]

for old, new in replacements:
    text = re.sub(old, new, text)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ViewController.swift', 'w') as f:
    f.write(text)

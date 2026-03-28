import re

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ExerciseLibraryViewController.swift', 'r') as f:
    text = f.read()

replacements = [
    (r"UIFont\.boldSystemFont\(ofSize: 16\)", r"UIFont.preferredFont(forTextStyle: .headline)"),
    (r"UIFont\.systemFont\(ofSize: 13\)", r"UIFont.preferredFont(forTextStyle: .footnote)"),
    (r"UIFont\.boldSystemFont\(ofSize: 24\)", r"UIFont.preferredFont(forTextStyle: .title2)"),
    (r"UIFont\.systemFont\(ofSize: 14, weight: \.medium\)", r"UIFont.preferredFont(forTextStyle: .subheadline)"),
    (r"UIFont\.systemFont\(ofSize: 16\)", r"UIFont.preferredFont(forTextStyle: .body)"),
    (r"UIFont\.systemFont\(ofSize: 14\)", r"UIFont.preferredFont(forTextStyle: .subheadline)")
]

for old, new in replacements:
    text = re.sub(old, new, text)

with open('/Users/olegpodrez/APP/SimpleGym/SimpleGym/SimpleGym/ExerciseLibraryViewController.swift', 'w') as f:
    f.write(text)

//
//  ExerciseLibraryViewController.swift
//  SimpleGym
//
//  Created by Oleg Podrez on 23.03.26.
//

import UIKit
import SafariServices

@MainActor
class ExerciseLibraryViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UISearchResultsUpdating {
    
    var tableView: UITableView!
    var exercises: [ExerciseInfo] = []
    var filteredExercises: [ExerciseInfo] = []
    var searchController: UISearchController!
    var selectedCategory: ExerciseCategory?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "💪 Упражнения"
        view.backgroundColor = UIColor.systemBackground
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .close, target: self, action: #selector(closeLibrary))
        
        setupSearchController()
        setupTableView()
        setupCategorySegment()
        loadExercises()
    }
    
    func setupSearchController() {
        searchController = UISearchController(searchResultsController: nil)
        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Поиск упражнений"
        navigationItem.searchController = searchController
        definesPresentationContext = true
    }
    
    func setupTableView() {
        tableView = UITableView(frame: view.bounds, style: .grouped)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "ExerciseCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func setupCategorySegment() {
        let categories = ExerciseDatabase.shared.getCategories()
        let categoryNames = ["Все"] + categories.map { $0.rawValue }
        
        let segment = UISegmentedControl(items: categoryNames)
        segment.selectedSegmentIndex = 0
        segment.addTarget(self, action: #selector(categoryChanged(_:)), for: .valueChanged)
        navigationItem.titleView = segment
    }
    
    func loadExercises() {
        exercises = ExerciseDatabase.shared.exercises
        filteredExercises = exercises
        tableView.reloadData()
    }
    
    @objc func categoryChanged(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0 {
            selectedCategory = nil
        } else {
            let categories = ExerciseDatabase.shared.getCategories()
            selectedCategory = categories[sender.selectedSegmentIndex - 1]
        }
        updateFilteredExercises()
    }
    
    func updateFilteredExercises() {
        var filtered = exercises

        // Фильтр по категории
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }

        // Фильтр по поиску
        if let searchText = searchController.searchBar.text, !searchText.isEmpty {
            filtered = filtered.filter { exercise in
                exercise.name.localizedStandardContains(searchText) ||
                exercise.description.localizedStandardContains(searchText) ||
                exercise.targetMuscles.contains { $0.localizedStandardContains(searchText) }
            }
        }

        filteredExercises = filtered
        tableView.reloadData()
    }
    
    func updateSearchResults(for searchController: UISearchController) {
        updateFilteredExercises()
    }
    
    @objc func closeLibrary() {
        dismiss(animated: true)
    }
    
    // MARK: - UITableViewDataSource
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredExercises.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExerciseCell", for: indexPath)
        let exercise = filteredExercises[indexPath.row]
        
        var config = cell.defaultContentConfiguration()
        config.text = exercise.name
        config.secondaryText = "\(exercise.category.rawValue) • Сложность: \(String(repeating: "⭐", count: exercise.difficulty))"
        config.textProperties.font = UIFont.preferredFont(forTextStyle: .headline)
        config.secondaryTextProperties.font = UIFont.preferredFont(forTextStyle: .footnote)
        config.secondaryTextProperties.color = .systemGray
        
        cell.contentConfiguration = config
        cell.accessoryType = .disclosureIndicator
        
        // Добавляем анимацию при загрузке
        let animation = CABasicAnimation(keyPath: "opacity")
        animation.fromValue = 0.0
        animation.toValue = 1.0
        animation.duration = 0.3
        cell.layer.add(animation, forKey: nil)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let exercise = filteredExercises[indexPath.row]
        let detailVC = ExerciseDetailViewController(exercise: exercise)
        
        // Добавляем анимацию перехода
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = .push
        transition.subtype = .fromRight
        navigationController?.view.layer.add(transition, forKey: nil)
        
        navigationController?.pushViewController(detailVC, animated: false)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Найдено упражнений: \(filteredExercises.count)"
    }
}

// MARK: - Экран деталей упражнения

@MainActor
class ExerciseDetailViewController: UIViewController {
    
    let exercise: ExerciseInfo
    let style = UIStyleHelper.shared
    
    init(exercise: ExerciseInfo) {
        self.exercise = exercise
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = exercise.name
        view.backgroundColor = .systemBackground
        
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(container)
        
        // Header с название упражнения
        let headerView = UIView()
        headerView.backgroundColor = .systemPurple
        headerView.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(headerView)
        
        // Добавляем gradient
        let gradient = CAGradientLayer()
        gradient.colors = [UIColor.systemPurple.cgColor, UIColor.systemIndigo.cgColor]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        gradient.frame = headerView.bounds
        headerView.layer.insertSublayer(gradient, at: 0)
        
        let titleLabel = UILabel()
        titleLabel.text = exercise.name
        titleLabel.font = UIFont.preferredFont(forTextStyle: .title2)
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(titleLabel)
        
        let categoryLabel = UILabel()
        categoryLabel.text = exercise.category.rawValue
        categoryLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        categoryLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        categoryLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(categoryLabel)
        
        let difficultyLabel = UILabel()
        difficultyLabel.text = String(repeating: "⭐", count: exercise.difficulty)
        difficultyLabel.font = UIFont.preferredFont(forTextStyle: .body)
        difficultyLabel.translatesAutoresizingMaskIntoConstraints = false
        headerView.addSubview(difficultyLabel)
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: container.topAnchor),
            headerView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            headerView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 120),
            
            titleLabel.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            
            categoryLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            categoryLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            
            difficultyLabel.topAnchor.constraint(equalTo: categoryLabel.bottomAnchor, constant: 8),
            difficultyLabel.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16)
        ])
        
        // Описание
        let descriptionLabel = UILabel()
        descriptionLabel.text = exercise.description
        descriptionLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(descriptionLabel)
        
        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16)
        ])
        
        // Целевые мышцы
        let musclesTitle = UILabel()
        musclesTitle.text = "🎯 Целевые мышцы"
        musclesTitle.font = UIFont.preferredFont(forTextStyle: .headline)
        musclesTitle.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(musclesTitle)
        
        NSLayoutConstraint.activate([
            musclesTitle.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 20),
            musclesTitle.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16)
        ])
        
        let musclesStack = UIStackView()
        musclesStack.axis = .vertical
        musclesStack.spacing = 8
        musclesStack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(musclesStack)
        
        for muscle in exercise.targetMuscles {
            let badge = UILabel()
            badge.text = "  ✓ " + muscle + "  "
            badge.font = UIFont.preferredFont(forTextStyle: .subheadline)
            badge.textColor = .systemGreen
            badge.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.1)
            badge.layer.cornerRadius = 8
            badge.clipsToBounds = true
            badge.textAlignment = .center
            badge.heightAnchor.constraint(equalToConstant: 32).isActive = true
            musclesStack.addArrangedSubview(badge)
        }
        
        NSLayoutConstraint.activate([
            musclesStack.topAnchor.constraint(equalTo: musclesTitle.bottomAnchor, constant: 8),
            musclesStack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            musclesStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16)
        ])
        
        // Советы
        let tipsTitle = UILabel()
        tipsTitle.text = "💡 Рекомендации"
        tipsTitle.font = UIFont.preferredFont(forTextStyle: .headline)
        tipsTitle.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(tipsTitle)
        
        NSLayoutConstraint.activate([
            tipsTitle.topAnchor.constraint(equalTo: musclesStack.bottomAnchor, constant: 20),
            tipsTitle.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16)
        ])
        
        let tipsStack = UIStackView()
        tipsStack.axis = .vertical
        tipsStack.spacing = 8
        tipsStack.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(tipsStack)
        
        for tip in exercise.tips {
            let tipLabel = UILabel()
            tipLabel.text = "• " + tip
            tipLabel.font = UIFont.preferredFont(forTextStyle: .footnote)
            tipLabel.adjustsFontForContentSizeCategory = true
            tipLabel.numberOfLines = 0
            tipLabel.textColor = .secondaryLabel
            tipsStack.addArrangedSubview(tipLabel)
        }
        
        NSLayoutConstraint.activate([
            tipsStack.topAnchor.constraint(equalTo: tipsTitle.bottomAnchor, constant: 8),
            tipsStack.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            tipsStack.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16)
        ])
        
        // Кнопка видео
        let videoButton = UIButton(type: .system)
        videoButton.setTitle("🎥 Посмотреть видео", for: .normal)
        videoButton.backgroundColor = .systemPurple
        videoButton.setTitleColor(.white, for: .normal)
        videoButton.titleLabel?.font = UIFont.preferredFont(forTextStyle: .headline)
        videoButton.layer.cornerRadius = 12
        videoButton.translatesAutoresizingMaskIntoConstraints = false
        videoButton.addTarget(self, action: #selector(openVideo), for: .touchUpInside)
        
        // Добавляем shadow
        videoButton.layer.shadowColor = UIColor.systemPurple.cgColor
        videoButton.layer.shadowOpacity = 0.3
        videoButton.layer.shadowOffset = CGSize(width: 0, height: 4)
        videoButton.layer.shadowRadius = 8
        
        container.addSubview(videoButton)
        
        NSLayoutConstraint.activate([
            videoButton.topAnchor.constraint(equalTo: tipsStack.bottomAnchor, constant: 24),
            videoButton.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            videoButton.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            videoButton.heightAnchor.constraint(equalToConstant: 50),
            videoButton.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -16)
        ])
        
        // ScrollView constraints
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            container.topAnchor.constraint(equalTo: scrollView.topAnchor),
            container.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            container.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            container.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            container.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    @objc func openVideo() {
        guard let url = URL(string: exercise.videoURL) else { return }
        let safariVC = SFSafariViewController(url: url)
        present(safariVC, animated: true)
    }
}

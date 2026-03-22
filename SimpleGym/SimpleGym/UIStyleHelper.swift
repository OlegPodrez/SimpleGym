//
//  UIStyleHelper.swift
//  SimpleGym
//
//  Created by Oleg Podrez on 23.03.26.
//

import UIKit

/// Помощник для создания красивого UI
class UIStyleHelper {
    
    static let shared = UIStyleHelper()
    
    // MARK: - Colors
    let primaryColor = UIColor.systemPurple
    let accentColor = UIColor.systemOrange
    let successColor = UIColor.systemGreen
    let warningColor = UIColor.systemOrange
    let dangerColor = UIColor.systemRed
    let lightGray = UIColor.systemGray6
    let darkGray = UIColor.systemGray2
    
    // MARK: - Gradients
    func createGradient(startColor: UIColor, endColor: UIColor) -> CAGradientLayer {
        let gradient = CAGradientLayer()
        gradient.colors = [startColor.cgColor, endColor.cgColor]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
        return gradient
    }
    
    // MARK: - Card Styling
    func styleCard(_ view: UIView, cornerRadius: CGFloat = 12, shadowOpacity: Float = 0.1) {
        view.layer.cornerRadius = cornerRadius
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = shadowOpacity
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 4
    }
    
    // MARK: - Button Styling
    func createPrimaryButton(title: String, target: Any?, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.backgroundColor = primaryColor
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        button.layer.cornerRadius = 10
        button.addTarget(target, action: action, for: .touchUpInside)
        button.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)
        return button
    }
    
    func createSecondaryButton(title: String, target: Any?, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.backgroundColor = lightGray
        button.setTitleColor(primaryColor, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        button.layer.cornerRadius = 8
        button.addTarget(target, action: action, for: .touchUpInside)
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)
        return button
    }
    
    // MARK: - Label Styling
    func createTitleLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.textColor = .black
        label.numberOfLines = 1
        return label
    }
    
    func createSubtitleLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        label.textColor = .systemGray
        label.numberOfLines = 1
        return label
    }
    
    func createBodyLabel(text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        label.textColor = .darkGray
        label.numberOfLines = 0
        return label
    }
    
    // MARK: - Progress View
    func createProgressView(progress: Float) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        
        let progressView = UIProgressView(progressViewStyle: .bar)
        progressView.progressTintColor = primaryColor
        progressView.trackTintColor = lightGray
        progressView.progress = progress
        progressView.translatesAutoresizingMaskIntoConstraints = false
        
        container.addSubview(progressView)
        
        NSLayoutConstraint.activate([
            progressView.topAnchor.constraint(equalTo: container.topAnchor),
            progressView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            progressView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            progressView.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            progressView.heightAnchor.constraint(equalToConstant: 4)
        ])
        
        return container
    }
    
    // MARK: - Stat Card
    func createStatCard(title: String, value: String, emoji: String = "") -> UIView {
        let card = UIView()
        card.backgroundColor = .white
        card.translatesAutoresizingMaskIntoConstraints = false
        styleCard(card, cornerRadius: 12, shadowOpacity: 0.05)
        
        let emojiLabel = UILabel()
        emojiLabel.text = emoji
        emojiLabel.font = UIFont.systemFont(ofSize: 28)
        emojiLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        titleLabel.textColor = .systemGray
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = UIFont.boldSystemFont(ofSize: 20)
        valueLabel.textColor = primaryColor
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        
        card.addSubview(emojiLabel)
        card.addSubview(titleLabel)
        card.addSubview(valueLabel)
        
        NSLayoutConstraint.activate([
            emojiLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 12),
            emojiLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            
            titleLabel.topAnchor.constraint(equalTo: emojiLabel.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            
            valueLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            valueLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            valueLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            valueLabel.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -12)
        ])
        
        return card
    }
    
    // MARK: - Badges
    func createBadge(text: String, backgroundColor: UIColor = .systemPurple) -> UILabel {
        let badge = UILabel()
        badge.text = "  " + text + "  "
        badge.font = UIFont.systemFont(ofSize: 11, weight: .semibold)
        badge.textAlignment = .center
        badge.textColor = .white
        badge.backgroundColor = backgroundColor
        badge.layer.cornerRadius = 8
        badge.clipsToBounds = true
        return badge
    }
}

// MARK: - UIView Extensions
extension UIView {
    func addCornerRadius(_ radius: CGFloat = 12) {
        layer.cornerRadius = radius
        clipsToBounds = true
    }
    
    func addShadow(opacity: Float = 0.1, radius: CGFloat = 4) {
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = opacity
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = radius
    }
}

// MARK: - UIColor Extensions
extension UIColor {
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(red: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: CGFloat(a) / 255)
    }
}

//
//  TaskMainView.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 11.08.2025.
//

import UIKit

class TaskMainView: UIView {
    
    let dateLabelAttribute: [NSAttributedString.Key : Any] = {
        let preferredLineHeight: CGFloat = 16
        let font = UIFont.systemFont(ofSize: 12, weight: .regular)
        let ps = NSMutableParagraphStyle()
        ps.minimumLineHeight = preferredLineHeight
        ps.maximumLineHeight = preferredLineHeight
        let attributes: [NSAttributedString.Key : Any] = [
            .paragraphStyle: ps,
            .baselineOffset: (preferredLineHeight - font.lineHeight) / 2
        ]
        return attributes
    }()
    
    let titleTextView: UITextView = {
        let textView = UITextView()
        textView.isScrollEnabled = false
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = .zero
        textView.font = .systemFont(ofSize: 34, weight: .bold)
        textView.translatesAutoresizingMaskIntoConstraints = false
//        textView.backgroundColor = .ToDoYellow.withAlphaComponent(0.1) //
        return textView
    }()
    let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
//        label.backgroundColor = .ToDoYellow.withAlphaComponent(0.1) //
        return label
    }()
    let todoTextView: UITextView = {
        let textView = UITextView()
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = .zero
        textView.font = .systemFont(ofSize: 16, weight: .regular)
        textView.translatesAutoresizingMaskIntoConstraints = false
//        textView.backgroundColor = .ToDoYellow.withAlphaComponent(0.1) //
        return textView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        backgroundColor = .systemBackground
        
        dateLabel.attributedText = NSAttributedString(string: "--/--/--", attributes: dateLabelAttribute)
        
        layout()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func layout() {
        addSubview(titleTextView)
        NSLayoutConstraint.activate([
            titleTextView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 8),
            titleTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            titleTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
        ])
        
        addSubview(dateLabel)
        NSLayoutConstraint.activate([
            dateLabel.topAnchor.constraint(equalTo: titleTextView.bottomAnchor, constant: 8),
            dateLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            dateLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
        ])
        
        addSubview(todoTextView)
        NSLayoutConstraint.activate([
            todoTextView.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 16),
            todoTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            todoTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            todoTextView.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -8),
        ])
    }
}


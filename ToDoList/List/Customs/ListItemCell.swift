//
//  ListItemCell.swift
//  ToDoList
//
//  Created by Yusup Jammadov on 05.08.2025.
//

import UIKit
import RxCocoa
import RxSwift

class ListItemCell: UITableViewCell {
    
    static let identifier = "ListItemCell"
    
    private let primaryLineHeight: CGFloat = 22
    private let secondaryLineHeight: CGFloat = 16
    
    private let disposeBag = DisposeBag()
    private var item: ListItem?
    private var checkTapHandler: (() -> Void)?
    
    private let containerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    private let containerBottomBorder: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(red: 77/255, green: 85/255, blue: 94/255, alpha: 1)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let checkButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    private let checkImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .secondaryLabel
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var titleNormalStateConstaints = [NSLayoutConstraint]()
    private var titleContextStateConstaints = [NSLayoutConstraint]()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        contentView.backgroundColor = .systemBackground
        
        checkButton.rx.tap.bind { [weak self] in
            guard let item = self?.item else { return }
            item.completed.toggle()
            self?.set(item: item, forContextMenu: false)
            self?.checkTapHandler?()
        }.disposed(by: disposeBag)
        
        titleNormalStateConstaints = [
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 32),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor)
        ]
        titleContextStateConstaints = [
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: containerView.trailingAnchor, constant: -16)
        ]
        
        layout()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func layout() {
        contentView.addSubview(containerView)
        NSLayoutConstraint.activate([
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
        ])
        containerView.addSubview(containerBottomBorder)
        NSLayoutConstraint.activate([
            containerBottomBorder.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            containerBottomBorder.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            containerBottomBorder.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            containerBottomBorder.heightAnchor.constraint(equalToConstant: 0.5),
        ])
        
        containerView.addSubview(checkButton)
        NSLayoutConstraint.activate([
            checkButton.topAnchor.constraint(equalTo: containerView.topAnchor),
            checkButton.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
        ])
        checkButton.addSubview(checkImageView)
        NSLayoutConstraint.activate([
            checkImageView.leadingAnchor.constraint(equalTo: checkButton.leadingAnchor),
            checkImageView.trailingAnchor.constraint(equalTo: checkButton.trailingAnchor, constant: -8),
            checkImageView.topAnchor.constraint(equalTo: checkButton.topAnchor, constant: 12),
            checkImageView.centerYAnchor.constraint(equalTo: checkButton.centerYAnchor),
        ])
        containerView.addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
        ])
        NSLayoutConstraint.activate(titleNormalStateConstaints)
        containerView.addSubview(descriptionLabel)
        NSLayoutConstraint.activate([
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 6),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
        ])
        containerView.addSubview(dateLabel)
        NSLayoutConstraint.activate([
            dateLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            dateLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 6),
            dateLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -12),
            dateLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
        ])
    }
    
    func set(item: ListItem, forContextMenu: Bool) {
        self.item = item
        
        let primaryPS = NSMutableParagraphStyle()
        primaryPS.minimumLineHeight = primaryLineHeight
        primaryPS.maximumLineHeight = primaryLineHeight
        let primaryOffset: CGFloat = (primaryLineHeight - titleLabel.font.lineHeight) / 2
        var primaryAttributes: [NSAttributedString.Key:Any] = [
            .paragraphStyle: primaryPS,
            .baselineOffset: primaryOffset
        ]
        
        let secondaryPS = NSMutableParagraphStyle()
        secondaryPS.minimumLineHeight = secondaryLineHeight
        secondaryPS.maximumLineHeight = secondaryLineHeight
        let secondaryOffset: CGFloat = (secondaryLineHeight - descriptionLabel.font.lineHeight) / 2
        let secndaryAttributes: [NSAttributedString.Key:Any] = [
            .paragraphStyle: secondaryPS,
            .baselineOffset: secondaryOffset
        ]
        
        if item.completed {
            checkImageView.image = .radioChecked24X24
            titleLabel.textColor = .secondaryLabel
            descriptionLabel.textColor = .secondaryLabel
            primaryAttributes[.strikethroughStyle] = NSUnderlineStyle.single.rawValue
        } else {
            checkImageView.image = .radioUnchecked24X24
            titleLabel.textColor = .label
            descriptionLabel.textColor = .label
        }
        
        titleLabel.attributedText = NSAttributedString(string: item.title, attributes: primaryAttributes)
        descriptionLabel.attributedText = NSAttributedString(string: item.todo, attributes: secndaryAttributes)
        dateLabel.attributedText = NSAttributedString(string: item.createdDate, attributes: secndaryAttributes)
        
        if forContextMenu {
            checkImageView.isHidden = true
            containerBottomBorder.isHidden = true
            NSLayoutConstraint.deactivate(titleNormalStateConstaints)
            NSLayoutConstraint.activate(titleContextStateConstaints)
        } else {
            checkImageView.isHidden = false
            containerBottomBorder.isHidden = false
            NSLayoutConstraint.deactivate(titleContextStateConstaints)
            NSLayoutConstraint.activate(titleNormalStateConstaints)
        }
    }
    
    func set(checkTapHandler: (() -> Void)?) {
        self.checkTapHandler = checkTapHandler
    }
}

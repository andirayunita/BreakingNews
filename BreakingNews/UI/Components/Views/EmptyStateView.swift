//
//  EmptyStateView.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import SnapKit
import UIKit

final class EmptyStateView: UIView {
    // MARK: - UI Properties -
    
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .secondaryLabel
        
        return imageView
    }()
    
    private let messageLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 15)
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        
        return label
    }()
    
    private lazy var stackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [iconImageView, messageLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 12
        
        return stack
    }()
    
    // MARK: - Initializers -
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        makeUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Configure -
    
    func configure(systemImage: String, message: String) {
        iconImageView.image = UIImage(systemName: systemImage)
        messageLabel.text = message
    }
}

// MARK: - Private Extension -

private extension EmptyStateView {
    func makeUI() {
        iconImageView.snp.makeConstraints { make in
            make.size.equalTo(44)
        }
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

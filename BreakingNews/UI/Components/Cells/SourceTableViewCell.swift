//
//  SourceTableViewCell.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import SnapKit
import UIKit

final class SourceTableViewCell: UITableViewCell {
    // MARK: - Public properties -
    
    static let reuseIdentifier = "SourceTableViewCell"
    
    // MARK: - UI Properties -
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        label.numberOfLines = 1
        return label
    }()
    
    private let metaLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.textColor = .systemBlue
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 2
        return label
    }()
    
    // MARK: - Initializers -
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        accessoryType = .disclosureIndicator
        makeUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Configure -
    
    func configure(with source: NewsSource) {
        nameLabel.text = source.name
        descriptionLabel.text = source.description ?? "No description available"
        
        let parts = [source.country?.uppercased(), source.language?.uppercased()].compactMap
        { $0 }
        metaLabel.text = parts.joined(separator: " • ")
        metaLabel.isHidden = parts.isEmpty
    }
}

// MARK: - Private Extension -

private extension SourceTableViewCell {
    func makeUI() {
        let stack = UIStackView(arrangedSubviews: [nameLabel, metaLabel, descriptionLabel])
        stack.axis = .vertical
        stack.spacing = 4
        
        contentView.addSubview(stack)
        stack.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(16)
        }
    }
}

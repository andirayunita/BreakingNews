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
    
    // MARK: - IBOutlets -
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var metaLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    // MARK: - Initializers -
    
    override func awakeFromNib() {
        super.awakeFromNib()
        accessoryType = .disclosureIndicator
    }
    
    // MARK: - Configure -
    
    func configure(with source: NewsSource) {
        nameLabel.text = source.name
        descriptionLabel.text = source.description ?? "No description available"
        
        let parts = [source.country?.uppercased(), source.language?.uppercased()].compactMap { $0 }
        metaLabel.text = parts.joined(separator: " • ")
        metaLabel.isHidden = parts.isEmpty
    }
}

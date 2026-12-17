//
//  CategoryCell.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import UIKit

final class CategoryCell: UICollectionViewCell {
    // MARK: - Public Properties -
    
    static let reuseIdentifier = "CategoryCell"
    
    // MARK: - IBOutlets -
    
    @IBOutlet weak var mainWrapperView: UIView!
    @IBOutlet weak var iconContainerView: UIView!
    @IBOutlet weak var categoryImageView: UIImageView!
    @IBOutlet weak var categoryNameLabel: UILabel!
    
    // MARK: - Initializers -
    
    override func awakeFromNib() {
        super.awakeFromNib()
        makeUI()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        contentView.layer.shadowPath = UIBezierPath(roundedRect: contentView.bounds, cornerRadius: 8.0).cgPath
    }
    
    // MARK: - Configure -
    
    func configure(with category: NewsCategory) {
        categoryNameLabel.text = category.title
        categoryImageView.image = UIImage(systemName: category.systemImageName)
        categoryImageView.tintColor = category.accentColor
        iconContainerView.backgroundColor = category.accentColor.withAlphaComponent(0.12)
    }
}

// MARK: - Private Extension -

private extension CategoryCell {
    func makeUI() {
        backgroundColor = .clear
        clipsToBounds = false
        
        contentView.backgroundColor = .clear
        contentView.layer.masksToBounds = false
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOffset = CGSize(width: 0.0, height: 2.0)
        contentView.layer.shadowOpacity = 0.12
        contentView.layer.shadowRadius = 2.0
        
        mainWrapperView.clipsToBounds = true
        mainWrapperView.layer.cornerRadius = 8.0
    }
}

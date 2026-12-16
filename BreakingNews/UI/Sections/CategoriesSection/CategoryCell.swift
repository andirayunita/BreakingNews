//
//  CategoryCell.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import SnapKit
import UIKit

final class CategoryCell: UICollectionViewCell {
    // MARK: - Public Properties -
    
    static let reuseIdentifier = "CategoryCell"
    
    // MARK: - UI Properties -
    
    private lazy var mainWrapperView: UIView = {
        let view = UIView()
        view.backgroundColor = .secondarySystemGroupedBackground
        view.clipsToBounds = true
        view.layer.cornerRadius = 8.0
        
        let separatorView = UIView()
        separatorView.backgroundColor = .separator
        
        view.addSubview(iconContainerView)
        iconContainerView.snp.makeConstraints { make in
            make.height.equalTo(80)
            make.top.leading.trailing.equalToSuperview()
        }
        
        view.addSubview(separatorView)
        separatorView.snp.makeConstraints { make in
            make.height.equalTo(1)
            make.top.equalTo(iconContainerView.snp.bottom)
            make.leading.trailing.equalToSuperview()
        }
        
        view.addSubview(categoryNameView)
        categoryNameView.snp.makeConstraints { make in
            make.height.equalTo(45)
            make.top.equalTo(separatorView.snp.bottom)
            make.leading.trailing.bottom.equalToSuperview()
        }
        
        return view
    }()
    
    private lazy var iconContainerView: UIView = {
        let view = UIView()
        view.addSubview(categoryImageView)
        
        categoryImageView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(32)
        }
        
        return view
    }()
    
    private let categoryImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var categoryNameView: UIView = {
        let view = UIView()
        view.backgroundColor = .secondarySystemGroupedBackground
        
        view.addSubview(categoryNameLabel)
        categoryNameLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(12)
        }
        
        return view
    }()
    
    private let categoryNameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.numberOfLines = 1
        label.textAlignment = .center
        label.textColor = .label
        return label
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
        contentView.layer.masksToBounds = false
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOffset = CGSize(width: 0.0, height: 2.0)
        contentView.layer.shadowOpacity = 0.12
        contentView.layer.shadowRadius = 2.0
        
        contentView.addSubview(mainWrapperView)
        mainWrapperView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

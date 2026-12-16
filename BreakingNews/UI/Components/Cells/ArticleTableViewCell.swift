//
//  ArticleTableViewCell.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Kingfisher
import SnapKit
import UIKit

final class ArticleTableViewCell: UITableViewCell {
    // MARK: - Public properties -
    
    static let reuseIdentifier = "ArticleTableViewCell"
    
    // MARK: - Private properties -

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        
        return formatter
    }()
    
    // MARK: - UI Properties -
    
    private lazy var mainView: UIView = {
        let view = UIView()
        
        view.addSubview(bannerImageView)
        bannerImageView.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(bannerImageView.snp.width).multipliedBy(218.0 / 328.0)
        }
        
        view.addSubview(metaStackView)
        metaStackView.snp.makeConstraints { make in
            make.top.equalTo(bannerImageView.snp.bottom).offset(12)
            make.leading.trailing.equalToSuperview()
        }
        
        view.addSubview(labelStackView)
        labelStackView.snp.makeConstraints { make in
            make.top.equalTo(metaStackView.snp.bottom).offset(8)
            make.leading.trailing.bottom.equalToSuperview()
        }
        
        return view
    }()
    
    private lazy var bannerImageView: UIImageView = {
        let view = UIImageView()
        view.backgroundColor = .secondarySystemBackground
        view.clipsToBounds = true
        view.contentMode = .scaleAspectFill
        view.kf.indicatorType = .activity
        view.layer.cornerRadius = 8
        
        return view
    }()
    
    private lazy var metaStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [sourceTagLabel, UIView(), dateLabel])
        stack.alignment = .center
        stack.axis = .horizontal
        stack.spacing = 8
        
        return stack
    }()
    
    private let sourceTagLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .semibold)
        label.textColor = .systemBlue
        
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .tertiaryLabel
        
        return label
    }()
    
    private lazy var labelStackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [titleLabel, subTitleLabel, authorNameLabel])
        stack.axis = .vertical
        stack.spacing = 6
        
        return stack
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.numberOfLines = 2
        label.textColor = .label
        
        return label
    }()
    
    private let subTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 2
        
        return label
    }()
    
    private let authorNameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .tertiaryLabel
        label.numberOfLines = 1
        
        return label
    }()
    
    // MARK: - Initializers -
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        makeUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        bannerImageView.kf.cancelDownloadTask()
        bannerImageView.image = nil
    }
    
    // MARK: - Configure -
    
    func configure(with article: NewsArticle) {
        sourceTagLabel.text = article.source?.name ?? "News"
        dateLabel.text = article.publishedAt.map { Self.dateFormatter.string(from: $0) }
        titleLabel.text = article.title
        subTitleLabel.text = article.description
        subTitleLabel.isHidden = (article.description?.isEmpty ?? true)
        
        if let author = article.author, !author.isEmpty {
            authorNameLabel.text = "By \(author)"
            authorNameLabel.isHidden = false
        } else {
            authorNameLabel.isHidden = true
        }
        
        if let urlString = article.urlToImage, let url = URL(string: urlString) {
            bannerImageView.kf.setImage(with: url)
        }
    }
}

// MARK: - Private Extension -

private extension ArticleTableViewCell {
    func makeUI() {
        contentView.addSubview(mainView)
        mainView.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview().inset(12)
            make.leading.trailing.equalToSuperview().inset(16)
        }
    }
}

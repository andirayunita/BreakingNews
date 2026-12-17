//
//  ArticleTableViewCell.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import Kingfisher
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
    
    // MARK: - IBOutlets -
    
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var bannerImageView: UIImageView!
    @IBOutlet weak var sourceTagLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var authorNameLabel: UILabel!
    
    // MARK: - Initializers -
    
    override func awakeFromNib() {
        super.awakeFromNib()
        makeUI()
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
        subtitleLabel.text = article.description
        subtitleLabel.isHidden = (article.description?.isEmpty ?? true)
        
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
        backgroundColor = .clear
        clipsToBounds = false
        selectionStyle = .none
        
        contentView.backgroundColor = .clear
        contentView.layer.masksToBounds = false
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentView.layer.shadowOpacity = 0.08
        contentView.layer.shadowRadius = 4
        
        cardView.layer.cornerRadius = 12
        cardView.clipsToBounds = true
        
        bannerImageView.layer.cornerRadius = 8
        bannerImageView.kf.indicatorType = .activity
    }
}

//
//  FooterLoadingView.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import SnapKit
import UIKit

final class FooterLoadingView: UIView {
    // MARK: - UI Properties -
    
    private let indicator: UIActivityIndicatorView = {
        let view = UIActivityIndicatorView(style: .medium)
        view.hidesWhenStopped = true
        
        return view
    }()
    
    // MARK: - Initializers -
    
    override init(frame: CGRect) {
        super.init(frame: CGRect(x: 0, y: 0, width: 0, height: 48))
        makeUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Actions -
    
    func setLoading(_ isLoading: Bool) {
        if isLoading {
            indicator.startAnimating()
        } else {
            indicator.stopAnimating()
        }
    }
}

// MARK: - Private Extension -

private extension FooterLoadingView {
    func makeUI() {
        addSubview(indicator)
        indicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
}

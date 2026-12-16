//
//  CategoryDataSource.swift
//  BreakingNews
//
//  Created by Andira Yunita on 16/12/26.
//

import UIKit

final class CategoryDataSource: NSObject {
    var items: [NewsCategory] = []
}

// MARK: - Extensions -

extension CategoryDataSource: UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let category = items[indexPath.row]
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CategoryCell.reuseIdentifier,
            for: indexPath
        ) as? CategoryCell else {
            return UICollectionViewCell()
        }
        
        cell.configure(with: category)
        return cell
    }
}

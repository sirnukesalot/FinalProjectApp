//
//  FavoriteItemCell.swift
//  NavigationApp
//
//  Created by mad on 05.12.2025.
//

import UIKit

class FavoriteItemCell: UITableViewCell {
    
    @IBOutlet private weak var titleLabel:
        UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var reviewLabel: UILabel!
    @IBOutlet private weak var imageContainer: UIImageView!

  
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func configure(item: FavoriteItem) {
        titleLabel.text = item.title
        descriptionLabel.text=item.description
        reviewLabel.text = item.review
        imageContainer.image = item.imageName
    }
}

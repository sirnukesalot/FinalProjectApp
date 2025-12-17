//
//  DetailViewController.swift
//  NavigationApp
//
//  Created by mad on 04.12.2025.
//

import UIKit

class DetailViewController: UIViewController {

 
    @IBOutlet private weak var imageContainer: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var reviewLabel: UILabel!
    
    var item: FavoriteItem?

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let item = item else { return }
        titleLabel.text = item.title
        descriptionLabel.text = item.description
        reviewLabel.text = item.review
        imageContainer.image = item.imageName
        }
    }
    


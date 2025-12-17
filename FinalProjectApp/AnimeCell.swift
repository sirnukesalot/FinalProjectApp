//
//  AnimeCell.swift
//  NavigationApp
//
//  Created by mad on 17.12.2025.
//



import UIKit
import Kingfisher

class AnimeCell: UITableViewCell {
    
    @IBOutlet private weak var titleLabel:
        UILabel!
    @IBOutlet private weak var titleEnglishLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!
    @IBOutlet private weak var durationLabel: UILabel!
    @IBOutlet private weak var scoreLabel: UILabel!
    @IBOutlet private weak var imageContainer: UIImageView!
    @IBOutlet private weak var statusLabel: UILabel!

  
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func configure(anime: AnimeModel) {
        titleLabel.text = anime.title
        titleEnglishLabel.text = anime.titleEnglish
        statusLabel.text = anime.status
        
        if let scoreValue = anime.score {
                scoreLabel.text = "Score: \(scoreValue)"
            }
        
        if let yearValue = anime.year {
                yearLabel.text = "\(yearValue)"
            }
        
        durationLabel.text = anime.duration
        imageContainer.kf.setImage(with: URL(string: anime.images.jpg.smallImageUrl))
    }
}

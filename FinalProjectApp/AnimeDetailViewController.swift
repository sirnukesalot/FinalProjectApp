//
//  AnimeDetailViewController.swift
//  NavigationApp
//
//  Created by mad on 18.12.2025.
//

import UIKit
import Kingfisher

class AnimeDetailViewController: UIViewController {
    
    
    @IBOutlet private weak var titleLabel:UILabel!
    @IBOutlet private weak var yearLabel: UILabel!
    @IBOutlet weak var titleEnglishLabel: UILabel!
    @IBOutlet private weak var durationLabel: UILabel!
    @IBOutlet private weak var scoreLabel: UILabel!
    @IBOutlet private weak var imageContainer: UIImageView!
    @IBOutlet private weak var statusLabel: UILabel!
    
    
    var anime: AnimeModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let anime = anime else { return }
        titleLabel.text = anime.title
        titleEnglishLabel.text = anime.titleEnglish
        if let score = anime.score {
            scoreLabel.text = "Rating: \(score)"
        }
        statusLabel.text = anime.status
        
        if let yearValue = anime.year {
            yearLabel.text = "\(yearValue)"
        }
        
        durationLabel.text = anime.duration
        imageContainer.kf.setImage(with: URL(string: anime.images.jpg.smallImageUrl))
        
    }
}

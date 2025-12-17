//
//  MusicViewController.swift
//  NavigationApp
//
//  Created by mad on 04.12.2025.
//

//
//  MovieViewController.swift
//  NavigationApp
//
//  Created by mad on 04.12.2025.
//
import UIKit

class MusicViewController: UIViewController {
    
    let music: [FavoriteItem] = [
        FavoriteItem(title: "Fluffing a Duck", description: "Duck is fluffin", review: "The greatest selling album of all time. Every track is iconic.", imageName: .fluffingaDuck,),
        FavoriteItem(title: "Polka Polka Polka", description: "Pixel polka", review: "Polka polka", imageName: .polkaPolkaPolka,),
        FavoriteItem(title: "Music to Delight", description: "Good music", review: "Great", imageName: .musictoDelight),
        FavoriteItem(title: "Silent Film - Light Collection", description: "For trolling", review: "Epic",  imageName: .silentFilmLightCollection,),
        FavoriteItem(title: "Sneaky Snitch", description: "For minecraft", review: "Great", imageName: .sneakySnitch,),
        FavoriteItem(title: "Calming", description: "Chill music", review: "Good", imageName: .calming),
        FavoriteItem(title: "Sadness", description: "Sad music", review: "Good", imageName: .sadness,),
        FavoriteItem(title: "Mystery!", description: "Mystery music", review: "Great", imageName: .mystery,),
        FavoriteItem(title: "Disco Ultralounge", description: "For minecraft video", review: "Good", imageName: .discoultralounge,),
        FavoriteItem(title: "Video Classica", description: "Good music", review: "Good", imageName: .videoclassica,),
    
        
    ]


    @IBOutlet private weak var tableView: UITableView!
    
    var filteredMusic: [FavoriteItem] = []
    
    @IBOutlet private weak var searchBar: UISearchBar!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Music"
        tableView.dataSource = self
        tableView.delegate = self
        filteredMusic = music
    }
    
   
}

extension MusicViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredMusic.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ItemCell", for: indexPath) as! FavoriteItemCell
        
        let music = filteredMusic[indexPath.row]
        cell.configure(item: music)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "itemDetail", sender: self)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
        if segue.identifier == "itemDetail" {
            if let destinationVC = segue.destination as? DetailViewController,
                let indexPath = tableView.indexPathForSelectedRow {
                    let selectedItem = filteredMusic[indexPath.row]
                    destinationVC.item = selectedItem
            }
        }
    }
}

extension MusicViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
                    filteredMusic = music
                } else {
                    filteredMusic = music.filter { music in
                        return music.title.lowercased().contains(searchText.lowercased()) ||
                               music.description.lowercased().contains(searchText.lowercased())
                    }
                }
                tableView.reloadData()
            }
    }

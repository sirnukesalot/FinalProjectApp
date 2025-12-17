//
//  MovieViewController.swift
//  NavigationApp
//
//  Created by mad on 04.12.2025.
//
import UIKit

class AnimeViewController: UIViewController, AnimeServiceDelegate{
    
    
    @IBOutlet private weak var tableView: UITableView!
    
    
    var animeService = AnimeService()
    var animeList: [AnimeModel] = []
    var filteredAnimeList: [AnimeModel] = []
    
    @IBOutlet private weak var searchBar: UISearchBar!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Anime"
        animeService.delegate = self
        tableView.dataSource = self
        tableView.delegate = self
        animeService.fetchSeason()
        filteredAnimeList = animeList
    }
    func onAnimeDidUpdate(animeList: [AnimeModel]) {

        DispatchQueue.main.async{
            self.animeList = animeList
            self.filteredAnimeList = animeList
            self.tableView.reloadData()
        }
        }
    
   
}

extension AnimeViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredAnimeList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AnimeCell", for: indexPath) as! AnimeCell
        
        let anime = filteredAnimeList[indexPath.row]
        cell.configure(anime: anime)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "animeDetail", sender: self)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
        if segue.identifier == "animeDetail" {
            if let destinationVC = segue.destination as? AnimeDetailViewController,
                let indexPath = tableView.indexPathForSelectedRow {
                    let selectedAnime = filteredAnimeList[indexPath.row]
                    destinationVC.anime = selectedAnime
            }
        }
    }
}

extension AnimeViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
                    filteredAnimeList = animeList
                } else {
                    filteredAnimeList = animeList.filter { anime in
                        return anime.title.lowercased().contains(searchText.lowercased()) ||
                        anime.titleEnglish.lowercased().contains(searchText.lowercased())
                    }
                }
                tableView.reloadData()
            }
    }

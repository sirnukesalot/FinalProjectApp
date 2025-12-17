//
//  BookViewController.swift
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

class BookViewController: UIViewController {
    
    let books: [FavoriteItem] = [
        FavoriteItem(title: "Бесы", description: "Thought provoking", review: "Great", imageName: .besi,),
        FavoriteItem(title: "Горе от ума", description: "Thought provoking x2", review: "Epic", imageName:.gorieotuma,),
        FavoriteItem(title: "Золотой Храм", description: "Its mega", review: "Great", imageName: .zolotoihram,),
        FavoriteItem(title: "Муму", description: "Tragic story", review: "Good", imageName:.mumu),
        FavoriteItem(title: "Обломов", description: "Hard choise", review: "Good", imageName: .oblomov),
        FavoriteItem(title: "Оддисея", description: "We're reading", review: "Epic", imageName: .oddyseia,),
        FavoriteItem(title: "Слово о полку Игореве", description: "How it was here", review: "Good", imageName: .slovoopolku),
        FavoriteItem(title: "Белые ночи", description: "OK", review: "Great", imageName: .belienochi,),
        FavoriteItem(title: "Недоросль", description: "I forgot", review: "Good", imageName: .nedorosl),
        FavoriteItem(title: "Чаша жизни", description: "I forgot x2", review: "Good", imageName: .chashajizni)
    ]
    
    @IBOutlet private weak var tableView: UITableView!
    
    var filteredBooks: [FavoriteItem] = []
    
    @IBOutlet private weak var searchBar: UISearchBar!

    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Books"
        tableView.dataSource = self
        tableView.delegate = self
        searchBar.delegate = self
        filteredBooks = books
    }
    
   
}

extension BookViewController: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredBooks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       let cell = tableView.dequeueReusableCell(withIdentifier: "ItemCell", for: indexPath) as! FavoriteItemCell
        
        let book = filteredBooks[indexPath.row]
        cell.configure(item: book)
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
                    let selectedItem = filteredBooks[indexPath.row]
                    destinationVC.item = selectedItem
            }
        }
    }
}

extension BookViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
                    filteredBooks = books
                } else {
                    filteredBooks = books.filter { book in
                        return book.title.lowercased().contains(searchText.lowercased()) ||
                               book.description.lowercased().contains(searchText.lowercased())
                    }
                }
                tableView.reloadData()
            }
    }
    
//extension BookViewController: UISearchBarDelegate {
//    
//    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
//        filteredBooks = []
//        
//        if searchText == "" {
//            filteredBooks = books
//        }
//        
//        for book in books{
//            if book.title.uppercased().contains(searchText.uppercased()) || book.description.uppercased().contains(searchText.uppercased()){
//                filteredBooks.append(book)
//            }
//        }
//        self.tableView.reloadData()
//    }
//}

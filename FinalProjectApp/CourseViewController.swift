//
//  CourseViewController.swift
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

class CourseViewController: UIViewController {
    
    let courses: [FavoriteItem] = [
       FavoriteItem(title: "iOS App Development", description: "Write and go",review: "Good", imageName: .ios),
       FavoriteItem(title: "Calculus II", description: "Many equations", review: "Good", imageName: .textbook,),
       FavoriteItem(title: "Web Development", description: "Java+angular", review: "Great", imageName: .web,),
       FavoriteItem(title: "Backend Framework. Django", description: "Django on backend", review: "Great", imageName: .django, ),
       FavoriteItem(title: "Power BI", description: "Work in table", review: "Good", imageName: .powerbi,),
       FavoriteItem(title: "Mobile Applications. Android", description: "Useful stuff", review: "Good", imageName: .android,),
       FavoriteItem(title: "Golang Development", description: "Maybe good", review: "Great", imageName: .golang,),
       FavoriteItem(title: "IT Infrastructure", description: "Maybe useful", review: "Good", imageName: .information,),
       FavoriteItem(title: "Philosophy", description: "Thought provoking", review: "Good", imageName: .philosophy),
       FavoriteItem(title: "IT Project Management", description: "Brainstorm ideas", review: "Good", imageName: .management)
   ]
    
    @IBOutlet private weak var tableView: UITableView!

    
    var filteredCourses: [FavoriteItem] = []
    
    @IBOutlet private weak var searchBar: UISearchBar!

    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Courses"
        tableView.dataSource = self
        tableView.delegate = self
        filteredCourses = courses
    }
    
   
}

extension CourseViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredCourses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ItemCell", for: indexPath) as! FavoriteItemCell
        
        let course = filteredCourses[indexPath.row]
        cell.configure(item: course)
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
                    let selectedItem = filteredCourses[indexPath.row]
                    destinationVC.item = selectedItem
            }
        }
    }
}

extension CourseViewController: UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.isEmpty {
                    filteredCourses = courses
                } else {
                    filteredCourses = courses.filter { course in
                        return course.title.lowercased().contains(searchText.lowercased()) ||
                               course.description.lowercased().contains(searchText.lowercased())
                    }
                }
                tableView.reloadData()
            }
    }

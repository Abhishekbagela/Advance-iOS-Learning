//
//  MoviesViewController.swift
//  UIKit
//
//  Created by Abhishek Bagela on 10/03/26.
//

import UIKit
import SwiftUI
import Combine

class MoviesViewController: UIViewController {
        
    private var viewModel: MoviesViewModel// = MoviesViewModel()
    init?(coder: NSCoder, viewModel: MoviesViewModel) {
        self.viewModel = viewModel
        super.init(coder: coder)
//        super.init(nibName: nil, bundle: nil)
    }
    
    // This will now crash if called automatically by UIKit
    required init?(coder: NSCoder) {
        fatalError("You must use init(coder:viewModel:) to initialize this view controller.")
    }
    
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // it can also be done in StoryBoard also we can do in both the places at same time. but its always a good practise to do in one place either on Code or StoryBoard.
        // here we are saying that the data that shows in table view comes to here.
        self.tableView.dataSource = self
        
        // It will watch the data changes and refresh the table UI
        viewModel.fetchMovies() { [weak self] in
            self?.tableView.reloadData()
        }
    }
    
}

//let key = "5ea182a1"


extension MoviesViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print("xcxcxc numberOfRowsInSection")
        return viewModel.movies.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        //First get the reusable cell
        // dequeueReusableCell it will create new cells only which required to display on UI, after that when user scroll it uses the cell which off scrolled from UI. and saves memory by reusing cells.
        print("xcxcxc cellForRowAt")
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieCell",
            for: indexPath
        ) as! MovieCell
        
        // indexPath.row give a index of that row to access the cell and set data to that cell only.
        
        let movie = viewModel.movies[indexPath.row]
        cell.title.text = movie.title
        cell.year.text = movie.year
        
        return cell
    }
}

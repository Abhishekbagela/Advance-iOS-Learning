//
//  MovieCell.swift
//  UIKitApp
//
//  Created by Abhishek Bagela on 18/03/26.
//

import UIKit

class MovieCell: UITableViewCell {

    @IBOutlet weak var name: UILabel!
    @IBOutlet weak var popularity: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

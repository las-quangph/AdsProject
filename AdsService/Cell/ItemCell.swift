//
//  ItemCell.swift
//  ExamAdmob1
//
//  Created by Quang Phạm on 7/12/25.
//

import UIKit

class ItemCell: UITableViewCell {

    static var identifier = "ItemCell"

    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

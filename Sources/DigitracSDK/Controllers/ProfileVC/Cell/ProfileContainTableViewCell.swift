//
//  ProfileContainTableViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 03/10/21.
//

import UIKit

class ProfileContainTableViewCell: UITableViewCell {

    static let reuseIdentifier = "ProfileContainTableViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "ProfileContainTableViewCell", bundle: Bundle.module)
        }
    }
    @IBOutlet weak var pTitleLabel: UILabel!
    @IBOutlet weak var pSubTitleLabel: UILabel!
    var from:String = "Profile"
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        if from == "Innov"{
            contentView.frame = contentView.frame.inset(by: UIEdgeInsets(top: 0, left: 30, bottom: 0, right: 0))

        }
    }
    
}

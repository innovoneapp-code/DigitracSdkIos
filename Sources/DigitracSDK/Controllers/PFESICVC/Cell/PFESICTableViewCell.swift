//
//  PFESICTableViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import UIKit

class PFESICTableViewCell: UITableViewCell {

    static let reuseIdentifier = "PFESICTableViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "PFESICTableViewCell", bundle: Bundle.module)
        }
    }
    
    @IBOutlet weak var underLineLabel: UILabel!
    @IBOutlet weak var onTitleLabel: UILabel!
    @IBOutlet weak var onContainImageView: UIImageView!
    @IBOutlet weak var rightBackImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func loadCell(){
        
    }
    
}

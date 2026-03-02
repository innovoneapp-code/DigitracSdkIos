//
//  HomeContainCollectionViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 05/10/21.
//

import UIKit

class HomeContainCollectionViewCell: UICollectionViewCell {

    static let reuseIdentifier = "HomeContainCollectionViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "HomeContainCollectionViewCell", bundle: Bundle.module)
        }
    }
    
    @IBOutlet weak var imageBgView: UIView!{
        didSet{
            imageBgView.layer.cornerRadius = imageBgView.frame.height / 2
            imageBgView.layer.masksToBounds = true
            imageBgView.isHidden = true
        }
    }
    @IBOutlet weak var imageBg: UIImageView!{
        didSet{
            imageBg.isHidden = true
        }
    }
    @IBOutlet weak var containImageView: UIImageView!
    @IBOutlet weak var containLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func loadCell(_ model:HomeContainModel){
        containLabel.text = model.name
        containImageView.image = UIImage(named: model.image, in: Bundle.module, compatibleWith: nil)
        imageBg.image = UIImage(named: model.image, in: Bundle.module, compatibleWith: nil)
        
        if model.name == "Payslip" || model.name == "Reimbursement" || model.name == "Leave" || model.name == "Attendance Regularization" || model.name == "Mileage Tracking" ||  model.name == "Instant Salary" || model.name == "New Attendance" || model.name == "New Reimbursement" || model.name == "View Reimbursement"{
            
            if model.name == "Payslip"{
                imageBgView.backgroundColor = UIColor(red: 240/255, green: 115/255, blue: 20/255, alpha: 0.1)
            }else if model.name == "Reimbursement" || model.name == "New Reimbursement" || model.name == "View Reimbursement"{
                imageBgView.backgroundColor = UIColor(red: 240/255, green: 20/255, blue: 158/255, alpha: 0.1)

            }else if model.name == "Leave"{
                imageBgView.backgroundColor = UIColor(red: 0/255, green: 88/255, blue: 255/255, alpha: 0.1)

            }else if model.name == "Attendance Regularization" || model.name == "New Attendance"{
                imageBgView.backgroundColor = UIColor(red: 13/255, green: 56/255, blue: 84/255, alpha: 0.1)

            }else if model.name == "Mileage Tracking"{
                imageBgView.backgroundColor = UIColor(red: 73/255, green: 130/255, blue: 16/255, alpha: 0.1)

            }else if model.name == "Instant Salary"{
                imageBgView.backgroundColor = UIColor(red: 32/255, green: 72/255, blue: 102/255, alpha: 1)
            }
            imageBgView.isHidden = false
            imageBg.isHidden = false
            containImageView.isHidden = true
        }
        else{
            imageBgView.isHidden = true
            imageBg.isHidden = true
            containImageView.isHidden = false
        }
    }

}

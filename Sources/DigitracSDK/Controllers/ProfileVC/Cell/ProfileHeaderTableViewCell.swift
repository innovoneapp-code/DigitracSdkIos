//
//  ProfileHeaderTableViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 03/10/21.
//

import UIKit
import SDWebImage

class ProfileHeaderTableViewCell: UITableViewCell {
    
    static let reuseIdentifier = "ProfileHeaderTableViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "ProfileHeaderTableViewCell", bundle: Bundle.module)
        }
    }
    
    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            profileImageView.layer.cornerRadius = profileImageView.frame.height / 2
            profileImageView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var editProfileButton: UIButton!{
        didSet{
            editProfileButton.layer.cornerRadius = editProfileButton.frame.height / 1.9
            editProfileButton.layer.masksToBounds = true
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                editProfileButton.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    @IBOutlet weak var deleteProfileButton: UIButton!{
        didSet{
            deleteProfileButton.layer.cornerRadius = deleteProfileButton.frame.height / 1.9
            deleteProfileButton.layer.masksToBounds = true
            deleteProfileButton.isHidden = true
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                deleteProfileButton.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var departmentButton: UIButton!{
        didSet{
            departmentButton.layer.cornerRadius = departmentButton.frame.height / 1.9
            departmentButton.layer.masksToBounds = true
        }
    }
    
    let deleteUser = UserDefaults.standard.fetchString(key: Constants.DeleteUser) as? Bool ?? false
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func loadCell(_ data:[String:String]){
        nameLabel.text = (data["Name"] ?? "") as String
        descriptionLabel.text = (data["Hobbies"] ?? "") as String
        if let designation = data["Designation"], designation != ""{
            departmentButton.setTitle((data["Designation"] ?? "") as String, for: .normal)
            departmentButton.isHidden = false
        }else{
            departmentButton.isHidden = true
        }
        
        
        if let imageData = Data(base64Encoded: (data["PImage"] ?? "")) {
            let image = UIImage(data: imageData)
            profileImageView.image = image
        }
        
        if deleteUser{
            deleteProfileButton.isHidden = false
        }else{
            deleteProfileButton.isHidden = true
        }
    }
    
    
}

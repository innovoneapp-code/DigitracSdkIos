//
//  BirthdatePopViewController.swift
//  DigiTrac
//
//  Created by Hiren on 14/02/24.
//

import UIKit

class BirthdatePopViewController: UIViewController {
    
    @IBOutlet weak var bgImageview: UIImageView!
    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            profileImageView.layer.cornerRadius = profileImageView.frame.height / 2
            profileImageView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var okButton: UIButton!{
        didSet{
            okButton.layer.cornerRadius = 8
            okButton.layer.masksToBounds = true
        }
    }
    var model:BirthdayModel?
    @IBOutlet weak var nameLabel: UILabel!
    var profileData:[String:Any] = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.layer.cornerRadius = 8
        self.view.layer.masksToBounds = true
        loadData()
        // Do any additional setup after loading the view.
    }
    
    func loadData(){
        if let _model = self.model{
            
            if let imageData = Data(base64Encoded: (_model.BdayImageArr ?? "")) {
                let image = UIImage(data: imageData)
                bgImageview.image = image
            }
           
            if let imageData = Data(base64Encoded: (_model.ImagePath ?? "")) {
                let image = UIImage(data: imageData)
                profileImageView.image = image
            }
            
            if let title = _model.BirthdayMessage{
                titleLabel.text = title
            }
//            if let colorCode = _model.ColorCode{
//                titleLabel.textColor = UIColor(hexString: colorCode)
//            }
            
            if let fname = profileData["AssociateFirstName"] as? String{
                nameLabel.text = fname
            }
        }
    }

    @IBAction func okayButtonAction(_ sender: Any) {
        self.dismiss(animated: true) {
            guard let topController = UIApplication.topViewController() else {return}
            topController.navigationController?.popToRootViewController(animated: true)
        }
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

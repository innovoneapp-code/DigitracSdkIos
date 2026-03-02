//
//  ProfileCreatedPOPViewController.swift
//  DigiTrac
//
//  Created by Hiren Parekh on 08/07/22.
//

import UIKit

class ProfileCreatedPOPViewController: UIViewController {

    @IBOutlet weak var innovIdLabel: UILabel!
    @IBOutlet weak var welocmeLabel: UILabel!
    @IBOutlet weak var okayButton: UIButton!{
        didSet{
            okayButton.layer.cornerRadius = 8
            okayButton.layer.masksToBounds = true
        }
    }
    var profileName: String = ""
    var innovId: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.layer.cornerRadius = 8
        self.view.layer.masksToBounds = true
        
        welocmeLabel.text = "Welcome \(profileName) to AirtelOne"
        
        let innovStr = "Your InnovID is \(innovId)"
        let attrStri1 = NSMutableAttributedString.init(string:innovStr)
        let nsRange3 = NSString(string: innovStr).range(of: "Your InnovID is", options: String.CompareOptions.caseInsensitive)
        let nsRange4 = NSString(string: innovStr).range(of: "\(innovId)", options: String.CompareOptions.caseInsensitive)

        attrStri1.addAttributes([NSAttributedString.Key.foregroundColor :UIColor(red: 134/255, green: 134/255, blue: 135/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "PlusJakartaDisplay-Regular", size: 14)! as Any], range: nsRange3)
        
        attrStri1.addAttributes([NSAttributedString.Key.foregroundColor :UIColor(red: 12/255, green: 12/255, blue: 12/255, alpha: 1), NSAttributedString.Key.font:UIFont(name: "PlusJakartaDisplay-Medium", size: 14)! as Any], range: nsRange4)
        
        innovIdLabel.attributedText = attrStri1
        // Do any additional setup after loading the view.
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

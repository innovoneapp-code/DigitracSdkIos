//
//  CompleteProfileCollectionViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 05/10/21.
//

import UIKit

class CompleteProfileCollectionViewCell: UICollectionViewCell {

    static let reuseIdentifier = "CompleteProfileCollectionViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "CompleteProfileCollectionViewCell", bundle: Bundle.module)
        }
    }
    
    @IBOutlet weak var bgView: UIView!{
        didSet{
            bgView.layer.cornerRadius = 8
            bgView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var completeLabel: UILabel!
    @IBOutlet weak var profileCompleteProgressView: UIProgressView!
    @IBOutlet weak var subTitleLabel: UILabel!
    @IBOutlet weak var completeButton: UIButton!{
        didSet{
            completeButton.layer.cornerRadius = 8
            completeButton.layer.masksToBounds = true
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        DispatchQueue.main.async {
            self.bgView.dropShadow(color: .lightGray, opacity: 1, offSet: CGSize(width: 3, height: 3), radius: 5, scale: true)
            self.setViewBgColor()
        }
        
    }
    
    private func setViewBgColor() {
        if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
            self.bgView.backgroundColor = UIColor(hexString: color)
        }
    }
    
    func loadCell(_ ProfilePercentage:String?){
        if let percentage = ProfilePercentage{
            let per = (Float(percentage) ?? 0.0) / 100
            profileCompleteProgressView.setProgress(per, animated: true)
            completeLabel.text = "\(percentage) % Completed"
        }
    }
    
    @IBAction func completeButtonAction(_ sender: Any) {
        guard let topController = UIApplication.topViewController() else { return }
        let vc = WebViewController(nibName: "WebViewController", bundle: Bundle.module)
        let innovId = DigitracSDK.getInnovId()
        let encrypInnovId = Common.shared.encrypt(text: innovId)
        vc.containUrl = "https://cpmoneclientserviceportal.fmdigione.com/QuickCandidateOnboarding/QuickOnboardWithImage?param=\(encrypInnovId)"
        vc.headerName = "Onboarding Steps"
        vc.modalPresentationStyle = .fullScreen
        vc.modalTransitionStyle = .crossDissolve
        topController.present(vc, animated: true)
    }
    
}

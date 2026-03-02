//
//  RevokeResignationViewController.swift
//  DigiTrac
//
//  Created by Hiren Parekh on 04/04/23.
//

import UIKit

class RevokeResignationViewController: UIViewController {

    @IBOutlet weak var reasonTextView: CustomeTextView!{
        didSet{
            reasonTextView.CuTextView.keyboardType = .default
            reasonTextView.CuTextView.returnKeyType = .done
        }
    }
    @IBOutlet weak var submitButton: UIButton!{
        didSet{
            submitButton.layer.cornerRadius = 5
            submitButton.layer.masksToBounds = true
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                submitButton.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    @IBOutlet weak var cancelButton: UIButton!{
        didSet{
            cancelButton.layer.cornerRadius = 5
            cancelButton.layer.masksToBounds = true
            cancelButton.layer.borderColor = UIColor(hexString: "616161").cgColor
            cancelButton.layer.borderWidth = 1
        }
    }
    var revokeReasonViewText: ((_ reason: String) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.layer.cornerRadius = 8
        self.view.layer.masksToBounds = true
        // Do any additional setup after loading the view.
        preferredContentSize = CGSize(width: 320, height: 350)
    }
    
    func validate() -> Bool{
        guard let reason = reasonTextView.CuTextView.text, reason != "Reason" else {
            reasonTextView.errorText = "Please enter revoke resignation reason"
            return false
        }
        return true
    }

    @IBAction func cancelButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func submitButtonAction(_ sender: Any) {
        if validate(){
            self.dismiss(animated: true) {
                self.revokeReasonViewText?(self.reasonTextView.CuTextView.text ?? "")
            }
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
extension RevokeResignationViewController: UIViewControllerTransitioningDelegate {
    
    func presentationController(forPresented presented: UIViewController,
                                presenting: UIViewController?,
                                source: UIViewController) -> UIPresentationController? {
        return PopupPresentationController(presentedViewController: presented, presenting: presenting)
    }

    func animationController(forPresented presented: UIViewController,
                             presenting: UIViewController,
                             source: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return PopupAnimator(isPresenting: true)
    }

    func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return PopupAnimator(isPresenting: false)
    }
}

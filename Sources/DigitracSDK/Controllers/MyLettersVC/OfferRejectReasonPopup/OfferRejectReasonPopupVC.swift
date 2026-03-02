//
//  OfferRejectReasonPopupVC.swift
//  DigiTrac
//
//  Created by S.S Bhati on 27/12/24.
//

import UIKit

@MainActor
protocol OfferRejectReasonPopupVCDelegate: AnyObject {
    func didSelectReason(reason: String)
}

class OfferRejectReasonPopupVC: UIViewController {

    @IBOutlet weak var reasonTextView: CustomeTextView!{
        didSet{
            reasonTextView.CuTextView.keyboardType = .default
            reasonTextView.CuTextView.returnKeyType = .done
            reasonTextView.placholdertitle = "Message"
        }
    }
    
    @IBOutlet weak var applyButton: UIButton! {
        didSet {
            applyButton.layer.cornerRadius = 8
        }
    }
    
    weak var delegate: OfferRejectReasonPopupVCDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        UIView.animate(withDuration: 0.3) {
            self.view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        }
    }
    
    private func validate() -> Bool {
        guard let reason = reasonTextView.CuTextView.text, reason != "Message" else {
            reasonTextView.errorText = "Please enter message"
            return false
        }
        
        return true
    }
    
    @IBAction func actionCrossButton(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func actionApplyButton(_ sender: Any) {
        if validate() {
            self.dismiss(animated: true) {
                self.delegate?.didSelectReason(reason: self.reasonTextView.CuTextView.text ?? "")
            }
        }
    }
    
}

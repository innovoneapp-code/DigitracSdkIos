//
//  OfferAcceptPopupViewController.swift
//  DigiTrac
//
//  Created by suman on 24/12/24.
//

import UIKit
import Lottie

protocol OfferAcceptPopupDelegate: AnyObject {
    func offerAcceptPopupDidTapContinueButton()
    func isOfferAccepted(isAccepted: Bool)
}

class OfferAcceptPopupViewController: UIViewController {

    @IBOutlet var LottieView: LottieAnimationView!
    
    @IBOutlet weak var mainBgView: UIView! {
        didSet {
            mainBgView.layer.cornerRadius = 10
        }
    }
    
    @IBOutlet weak var continueButton: UIButton! {
        didSet {
            continueButton.layer.cornerRadius = 5
        }
    }
    
    weak var delegate: OfferAcceptPopupDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        UIView.animate(withDuration: 0.3) {
            self.view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        }
        showAnimation()
        
    }
    
    @IBAction func actionContinueButton(_ sender: Any) {
        self.view.backgroundColor = .clear
        self.dismiss(animated: true) {
            self.delegate?.offerAcceptPopupDidTapContinueButton()
        }
    }
    
    private func showAnimation() {
        
        LottieView.contentMode = .scaleAspectFit
        LottieView.loopMode = .loop
        LottieView.play()
        
    }
}

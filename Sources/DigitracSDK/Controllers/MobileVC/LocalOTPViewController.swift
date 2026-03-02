//
//  LocalOTPViewController.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 26/02/26.
//

import UIKit

class LocalOTPViewController: UIViewController {

    @IBOutlet weak var bgView: UIView!
    
    @IBOutlet weak var OtpView: CustomeTextFiledView!{
        didSet{
            OtpView.CustomeTextFiled.delegate = self
        }
    }
    
    @IBOutlet weak var subTextLabel: UILabel!{
        didSet{
            subTextLabel.text = "Enter 4 digit OTP sent to +91 \(loginData?.Mobile ?? "")"
        }
    }
    
    @IBOutlet weak var timerLabel: UILabel!{
        didSet{
            timerLabel.text = "00:30"
        }
    }
    @IBOutlet weak var timerImage: UIImageView!
    @IBOutlet weak var verifyButton: UIButton!{
        didSet{
            verifyButton.layer.cornerRadius = 5
            verifyButton.layer.masksToBounds = true
        }
    }
    
    @IBOutlet weak var resendLabel: UILabel!{
        didSet{
            resendLabel.isHidden = true
        }
    }
    @IBOutlet weak var resendButton: UIButton!{
        didSet{
            resendButton.isUserInteractionEnabled = false
        }
    }
    private var viewModel: OTPViewModel!
    var data:OTPModel?
    
    private var viewModelLogin: LoginViewModel!

    
    var timer: Timer?
    var totalTime = 30
    var loginData:LoginModel?
    var signUpData:RegisterOTPModel?
    var isOnBoardingLogin: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hideKeyboardWhenTappedAround()
        viewModel = OTPViewModel()
        viewModelLogin = LoginViewModel()
        setupViewModel()
        startOtpTimer()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
        self.view.addGestureRecognizer(tap)
        if signUpData != nil {
            subTextLabel.text = "Enter 4 digit OTP sent to +91 \(signUpData?.OTP ?? "")"
        }else{
            subTextLabel.text = "Enter 4 digit OTP sent to +91 \(loginData?.Mobile ?? "")"
        }
       
        // Do any additional setup after loading the view.
    }
    
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        // Call the roundCorners() func right there.
        bgView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    
    private func setupViewModel() {

        viewModel.didReceiveData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.data = data
                strongSelf.dismiss(animated: true) {
                    if !strongSelf.isOnBoardingLogin {
                        strongSelf.callHomeViewController()
                    }else{
                        strongSelf.callWebViewController(strongSelf.data)
                    }
                }
            }

        }
        
        viewModel.noDataRecieved = {[weak self] in
            guard let strongSelf = self else {return}
            AlertIndicator_Toast().showToast("OTP Not Valid", vc: strongSelf)
        }
        
        viewModel.didVerifiedOTP = {[weak self] in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.dismiss(animated: true) {
                    let vc = PersonalinFoViewController()
                    vc.personalInfoType = .create
                    vc.token = strongSelf.signUpData?.TokenID ?? ""
                    if let topController = UIApplication.topViewController() {
                        topController.navigationController?.pushViewController(vc, animated: true)
                    }
                }
            }
        }
        
        viewModel.OTPNotVerified = {[weak self] in
            guard let strongSelf = self else {return}
            AlertIndicator_Toast().showToast("OTP Not Valid", vc: strongSelf)
        }
        
    }
    
    private func startOtpTimer() {
        self.totalTime = 30
        self.timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }

    @objc func updateTimer() {
        print(self.totalTime)
        self.timerLabel.text = self.timeFormatted(self.totalTime) // will show timer
        if totalTime != 0 {
            totalTime -= 1  // decrease counter timer
        } else {
            if let timer = self.timer {
                timer.invalidate()
                self.timer = nil
                timerImage.isHidden = true
                timerLabel.isHidden = true
                resendLabel.isHidden = false
                resendButton.isUserInteractionEnabled = true
            }
        }
    }
    
    func timeFormatted(_ totalSeconds: Int) -> String {
        let seconds: Int = totalSeconds % 60
        let minutes: Int = (totalSeconds / 60) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
        OtpView.CustomeTextFiled.resignFirstResponder()
//        dismiss(animated: true, completion: nil)
    }

}

// MARK:- ---> OTHER Function
extension LocalOTPViewController{

    func callHomeViewController(){
        //let vc = HomeViewController()
//        let navigationController = UINavigationController(rootViewController: vc)
//        ApplicationDelegate.window = UIWindow(frame: UIScreen.main.bounds)
//        ApplicationDelegate.window!.rootViewController = navigationController
//        ApplicationDelegate.window!.makeKeyAndVisible()
        guard let topController = UIApplication.topViewController() else { return }
        let vc = HomeViewController(nibName: "HomeViewController", bundle: Bundle.module)
        vc.modalPresentationStyle = .fullScreen
        topController.present(vc, animated: true)
    }
    
    func callWebViewController(_ data: OTPModel?) {
        guard let innovId = data?.InnovID else { return }
        let encrypInnovId = Common.shared.encrypt(text: innovId)
        guard let topController = UIApplication.topViewController()else{return}
        let vc = WebViewController()
        vc.containUrl = "https://innovclientserviceportal.fmdigione.com/QuickCandidateOnboarding/QuickOnboardWithImage?param=\(encrypInnovId)"
        vc.headerName = "Onboarding Steps"
        topController.navigationController?.pushViewController(vc, animated: true)
    }
}

// MARK:- ---> UIButton Action
extension LocalOTPViewController{
    
    @IBAction func verifyButtonAction(_ sender: Any) {
        
        guard let otpNumber = OtpView.CustomeTextFiled.text, otpNumber != "" else {
            OtpView.errorText = "Please Enter OTP."
            return
        }
       
        if otpNumber.length < 4{
            OtpView.errorText = "Please Enter Valid OTP."
            return
        }
        
        if signUpData != nil {
            signUpData?.OTP = otpNumber
            viewModel.OTPRegisterVerifyAPICall(signUpData.dictionary)
        } else {
            viewModel.OTPVerifyVMAPI(loginData?.Mobile ?? "", otpNumber, isFromOnBoarding: isOnBoardingLogin)
//            self.dismiss(animated: true) {
//                self.callHomeViewController()
//            }
        }
    }
    
    @IBAction func resendButtonAction(_ sender: Any) {
        
        timerImage.isHidden = false
        timerLabel.text = "00:30"
        timerLabel.isHidden = false
        resendLabel.isHidden = true
        resendButton.isUserInteractionEnabled = false
        startOtpTimer()

        AlertIndicator_Toast().showToast("Resend OTP", vc: self)

        viewModelLogin.loginVMAPI(loginData?.Mobile ?? "")
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
}

// MARK:- ---> UITextFieldDelegate

extension LocalOTPViewController: UITextFieldDelegate {

    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        // became first responder
        print("TextField did begin editing method called")
        OtpView.errorText = ""
        OtpView.selectedTextFiled()
    }

    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        // return YES to allow editing to stop and to resign first responder status. NO to disallow the editing session to end
        print("TextField should snd editing method called")
        OtpView.deSelectedTextFiled(textField.text ?? "")
        return true
    }


    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // return NO to not change text
        print("While entering the characters this method gets called")
        let maxLength = 4
        let userEnteredString = textField.text
        let newString = (userEnteredString! as NSString).replacingCharacters(in: range, with: string) as NSString
        return newString.length <= maxLength
    }


    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // called when 'return' key pressed. return NO to ignore.
        print("TextField should return method called")
        OtpView.CustomeTextFiled.resignFirstResponder()
        return true
    }
    
    
}

extension UIView {
   func roundCorners(corners: UIRectCorner, radius: CGFloat) {
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
}

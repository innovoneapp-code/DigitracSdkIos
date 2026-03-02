//
//  LocalMobileViewController.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 26/02/26.
//

import UIKit

class LocalMobileViewController: UIViewController {

    @IBOutlet weak var mobileView: CustomeTextFiledView!{
        didSet{
            mobileView.CustomeTextFiled.delegate = self
        }
    }

    @IBOutlet weak var loginButton: UIButton!{
        didSet{
            loginButton.layer.cornerRadius = 5
            loginButton.layer.masksToBounds = true
            loginButton.layer.borderColor = UIColor(red: 159/255, green: 159/255, blue: 159/255, alpha: 0.34).cgColor
            loginButton.layer.borderWidth = 1
        }
    }
    
    @IBOutlet weak var startOnBoardingButton: UIButton!{
        didSet{
            startOnBoardingButton.layer.cornerRadius = 5
            startOnBoardingButton.layer.masksToBounds = true
        }
    }
    
    private var viewModel: LoginViewModel!
    var data:LoginModel?
    var isOnBoardingLogin: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        hideKeyboardWhenTappedAround()
        viewModel = LoginViewModel()
        setupViewModel()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.setUpTitleBar()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)

    }
    
    private func setupViewModel() {

        viewModel.didReceiveData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.data = data
                strongSelf.callOTPViewController()
            }

        }
        
        viewModel.noDataRecieved = {[weak self] message in
            guard let strongSelf = self else {return}
            if message.lowercased() == "invalid" {
                AlertIndicator_Toast().showToast("Not a registered number.", vc: strongSelf)
            } else {
                AlertIndicator_Toast().showToast("Login Failed", vc: strongSelf)
            }
        }
    }

}

// MARK:- ---> UIButton Action
extension LocalMobileViewController{
    
    @IBAction func loginButtonAction(_ sender: Any) {
        guard let mobileNumber = mobileView.CustomeTextFiled.text, mobileNumber != "" else {
            mobileView.errorText = "Please Enter Mobile Number."
            return
        }

        if !mobileNumber.isValidPhone{
            mobileView.errorText = "Please Enter Valid Mobile Number."
            return
        }

        isOnBoardingLogin = false
        callOTPViewController()
        viewModel.loginVMAPI(mobileNumber)
    }
    
    @IBAction func onBoardingButtonAction(_ sender: Any) {
        guard let phone = mobileView.CustomeTextFiled.text, phone != "" else {
            mobileView.errorText = "Please Enter Mobile Number."
            return
        }
       
        if !phone.isValidPhone{
            mobileView.errorText = "Please Enter Valid Mobile Number."
            return
        }
        isOnBoardingLogin = true
        viewModel.loginVMAPI(phone)
    }
    
    
    @IBAction func registerButtonAction(_ sender: Any) {
        callSignUpViewController()
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

// MARK:- ---> OTHER Function
extension LocalMobileViewController{
    
    func setUpTitleBar(){
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func callOTPViewController(){
        guard let topController = UIApplication.topViewController() else { return }
        let vc : LocalOTPViewController = LocalOTPViewController(nibName: "LocalOTPViewController", bundle: Bundle.module)
        //mainStroyBoard.instantiateViewController(withIdentifier: "OTPViewController") as! OTPViewController
        vc.loginData = data
        vc.isOnBoardingLogin = isOnBoardingLogin
        vc.modalPresentationStyle = .custom
        topController.present(vc, animated: true, completion: nil)

    }
    
    func callSignUpViewController(){
       // let vc : SignUpViewController = mainStroyBoard.instantiateViewController(withIdentifier: "SignUpViewController") as! SignUpViewController
        //self.navigationController?.pushViewController(vc, animated: true)
    }

}

// MARK:- ---> UITextFieldDelegate

extension LocalMobileViewController: UITextFieldDelegate {


    func textFieldDidBeginEditing(_ textField: UITextField) {
        // became first responder
        print("TextField did begin editing method called")
        mobileView.errorText = ""
        mobileView.selectedTextFiled()
    }

    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        // return YES to allow editing to stop and to resign first responder status. NO to disallow the editing session to end
        print("TextField should snd editing method called")
        mobileView.deSelectedTextFiled(textField.text ?? "")
        return true
    }


    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // return NO to not change text
        print("While entering the characters this method gets called")
        let maxLength = 10
        let userEnteredString = textField.text
        let newString = (userEnteredString! as NSString).replacingCharacters(in: range, with: string) as NSString
            if  newString != ""{
                mobileView.cc_customeTextFiledLeading.constant = 40
                mobileView.countryLabel.isHidden = false
            } else {
                mobileView.cc_customeTextFiledLeading.constant = 16
                mobileView.countryLabel.isHidden = true
            }
        return newString.length <= maxLength
    }


    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // called when 'return' key pressed. return NO to ignore.
        print("TextField should return method called")
        mobileView.CustomeTextFiled.resignFirstResponder()
        return true
    }

}

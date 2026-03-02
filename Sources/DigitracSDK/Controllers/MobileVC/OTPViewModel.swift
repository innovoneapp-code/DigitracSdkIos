//
//  OTPViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import UIKit

class OTPViewModel {
    
    var isRefreshing: ((Bool) -> Void)?
    var didReceiveData: ((OTPModel) -> Void)?
    var noDataRecieved: (() -> Void)?
    var didVerifiedOTP: (() -> Void)?
    var OTPNotVerified: (() -> Void)?
    
    init() {}
    
    func OTPVerifyVMAPI(_ mobileNo:String,_ otp:String, isFromOnBoarding: Bool){
        
        if !Reachability.isConnectedToNetwork() {
            Task { @MainActor in
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                }
            }
            return
        }
        
        var param : [String:Any] = [:]
        param["Mobile"] = mobileNo
        param["OTP"] = otp
        
        LoginApiServices().OTPVerifyAPICall(param) { status, response in
            if status == true{
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = OTPModel(dictionary: responseDictionary)
                    if let status = addOnRes.OTPStatus , status != "Invalid"{
                        if !isFromOnBoarding {
                            self.dataSave(addOnRes)
                        }
                        self.didReceiveData?(addOnRes)
                    }else{
                        self.noDataRecieved?()
                    }
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
    
    func dataSave(_ data:OTPModel){
        UserDefaults.standard.saveInDefault(value: data.InnovID ?? "", key: "InnovID")
        UserDefaults.standard.saveInDefault(value: data.TokenID ?? "", key: "TokenID")
        UserDefaults.standard.setLoggedIn(value: true)
    }
    
    func OTPRegisterVerifyAPICall(_ param:[String: Any]){
        
        if !Reachability.isConnectedToNetwork() {
            Task { @MainActor in
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                }
            }
            return
        }
        
        SignUpApiServices().OTPValidateAPICall(param) {status, response in
            if status == true{
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    if let status = responseDictionary["status"] as? String, status  != "" && status.capitalized == "Success"{
                        self.didVerifiedOTP?()
                    } else {
                        self.OTPNotVerified?()
                    }
                }
            } else {
                self.OTPNotVerified?()
            }
        }
    }
    
}

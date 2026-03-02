//
//  LoginViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import UIKit
let os = ProcessInfo().operatingSystemVersion
//let modelName = UIDevice.current.modelName


class LoginViewModel {
    
    var isRefreshing: ((Bool) -> Void)?
    var didReceiveData: ((LoginModel) -> Void)?
    var noDataRecieved: ((String) -> Void)?
    
    var callHomeScreen:(() -> Void)?

    
    init() {}
    
    func loginVMAPI(_ mobileNo:String){
        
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
        param["APKVersion"] = Bundle.main.releaseVersionNumber
        param["AndroidVersion"] = "iOS SDK:\(os.getFullVersion())"
        param["ModelNo"] = ""//"\(modelName)"
        param["BuildNo"] = Bundle.main.buildVersionNumber
        param["EmployeeCode"] = ""
        param["SignupSource"] = "D"
        
        
        LoginApiServices().loginAPICall(param) {status, response in
            if status == true{
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = LoginModel(dictionary: responseDictionary)
                    if let status = addOnRes.CandidateStatus , status.lowercased() != "invalid"{
                        self.didReceiveData?(addOnRes)
                    }else{
                        self.noDataRecieved?(addOnRes.CandidateStatus ?? "")
                    }
                }
            }else{
                self.noDataRecieved?("")
            }
        }
    }
    
    func VersionVMAPI(){
        
        LoginApiServices().VersionCheckAPICall() {status, response in
            if status == true{
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = VersionCheckModel(dictionary: responseDictionary)
                    if let status = addOnRes.Status , status.lowercased() == "success"{
                        let currentVersion = Double(Bundle.main.releaseVersionNumber ?? "0.0") ?? 0.0
                        let apiGetVersion = Double(addOnRes.DigitracVersion ?? "0.0") ?? 0.0
                        if currentVersion < apiGetVersion{
                            DispatchQueue.main.async{
                               // self.popupUpdateDialogue(addOnRes.DigitracVersion ?? "0.0")
                            }
                        }else{
                            self.callHomeScreen?()
                        }
                    }else{
                        self.callHomeScreen?()
                    }
                }else{
                    self.callHomeScreen?()
                }
            }else{
                self.callHomeScreen?()
            }
        }
    }
    
    
//    func popupUpdateDialogue(_ versionInfo:String){
//        guard let topController = UIApplication.topViewController() else {return}
//          
//        let alertMessage = "A new version of Innov DigiTrack Application is available,Please update to version \(versionInfo)"
//        let alert = UIAlertController(title: "New Version Available", message: alertMessage, preferredStyle: UIAlertController.Style.alert)
//    
//        let okBtn = UIAlertAction(title: "Update", style: .default, handler: {(_ action: UIAlertAction) -> Void in
//            self.callHomeScreen?()
//          if let url = URL(string: "itms-apps://itunes.apple.com/us/app/innov-digitrac/id1600454461"),
//              UIApplication.shared.canOpenURL(url){
//              if #available(iOS 10.0, *) {
//                  UIApplication.shared.open(url, options: [:], completionHandler: nil)
//              } else {
//                  UIApplication.shared.openURL(url)
//              }
//          }
//        })
//        let noBtn = UIAlertAction(title:"Skip this Version" , style: .destructive, handler: {(_ action: UIAlertAction) -> Void in
//            self.callHomeScreen?()
//        })
//        alert.addAction(okBtn)
//        alert.addAction(noBtn)
//        topController.present(alert, animated: true, completion: nil)
//          
//      }
}



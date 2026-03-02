//
//  LoginApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 28/07/21.

import UIKit

class LoginApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()
    
    func loginAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){

        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.login_API)
//        reuest.headers = ["Content-Type":"application/json"]
        
        print("Reuest==\(reuest)")
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.showProgressHUD()
        }
        apiCall.postObject(request:reuest) { status, response in
            
            DispatchQueue.main.async{
                ProgressHUD.sharedInstance.hideProgressHUD()
            }
            
            completion(status,response)
        }
    }
    
    func OTPVerifyAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ValidateOTP_API)
        
        print("Reuest==\(reuest)")
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.showProgressHUD()
        }
        apiCall.postObject(request:reuest) { status, response in
            
            DispatchQueue.main.async{
                ProgressHUD.sharedInstance.hideProgressHUD()
            }
            
            completion(status,response)
        }
    }
    
    func UpdateFirebaseTokenAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.UpdateFireBaseToken_API)
        
        print("Reuest==\(reuest)")
//        DispatchQueue.main.async{
//            ProgressHUD.sharedInstance.showProgressHUD()
//        }
        apiCall.postObject(request:reuest) { status, response in
            
//            DispatchQueue.main.async{
//                ProgressHUD.sharedInstance.hideProgressHUD()
//            }
            
            completion(status,response)
        }
    }
    
    func VersionCheckAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = [:]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.GetDigitracVersion_API)
        
        print("Reuest==\(reuest)")
        
        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
    
}

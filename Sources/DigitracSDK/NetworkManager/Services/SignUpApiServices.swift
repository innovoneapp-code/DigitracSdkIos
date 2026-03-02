//
//  SignUpApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 22/11/21.
//

import UIKit

class SignUpApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()
    
    func SignUpAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){

        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.InsertBasicDetails_API)
        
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
    
    func AgeValidateAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){

        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ValidateAge_API)
        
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
    
    func OTPValidateAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){

        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ValidateRegisterOTP_Api)
        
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
    
}

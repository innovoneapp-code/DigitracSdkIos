//
//  ProfileApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import UIKit

class ProfileApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()
    let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""

    func ViewProfileCall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID": DigitracSDK.getInnovId()] //"1773399"]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ViewProfile_API)
        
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
    
    func EditProfileApiCall(_ param:[String:Any],completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.EditProfile_API)
        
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
    
    func CreateProfileApiCall(_ param:[String:Any],completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.CreateProfile_API)
        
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
    
    func GetStateAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.GetState_API)
        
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
    
    func GetCityAPICall(_ stateId:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["StateID":stateId]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.GetCity_API)
        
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
    
    func deleteProfileAPICall(_ reason:String,completion: @escaping CompletionHandler){

        let Mobile = UserDefaults.standard.fetchString(key: "Mobile") as? String ?? ""
        reuest.parameters = ["InnovID":InnovID,"MobileNo" : Mobile,"Reason":reason]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.DeleteProfile_API)
        
        print("Reuest==\(reuest)")

        apiCall.postObject(request:reuest) { status, response in
            
            completion(status,response)
        }
    }
    
    func ViewBirthdateCall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Birthdate_API)
        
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
}

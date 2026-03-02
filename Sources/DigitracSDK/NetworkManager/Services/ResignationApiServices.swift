//
//  ResignationApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 09/10/21.
//

import UIKit

class ResignationApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()
    let GnetAssociateID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""


    func resignationCategoryAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = [:]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Resignationcategory_API)
        
        print("Reuest==\(reuest)")
        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
    
    func resignationReasonCategoryAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":GnetAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Resignation_Reasoncategory_API)
        
        print("Reuest==\(reuest)")
        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
    
    
    func resignationNoticePeriodAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":GnetAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Resignation_NoticePeriod_API)
        
        print("Reuest==\(reuest)")
        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
    
    

    
    func issueInsertAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.InsertResignation_API)
        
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
    
    func ResignationListAPICall(completion: @escaping CompletionHandler){
        
        reuest.parameters = ["GNETAssociateID":GnetAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ResignationView_API)
        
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
    
    func revokeReasonInsertAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.RevokeResignation_API)
        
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
    
    func exitIneterViewAPICall(_ param:[String: Any], completion: @escaping CompletionHandler){
        
        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ExitInterview_API)
        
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

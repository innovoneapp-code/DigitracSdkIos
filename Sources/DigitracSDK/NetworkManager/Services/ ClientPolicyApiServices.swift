//
//   ClientPolicyApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 10/10/21.
//

import UIKit

class ClientPolicyApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()
    let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
    let GnetAssociateID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""

    let ClientID = UserDefaults.standard.fetchString(key: "ClientID") as? String ?? ""


    func ClientPolicyListAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ClientPolicyList_API)
        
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
    
    func ClientPolicyViewAPICall(_ clientPolicyID:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["ClientPolicyID":clientPolicyID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ClientPolicyView_API)
        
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
    
    func ClientPolicyAcknowledgementAPICall(_ clientPolicyID:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["ClientId":ClientID, "GNETAssociateId":GnetAssociateID , "PolicyId":clientPolicyID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ClientPolicyInsertacknowledgement_API)
        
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
    
    func ClientPolicyViewAcknowledgementAPICall(_ clientPolicyID:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateId":GnetAssociateID , "PolicyId":clientPolicyID,"ClientId":ClientID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ClientPolicyViewAcknowledgement_API)
        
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

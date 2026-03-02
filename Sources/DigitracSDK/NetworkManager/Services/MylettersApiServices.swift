//
//  MylettersApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import UIKit

class MylettersApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()
    let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
    let GnetAssociateID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""
    let AssociateId = UserDefaults.standard.fetchString(key: "AssociateId") as? String ?? ""


    
    func CandidateLOIListAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.LOIlist_API)
        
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
    
    func ViewLOIAPICall(_ lOITrackingId:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID, "LOITrackingId":lOITrackingId]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ViewLOI_API)
        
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
    
    func OfferLetterListAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Offerletteslist_API)
        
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
    
    func OtherLetterListAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID,"AssociateID":AssociateId]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Otherletterslist_API)
        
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
    
    func ViewOfferLetterAPICall(_ param:[String:Any],completion: @escaping CompletionHandler){

        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ViewOfferletter_API)
        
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
    
    func OfferAcceptRejectAPICall(_ param:[String:Any],completion: @escaping CompletionHandler){

        reuest.parameters = param
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.OfferAcceptReject_API)
        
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
    
    func GetFinancialYearListListAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["InnovID":InnovID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.GetFinancialYearList_API)
        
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
    
    
    func GettForm16APICall(year:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":GnetAssociateID,"FinancialYear":year]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.GetForm16_API)
        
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
    
    
    func salaryRevisionAPICall(completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":GnetAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.GetSalaryRevison)
        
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

//
//  HomeApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import UIKit

class HomeApiServices: NSObject {
    
    let apiCall = RealAPI()
    let request = Request()
    let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
    let GNetID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""
    @MainActor
    lazy var deviceID: String = {
        UIDevice.current.identifierForVendor?.uuidString ?? ""
    }()
    let AssociateId = UserDefaults.standard.fetchString(key: "AssociateId") as? String ?? ""

    
    @MainActor func HomeAPICall(completion: @escaping CompletionHandler){

        request.parameters = ["IMEI": deviceID, "InnovID":DigitracSDK.getInnovId()]
        request.urlPath = Request.getUrl(path:Constants.endPoint.DashboardDetails_API)
        
        print("request==\(request)")
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.showProgressHUD()
        }
        apiCall.postObject(request:request) { status, response in
            print("harsh..... - \(response)")
            DispatchQueue.main.async{
                ProgressHUD.sharedInstance.hideProgressHUD()
            }
            
            completion(status,response)
        }
    }
    
    func HomeBannerApiCall(completion: @escaping CompletionHandler){
        
        request.parameters = ["EmployeeId":"0", "InnovID":InnovID, "Source":"DT"]
        request.urlPath = Request.getUrl(path:Constants.endPoint.DashboardBanners_API)
        
        print("request==\(request)")
//        DispatchQueue.main.async{
//            ProgressHUD.sharedInstance.showProgressHUD()
//        }
        apiCall.postObject(request:request) { status, response in
            
//            DispatchQueue.main.async{
//                ProgressHUD.sharedInstance.hideProgressHUD()
//            }
            
            completion(status,response)
        }
    }
    
    func CallRefineUrlApi(completion: @escaping CompletionHandler){
        request.parameters = ["EmployeeID":GNetID]
        request.urlPath = Request.getUrl(path:Constants.endPoint.GetRefyneUrl)
        
        print("request==\(request)")
        
        apiCall.postObject(request:request) { status, response in
            completion(status,response)
        }
    }
    
    
    func IncomTaxApiCall(completion: @escaping CompletionHandler){
        
        request.parameters = ["InnovID":InnovID]
        request.urlPath = Request.getUrl(path:Constants.endPoint.IncomeTaxDeclaration_API)
        
        print("Reuest==\(request)")
//        DispatchQueue.main.async{
//            ProgressHUD.sharedInstance.showProgressHUD()
//        }
        apiCall.postObject(request:request) { status, response in
            
//            DispatchQueue.main.async{
//                ProgressHUD.sharedInstance.hideProgressHUD()
//            }
            
            completion(status,response)
        }
    }
    
    func CustomerIdApiCall(completion: @escaping CompletionHandler){
        
        request.parameters = ["InnovID":InnovID]
        request.urlPath = Request.getUrl(path:Constants.endPoint.GetCustomerId)
        
        print("Reuest==\(request)")
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.showProgressHUD()
        }
        apiCall.getObject(request:request) { status, response in
            
            DispatchQueue.main.async{
                ProgressHUD.sharedInstance.hideProgressHUD()
            }
            
            completion(status,response)
        }
    }
    
    func ClientpolicyApiCall(completion: @escaping CompletionHandler){
        
        request.parameters = ["GNETAssociateID":GNetID, "InnovID":InnovID]
        request.urlPath = Request.getUrl(path:Constants.endPoint.ClientPolicyCheck)
        
        print("Reuest==\(request)")
//        DispatchQueue.main.async{
//            ProgressHUD.sharedInstance.showProgressHUD()
//        }
        apiCall.postObject(request:request) { status, response in
            
//            DispatchQueue.main.async{
//                ProgressHUD.sharedInstance.hideProgressHUD()
//            }
            
            completion(status,response)
        }
    }
    
    func getSurveyLinkApiCall(completion: @escaping CompletionHandler){
        
        request.parameters = ["InnovID":InnovID,"AssociateId": AssociateId,
                              "Category": "", "SurveyType": ""
]
        request.urlPath = Request.getUrl(path:Constants.endPoint.GetSurveyLink)
        
        print("Reuest==\(request)")
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.showProgressHUD()
        }
        apiCall.postObject(request:request) { status, response in
            
            DispatchQueue.main.async{
                ProgressHUD.sharedInstance.hideProgressHUD()
            }
            
            completion(status,response)
        }
    }
    
    
    func InductionApiCall(completion: @escaping CompletionHandler){
        
        request.parameters = ["InnovID":InnovID]
        request.urlPath = Request.getUrl(path:Constants.endPoint.GetInductionLink)
        
        print("Reuest==\(request)")

        apiCall.postObject(request:request) { status, response in
            completion(status,response)
        }
    }
    
}

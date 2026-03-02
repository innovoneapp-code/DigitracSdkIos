//
//  ResignationViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 09/10/21.
//

import UIKit

@MainActor
class ResignationViewModel {
    
    var didReceiveResignationCategoryData: (([ResignationCategoryModel]) -> Void)?
    var didReceiveResignationReasonCategoryData: (([ResignationCategoryModel]) -> Void)?
    var didReceiveResignationInsertData: ((issueInsertModel) -> Void)?

    var didReceiveResignationListData: (([ResignationListModel]) -> Void)?
    
    var noDataRecieved: (() -> Void)?
    var dataRecievedNotice: ((String) -> Void)?
    
    init() {}
    
    func ResignationVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
            }

            return
        }
        
        ResignationApiServices().resignationCategoryAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Resignation Response==\(responseDictionary)")
                    let addOnRes = ResignationModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        if let data = addOnRes.lstResignationCategory, data.count > 0{
                            self.didReceiveResignationCategoryData?(data)
                        }else{
                            self.noDataRecieved?()
                        }
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
  
    }
    
    
    func ResignationReasonVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
            }

            return
        }
        
        ResignationApiServices().resignationReasonCategoryAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Resignation Response==\(responseDictionary)")
                    let addOnRes = ResignationModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        if let data = addOnRes.lstResignationReason, data.count > 0{
                            self.didReceiveResignationReasonCategoryData?(data)
                        }
                    }
                }
            }
        }
  
    }
    
    func ResignationNoticePeriodVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        ResignationApiServices().resignationNoticePeriodAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Resignation Response==\(responseDictionary)")
                    let addOnRes = ResignationModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.dataRecievedNotice?(addOnRes.NoticePeriod ?? "0")
                    }
                }
            }
        }
  
    }
    
    
    func ResignationInsertVMAPI(_ param:[String:Any]){
        
        if !Reachability.isConnectedToNetwork() {
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
            }
            return
        }
        
        ResignationApiServices().issueInsertAPICall(param) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = issueInsertModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveResignationInsertData?(addOnRes)
                    }
                }
            }
        }
    }
    
    func ResignationListVMAPI(){
        
        ResignationApiServices().ResignationListAPICall(){ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Resignation Response==\(responseDictionary)")
                    let addOnRes = ResignationModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        if let data = addOnRes.lstResignationDetails, data.count > 0{
                            self.didReceiveResignationListData?(data)
                        }else{
                            self.noDataRecieved?()
                        }
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
  
    }
    
    func RevokeResignationInsertVMAPI(_ param:[String:Any]){
        
        if !Reachability.isConnectedToNetwork() {
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
            }
            return
        }
        
        ResignationApiServices().revokeReasonInsertAPICall(param) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = issueInsertModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveResignationInsertData?(addOnRes)
                    }else{
                        if let topController = UIApplication.topViewController(){
                            AlertIndicator_Toast.sharedInstance.showToast(addOnRes.Message ?? "", vc: topController)
                        }
                    }
                }
            }
        }
    }
    
    func ExitInterViewVMAPI(_ param:[String:Any]){
        
        if !Reachability.isConnectedToNetwork() {
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
            }
            return
        }
        
        ResignationApiServices().exitIneterViewAPICall(param) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = issueInsertModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveResignationInsertData?(addOnRes)
                    }else{
                        if let topController = UIApplication.topViewController(){
                            AlertIndicator_Toast.sharedInstance.showToast(addOnRes.Message ?? "", vc: topController)
                        }
                    }
                }
            }
        }
    }
    
}

//
//   ClientPolicyViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 10/10/21.
//

import UIKit

class ClientPolicyViewModel {
    
    var didReceiveClientPolicyListData: ((ClientPolicyModel) -> Void)?
    var didReceiveClientPolicyViewData: ((ClientPolicyViewDataModel) -> Void)?
    var noDataRecieved: (() -> Void)?
    var didReceiveClientPolicyAcknowledge: (() -> Void)?
    var didReceiveClientPolicyViewAcknowledge: ((ClientPolicyAcDataModel) -> Void)?
    

    
    init() {}
    
    func ClientPolicyVMAPI(){

        ClientPolicyApiServices().ClientPolicyListAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("NotificationList Response==\(responseDictionary)")
                    let addOnRes = ClientPolicyModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveClientPolicyListData?(addOnRes)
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
    
    
    func ClientPolicyViewVMAPI(_ clientPolicyID:String){
        
        if !Reachability.isConnectedToNetwork() {
            Task { @MainActor in
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                }
            }
            return
        }
        
        
        ClientPolicyApiServices().ClientPolicyViewAPICall(clientPolicyID) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = ClientPolicyViewDataModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveClientPolicyViewData?(addOnRes)
                    }
                }
            }
        }
    }
    
    func ClientPolicyAcknowledgementVMAPI(_ clientPolicyID:String){
        
        if !Reachability.isConnectedToNetwork() {
            Task { @MainActor in
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                }
            }
            return
        }
        
        
        ClientPolicyApiServices().ClientPolicyAcknowledgementAPICall(clientPolicyID) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = ClientPolicyAcDataModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveClientPolicyAcknowledge?()
                        Task { @MainActor in
                            if let topController = UIApplication.topViewController(){
                                AlertIndicator_Toast.sharedInstance.showToast(addOnRes.Message ?? "Policy Already Acknowledge", vc: topController)
                            }
                        }
                    }
                }
            }
        }
    }
    
    
    func ClientPolicyViewAcknowledgementVMAPI(_ clientPolicyID:String){
        
        if !Reachability.isConnectedToNetwork() {
            Task { @MainActor in
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                }
            }
            return
        }
        
        
        ClientPolicyApiServices().ClientPolicyViewAcknowledgementAPICall(clientPolicyID) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = ClientPolicyAcDataModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveClientPolicyViewAcknowledge?(addOnRes)
                    }else{
                        Task { @MainActor in
                            if let topController = UIApplication.topViewController(){
                                AlertIndicator_Toast.sharedInstance.showToast(addOnRes.Message ?? "", vc: topController)
                            }
                        }
                    }
                }
            }
        }
    }

}

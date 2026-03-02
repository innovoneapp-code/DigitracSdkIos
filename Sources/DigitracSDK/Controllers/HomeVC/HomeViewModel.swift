//
//  File.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 04/02/26.
//

import Foundation
import UIKit

class HomeViewModel {
    
    var didReceiveData: ((HomeModel) -> Void)?
    var noDataRecieved: (() -> Void)?
    var didReceiveBannerData: ((HomeBannerModel) -> Void)?
    var noBannerDataRecieved: (() -> Void)?
    
    var didReceiveAttendanceStatusData: ((ATStatustModel) -> Void)?
    var didRecieveRefyneLink: ((RefyneResponseModel) -> Void)?
    
    var didReceiveAttendanceStatus4Data: ((ATGetAttendanceStatus4Model) -> Void)?
    
    var didReceiveClientPolicyStatusData: ((ClientPolicyCheckModel) -> Void)?
    
    var didReceiveSurveyLinkStatusData: ((SurveyLinkModel) -> Void)?
    
    var didReceiveInductionLinkStatusData: ((IncomeTaxModel) -> Void)?
    
    
    var noInternet: (() -> Void)?
    
    //var callpopUp:((_ type:attendance)->Void)?
    
    var didReceiveIncomeTax: ((String?) -> Void)?
    var didReceiveCustomer: ((String?) -> Void)?
    
    @MainActor
    func HomeVMAPI() {
        HomeApiServices().HomeAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = HomeModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status == "Success"{
                        self.didReceiveData?(addOnRes)
                    }else{
                        self.noDataRecieved?()
                    }
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
    
    func IncomeTaxApi(){
        
        HomeApiServices().IncomTaxApiCall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = IncomeTaxModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        if addOnRes.URL != ""{
                            self.didReceiveIncomeTax?(addOnRes.URL)
                        }else{
                            Task { @MainActor in
                                guard let topController = UIApplication.topViewController() else {return}
                                
                                AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController.self)
                            }
                        }
                    }else{
                        Task { @MainActor in
                            guard let topController = UIApplication.topViewController() else {return}
                            
                            AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController.self)
                        }
                    }
                }
            }else{
                Task { @MainActor in
                    guard let topController = UIApplication.topViewController() else {return}
                    
                    AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController.self)
                }
            }
        }
    }
}

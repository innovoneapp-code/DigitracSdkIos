//
//  PFESICViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import UIKit

class PFESICViewModel {
    
    var didReceiveESICData: ((ESICCModel) -> Void)?
    var didReceiveESICMedicalcardData: ((ESICMEDICALModel) -> Void)?
    var didReceiveMedicalcardData: ((MEDICALModel) -> Void)?

    
    
    init() {}
    
    func PFESICVMAPI(_ associateID:String){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        let group = DispatchGroup()
        
        group.enter()
        PFESICApiServices().eSICAPICall(associateID) { status, response in
            if status == true{
                
                group.leave()
                if let responseDictionary = response as? [String: Any]{
                    print("eSICAPI Response==\(responseDictionary)")
                    let addOnRes = ESICCModel(dictionary: responseDictionary)
                    if let status = addOnRes.Status , status.capitalized == "Success"{
                        self.didReceiveESICData?(addOnRes)
                    }
                }
            }
        }
        
        
        group.enter()
        PFESICApiServices().eSICMedicalcardAPICall(associateID) { status, response in
            if status == true{
                
                group.leave()
                if let responseDictionary = response as? [String: Any]{
                    print("eSICMedicalcardAPI Response==\(responseDictionary)")
                    let addOnRes = ESICMEDICALModel(dictionary: responseDictionary)
                    if let status = addOnRes.Status , status.capitalized == "Success"{
                        self.didReceiveESICMedicalcardData?(addOnRes)
                    }
                }
            }
        }
        
        group.enter()
        PFESICApiServices().medicalcardAPICall(associateID) { status, response in
            if status == true{
                
                group.leave()
                if let responseDictionary = response as? [String: Any]{
                    print("medicalcardAPI Response==\(responseDictionary)")
                    let addOnRes = MEDICALModel(dictionary: responseDictionary)
                    if let status = addOnRes.Status , status.capitalized == "Success"{
                        self.didReceiveMedicalcardData?(addOnRes)
                    }
                }
            }
        }
        
        
        group.notify(queue: .main, execute: {
            // Step3: Update the UI
            print("all API Call")
        })
        
    }
}

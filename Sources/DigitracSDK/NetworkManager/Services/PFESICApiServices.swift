//
//  PFESICApiServices.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import UIKit

class PFESICApiServices: NSObject {
    
    let apiCall = RealAPI()
    let reuest = Request()

    func eSICAPICall(_ gNETAssociateID:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":gNETAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ESICcard_API)
        
        print("Reuest==\(reuest)")

        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
    
    func eSICMedicalcardAPICall(_ gNETAssociateID:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":gNETAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.ESICMedicalcard_API)
        
        print("Reuest==\(reuest)")

        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
    
    func medicalcardAPICall(_ gNETAssociateID:String,completion: @escaping CompletionHandler){

        reuest.parameters = ["GNETAssociateID":gNETAssociateID]
        reuest.urlPath = Request.getUrl(path:Constants.endPoint.Medicalcard_API)
        
        print("Reuest==\(reuest)")

        apiCall.postObject(request:reuest) { status, response in
            completion(status,response)
        }
    }
}


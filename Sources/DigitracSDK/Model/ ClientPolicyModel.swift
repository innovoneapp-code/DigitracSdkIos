//
//   ClientPolicyModel.swift
//  DigiTrac
//
//  Created by Hiren on 10/10/21.
//

import Foundation

struct ClientPolicyModel {
    var lstClientPolicyDetails: [ClientPolicyDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstClientPolicyDetails"] as? NSArray,arrayleassons.count > 0{
            lstClientPolicyDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [ClientPolicyDataModel]
    {
        var models:[ClientPolicyDataModel] = []
        for item in array
        {
            models.append(ClientPolicyDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ClientPolicyDataModel {
    var InnovId: Int?
    var ClientPolicyID: Int?
    var ClientName: String?
    var ClientPolicyType: String?
    var ClientPolicyName: String?
    var ClientPolicyFileName: String?
    var ClientPolicyFilePath: String?
    var CreatedDate: String?
    var AcknowledgementStatus: String?
    var AcknowledgementOn: String?

    init(dictionary: [String: Any]) {
        InnovId = dictionary["InnovId"] as? Int
        ClientPolicyID = dictionary["ClientPolicyID"] as? Int
        ClientName = dictionary["ClientName"] as? String
        ClientPolicyType = dictionary["ClientPolicyType"] as? String
        ClientPolicyName = dictionary["ClientPolicyName"] as? String
        ClientPolicyFileName = dictionary["ClientPolicyFileName"] as? String
        ClientPolicyFilePath = dictionary["ClientPolicyFilePath"] as? String
        CreatedDate = dictionary["CreatedDate"] as? String
        AcknowledgementStatus = dictionary["AcknowledgementStatus"] as? String
        AcknowledgementOn = dictionary["AcknowledgementOn"] as? String
   
    }
}

struct ClientPolicyViewDataModel {
    var ClientPolicyImageArr: String?
    var ClientPolicyFilePath: String?
    var ClientPolicyID: Int?
    var status: String?
    var Message: String?
    var ClientPolicyURL: String?

    init(dictionary: [String: Any]) {
        ClientPolicyImageArr = dictionary["ClientPolicyImageArr"] as? String
        ClientPolicyFilePath = dictionary["ClientPolicyFilePath"] as? String
        ClientPolicyID = dictionary["ClientPolicyID"] as? Int
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        ClientPolicyURL = dictionary["ClientPolicyURL"] as? String
    }
}

struct ClientPolicyAcDataModel {
    var status: String?
    var Message: String?
    var FilePath:String?

    init(dictionary: [String: Any]) {
        status = dictionary["status"] as? String ?? dictionary["Status"] as? String 
        Message = dictionary["Message"] as? String
        FilePath = dictionary["FilePath"] as? String
    }
}

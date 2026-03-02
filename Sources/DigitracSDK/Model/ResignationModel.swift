//
//  ResignationModel.swift
//  DigiTrac
//
//  Created by Hiren on 09/10/21.
//

import Foundation

struct ResignationModel {
    var lstResignationCategory: [ResignationCategoryModel]?
    var status: String?
    var Message: String?
    var lstResignationDetails:[ResignationListModel]?
    var lstResignationReason:[ResignationCategoryModel]?
    var NoticePeriod: String?
    
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstResignationCategory"] as? NSArray,arrayleassons.count > 0{
            lstResignationCategory = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons = dictionary["lstResignationDetails"] as? NSArray,arrayleassons.count > 0{
            lstResignationDetails = modelsFromDictionaryArray2(array: arrayleassons)
        }
        
        if let arrayleassons = dictionary["lstResignationReason"] as? NSArray,arrayleassons.count > 0{
            lstResignationReason = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        status = dictionary["status"] as? String ?? dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        NoticePeriod = dictionary["NoticePeriod"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [ResignationCategoryModel]
    {
        var models:[ResignationCategoryModel] = []
        for item in array
        {
            models.append(ResignationCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [ResignationListModel]
    {
        var models:[ResignationListModel] = []
        for item in array
        {
            models.append(ResignationListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ResignationCategoryModel {
    var resignationCategoryId: Int?
    var resignationCategory: String?

    init(dictionary: [String: Any]) {
        resignationCategoryId = dictionary["ResignationCategoryId"] as? Int
        resignationCategory = dictionary["ResignationCategory"] as? String
    }
}

struct ResignationListModel {
    var DateOfResignation: String?
    var ResignationCategory: String?
    var PreferredLWD: String?
    var ExpectedLastWorkingDate: String?
    var Remarks: String?
    var RMApprovedLWD: String?
    var ActionStatus: String?
    var ActionDate: String?
    var ActionBy: String?

    init(dictionary: [String: Any]) {
        DateOfResignation = dictionary["DateOfResignation"] as? String
        ResignationCategory = dictionary["ResignationCategory"] as? String
        PreferredLWD = dictionary["PreferredLWD"] as? String
        ExpectedLastWorkingDate = dictionary["ExpectedLastWorkingDate"] as? String
        Remarks = dictionary["Remarks"] as? String
        RMApprovedLWD = dictionary["RMApprovedLWD"] as? String
        ActionStatus = dictionary["ActionStatus"] as? String
        ActionDate = dictionary["ActionDate"] as? String
        ActionBy = dictionary["ActionBy"] as? String

    }
}

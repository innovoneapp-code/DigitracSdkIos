//
//  HelpSupportModel.swift
//  DigiTrac
//
//  Created by Hiren on 08/10/21.
//

import Foundation

struct HelpModel {
    var lstAssociateIssueDetails: [issueListModel]?
    var status: String?
    var Message: String?
    var lstAssociateIssueUpdates: [issueDetailModel]?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstAssociateIssueDetails"] as? NSArray,arrayleassons.count > 0{
            lstAssociateIssueDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["lstAssociateIssueUpdates"] as? NSArray,arrayleassons2.count > 0{
            lstAssociateIssueUpdates = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [issueListModel]
    {
        var models:[issueListModel] = []
        for item in array
        {
            models.append(issueListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [issueDetailModel]
    {
        var models:[issueDetailModel] = []
        for item in array
        {
            models.append(issueDetailModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct issueListModel {
    var InnovID: Int?
    var IssueDetails: String?
    var IssueStatus: String?
    var GNETAssociateID: String?
    var ClientName: String?
    var FacilityName: String?
    var AssociateName: String?
    var IssueCategoryName: String?
    var IssueSubCategoryName: String?
    var AssociateQueryId: Int?
    var CreatedOn: String?
    var CurrentIssueStatus: String?
    var LastUpdatedOn: String?

    init(dictionary: [String: Any]) {
        InnovID = dictionary["InnovID"] as? Int
        IssueDetails = dictionary["IssueDetails"] as? String
        IssueStatus = dictionary["IssueStatus"] as? String
        GNETAssociateID = dictionary["GNETAssociateID"] as? String
        ClientName = dictionary["ClientName"] as? String
        FacilityName = dictionary["FacilityName"] as? String
        AssociateName = dictionary["AssociateName"] as? String
        IssueCategoryName = dictionary["IssueCategoryName"] as? String
        IssueSubCategoryName = dictionary["IssueSubCategoryName"] as? String
        AssociateQueryId = dictionary["AssociateQueryId"] as? Int
        CreatedOn = dictionary["CreatedOn"] as? String
        CurrentIssueStatus = dictionary["CurrentIssueStatus"] as? String
        LastUpdatedOn = dictionary["LastUpdatedOn"] as? String
    }
}

struct issueDetailModel {
    var AssociateQueryId: Int?
    var AssociateAqeryDetailId: String?
    var QueryStatus: String?
    var LastUpdatedBy: String?
    var LastUpdatedOn: String?
    var Remark: String?

    init(dictionary: [String: Any]) {
        AssociateAqeryDetailId = dictionary["AssociateAqeryDetailId"] as? String
        QueryStatus = dictionary["QueryStatus"] as? String
        LastUpdatedBy = dictionary["LastUpdatedBy"] as? String
        LastUpdatedOn = dictionary["LastUpdatedOn"] as? String
        Remark = dictionary["Remark"] as? String
        AssociateQueryId = dictionary["AssociateQueryId"] as? Int

    }
}



struct IssueCategoryModel {
    var lstAssociateIssueDetails: [issueModel]?
    var lstAssociateIssueSubDetails: [issueSubModel]?
   
    init(dictionary: [[String: Any]]) {
        lstAssociateIssueDetails = modelsFromDictionaryArray(array: dictionary as NSArray)
        lstAssociateIssueSubDetails = modelsFromDictionaryArray2(array: dictionary as NSArray)

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [issueModel]
    {
        var models:[issueModel] = []
        for item in array
        {
            models.append(issueModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [issueSubModel]
    {
        var models:[issueSubModel] = []
        for item in array
        {
            models.append(issueSubModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct issueModel {
    var IssueCategoryID: Int?
    var IssueCategoryName: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        IssueCategoryID = dictionary["IssueCategoryID"] as? Int
        IssueCategoryName = dictionary["IssueCategoryName"] as? String
        Message = dictionary["Message"] as? String
    }
}

struct IssueSubCategoryModel {
    var lstAssociateIssueSubDetails: [issueSubModel]?
   
    init(dictionary: [[String: Any]]) {
        lstAssociateIssueSubDetails = modelsFromDictionaryArray2(array: dictionary as NSArray)

    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [issueSubModel]
    {
        var models:[issueSubModel] = []
        for item in array
        {
            models.append(issueSubModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct issueSubModel {
    var IssueCategoryID: Int?
    var IssueSubCategoryName: String?
    var IssueSubCategoryId:Int?
    var Message: String?

    init(dictionary: [String: Any]) {
        IssueCategoryID = dictionary["IssueCategoryID"] as? Int
        IssueSubCategoryName = dictionary["IssueSubCategoryName"] as? String
        IssueSubCategoryId = dictionary["IssueSubCategoryId"] as? Int
        Message = dictionary["Message"] as? String
    }
}

struct issueInsertModel {
    var status: String?
    var Message: String?
    var status2: String?

    init(dictionary: [String: Any]) {
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        status2 = dictionary["Status"] as? String
    }
}


struct QrCodeModel {
    var status: String?
    var Message: String?
    var QRCodeImagePath: String?

    init(dictionary: [String: Any]) {
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        QRCodeImagePath = dictionary["QRCodeImagePath"] as? String
    }
}

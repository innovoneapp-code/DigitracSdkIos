//
//  MylettersModel.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import Foundation

struct MylettersModel {
    var LstLoi: [CandidateListModel]?
    var status: String?
    var Message: String?
    var CandidateName: String?
    var LOITrackingID: String?
    var InnovID: String?

    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LstLoi"] as? NSArray,arrayleassons.count > 0{
            LstLoi = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        CandidateName = dictionary["CandidateName"] as? String
        LOITrackingID = dictionary["LOITrackingID"] as? String
        InnovID = dictionary["InnovID"] as? String

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [CandidateListModel]
    {
        var models:[CandidateListModel] = []
        for item in array
        {
            models.append(CandidateListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct CandidateListModel {
    var LOITrackingID: String?
    var ClientName: String?
    var DateofJoining: String?
    var LOIStatus: String?

    init(dictionary: [String: Any]) {
        LOITrackingID = dictionary["LOITrackingID"] as? String
        ClientName = dictionary["ClientName"] as? String
        DateofJoining = dictionary["DateofJoining"] as? String
        LOIStatus = dictionary["LOIStatus"] as? String
    }
}

struct viewCandidateModel {
    var LOIImage: String?
    var Message: String?
    var status: String?

    init(dictionary: [String: Any]) {
        LOIImage = dictionary["LOIImage"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["status"] as? String
    }
}


struct MylettersOfferModel {
    var Offers: [offerListModel]?
    var status: String?
    var Message: String?
    var InnovID: String?

    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["Offers"] as? NSArray,arrayleassons.count > 0{
            Offers = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        InnovID = dictionary["InnovID"] as? String

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [offerListModel]
    {
        var models:[offerListModel] = []
        for item in array
        {
            models.append(offerListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct offerListModel {
    var CandidateType: String?
    var ClientName: String?
    var JoiningDate: String?
    var Status: String?
    
    var Designation: String?
    var DriveID: String?
    var EmployeeCode: String?
    var InnovID: String?
    var Logo: String?
    var OfferGenerated: String?
    var OfferID: String?
    var OfferName: String?
    var OfferPatternId: String?
    var OfferStatus: String?
    var WorkLocation: String?

    init(dictionary: [String: Any]) {
        CandidateType = dictionary["CandidateType"] as? String
        ClientName = dictionary["ClientName"] as? String
        JoiningDate = dictionary["JoiningDate"] as? String
        Status = dictionary["Status"] as? String
        Designation = dictionary["Designation"] as? String
        DriveID = dictionary["DriveID"] as? String
        EmployeeCode = dictionary["EmployeeCode"] as? String
        InnovID = dictionary["InnovID"] as? String
        Logo = dictionary["Logo"] as? String
        OfferGenerated = dictionary["OfferGenerated"] as? String
        OfferID = dictionary["OfferID"] as? String
        OfferName = dictionary["OfferName"] as? String
        OfferPatternId = dictionary["OfferPatternId"] as? String
        OfferStatus = dictionary["OfferStatus"] as? String
        WorkLocation = dictionary["WorkLocation"] as? String

    }
}

struct viewOffermodel {
    var OfferLetterImage: String?
    var Message: String?
    var status: String?

    init(dictionary: [String: Any]) {
        OfferLetterImage = dictionary["OfferLetterImage"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["Status"] as? String
    }
}

struct lettersOthetModel {
    var Others: [otherListModel]?
    var status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["AssociateAllLetterslist"] as? NSArray,arrayleassons.count > 0{
            Others = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [otherListModel]
    {
        var models:[otherListModel] = []
        for item in array
        {
            models.append(otherListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct otherListModel {
    var LetterType: String?
    var LetterDate: String?
    var FilePath: String?
    var Remarks: String?

    init(dictionary: [String: Any]) {
        LetterType = dictionary["LetterType"] as? String
        LetterDate = dictionary["LetterDate"] as? String
        FilePath = dictionary["FilePath"] as? String
        Remarks = dictionary["Remarks"] as? String
    }
}


struct YearModel {
    var FYlist: [yearCategoryDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["FYlist"] as? NSArray,arrayleassons.count > 0{
            FYlist = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String ?? dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [yearCategoryDataModel]
    {
        var models:[yearCategoryDataModel] = []
        for item in array
        {
            models.append(yearCategoryDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct yearCategoryDataModel {
    var FinancialYearID: Int?
    var FinancialYearName: String?

    init(dictionary: [String: Any]) {
        FinancialYearID = dictionary["FinancialYearID"] as? Int
        FinancialYearName = dictionary["FinancialYearName"] as? String
    }
}

struct SalaryRevisonModel {
    var ImageArr: String?
    var Message: String?
    var status: String?

    init(dictionary: [String: Any]) {
        ImageArr = dictionary["ImageArr"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["Status"] as? String
    }
}

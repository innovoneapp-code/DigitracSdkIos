//
//  PaySlipModel.swift
//  DigiTrac
//
//  Created by Hiren on 12/10/21.
//

import Foundation

struct PaySlipModel {
    var lstYearMonthName: [PaySlipGetMonthYearDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstYearMonthName"] as? NSArray,arrayleassons.count > 0{
            lstYearMonthName = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [PaySlipGetMonthYearDataModel]
    {
        var models:[PaySlipGetMonthYearDataModel] = []
        for item in array
        {
            models.append(PaySlipGetMonthYearDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct PaySlipGetMonthYearDataModel {
    var year: String?
    var lstMonthName: [String]?

    init(dictionary: [String: Any]) {
        year = String(dictionary["Year"] as? Int ?? 0)
        lstMonthName = dictionary["lstMonthName"] as? [String]
    }
}

struct salaryStatusDataModel {
    var status: String?
    var Message: String?
    var GNETAssociateID: String?

    init(dictionary: [String: Any]) {
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        GNETAssociateID = dictionary["GNETAssociateID"] as? String

    }
}

struct salaryDownloadDatamodel {
    var status: String?
    var Empcode: String?
    var Year: String?
    var Month: String?
    var FileData: String?
    var Error: String?
    var Payslip:String?
    var Message:String?
    
    init(dictionary: [String: Any]) {
        status = dictionary["Status"] as? String
        Empcode = dictionary["Empcode"] as? String
        Year = dictionary["Year"] as? String
        Month = dictionary["Month"] as? String
        FileData = dictionary["FileData"] as? String
        Error = dictionary["Error"] as? String
        Payslip = dictionary["Payslip"] as? String
        Message = dictionary["Message"] as? String
    }

}




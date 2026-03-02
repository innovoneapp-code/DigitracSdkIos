//
//  AttendanceRegularizeModel.swift
//  DigiTrac
//
//  Created by Hiren on 15/10/21.
//

import Foundation

struct AttendanceRegularizeModel {
    var lstAttendanceRegularize: [RegularizeListModel]?
    var status: String?
    var Message: String?

    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstAttendanceRegularize"] as? NSArray,arrayleassons.count > 0{
            lstAttendanceRegularize = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [RegularizeListModel]
    {
        var models:[RegularizeListModel] = []
        for item in array
        {
            models.append(RegularizeListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct RegularizeListModel {
    var AssociateName: String?
    var GNETAssociateID: String?
    var AssociateID: String?
    var RegularizationDate: String?
    var RegularizationType: String?
    var Status: String?
    var Remarks: String?
    var ApprovedDate: String?
    var ApprovedRemark: String?

    init(dictionary: [String: Any]) {
        AssociateName = dictionary["AssociateName"] as? String
        GNETAssociateID = dictionary["GNETAssociateID"] as? String
        AssociateID = dictionary["AssociateID"] as? String
        RegularizationDate = dictionary["RegularizationDate"] as? String
        RegularizationType = dictionary["RegularizationType"] as? String
        Status = dictionary["Status"] as? String
        Remarks = dictionary["Remarks"] as? String
        ApprovedDate = dictionary["ApprovedDate"] as? String
        ApprovedRemark = dictionary["ApprovedRemark"] as? String
    }

}

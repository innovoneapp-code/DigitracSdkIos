//
//  MileageTrackingModel.swift
//  DigiTrac
//
//  Created by Hiren on 15/10/21.
//

import Foundation

struct MileageTrackingModel {
    var lstMileage: [MTStatusListModel]?
    var status: String?
    var Message: String?
    var MileageRegularizationlst:[MTRegularizListModel]?

    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstMileage"] as? NSArray,arrayleassons.count > 0{
            lstMileage = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["MileageRegularizationlst"] as? NSArray,arrayleassons2.count > 0{
            MileageRegularizationlst = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [MTStatusListModel]
    {
        var models:[MTStatusListModel] = []
        for item in array
        {
            models.append(MTStatusListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [MTRegularizListModel]
    {
        var models:[MTRegularizListModel] = []
        for item in array
        {
            models.append(MTRegularizListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct MTStatusListModel {
    var AssociateId: String?
    var Empcode: String?
    var EmployeeCode: String?
    var EndReading: String?
    var EndReadingFilePath: String?
    var EndReadingImageArr: String?
    var InnovID: String?
    var IsActive: String?
    var MappingID: String?
    var MileageTrackingId: String?
    var SrNo: String?
    var StartReading: String?
    var StartReadingFilePath: String?
    var StartReadingImageArr: String?
    var Status: String?
    var Message: String?
    var TravelDate: String?

    init(dictionary: [String: Any]) {
        AssociateId = dictionary["AssociateId"] as? String
        Empcode = dictionary["Empcode"] as? String
        EmployeeCode = dictionary["EmployeeCode"] as? String
        EndReading = dictionary["EndReading"] as? String
        EndReadingFilePath = dictionary["EndReadingFilePath"] as? String
        Status = dictionary["Status"] as? String
        EndReadingImageArr = dictionary["EndReadingImageArr"] as? String
        InnovID = dictionary["InnovID"] as? String
        IsActive = dictionary["IsActive"] as? String
        MappingID = dictionary["MappingID"] as? String
        MileageTrackingId = dictionary["MileageTrackingId"] as? String
        SrNo = dictionary["SrNo"] as? String
        StartReading = dictionary["StartReading"] as? String
        StartReadingFilePath = dictionary["StartReadingFilePath"] as? String
        StartReadingImageArr = dictionary["StartReadingImageArr"] as? String
        Message = dictionary["Message"] as? String
        TravelDate = dictionary["TravelDate"] as? String
    }
}

struct MTRegularizListModel {
    var SrNo: String?
    var MileageRegularizationId: String?
    var TravelDate: String?
    var StartReading: String?
    var EndReading: String?
    var Remark: String?
    var ApprovalStatus: String?
    var ApproveBy: String?
    var ApprovedDate: String?
    var ApprovalRemark: String?

   
    init(dictionary: [String: Any]) {
        Remark = dictionary["Remark"] as? String
        ApproveBy = dictionary["ApproveBy"] as? String
        ApprovedDate = dictionary["ApprovedDate"] as? String
        EndReading = dictionary["EndReading"] as? String
        ApprovalRemark = dictionary["ApprovalRemark"] as? String
        ApprovalStatus = dictionary["ApprovalStatus"] as? String
        MileageRegularizationId = dictionary["MileageRegularizationId"] as? String
        SrNo = dictionary["SrNo"] as? String
        StartReading = dictionary["StartReading"] as? String
        TravelDate = dictionary["TravelDate"] as? String
    }

}

struct MTStatusCheckModel {
    var Status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
}

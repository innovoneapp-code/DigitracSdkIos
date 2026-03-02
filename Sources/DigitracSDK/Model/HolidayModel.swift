//
//  HolidayModel.swift
//  DigiTrac
//
//  Created by Hiren on 11/10/21.
//

import Foundation

struct HolidayModel {
    var LstHolidays: [HolidayDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LstHolidays"] as? NSArray,arrayleassons.count > 0{
            LstHolidays = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [HolidayDataModel]
    {
        var models:[HolidayDataModel] = []
        for item in array
        {
            models.append(HolidayDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct HolidayDataModel {
    var HolidayName: String?
    var HolidayDate: String?

    init(dictionary: [String: Any]) {
        HolidayName = dictionary["HolidayName"] as? String
        HolidayDate = dictionary["HolidayDate"] as? String
    }
}

struct BalanceLeaveModel {
    var PLText: String?
    var CLText: String?
    var SLText: String?
    var PL: Double?
    var CL: Double?
    var SL: Double?
    var status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        PL = dictionary["PL"] as? Double
        CL = dictionary["CL"] as? Double
        SL = dictionary["SL"] as? Double
        PLText = dictionary["PLText"] as? String
        CLText = dictionary["CLText"] as? String
        SLText = dictionary["SLText"] as? String
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
}

struct BalanceLeaveStatusModel{
    var AssociateLeaveId: String?
    var AssociateId: String?
    var PL: String?
    var CL: String?
    var SL: String?
    var PLText: String?
    var CLText: String?
    var SLText: String?
    var Month: String?
    var Year: String?
    var CreatedDate: String?
    var CreatedBy: String?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        PL = dictionary["PL"] as? String
        CL = dictionary["CL"] as? String
        SL = dictionary["SL"] as? String
        PLText = dictionary["PLText"] as? String
        CLText = dictionary["CLText"] as? String
        SLText = dictionary["SLText"] as? String
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        Month = dictionary["Month"] as? String
        Year = dictionary["Year"] as? String
        AssociateId = dictionary["AssociateId"] as? String
        AssociateLeaveId = dictionary["AssociateLeaveId"] as? String
    }
}


struct LeaveStatusModel {
    var AssociateID: String?
    var TotalLeaveRequest: String?
    var LeavesApproved: String?
    var PendingApproval: String?
    var LeavesRejected: String?
    var status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        AssociateID = dictionary["AssociateID"] as? String
        TotalLeaveRequest = dictionary["TotalLeaveRequest"] as? String
        LeavesApproved = dictionary["LeavesApproved"] as? String
        PendingApproval = dictionary["PendingApproval"] as? String
        LeavesRejected = dictionary["LeavesRejected"] as? String
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
}

struct LeaveModel {
    var lstAppliedLeave: [LeaveDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstAppliedLeave"] as? NSArray,arrayleassons.count > 0{
            lstAppliedLeave = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [LeaveDataModel]
    {
        var models:[LeaveDataModel] = []
        for item in array
        {
            models.append(LeaveDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct LeaveDataModel {
   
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

struct BalanceModel {
    var name: String
    var image: String
    var subName : String
    
    init(name: String, image: String, subName: String) {
        self.name = name
        self.image = image
        self.subName = subName
    }
}

struct LeaveCategoryModel {
    var LstAttnRegularizationType: [LeaveCategoryDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LstAttnRegularizationType"] as? NSArray,arrayleassons.count > 0{
            LstAttnRegularizationType = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [LeaveCategoryDataModel]
    {
        var models:[LeaveCategoryDataModel] = []
        for item in array
        {
            models.append(LeaveCategoryDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct LeaveCategoryDataModel {
    var RegularizationTypeID: Int?
    var RegularizationType: String?

    init(dictionary: [String: Any]) {
        RegularizationTypeID = dictionary["RegularizationTypeID"] as? Int
        RegularizationType = dictionary["RegularizationType"] as? String
    }
}


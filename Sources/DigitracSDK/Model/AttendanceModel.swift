//
//  AttendanceModel.swift
//  DigiTrac
//
//  Created by Hiren on 20/10/21.
//

import Foundation

struct ATStatustModel {
    var IsIN:  Bool = false
    var IsOUT:  Bool = false
    var Attendancedate: String?
    var IsTodaysAttendance: Bool = false
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        if let _IsIN = dictionary["IsIN"] as? String{
            if _IsIN == "1"{
                IsIN = true
            }
        }else{
            IsIN = Bool(dictionary["IsIN"] as? String ?? "0") ?? false
        }
        if let IsOU = dictionary["IsOUT"] as? String{
            if IsOU == "1"{
                IsOUT = true
            }
        }else{
            IsOUT = Bool(dictionary["IsOUT"] as? String ?? "0") ?? false
        }
        Attendancedate = dictionary["Attendancedate"] as? String
        if let todaysAttendance = dictionary["IsTodaysAttendance"] as? String{
            if todaysAttendance == "1"{
                IsTodaysAttendance = true
            }
        }else{
            IsTodaysAttendance = Bool(dictionary["IsTodaysAttendance"] as? String ?? "0") ?? false
        }
        
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
        
    }
}

struct ATUpdateStatustModel {
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String ?? ""
    }
}

struct ATGeoFancingModel {
    var Latitude: String?
    var Longitude: String?
    var Radius: String?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        Latitude = dictionary["Latitude"] as? String
        Longitude = dictionary["Longitude"] as? String
        Radius = dictionary["Radius"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["status"] as? String
    }
}

struct ATGetAttendanceStatus4Model {
    var AttendanceDateCollection: [ATGetAttendanceModel]?
    var LstAttendanceDropDown: String?
    var AssociateID: String?
    var InnovID: String?
    var InorOutFlag: String?
    var InTime: String?
    var OutTime: String?
    var Picture: String?
    var Tolworkinghrs: String?
    var WorkingLocation: String?
    var WorkingLocationID: String?
    var AttendanceAbbreviationType: String?
    var CurrentServerTime: String?
    var AttendanceDate: String?
    var IsDayorNight: String?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        
        if let arrayleassons = dictionary["AttendanceDateCollection"] as? NSArray,arrayleassons.count > 0{
            AttendanceDateCollection = modelsFromDictionaryArray(array: arrayleassons)
        }
        LstAttendanceDropDown = dictionary["LstAttendanceDropDown"] as? String
        AssociateID = dictionary["AssociateID"] as? String
        InnovID = dictionary["InnovID"] as? String
        InorOutFlag = dictionary["InorOutFlag"] as? String
        InTime = dictionary["InTime"] as? String
        OutTime = dictionary["OutTime"] as? String
        Picture = dictionary["Picture"] as? String
        Tolworkinghrs = dictionary["Tolworkinghrs"] as? String
        WorkingLocation = dictionary["WorkingLocation"] as? String
        WorkingLocationID = dictionary["WorkingLocationID"] as? String
        CurrentServerTime = dictionary["CurrentServerTime"] as? String
        AttendanceAbbreviationType = dictionary["AttendanceAbbreviationType"] as? String
        AttendanceDate = dictionary["AttendanceDate"] as? String
        IsDayorNight = dictionary["IsDayorNight"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [ATGetAttendanceModel]
    {
        var models:[ATGetAttendanceModel] = []
        for item in array
        {
            models.append(ATGetAttendanceModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ATGetAttendanceModel {
    var AttendanceDate: String?
    var IsPreviousDay: Bool?

    init(dictionary: [String: Any]) {
        AttendanceDate = dictionary["AttendanceDate"] as? String
        IsPreviousDay = (dictionary["IsPreviousDay"] as? String)?.bool
    }
}

struct ATGetAttendanceStatus1Model {
    var InnovID: Int?
    var Attendencedate: String?
    var Day: String?
    var InStatus: Bool?
    var OutStatus: Bool?
    var InPicture: String?
    var OutPicture: String?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        InnovID = dictionary["InnovID"] as? Int
        Attendencedate = dictionary["Attendencedate"] as? String
        Day = dictionary["Day"] as? String
        InStatus = (dictionary["InStatus"] as? String)?.bool
        OutStatus = (dictionary["OutStatus"] as? String)?.bool
        InPicture = dictionary["InPicture"] as? String
        OutPicture = dictionary["OutPicture"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
    }
}

struct ATGetAttendanceCreateTokenModel {
    var AttendanceTokenID: Int?
    var GPSAttendanceCriteriaFlag: String?
    var IsBecaonApplicable: Bool?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        AttendanceTokenID = dictionary["AttendanceTokenID"] as? Int
        GPSAttendanceCriteriaFlag = dictionary["GPSAttendanceCriteriaFlag"] as? String
        IsBecaonApplicable = (dictionary["IsBecaonApplicable"] as? String)?.bool
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
    }

}

struct ATGetAttendanceValidTokenModel {
    var AssociateID: String?
    var AttendanceDate: String?
    var InnovID:Int?
    var InorOutFlag: Bool?
    var InTime: String?
    var OutTime: String?
    var Picture: String?
    var Tolworkinghrs: String?
    var WorkingLocationID: Int?
    var AttendanceTokenID: Int?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        AssociateID = dictionary["AssociateID"] as? String
        AttendanceDate = dictionary["AttendanceDate"] as? String
        InnovID = dictionary["InnovID"] as? Int
        InorOutFlag = (dictionary["InorOutFlag"] as? String)?.bool
        InTime = dictionary["InTime"] as? String
        OutTime = dictionary["OutTime"] as? String
        Picture = dictionary["Picture"] as? String
        Tolworkinghrs = dictionary["Tolworkinghrs"] as? String
        WorkingLocationID = dictionary["WorkingLocationID"] as? Int
        AttendanceTokenID = dictionary["AttendanceTokenID"] as? Int
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
    }
}

struct ATInsertModel {
    var AttendanceDate: String?
    var InnovID:Int?
    var InTime: String?
    var OutTime: String?
    var Picture: String?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        AttendanceDate = dictionary["AttendanceDate"] as? String
        InnovID = dictionary["InnovID"] as? Int
        InTime = dictionary["InTime"] as? String
        OutTime = dictionary["OutTime"] as? String
        Picture = dictionary["Picture"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
    }
}

struct ATLogVisitModel {
    var LogDataList: [ATLogVisitListModel]?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LogDataList"] as? NSArray,arrayleassons.count > 0{
            LogDataList = modelsFromDictionaryArray(array: arrayleassons)
        }
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [ATLogVisitListModel]
    {
        var models:[ATLogVisitListModel] = []
        for item in array
        {
            models.append(ATLogVisitListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ATLogVisitListModel {
    var SrNo: Int?
    var LogTime: String?
    var Latitude: String?
    var Longitude: String?
    var LogVType: String?

    init(dictionary: [String: Any]) {
        SrNo = dictionary["SrNo"] as? Int
        LogTime = dictionary["LogTime"] as? String
        Latitude = dictionary["Latitude"] as? String
        Longitude = dictionary["Longitude"] as? String
        LogVType = dictionary["Type"] as? String
    }
}

struct ATLogVisitCreateTokenModel{
    var LogYourVisitTokenID: Int?
    var DateAndTime: String?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        LogYourVisitTokenID = dictionary["LogYourVisitTokenID"] as? Int
        DateAndTime = dictionary["DateAndTime"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
    }
}

struct ATTimeSheetModel {
    var AttendenceWeekList: [ATTimeSheetListModel]?
    var Message: String?
    var Status: String?
    var Associate: String?
    var StartDate: String?
    var EndDate: String?

    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["AttendenceWeekList"] as? NSArray,arrayleassons.count > 0{
            AttendenceWeekList = modelsFromDictionaryArray(array: arrayleassons)
        }
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        Associate = dictionary["Associate"] as? String
        StartDate = dictionary["StartDate"] as? String
        EndDate = dictionary["EndDate"] as? String

    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [ATTimeSheetListModel]
    {
        var models:[ATTimeSheetListModel] = []
        for item in array
        {
            models.append(ATTimeSheetListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ATTimeSheetListModel {
    var WeekNo: String?
    var AttendenceList: [TimeSheetModel]?

    init(dictionary: [String: Any]) {
        WeekNo = dictionary["WeekNo"] as? String
        if let arrayleassons = dictionary["AttendenceList"] as? NSArray,arrayleassons.count > 0{
            AttendenceList = modelsFromDictionaryArray(array: arrayleassons)
        }
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [TimeSheetModel]
    {
        var models:[TimeSheetModel] = []
        for item in array
        {
            models.append(TimeSheetModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct TimeSheetModel {
    var WeekStartDate: String?
    var WeekEndDate: String?
    var AttendanceDate: String?
    var Workinghrs: String?
    var InDateTime: String?
    var OutDateTime: String?
    var AttendenceStatus: String?

    init(dictionary: [String: Any]) {
        WeekStartDate = dictionary["WeekStartDate"] as? String
        WeekEndDate = dictionary["WeekEndDate"] as? String
        AttendanceDate = dictionary["AttendanceDate"] as? String
        Workinghrs = dictionary["Workinghrs"] as? String
        InDateTime = dictionary["InDateTime"] as? String
        OutDateTime = dictionary["OutDateTime"] as? String
        AttendenceStatus = dictionary["AttendenceStatus"] as? String
    }
}

struct ViewAttendaceModel {
    var dataList: [AttendaceModel]?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LSTAttendaceTimeAsheetDetails"] as? NSArray,arrayleassons.count > 0{
            dataList = modelsFromDictionaryArray(array: arrayleassons)
        }
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [AttendaceModel]
    {
        var models:[AttendaceModel] = []
        for item in array
        {
            models.append(AttendaceModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct AttendaceModel {
    var InsTime: String?
    var OutTime: String?
    var AttendanceDate: String?
    var WorkHours: String?
    var Shift: String?
    var AttendanceStatus: String?
    var Day: String?
    var selected:Bool = false
    var Colour:String?
    var HexCode:String?

    init(dictionary: [String: Any]) {
        InsTime = dictionary["InsTime"] as? String
        OutTime = dictionary["OutTime"] as? String
        AttendanceDate = dictionary["AttendanceDate"] as? String
        WorkHours = dictionary["WorkHours"] as? String
        Shift = dictionary["Shift"] as? String
        AttendanceStatus = dictionary["AttendanceStatus"] as? String
        Day = dictionary["Day"] as? String
        selected = dictionary["selected"] as? Bool ?? false
        Colour = dictionary["Colour"] as? String
        HexCode = dictionary["HexCode"] as? String
    }
}


struct ATFLAGModel {
    var Message: String?
    var Status: String?
    var AttendanceFlag: Int?

    init(dictionary: [String: Any]) {
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String ?? ""
        AttendanceFlag = dictionary["AttendanceFlag"] as? Int
    }
}


struct ATCYCLEModel {
    var Gnetassociateld: String?
    var StartDate: String?
    var EndDate: String?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        Gnetassociateld = dictionary["Gnetassociateld"] as? String
        StartDate = dictionary["StartDate"] as? String
        EndDate = dictionary["EndDate"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String ?? ""
    }
}


struct ATLEVAEHEXACODEModel {
    var dataList: [LEAVEHEXModel]?
    var Message: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstAttendance"] as? NSArray,arrayleassons.count > 0{
            dataList = modelsFromDictionaryArray(array: arrayleassons)
        }
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String ?? ""
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [LEAVEHEXModel]
    {
        var models:[LEAVEHEXModel] = []
        for item in array
        {
            models.append(LEAVEHEXModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}


struct LEAVEHEXModel {
    var LeaveType: String?
    var HexCode: String?
    

    init(dictionary: [String: Any]) {
        LeaveType = dictionary["LeaveType"] as? String
        HexCode = dictionary["HexCode"] as? String
    }
}

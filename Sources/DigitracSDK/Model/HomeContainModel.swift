//
//  HomeContainModel.swift
//  DigiTrac
//
//  Created by Hiren on 05/10/21.
//

import Foundation

struct HomeModel {
    var IsAssociate: Bool?
    var status: String?
    var IsGPSAttendance: Bool?
    var Message: String?
    var ShowAwakeTracking: String?
    var IsChatBoardEnabled: Bool?
    var IMEIStatus: String?
    var IMEI: String?
    var CandidateID: String?
    var AssociateID: String?
    var InnovID: String?
    var FirstName: String?
    var MiddleName: String?
    var LastName: String?
    var DOB: String?
    var MobileNo: String?
    var Image: String?
    var ChecksumValue: String?
    var ProfilePercentage: String?
    var IsCheckSum: String?
    var AttendanceFromAnyWhere: Bool?
    var LogYourVisit: String?
    var RegID: String?
    var GnetAssociateID: String?
    var Isjoiningpending: String?
    var DateofJoining: String?
    var EmergencyContactName: String?
    var EmergencyContactNo: String?
    var ActualDOJ:String?
    var IsDigiTracResignation: Bool?
    var IsDigiTracReimbursement: Bool?
    var IsAttendanceCamera: Bool?
    var ClientID: String?
    var NotificationCount: String?
    var onboardingStatus: String?
    var Letters: Bool?
    var IsAssociateID: Bool?
    var IsCustomeridCard: Bool?
    var IsInnovIdCard: Bool?
    var IsLeave: Bool?
    var IsTraining: Bool?
    var IsClientPolicies: Bool?
    var IsDocumentDownLoad: String?
    var DailyMileageLimit: String?
    var DailyMileageFourWheelar: String?
    var RunKM :String?
    var AllowForAttendance: Bool?
    var LastWorkingDate: String?
    var ReimbursementAllowDays: String?
    var IsAttendanceRegularization: Bool?
    var IsLogYourVisit: Bool?
    var IsVoucherBillDateSame: Bool?
    var IsPendingReimbursement: Bool?
    var IsViewPayouts: Bool?
    var IsIncomeTaxDeclaration:Bool?
    var IsNewReimbursement:Bool?
    var IsPendingReimbursementNew:Bool?
    var NewResignationDD:Bool?
    var QuickAttendance:Bool?
    var QuickRegularization:Bool?
    
    var IsBankVerification:Bool?
    var IsAadharVerification:Bool?
    var IsPANVerification:Bool?
    var IsPolicyAcknoledgement:Bool?
    var IsPaySlip:Bool?
    var IsRefyneApplicable:Bool?
    var SurveyPopup:Bool?
    var DeleteUser:Bool?
    var geoTracking:Bool?
    var offerStatus: String?
    
    init(dictionary: [String: Any]) {
        IsAssociate = (dictionary["IsAssociate"] as? String)?.bool
        status = dictionary["status"] as? String
        IsGPSAttendance = (dictionary["IsGPSAttendance"] as? String)?.bool
        Message = dictionary["Message"] as? String
        ShowAwakeTracking = dictionary["ShowAwakeTracking"] as? String
        IsChatBoardEnabled = (dictionary["IsChatBoardEnabled"] as? String)?.bool
        IMEIStatus = dictionary["IMEIStatus"] as? String
        IMEI = dictionary["IMEI"] as? String
        CandidateID = dictionary["CandidateID"] as? String
        AssociateID = dictionary["AssociateID"] as? String
        InnovID = dictionary["InnovID"] as? String
        FirstName = dictionary["FirstName"] as? String
        MiddleName = dictionary["MiddleName"] as? String
        LastName = dictionary["LastName"] as? String
        DOB = dictionary["DOB"] as? String
        MobileNo = dictionary["MobileNo"] as? String
        Image = dictionary["Image"] as? String
        ChecksumValue = dictionary["ChecksumValue"] as? String
        ProfilePercentage = dictionary["ProfilePercentage"] as? String
        IsCheckSum = dictionary["IsCheckSum"] as? String
        AttendanceFromAnyWhere = (dictionary["AttendanceFromAnyWhere"] as? String)?.bool
        LogYourVisit = dictionary["LogYourVisit"] as? String
        RegID = dictionary["RegID"] as? String
        GnetAssociateID = dictionary["GnetAssociateID"] as? String
        Isjoiningpending = dictionary["Isjoiningpending"] as? String
        DateofJoining = dictionary["DateofJoining"] as? String
        EmergencyContactName = dictionary["EmergencyContactName"] as? String
        EmergencyContactNo = dictionary["EmergencyContactNo"] as? String
        ActualDOJ = dictionary["ActualDOJ"] as? String
        IsDigiTracResignation = (dictionary["IsDigiTracResignation"] as? String)?.bool
        IsDigiTracReimbursement = (dictionary["IsDigiTracReimbursement"] as? String)?.bool
        IsAttendanceCamera = (dictionary["IsAttendanceCamera"] as? String)?.bool
        ClientID = dictionary["ClientID"] as? String
        NotificationCount = dictionary["NotificationCount"] as? String
        onboardingStatus = dictionary["onboardingStatus"] as? String
        Letters = (dictionary["Letters"] as? String)?.bool
        IsAssociateID = (dictionary["IsAssociateID"] as? String)?.bool
        IsCustomeridCard = (dictionary["IsCustomeridCard"] as? String)?.bool
        IsInnovIdCard = (dictionary["IsInnovIdCard"] as? String)?.bool
        IsLeave = (dictionary["IsLeave"] as? String)?.bool
        IsTraining = (dictionary["IsTraining"] as? String)?.bool
        IsClientPolicies = (dictionary["IsClientPolicies"] as? String)?.bool
        IsDocumentDownLoad = dictionary["IsDocumentDownLoad"] as? String
        DailyMileageLimit = dictionary["DailyMileageLimit"] as? String
        DailyMileageFourWheelar = dictionary["DailyMileageFourWheelar"] as? String
        RunKM = dictionary["RunKM"] as? String
        AllowForAttendance = (dictionary["AllowForAttendance"] as? String)?.bool
        LastWorkingDate = dictionary["LastWorkingDate"] as? String
        ReimbursementAllowDays = dictionary["ReimbursementAllowDays"] as? String
        IsAttendanceRegularization = (dictionary["IsAttendanceRegularization"] as? String)?.bool
        IsLogYourVisit = (dictionary["IsLogYourVisit"] as? String)?.bool
        IsVoucherBillDateSame = (dictionary["IsVoucherBillDateSame"] as? String)?.bool
        IsPendingReimbursement = (dictionary["IsPendingReimbursement"] as? String)?.bool
        IsViewPayouts = (dictionary["IsViewPayouts"] as? String)?.bool
        IsIncomeTaxDeclaration = (dictionary["IsIncomeTaxDeclaration"] as? String)?.bool
        IsNewReimbursement = (dictionary["IsNewReimbursement"] as? String)?.bool
        IsPendingReimbursementNew = (dictionary["IsPendingReimbursementNew"] as? String)?.bool
        NewResignationDD = (dictionary["NewResignationDD"] as? String)?.bool
        QuickAttendance = (dictionary["QuickAttendance"] as? String)?.bool
        QuickRegularization = (dictionary["QuickRegularization"] as? String)?.bool
        IsBankVerification = (dictionary["IsBankVerification"] as? String)?.bool
        IsAadharVerification = (dictionary["IsAadharVerification"] as? String)?.bool
        IsPANVerification = (dictionary["IsPANVerification"] as? String)?.bool
        IsPolicyAcknoledgement = (dictionary["IsPolicyAcknoledgement"] as? String)?.bool
        IsPaySlip = (dictionary["IsPaySlip"] as? String)?.bool
        IsRefyneApplicable = (dictionary["IsRefyneApplicable"] as? String)?.bool
        SurveyPopup = (dictionary["SurveyPopup"] as? String)?.bool
        DeleteUser = (dictionary["DeleteUser"] as? String)?.bool
        geoTracking = (dictionary["geoTracking"] as? String)?.bool
        offerStatus = dictionary["OfferStatus"] as? String
    }
}

struct HomeBannerModel {
    
    var status: String?
    var lstBanners: [BannerModel]?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstBanners"] as? NSArray,arrayleassons.count > 0{
            lstBanners = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [BannerModel]{
        var models:[BannerModel] = []
        for item in array
        {
            models.append(BannerModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct BannerModel {
    var BannerId: Int?
    var BannerName: String?
    var BannerUrl: String?
    var ClientId: Int?
    var Hyperlink: String?
    var ValidTill: String?
    var CategoryId: Int?
    var CreatedDate: String?
    var CreatedBy: String?
    var Updatedon: String?
    var UpdatedBy: String?
    var IsInnovId: String?

    init(dictionary: [String: Any]) {
        BannerId = dictionary["BannerId"] as? Int
        BannerName = dictionary["BannerName"] as? String
        BannerUrl = dictionary["BannerUrl"] as? String
        ClientId = dictionary["ClientId"] as? Int
        Hyperlink = dictionary["Hyperlink"] as? String
        ValidTill = dictionary["ValidTill"] as? String
        CategoryId = dictionary["CategoryId"] as? Int

        CreatedDate = dictionary["CreatedDate"] as? String
        CreatedBy = dictionary["CreatedBy"] as? String
        Updatedon = dictionary["Updatedon"] as? String
        UpdatedBy = dictionary["UpdatedBy"] as? String
        IsInnovId = dictionary["IsInnovId"] as? String
    }
}



import UIKit

struct HomeContainModel {
    
    let name: String
    let image: String
    let isShow: Bool
    let destination: (() -> UIViewController)?
    
    init(
        name: String,
        image: String,
        isShow: Bool = true,
        destination: (() -> UIViewController)? = nil
    ) {
        self.name = name
        self.image = image
        self.isShow = isShow
        self.destination = destination
    }
}

struct languageModel {
    var name: String
    var image: String
    
    init(name: String, image: String) {
        self.name = name
        self.image = image
    }
}

struct IncomeTaxModel {
    
    var status: String?
    var URL: String?
    var Message: String?
    var Content: String?
    
    init(dictionary: [String: Any]) {
        URL = dictionary["URL"] as? String
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        Content = dictionary["Content"] as? String
    }
}

struct CustomerModel {
    
    var status: String?
    var PdfString: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        PdfString = dictionary["PdfString"] as? String
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
}


struct ClientPolicyCheckModel {
    
    var status: String?
    var PolicyAcknowledgeStatus: Int?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        PolicyAcknowledgeStatus = dictionary["PolicyAcknowledgeStatus"] as? Int
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
}

struct SurveyLinkModel {
    
    var status: String?
    var SurveyLink: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        SurveyLink = dictionary["SurveyLink"] as? String
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
}


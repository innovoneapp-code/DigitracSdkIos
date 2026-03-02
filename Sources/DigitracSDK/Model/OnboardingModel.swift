//
//  OnboardingModel.swift
//  DigiTrac
//
//  Created by Hiren on 28/10/21.
//

import Foundation

struct onboardingModel {
    var CandidateDetails: Bool?
    var Aadhaarverification: Bool?
    var EducationDetails: Bool?
    var FamilyDetails: Bool?
    var WorkExperienceDetails: Bool?
    var CandidateBankDetails: Bool?
    var CandidateReferenceDetails: Bool?
    var CandidateSignature: Bool?
    var KYCDocumentDetails: Bool?
    var DocumentDetails: Bool?
    var ESICDetails: Bool?
    var EPFDetails: Bool?
    var Status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        CandidateDetails = (dictionary["CandidateDetails"] as? String)?.bool
        Aadhaarverification  = (dictionary["Aadhaarverification"] as? String)?.bool
        EducationDetails = (dictionary["EducationDetails"] as? String)?.bool
        FamilyDetails = (dictionary["FamilyDetails"] as? String)?.bool
        WorkExperienceDetails = (dictionary["WorkExperienceDetails"] as? String)?.bool
        CandidateBankDetails = (dictionary["CandidateBankDetails"] as? String)?.bool
        CandidateReferenceDetails = (dictionary["CandidateReferenceDetails"] as? String)?.bool
        CandidateSignature = (dictionary["CandidateSignature"] as? String)?.bool
        KYCDocumentDetails = (dictionary["KYCDocumentDetails"] as? String)?.bool
        DocumentDetails = (dictionary["DocumentDetails"] as? String)?.bool
        ESICDetails = (dictionary["ESICDetails"] as? String)?.bool
        EPFDetails = (dictionary["EPFDetails"] as? String)?.bool
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String
        
    }
}



struct AdhaarModel {
    var AadhaarNumber: String?
    var RequestId: String?
    var IsOtpSent: Int?
    var IsNumberLinked: Bool?
    var IsAadhaarValid: Bool?
    var Success: String?
    var ResponseCode: String?
    var ResponseMessage: String?
    var RequestTimeStamp: String?
    var ResponseTimeStamp: String?
    var Status: String?
    var Message: String?
    var CibilScore: String?
    var InnovId:String?
    var UserFullName:String?

    init(dictionary: [String: Any]) {
        AadhaarNumber = dictionary["AadhaarNumber"] as? String
        RequestId  = dictionary["RequestId"] as? String
        IsOtpSent = (dictionary["IsOtpSent"] as? Int)
        IsNumberLinked = (dictionary["IsNumberLinked"] as? String)?.bool
        IsAadhaarValid = (dictionary["IsAadhaarValid"] as? String)?.bool
        Success = dictionary["Success"] as? String
        ResponseCode = dictionary["ResponseCode"] as? String
        ResponseMessage = dictionary["ResponseMessage"] as? String
        RequestTimeStamp = dictionary["RequestTimeStamp"] as? String
        ResponseTimeStamp = dictionary["ResponseTimeStamp"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String
        CibilScore = dictionary["CibilScore"] as? String
        InnovId = dictionary["InnovId"] as? String
        UserFullName = dictionary["UserFullName"] as? String
    }
    
}

struct AdhaarVerifyModel {
    var requestId : String?
    var result : Result?
    var isBillable : String?
    var success : String?
    var responseCode : String?
    var responseMessage : String?
    var requestTimeStamp : String?
    var responseTimeStamp : String?
    var message : String?
    var status : String?
    
    
    init(dictionary: [String: Any]) {
        
        requestId = dictionary["RequestId"] as? String
        if let resultDict = dictionary["Result"] as? [String : Any]{
            result = Result(dictionary: resultDict)
        }
        isBillable = dictionary["IsBillable"] as? String
        success = dictionary["Success"] as? String
        responseCode = dictionary["ResponseCode"] as? String
        responseMessage = dictionary["ResponseMessage"] as? String
        requestTimeStamp = dictionary["RequestTimeStamp"] as? String
        responseTimeStamp = dictionary["ResponseTimeStamp"] as? String
        message = dictionary["Message"] as? String
        status = dictionary["Status"] as? String
    }
 
}

struct AadharVerificationByDigiLockerResponseModel {
    var request_id: String?
    var webhookSecurityKey: String?
    var requestTimeStamp: String?
    var expireAt: String?
    var success: Bool?
    var sdkUrl: String?
    var responseCode: String?
    var responseMessage: String?
    var metaData: String?
    
    init(dictionary: [String: Any]) {
        request_id = dictionary["request_id"] as? String
        webhookSecurityKey = dictionary["webhook_security_key"] as? String
        requestTimeStamp = dictionary["request_timestamp"] as? String
        expireAt = dictionary["expires_at"] as? String
        success = dictionary["success"] as? Bool
        sdkUrl = dictionary["sdk_url"] as? String
        responseCode = dictionary["response_code"] as? String
        responseMessage = dictionary["response_message"] as? String
        metaData = dictionary["metadata"] as? String
    }
}

struct AadharByDigiLockerResponseModel {
    var status: String?
    var message: String?
    var data: AadharByDigiLockerDataModel?
    
    init(dictionary: [String: Any]) {
        status = dictionary["status"] as? String
        message = dictionary["Message"] as? String
        if let dataDict = dictionary["data"] as? [String: Any] {
            data = AadharByDigiLockerDataModel(dictionary: dataDict)
        }
    }
}

struct AadharByDigiLockerDataModel {
    var aadharNo: String?
    var name: String?
    var fatherName: String?
    var profileImage: String?
    var gender: String?
    var dob: String?
    var address: String?
    var subDistrict: String?
    var district: String?
    var postOffice: String?
    var city: String?
    var state: String?
    var country: String?
    var pinCode: String?
    
    init(dictionary: [String: Any]) {
        aadharNo = dictionary["AadhaarNo"] as? String
        name = dictionary["Name"] as? String
        fatherName = dictionary["Father_Husband_Name"] as? String
        profileImage = dictionary["Profile"] as? String
        gender = dictionary["Gender"] as? String
        dob = dictionary["DOB"] as? String
        address = dictionary["Address"] as? String
        subDistrict = dictionary["SubDistrict"] as? String
        district = dictionary["District"] as? String
        postOffice = dictionary["PostOffice"] as? String 
        city = dictionary["City"] as? String
        state = dictionary["State"] as? String
        country = dictionary["Country"] as? String
        pinCode = dictionary["Pin"] as? String
    }
}

struct BankModel {
    var id : String?
    var data : BankDetailModel?
    var transaction_status : String?
    var response_code : String?
    var response_message : String?
    var request_timestamp : String?
    var response_timestamp : String?
    var Message : String?
    var Status : String?
    var InnovId : String?
    var beneficiaryname : String?
    

    init(dictionary: [String: Any]) {
        
        id = dictionary["id"] as? String
        if let resultDict = dictionary["data"] as? [String : Any]{
            data = BankDetailModel(dictionary: resultDict)
        }
        transaction_status = dictionary["transaction_status"] as? String
        response_code = dictionary["response_code"] as? String
        response_message = dictionary["response_message"] as? String
        request_timestamp = dictionary["request_timestamp"] as? String
        response_timestamp = dictionary["response_timestamp"] as? String
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String
        InnovId = dictionary["InnovId"] as? String
        beneficiaryname = dictionary["beneficiaryname"] as? String
    }
 
}
struct BankDetailModel {
    var BeneName : String?
    var BankRef: String?
    var Remark: String?
    var Status: String?

    init(dictionary: [String: Any]) {
        BeneName  = dictionary["BeneName"] as? String
        BankRef = dictionary["BankRef"] as? String
        Status = dictionary["Status"] as? String
        Remark  = dictionary["Remark"] as? String
    }
}



struct  Result {
     var userFullName : String?
     var userAadhaarNumber : String?
     var userDOB : String?
     var userGender : String?
     var userAddressCountry : String?
     var userAddressDist : String?
     var userAddressState : String?
     var userAddressPO : String?
     var userAddressLOC : String?
     var userAddressVTC : String?
     var userAddressSubDist : String?
     var userAddressStreet : String?
     var userAddressHouse : String?
     var userAddressLandmark : String?
     var addressZip : String?
     var userImage : String?
     var userImageFilePath : String?
     var userHasImage : Bool?
     var userParentName : String?
     var aadhaarShareCode : String?
     var userMobileVerified : Bool?
     var referenceId : String?
    
    
    init(dictionary: [String: Any]) {

        userFullName = dictionary["UserFullName"] as? String
        userAadhaarNumber = dictionary["UserAadhaarNumber"] as? String
        userDOB = dictionary["UserDOB"] as? String
        userGender = dictionary["UserGender"] as? String
        userAddressCountry = dictionary["UserAddressCountry"] as? String
        userAddressDist = dictionary["UserAddressDist"] as? String
        userAddressState = dictionary["UserAddressState"] as? String
        userAddressPO = dictionary["UserAddressPO"] as? String
        userAddressLOC = dictionary["UserAddressLOC"] as? String
        userAddressVTC = dictionary["UserAddressVTC"] as? String
        userAddressSubDist = dictionary["UserAddressSubDist"] as? String
        userAddressStreet = dictionary["UserAddressStreet"] as? String
        userAddressHouse = dictionary["UserAddressHouse"] as? String
        userAddressLandmark = dictionary["UserAddressLandmark"] as? String
        addressZip = dictionary["AddressZip"] as? String
        userImage = dictionary["UserImage"] as? String
        userImageFilePath = dictionary["UserImageFilePath"] as? String
        userHasImage = dictionary["UserHasImage"] as? Bool
        userParentName = dictionary["UserParentName"] as? String
        aadhaarShareCode = dictionary["AadhaarShareCode"] as? String
        userMobileVerified = dictionary["UserMobileVerified"] as? Bool
        referenceId = dictionary["ReferenceId"] as? String
    }
    
}

struct CandidateModel {
    var InnovId : Int?
    var AadharNo : String?
    var MaritalStatus: String?
    var Gender: String?
    var BloodGroup: String?
    var EmailId: String?
    var Address1: String?
    var Address2: String?
    var Address3: String?
    var EmergencyContactNo: String?
    var EmergencyContactName: String?
    var NoOfChildren: Int?
    var Location: String?
    var Pincode: String?
    var Message: String?
    var status: String?
    var AlternateNoFlag: String?
    var AlternateNo: String?

    init(dictionary: [String: Any]) {
        InnovId = dictionary["InnovId"] as? Int
        AadharNo  = dictionary["AadharNo"] as? String
        MaritalStatus = dictionary["MaritalStatus"] as? String
        BloodGroup = dictionary["BloodGroup"] as? String
        EmailId = dictionary["EmailId"] as? String
        Address1 = dictionary["Address1"] as? String
        Address2 = dictionary["Address2"] as? String
        Address3 = dictionary["Address3"] as? String
        Gender = dictionary["Gender"] as? String
        EmergencyContactNo = dictionary["EmergencyContactNo"] as? String
        EmergencyContactName = dictionary["EmergencyContactName"] as? String
        NoOfChildren = dictionary["NoOfChildren"] as? Int
        Location = dictionary["Location"] as? String
        Pincode = dictionary["Pincode"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["status"] as? String
        AlternateNoFlag = dictionary["AlternateNoFlag"] as? String
        AlternateNo = dictionary["AlternateNo"] as? String
    }
}

struct EPFModel {
    var InnovId : Int?
    var ExistUANNo : String?
    var ExistPFNo: String?
    var ExitDate: String?
    var EmployeesPfCheck : String?
    var EmployeesPensionSchemeCheck: String?
    var EmployeesPensionSchemeCheck1952: String?
    var Message: String?
    var status: String?

    init(dictionary: [String: Any]) {
        InnovId = dictionary["InnovId"] as? Int
        ExistUANNo  = dictionary["ExistUANNo"] as? String
        ExistPFNo = dictionary["ExistPFNo"] as? String
        ExitDate = dictionary["ExitDate"] as? String
        EmployeesPfCheck  = dictionary["EmployeesPfCheck"] as? String
        EmployeesPensionSchemeCheck = dictionary["EmployeesPensionSchemeCheck"] as? String
        EmployeesPensionSchemeCheck1952 = dictionary["EmployeesPensionSchemeCheck1952"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["status"] as? String
        
    }
}

struct ESICModel {
    var InnovId : Int?
    var InsuranceNumber : String?
    var PreviousEmployeeCodeNumber: String?
    var DispensaryName: String?
    var DoYouHaveAnOldESICNo : String?
    var ExistESICNo: String?
    var BranchOfficeName:String?
    var Message: String?
    var status: String?

    init(dictionary: [String: Any]) {
        InnovId = dictionary["InnovId"] as? Int
        InsuranceNumber  = dictionary["InsuranceNumber"] as? String
        PreviousEmployeeCodeNumber = dictionary["PreviousEmployeeCodeNumber"] as? String
        DispensaryName = dictionary["DispensaryName"] as? String
        DoYouHaveAnOldESICNo  = dictionary["DoYouHaveAnOldESICNo"] as? String
        ExistESICNo = dictionary["ExistESICNo"] as? String
        BranchOfficeName = dictionary["BranchOfficeName"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["status"] as? String
        
    }
}

struct KYCMainModel {
    var lstDoc: [KYCModel]?
    var Message: String?
    var Status: String?
   
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstDoc"] as? NSArray,arrayleassons.count > 0{
            lstDoc = modelsFromDictionaryArray(array: arrayleassons)
        }
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [KYCModel]
    {
        var models:[KYCModel] = []
        for item in array
        {
            models.append(KYCModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct KYCModel {
    var AssociateID : Int?
    var DocID : Int?
    var DocName: String?
    var FilePath: String?
    var GnetAssociateID : String?
    var IsSubmitted: String?
    var Picture:String?

    init(dictionary: [String: Any]) {
        AssociateID = dictionary["AssociateID"] as? Int
        DocID  = dictionary["DocID"] as? Int
        DocName = dictionary["DocName"] as? String
        FilePath = dictionary["FilePath"] as? String
        GnetAssociateID  = dictionary["GnetAssociateID"] as? String
        IsSubmitted = dictionary["IsSubmitted"] as? String
        Picture = dictionary["Picture"] as? String
        
    }
}

struct PendingKYCModel {
    var InnovID : Int?
    var lstDocument: [KYCPendingModel]?
    var Status: String?
    var Message:String?

    init(dictionary: [String: Any]) {
        InnovID = dictionary["InnovID"] as? Int
        if let arrayleassons = dictionary["lstDocument"] as? NSArray,arrayleassons.count > 0{
            lstDocument = modelsFromDictionaryArray(array: arrayleassons)
        }
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [KYCPendingModel]
    {
        var models:[KYCPendingModel] = []
        for item in array
        {
            models.append(KYCPendingModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct KYCPendingModel {
    var DocID : Int?
    var Doctype: String?

    init(dictionary: [String: Any]) {
        DocID = dictionary["DocID"] as? Int
        Doctype = dictionary["Doctype"] as? String
    }
}

struct EducationMainModel {
    var lstEducationDetails: [EducationDetailsModel]?
    var lstCategory: [EducationCategoryModel]?
    var lstEducationStreamCategory: [EducationStreamCategoryModel]?
    
    var Message: String?
    var Status: String?
   
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstEducationDetails"] as? NSArray,arrayleassons.count > 0{
            lstEducationDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["lstCategory"] as? NSArray,arrayleassons2.count > 0{
            lstCategory = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        if let arrayleassons3 = dictionary["lstResignationReason"] as? NSArray,arrayleassons3.count > 0{
            lstEducationStreamCategory = modelsFromDictionaryArray3(array: arrayleassons3)
        }
        
        
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [EducationDetailsModel]
    {
        var models:[EducationDetailsModel] = []
        for item in array
        {
            models.append(EducationDetailsModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [EducationCategoryModel]
    {
        var models:[EducationCategoryModel] = []
        for item in array
        {
            models.append(EducationCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray3(array:NSArray) -> [EducationStreamCategoryModel]
    {
        var models:[EducationStreamCategoryModel] = []
        for item in array
        {
            models.append(EducationStreamCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct EducationDetailsModel {
    var EducationCategoryID : Int?
    var InnovID : Int?
    var BoardName: String?
    var InstituteName: String?
    var Percentage : Int?
    var PassYear: Int?
    var QualificationType:String?
    var MappingID:Int?
    var CategoryName:String?


    init(dictionary: [String: Any]) {
        EducationCategoryID = dictionary["EducationCategoryID"] as? Int
        InnovID  = dictionary["InnovID"] as? Int
        BoardName = dictionary["BoardName"] as? String
        InstituteName = dictionary["InstituteName"] as? String
        Percentage  = dictionary["Percentage"] as? Int
        PassYear = dictionary["PassYear"] as? Int
        QualificationType = dictionary["QualificationType"] as? String
        MappingID = dictionary["MappingID"] as? Int
        CategoryName = dictionary["CategoryName"] as? String
    }
}

struct EducationCategoryModel {
    var EducationCategoryID : String?
    var CategoryName: String?

    init(dictionary: [String: Any]) {
        EducationCategoryID = dictionary["EducationCategoryID"] as? String
        CategoryName = dictionary["CategoryName"] as? String
    }
}

struct EducationStreamCategoryModel {
    var StreamId : String?
    var StreamName: String?

    init(dictionary: [String: Any]) {
        StreamId = dictionary["StreamId"] as? String
        StreamName = dictionary["StreamName"] as? String
    }
}

struct SignatureModel {
    var Signature : String?
    var Status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        Signature = dictionary["Signature"] as? String
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
}

struct BankDetailsModel {
    var BankName : String?
    var AccountNumber : String?
    var BankAccountName : String?
    var IFSCcode : String?
    var PANNumber : String?
    var BranchDetails : String?
    var Status : String?
    var Message : String?
    var ChequeDocImageArr: String?
    var BankList: [BankCategoryModel]?


    init(dictionary: [String: Any]) {
        BankName = dictionary["BankName"] as? String
        AccountNumber = dictionary["AccountNumber"] as? String
        BankAccountName = dictionary["BankAccountName"] as? String
        IFSCcode = dictionary["IFSCcode"] as? String
        PANNumber = dictionary["PANNumber"] as? String
        BranchDetails = dictionary["BranchDetails"] as? String
        Status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        
        if let arrayleassons2 = dictionary["BankList"] as? NSArray,arrayleassons2.count > 0{
            BankList = modelsFromDictionaryArray2(array: arrayleassons2)
        }
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [BankCategoryModel]
    {
        var models:[BankCategoryModel] = []
        for item in array
        {
            models.append(BankCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct BankCategoryModel {
    var BankId : String?
    var BanKName: String?

    init(dictionary: [String: Any]) {
        BankId = dictionary["BankId"] as? String
        BanKName = dictionary["BanKName"] as? String
    }
}

struct ChequeValidationModel{
    var status : String?
    var Message: String?
    var IsChequeUploaded : String?
    var Image: String?
    var Extn: String?

    init(dictionary: [String: Any]) {
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        IsChequeUploaded = dictionary["IsChequeUploaded"] as? String
        Image = dictionary["Image"] as? String
        Extn = dictionary["Extn"] as? String
    }
}

struct ReferencesMainModel {
    var lstReferenceDetails: [ReferencesDetailsModel]?
    var Message: String?
    var Status: String?
   
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstReferenceDetails"] as? NSArray,arrayleassons.count > 0{
            lstReferenceDetails = modelsFromDictionaryArray(array: arrayleassons)
        }

        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [ReferencesDetailsModel]
    {
        var models:[ReferencesDetailsModel] = []
        for item in array
        {
            models.append(ReferencesDetailsModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    

}

struct ReferencesDetailsModel {
    var ReferenceCategoryID : Int?
    var InnovID : Int?
    var ReferenceCategoryName: String?
    var Name: String?
    var ContactNo : String?
    var EmailId: String?
    var Address:String?
    var Source:String?
    var CandidateReferenceDetailID:String?
    var CandidateID:String?


    init(dictionary: [String: Any]) {
        ReferenceCategoryID = dictionary["ReferenceCategoryID"] as? Int
        InnovID  = dictionary["InnovID"] as? Int
        ReferenceCategoryName = dictionary["ReferenceCategoryName"] as? String
        Name = dictionary["Name"] as? String
        ContactNo  = dictionary["ContactNo"] as? String
        EmailId = dictionary["EmailId"] as? String
        Address = dictionary["Address"] as? String
        Source = dictionary["Source"] as? String
        CandidateReferenceDetailID = dictionary["CandidateReferenceDetailID"] as? String
        CandidateID = dictionary["CandidateID"] as? String

    }
}

struct ReferencesCategoryMainModel {
    var referencesCategory: [ReferencesCategoryModel]?
   
    init(dictionary: [[String: Any]]) {
        referencesCategory = modelsFromDictionaryArray2(array: dictionary as NSArray)

    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [ReferencesCategoryModel]
    {
        var models:[ReferencesCategoryModel] = []
        for item in array
        {
            models.append(ReferencesCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ReferencesCategoryModel {
    var ReferenceCategoryID : Int?
    var ReferenceCategoryName: String?

    init(dictionary: [String: Any]) {
        ReferenceCategoryID = dictionary["ReferenceCategoryID"] as? Int
        ReferenceCategoryName = dictionary["ReferenceCategoryName"] as? String
    }
}

struct WorkExperianceDetailsModel {
    var InnovID : Int?
    var StartDate : String?
    var EndDate : String?
    var Designation : String?
    var Role : String?
    var Payment : String?
    var IsFresher : Bool?
    var TotalExpInYear: Int?
    var TotalExpMonth: Int?
    var totalRelevantExpYear: Int?
    var totalRelevantExpMonth: Int?
    var CurrentlyEmployed: String?
    var CompanyName: String?
    var Status : String?
    var Message : String?
    var LstWorkExp: [WorkExperianceDetailsModel]?

    init(dictionary: [String: Any]) {
        InnovID = dictionary["InnovID"] as? Int
        StartDate = dictionary["StartDate"] as? String
        EndDate = dictionary["EndDate"] as? String
        Designation = dictionary["Designation"] as? String
        Role = dictionary["Role"] as? String
        Payment = dictionary["Payment"] as? String
        IsFresher = dictionary["IsFresher"] as? Bool
        TotalExpInYear = dictionary["TotalExpInYear"] as? Int
        TotalExpMonth = dictionary["TotalExpMonth"] as? Int
        totalRelevantExpYear = dictionary["totalRelevantExpYear"] as? Int
        totalRelevantExpMonth = dictionary["totalRelevantExpMonth"] as? Int
        CurrentlyEmployed = dictionary["CurrentlyEmployed"] as? String
        CompanyName = dictionary["CompanyName"] as? String
        Status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        
        if let arrayleassons2 = dictionary["LstWorkExp"] as? NSArray,arrayleassons2.count > 0{
            LstWorkExp = modelsFromDictionaryArray2(array: arrayleassons2)
        }
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [WorkExperianceDetailsModel]
    {
        var models:[WorkExperianceDetailsModel] = []
        for item in array
        {
            models.append(WorkExperianceDetailsModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct FamilyMainModel {
    var Status : String?
    var Message : String?
    var lstFamily: [FamilyDetailsModel]?

    init(dictionary: [String: Any]) {
        Status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        
        if let arrayleassons2 = dictionary["lstFamily"] as? NSArray,arrayleassons2.count > 0{
            lstFamily = modelsFromDictionaryArray2(array: arrayleassons2)
        }
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [FamilyDetailsModel]
    {
        var models:[FamilyDetailsModel] = []
        for item in array
        {
            models.append(FamilyDetailsModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct FamilyDetailsModel {
    var RelationshipId: Int?
    var FamilyMemberName:  String?
    var DateOfBirth:  String?
    var Occupation: String?
    var IsResidingWithYou: Bool?
    var CurrentAddress :  String?
    var IsNominee : Bool?
    var PF: Int?
    var ESIC: Int?
    var Gratuity: Int?
    var Insurance: Int?
    var IsActive: Bool?
    var InnovID: Int?
    var Relation:  String?
    var SrNo: Int?


    init(dictionary: [String: Any]) {
        RelationshipId = dictionary["RelationshipId"] as? Int
        InnovID  = dictionary["InnovID"] as? Int
        FamilyMemberName = dictionary["FamilyMemberName"] as? String
        DateOfBirth = dictionary["DateOfBirth"] as? String
        Occupation  = dictionary["Occupation"] as? String
        IsResidingWithYou = (dictionary["IsResidingWithYou"]  as? String)?.bool
        CurrentAddress = dictionary["CurrentAddress"] as? String
        IsNominee = (dictionary["IsNominee"] as? String)?.bool
        Relation = dictionary["Relation"] as? String
        PF = dictionary["PF"] as? Int
        ESIC = dictionary["ESIC"] as? Int
        Gratuity = dictionary["Gratuity"] as? Int
        Insurance = dictionary["Insurance"] as? Int
        IsActive = (dictionary["IsActive"] as? String)?.bool
        SrNo = dictionary["SrNo"] as? Int
    }
}


struct PanCardModel {
    var task_id: String?
    var request_timestamp: String?
    var response_message: String?
    var request_id: Int?
    var response_timestamp: String?
    var success: Int?
    var metadata: String?
    var response_code: Int?
    var group_id: Int?
    var result: PanResultModel?
    var Status: String?
    var Message: String?
    var InnovId: String?
    var Pan_number: String?
    var user_full_name: String?

    
    init(dictionary: [String: Any]) {
        task_id = dictionary["task_id"] as? String
        request_timestamp  = dictionary["request_timestamp"] as? String
        response_message = (dictionary["response_message"] as? String)
        request_id = dictionary["request_id"] as? Int
        response_timestamp = dictionary["response_timestamp"] as? String
        success = dictionary["success"] as? Int
        metadata = dictionary["metadata"] as? String
        response_code = dictionary["response_code"] as? Int
        if let resultDict = dictionary["result"] as? [String : Any]{
            result = PanResultModel(dictionary: resultDict)
        }
        group_id = dictionary["group_id"] as? Int
        Message = dictionary["Message"] as? String
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String
        InnovId = dictionary["InnovId"] as? String
        Pan_number = dictionary["Pan_number"] as? String
        user_full_name = dictionary["user_full_name"] as? String
    }
}

struct PanResultModel {
    var masked_aadhaar: String?
    var pan_number: String?
    var pan_type: String?
    var user_dob: String?
    var user_email: String?
    var user_full_name: String?
    var user_full_name_split: String?
    var user_gender: String?
    var user_phone_number: String?
    var aadhaar_linked_status: Int?
    var user_address: UserAddressModel?
    
    init(dictionary: [String: Any]) {
        masked_aadhaar = dictionary["masked_aadhaar"] as? String
        pan_number  = dictionary["pan_number"] as? String
        pan_type = (dictionary["pan_type"] as? String)
        user_dob = dictionary["user_dob"] as? String
        user_email = dictionary["user_email"] as? String
        user_full_name = dictionary["user_full_name"] as? String
        user_full_name_split = dictionary["user_full_name_split"] as? String
        user_gender = dictionary["user_gender"] as? String
        user_phone_number = dictionary["user_phone_number"] as? String
        aadhaar_linked_status = dictionary["aadhaar_linked_status"] as? Int
        if let resultDict = dictionary["user_address"] as? [String : Any]{
            user_address = UserAddressModel(dictionary: resultDict)
        }
    }
}


struct UserAddressModel {
    var city: String?
    var country: String?
    var full: String?
    var line_1: String?
    var line_2: String?
    var state: String?
    var street_name: String?
    var zip: String?

    
    init(dictionary: [String: Any]) {
        city = dictionary["city"] as? String
        country  = dictionary["country"] as? String
        full = (dictionary["full"] as? String)
        line_1 = dictionary["line_1"] as? String
        line_2 = dictionary["line_2"] as? String
        state = dictionary["state"] as? String
        street_name = dictionary["street_name"] as? String
        zip = dictionary["zip"] as? String
    }
}

struct PFECISModel {
    var InnovId: String?
    var ISPFUAN: String?
    var PFUANNumber: String?
    var ISESICIp: String?
    var ISESICIpNumber: String?
    var status: String?
    var Message: String?

    
    init(dictionary: [String: Any]) {
        InnovId = dictionary["InnovId"] as? String
        ISPFUAN  = dictionary["IsPFUAN"] as? String
        PFUANNumber = (dictionary["PFUANNumber"] as? String)
        ISESICIp = dictionary["IsESICIp"] as? String
        ISESICIpNumber = dictionary["IsESICIpNumber"] as? String
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
}

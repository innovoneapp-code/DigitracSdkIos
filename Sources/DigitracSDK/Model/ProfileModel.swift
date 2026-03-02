//
//  ProfileModel.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import Foundation

struct ProfileModel {
    let latitude : String?
    let permanentAddress2 : String?
    let newUANNo : String?
    let innovID : String?
    let hobbies : String?
    let gNETAssociateID : String?
    let cityName : String?
    let picture : String?
    let candidateID : String?
    let address2 : String?
    let newESICNo : String?
    let gender : String?
    let emergencyNumber : String?
    let profileImage : String?
    let permanentAddress1 : String?
    let address3 : String?
    let status : String?
    let longitude : String?
    let adharCard : String?
    let associateFirstName : String?
    let message : String?
    let bankAccountName : String?
    let bloodGroup : String?
    let attendanceFromAnyWhereValue : String?
    let maritalStatus : String?
    let clientName : String?
    let dOB : String?
    let permanentAddress3 : String?
    let newPFNo : String?
    let email : String?
    let associateLastName : String?
    let associateFullName : String?
    let stateName : String?
    let designation : String?
    let associateID : String?
    let pfUnNo : String?
    let logYourVisit : String?
    let pincode : String?
    let dateofJoining : String?
    let associateMiddleName : String?
    let address1 : String?
    let locationName : String?
    let profilePercentage : String?
    let workingLocation : String?
    
    init(dictionary: [String: Any]) {
        latitude = dictionary["latitude"] as? String
        permanentAddress2 = dictionary["permanentAddress2"] as? String
        newUANNo = dictionary["newUANNo"] as? String
        innovID = dictionary["innovID"] as? String
        hobbies = dictionary["hobbies"] as? String
        gNETAssociateID = dictionary["gNETAssociateID"] as? String
        cityName = dictionary["cityName"] as? String
        picture = dictionary["picture"] as? String
        candidateID = dictionary["CandidateID"] as? String
        address2 = dictionary["Address2"] as? String
        newESICNo = dictionary["NewESICNo"] as? String
        gender = dictionary["Gender"] as? String
        emergencyNumber = dictionary["EmergencyNumber"] as? String
        profileImage = dictionary["ProfileImage"] as? String
        permanentAddress1 = dictionary["PermanentAddress1"] as? String
        address3 = dictionary["Address3"] as? String
        status = dictionary["Status"] as? String
        longitude = dictionary["longitude"] as? String
        adharCard = dictionary["AdharCard"] as? String
        associateFirstName = dictionary["AssociateFirstName"] as? String
        message = dictionary["Message"] as? String
        bankAccountName = dictionary["BankAccountName"] as? String
        bloodGroup = dictionary["BloodGroup"] as? String
        attendanceFromAnyWhereValue = dictionary["AttendanceFromAnyWhereValue"] as? String
        maritalStatus = dictionary["MaritalStatus"] as? String
        clientName = dictionary["ClientName"] as? String
        dOB = dictionary["DOB"] as? String
        permanentAddress3 = dictionary["PermanentAddress3"] as? String
        newPFNo = dictionary["NewPFNo"] as? String
        email = dictionary["Email"] as? String
        associateLastName = dictionary["AssociateLastName"] as? String
        associateFullName = dictionary["AssociateFullName"] as? String
        stateName = dictionary["StateName"] as? String
        designation = dictionary["Designation"] as? String
        associateID = dictionary["AssociateID"] as? String
        pfUnNo = dictionary["PfUnNo"] as? String
        logYourVisit = dictionary["LogYourVisit"] as? String
        pincode = dictionary["Pincode"] as? String
        dateofJoining = dictionary["dateofJoining"] as? String
        associateMiddleName = dictionary["AssociateMiddleName"] as? String
        address1 = dictionary["Address1"] as? String
        locationName = dictionary["LocationName"] as? String
        profilePercentage = dictionary["ProfilePercentage"] as? String
        workingLocation = dictionary["WorkingLocation"] as? String
    }
}

struct GenraleMainModel {
    var StateList: [StateCategoryModel]?
    var Citylist: [CityCategoryModel]?

    var Message: String?
    var Status: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["StateList"] as? NSArray,arrayleassons.count > 0{
            StateList = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["Citylist"] as? NSArray,arrayleassons2.count > 0{
            Citylist = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    func modelsFromDictionaryArray(array:NSArray) -> [StateCategoryModel]
    {
        var models:[StateCategoryModel] = []
        for item in array
        {
            models.append(StateCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [CityCategoryModel]
    {
        var models:[CityCategoryModel] = []
        for item in array
        {
            models.append(CityCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct StateCategoryModel {
    var StateID : Int?
    var StateName: String?

    init(dictionary: [String: Any]) {
        StateID = dictionary["StateID"] as? Int
        StateName = dictionary["StateName"] as? String
    }
}

struct CityCategoryModel {
    var CityID : Int?
    var CityName: String?

    init(dictionary: [String: Any]) {
        CityID = dictionary["CityID"] as? Int
        CityName = dictionary["CityName"] as? String
    }
}


struct ProfileCreateModel {
    let Message: String?
    let Status: String?
    let innovID : Int?
    let OTP : String?

    init(dictionary: [String: Any]) {
        Status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        innovID = dictionary["InnovID"] as? Int
        OTP = dictionary["OTP"] as? String
    }
}

struct BirthdayModel {
    let Message: String?
    let status: String?
    let BdayImageArr: String?
    let IsBirthday : Int?
    let ImagePath : String?
    let BirthdayMessage : String?
    let ColorCode : String?
      

    init(dictionary: [String: Any]) {
        BdayImageArr = dictionary["BdayImageArr"] as? String
        Message = dictionary["Message"] as? String
        status = dictionary["status"] as? String
        IsBirthday = dictionary["IsBirthday"] as? Int
        ImagePath = dictionary["ImagePath"] as? String
        BirthdayMessage = dictionary["BirthdayMessage"] as? String
        ColorCode = dictionary["ColorCode"] as? String
    }
}

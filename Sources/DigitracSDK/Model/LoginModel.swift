//
//  LoginModel.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import Foundation

struct LoginModel {
    var Mobile: String?
    var Status: String?
    var IsTransferred: String?
    var OTP: String?
    var CandidateStatus: String?
    var InnovID: String?
    var IsDummy: Int?
    var IsMigrated: String?
   
    
    init(dictionary: [String: Any]) {
        Mobile = dictionary["Mobile"] as? String
        Status = dictionary["Status"] as? String
        IsTransferred = dictionary["IsTransferred"] as? String
        OTP = dictionary["OTP"] as? String
        CandidateStatus = dictionary["CandidateStatus"] as? String
        InnovID = dictionary["InnovID"] as? String
        IsDummy = dictionary["IsDummy"] as? Int
        IsMigrated = dictionary["IsMigrated"] as? String
    }
}

struct OTPModel {
    var InnovID: String?
    var OTPStatus: String?
    var TokenID: String?

    init(dictionary: [String: Any]) {
        InnovID = dictionary["InnovID"] as? String
        OTPStatus = dictionary["OTPStatus"] as? String
        TokenID = dictionary["TokenID"] as? String
    }
}


struct VersionCheckModel {
    var DigitracVersion: String?
    var Status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        DigitracVersion = dictionary["DigitracVersion"] as? String
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
}

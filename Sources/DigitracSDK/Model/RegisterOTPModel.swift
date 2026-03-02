//
//  RegisterOTPModel.swift
//  DigiTrac
//
//  Created by maple on 31/01/22.
//

import Foundation

struct RegisterOTPResponseModel{
    var status:String? = ""
    var Message:String? = ""
    var OTP:String? = ""
    var TokenID:String? = ""
    var InnovID:String? = ""
}

struct RegisterOTPModel: Codable {
    var TokenID:String=""
    var OTP:String=""
    var Mobile: String?
}

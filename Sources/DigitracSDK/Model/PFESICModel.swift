//
//  PFESICModel.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import Foundation

struct ESICCModel {
    var Status: String?
    var Message: String?
    var ImageArr: String?
   

    init(dictionary: [String: Any]) {
        Status = dictionary["Status"] as? String ?? dictionary["status"] as? String
        Message = dictionary["Message"] as? String
        ImageArr = dictionary["ImageArr"] as? String
    }
}

struct ESICMEDICALModel {
    var Status: String?
    var Message: String?
    var ImageArr: String?
   

    init(dictionary: [String: Any]) {
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        ImageArr = dictionary["ImageArr"] as? String
    }
}

struct MEDICALModel {
    var Status: String?
    var Message: String?
    var ImageArr: String?
   

    init(dictionary: [String: Any]) {
        Status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
        ImageArr = dictionary["ImageArr"] as? String
    }
}

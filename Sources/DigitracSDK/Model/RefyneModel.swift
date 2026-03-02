//
//  RefyneModel.swift
//  DigiTrac
//
//  Created by maple on 05/05/22.
//

import Foundation

struct RefyneResponseModel : Codable {
    var URL:String=""
    
    init(dictionary: [String: Any]) {
        URL = (dictionary["URL"] as? String) ?? ""
    }
}

//
//  NotificationModel.swift
//  DigiTrac
//
//  Created by Hiren on 09/10/21.
//

import Foundation

struct NotificationModel {
    var lstMobileNotifications: [NotificationDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstMobileNotifications"] as? NSArray,arrayleassons.count > 0{
            lstMobileNotifications = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [NotificationDataModel]
    {
        var models:[NotificationDataModel] = []
        for item in array
        {
            models.append(NotificationDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct NotificationDataModel {
    var NotificationId: Int?
    var Caption: String?
    var ClientName: String?
    var NotificationFileName: String?
    var UploadedOn: String?

    init(dictionary: [String: Any]) {
        NotificationId = dictionary["NotificationId"] as? Int
        Caption = dictionary["Caption"] as? String
        ClientName = dictionary["ClientName"] as? String
        NotificationFileName = dictionary["NotificationFileName"] as? String
        UploadedOn = dictionary["UploadedOn"] as? String
    }
}

struct NotificationDetailDataModel {
    var NotificationImageArr: String?
    var NotificationFilePath: String?
    var status: String?
    var Message: String?

    init(dictionary: [String: Any]) {
        NotificationImageArr = dictionary["NotificationImageArr"] as? String
        NotificationFilePath = dictionary["NotificationFilePath"] as? String
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
}

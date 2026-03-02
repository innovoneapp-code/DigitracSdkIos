//
//  Reward.swift
//  DigiTrac
//
//  Created by suman on 18/11/24.
//

import Foundation

struct RewardsListModel {
    var associateRewardDetail: [RewardListDetailModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["associateRewardDetail"] as? NSArray,arrayleassons.count > 0{
            associateRewardDetail = modelsFromDictionaryArray(array: arrayleassons)
        }
                
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    private func modelsFromDictionaryArray(array:NSArray) -> [RewardListDetailModel]
    {
        var models:[RewardListDetailModel] = []
        for item in array
        {
            models.append(RewardListDetailModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct RewardListDetailModel {
    var associateRewardID: String?
    var month: String?
    var year: String?
    var rewardCategory: String?
    var purpose: String?
    var url: String?

    init(dictionary: [String: Any]) {
        associateRewardID = dictionary["AssociateRewardID"] as? String
        month = dictionary["Month"] as? String
        year = dictionary["Year"] as? String
        rewardCategory = dictionary["RewardCategory"] as? String
        purpose = dictionary["Purpose"] as? String
        url = dictionary["Url"] as? String
    }
}

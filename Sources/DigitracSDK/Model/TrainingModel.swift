//
//  TrainingModel.swift
//  DigiTrac
//
//  Created by Hiren on 10/10/21.
//

import Foundation

struct TrainingModel {
    var lstClientTrainingDetails: [TrainingDataModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstClientTrainingDetails"] as? NSArray,arrayleassons.count > 0{
            lstClientTrainingDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [TrainingDataModel]
    {
        var models:[TrainingDataModel] = []
        for item in array
        {
            models.append(TrainingDataModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct TrainingDataModel {
    var InnovId: Int?
    var ClientTrainingID: Int?
    var ClientName: String?
    var ClientTrainingType: String?
    var ClientTrainingName: String?
    var ClientTrainingFileName: String?
    var ClientTrainingFilePath: String?
    var CreatedDate: String?
    var TrainingTypeFilePath: String?
    var TrainingTypeImageArr: String?
    var VideoLink: String?

    init(dictionary: [String: Any]) {
        InnovId = dictionary["InnovId"] as? Int
        ClientTrainingID = dictionary["ClientTrainingID"] as? Int
        ClientName = dictionary["ClientName"] as? String
        ClientTrainingType = dictionary["ClientTrainingType"] as? String
        ClientTrainingName = dictionary["ClientTrainingName"] as? String
        ClientTrainingFileName = dictionary["ClientTrainingFileName"] as? String
        ClientTrainingFilePath = dictionary["ClientTrainingFilePath"] as? String
        CreatedDate = dictionary["CreatedDate"] as? String
        TrainingTypeFilePath = dictionary["TrainingTypeFilePath"] as? String
        TrainingTypeImageArr = dictionary["TrainingTypeImageArr"] as? String
        VideoLink = dictionary["VideoLink"] as? String
    }
}

struct TrainingViewDataModel {
    var ClientTrainingImageArr: String?
    var ClientTrainingFilePath: String?
    var ClientTrainingID: Int?

    init(dictionary: [String: Any]) {
        ClientTrainingImageArr = dictionary["ClientTrainingImageArr"] as? String
        ClientTrainingFilePath = dictionary["ClientTrainingFilePath"] as? String
        ClientTrainingID = dictionary["ClientTrainingID"] as? Int
    }
}

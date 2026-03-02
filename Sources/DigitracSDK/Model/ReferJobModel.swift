//
//  ReferJobModel.swift
//  DigiTrac
//
//  Created by Hiren on 14/10/21.
//

import Foundation

struct ReferJobModel {
    var lstOpenDemandForCandidates: [JobListModel]?
    var status: String?
    var statusjob: String?
    var Message: String?
    var LstreferredDetails:[RefferlsListModel]?
   
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["lstOpenDemandForCandidates"] as? NSArray,arrayleassons.count > 0{
            lstOpenDemandForCandidates = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["LstreferredDetails"] as? NSArray,arrayleassons2.count > 0{
            LstreferredDetails = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        
        status = dictionary["Status"] as? String
        statusjob = dictionary["status"] as? String
        Message = dictionary["Message"] as? String

    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [JobListModel]
    {
        var models:[JobListModel] = []
        for item in array
        {
            models.append(JobListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [RefferlsListModel]
    {
        var models:[RefferlsListModel] = []
        for item in array
        {
            models.append(RefferlsListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct JobListModel {
    var Branch: String?
    var ClientName: String?
    var Designation: String?
    var LocationName: String?
    var ClientHOLocation: String?
    var Position_Count: String?
    var Created_Date: String?
    var Created_By: String?
    var Role: String?
    var CategoryName: String?
    var IndustryType: String?
    var SalaryRange: String?
    var ExperienceRange: String?
    var JDDetails: String?
    var ISShift: String?
    var Received_date: String?
    var End_Date: String?
    var RM_ClientRequirementID: Int?
    var DocumentPath: String?
    var PolicyPath: String?
    var PolicyPathUrl: String?
    var Status: String?
    var ApplicableAmount: String?

    init(dictionary: [String: Any]) {
        Branch = dictionary["Branch"] as? String
        ClientName = dictionary["ClientName"] as? String
        Designation = dictionary["Designation"] as? String
        LocationName = dictionary["LocationName"] as? String
        ClientHOLocation = dictionary["ClientHOLocation"] as? String
        Position_Count = dictionary["Position_Count"] as? String
        Created_Date = dictionary["Created_Date"] as? String
        Created_By = dictionary["Created_By"] as? String
        Role = dictionary["Role"] as? String
        CategoryName = dictionary["CategoryName"] as? String
        IndustryType = dictionary["IndustryType"] as? String
        SalaryRange = dictionary["SalaryRange"] as? String
        ExperienceRange = dictionary["ExperienceRange"] as? String
        JDDetails = dictionary["JDDetails"] as? String
        ISShift = dictionary["ISShift"] as? String
        Received_date = dictionary["Received_date"] as? String
        End_Date = dictionary["End_Date"] as? String
        RM_ClientRequirementID = dictionary["RM_ClientRequirementID"] as? Int
        DocumentPath = dictionary["DocumentPath"] as? String
        PolicyPath = dictionary["PolicyPath"] as? String
        PolicyPathUrl = dictionary["PolicyPathUrl"] as? String
        Status = dictionary["Status"] as? String
        ApplicableAmount = dictionary["ApplicableAmount"] as? String

    }
}

struct RefferlsListModel {
    var FirstName: String?
    var MiddleName: String?
    var LastName: String?
    var LocationName: String?
    var Gender: String?
    var MobileNo: String?
    var Skill: String?
    var Location: String?
    var RoleProfileApplyingFor: String?
    var EmailID: String?
    var BranchName: String?
    var AdharCard: String?
    var Status: String?
    var ApplicableAmount: String?

    init(dictionary: [String: Any]) {
        FirstName = dictionary["FirstName"] as? String
        MiddleName = dictionary["MiddleName"] as? String
        LastName = dictionary["LastName"] as? String
        Gender = dictionary["Gender"] as? String
        MobileNo = dictionary["MobileNo"] as? String
        RoleProfileApplyingFor = dictionary["RoleProfileApplyingFor"] as? String
        Skill = dictionary["Skill"] as? String
        Location = dictionary["Location"] as? String
        EmailID = dictionary["EmailID"] as? String
        BranchName = dictionary["BranchName"] as? String
        AdharCard = dictionary["AdharCard"] as? String
        Status = dictionary["Status"] as? String
        ApplicableAmount = dictionary["ApplicableAmount"] as? String

    }
}

struct ReferrlsCategoryModel {
    var LstBranchDetails: [BranchCategoryModel]?
    var status: String?
    var Message: String?
    var lstSkillset:[SkillCategoryModel]?
   
    init(dictionary: [String: Any]) {
        
        if let arrayleassons = dictionary["lstSkillset"] as? NSArray,arrayleassons.count > 0{
            
            lstSkillset = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["LstBranchDetails"] as? NSArray,arrayleassons2.count > 0{
            LstBranchDetails = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
       
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [SkillCategoryModel]
    {
        var models:[SkillCategoryModel] = []
        for item in array
        {
            models.append(SkillCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [BranchCategoryModel]
    {
        var models:[BranchCategoryModel] = []
        for item in array
        {
            models.append(BranchCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }

}

struct SkillCategoryModel {
    var skillSetID: Int?
    var skillName: String?

    init(dictionary: [String: Any]) {
        skillSetID = dictionary["SkillSetID"] as? Int
        skillName = dictionary["SkillName"] as? String
    }
}

struct BranchCategoryModel {
    var facilityID: Int?
    var facilityName: String?

    init(dictionary: [String: Any]) {
        facilityID = dictionary["FacilityID"] as? Int
        facilityName = dictionary["FacilityName"] as? String
    }
}

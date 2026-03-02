//
//  ReimbursementModel.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import Foundation

struct ReimbursementModel {
    var reimbursementVoucherListDetails: [ReimbursementListModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["ReimbursementVoucherListDetails"] as? NSArray,arrayleassons.count > 0{
            reimbursementVoucherListDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [ReimbursementListModel]
    {
        var models:[ReimbursementListModel] = []
        for item in array
        {
            models.append(ReimbursementListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ReimbursementListModel {
    var AssociateReimbursementId: String?
    var GNETAssociateID: String?
    var VoucherNo: String?
    var ApprovalRemark: String?
    var CreatedDate: String?
    var ApprovalStatus: String?
    var TotalAmount: Double?
    var ApproverName: String?
    var ApprovedDate: String?
    var ApproverNameL2: String?
    var ApprovedDateL2: String?
    var ApprovalStatusL2: String?
    var ApproverNameL3: String?
    var ApprovedDateL3: String?
    var ApprovalStatusL3: String?
    var ApprovalRemarkL2: String?
    var ApprovalRemarkL3: String?
    var FilePath1: String?
    var PaidDate : String?
    var PaidStatus : String?

    
    init(dictionary: [String: Any]) {
        AssociateReimbursementId = dictionary["AssociateReimbursementId"] as? String
        GNETAssociateID = dictionary["GNETAssociateID"] as? String
        VoucherNo = dictionary["VoucherNo"] as? String
        ApprovalRemark = dictionary["ApprovalRemark"] as? String
        CreatedDate = dictionary["CreatedDate"] as? String
        ApprovalStatus = dictionary["ApprovalStatus"] as? String
        if let totalAmount = dictionary["TotalAmount"] as? String{
            TotalAmount = Double(totalAmount)
        }else{
            TotalAmount = Double(truncating: dictionary["TotalAmount"] as? NSNumber ?? 0)
        }
        
        
        ApproverName = dictionary["ApproverName"] as? String
        ApprovedDate = dictionary["ApprovedDate"] as? String
        ApproverNameL2 = dictionary["ApproverNameL2"] as? String
        ApprovedDateL2 = dictionary["ApprovedDateL2"] as? String
        ApprovalStatusL2 = dictionary["ApprovalStatusL2"] as? String
        ApproverNameL3 = dictionary["ApproverNameL3"] as? String
        ApprovedDateL3 = dictionary["ApprovedDateL3"] as? String
        ApprovalStatusL3 = dictionary["ApprovalStatusL3"] as? String
        ApprovalRemarkL2 = dictionary["ApprovalRemarkL2"] as? String
        ApprovalRemarkL3 = dictionary["ApprovalRemarkL3"] as? String
        FilePath1 = dictionary["FilePath1"] as? String
        PaidDate = dictionary["PaidDate"] as? String
        PaidStatus = dictionary["PaidStatus"] as? String

    }
}

struct ReimbursementCategoryModel {
    var reimbursementCategoryDetails: [ReCategoryModel]?
    var status: String?
    var Message: String?
    var ReimbursementSubCategoryDetails: [ReSubCategoryModel]?
    var LstYearDetails:[YearRModel]?
    var LstMonthDetails :[MonthModel]?
   
    init(dictionary: [String: Any]) {
        
        if let arrayleassons = dictionary["ReimbursementCategoryDetails"] as? NSArray,arrayleassons.count > 0{
            
            reimbursementCategoryDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        if let arrayleassons2 = dictionary["ReimbursementSubCategoryDetails"] as? NSArray,arrayleassons2.count > 0{
            ReimbursementSubCategoryDetails = modelsFromDictionaryArray2(array: arrayleassons2)
        }
        
        if let arrayleassons3 = dictionary["LstYearDetails"] as? NSArray,arrayleassons3.count > 0{
            LstYearDetails = modelsFromDictionaryArray3(array: arrayleassons3)
        }
        
        if let arrayleassons4 = dictionary["LstMonthDetails"] as? NSArray,arrayleassons4.count > 0{
            LstMonthDetails = modelsFromDictionaryArray4(array: arrayleassons4)
        }
        
        
        
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
       
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [ReCategoryModel]
    {
        var models:[ReCategoryModel] = []
        for item in array
        {
            models.append(ReCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [ReSubCategoryModel]
    {
        var models:[ReSubCategoryModel] = []
        for item in array
        {
            models.append(ReSubCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray3(array:NSArray) -> [YearRModel]
    {
        var models:[YearRModel] = []
        for item in array
        {
            models.append(YearRModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray4(array:NSArray) -> [MonthModel]
    {
        var models:[MonthModel] = []
        for item in array
        {
            models.append(MonthModel(dictionary: item as! [String: Any]))
        }
        return models
    }

}

struct ReCategoryModel {
    var reimbursementCategoryId: Int?
    var reimbursementCategory: String?
    var IsTaxApplicable:String?

    init(dictionary: [String: Any]) {
        reimbursementCategoryId = dictionary["ReimbursementCategoryId"] as? Int
        reimbursementCategory = dictionary["ReimbursementCategory"] as? String
        IsTaxApplicable = dictionary["IsTaxApplicable"] as? String
    }
}
struct ReSubCategoryModel {
    var ReimbursementSubCategoryId: Int?
    var ReimbursementSubCategory: String?

    init(dictionary: [String: Any]) {
        ReimbursementSubCategoryId = dictionary["ReimbursementSubCategoryId"] as? Int
        ReimbursementSubCategory = dictionary["ReimbursementSubCategory"] as? String
    }
}

struct YearRModel {
    var YearId: Int?
    var YearDesc: String?

    init(dictionary: [String: Any]) {
        YearId = dictionary["YearId"] as? Int
        YearDesc = dictionary["YearDesc"] as? String
    }
}

struct MonthModel {
    var MonthId: Int?
    var Month_Name: String?

    init(dictionary: [String: Any]) {
        MonthId = dictionary["MonthId"] as? Int
        Month_Name = dictionary["Month_Name"] as? String
    }
}


struct TravelCategoryModel {
    var ModeOfTravelDetails: [TrCategoryModel]?
    var status: String?
    var Message: String?
   
    init(dictionary: [String: Any]) {
        
        if let arrayleassons = dictionary["ModeOfTravelDetails"] as? NSArray,arrayleassons.count > 0{
            ModeOfTravelDetails = modelsFromDictionaryArray(array: arrayleassons)
        }
        
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
       
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [TrCategoryModel]
    {
        var models:[TrCategoryModel] = []
        for item in array
        {
            models.append(TrCategoryModel(dictionary: item as! [String: Any]))
        }
        return models
    }

}

struct TrCategoryModel {
    var ModeOFTravelId: Int?
    var ModeOfTravle: String?

    init(dictionary: [String: Any]) {
        ModeOFTravelId = dictionary["ModeOFTravelId"] as? Int
        ModeOfTravle = dictionary["ModeOfTravle"] as? String
    }
}

struct PendingReimbursementModel {
    var pendingFinalVoucher: [PendingReimbursementListModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LSTPendingFinalVoucher"] as? NSArray,arrayleassons.count > 0{
            pendingFinalVoucher = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [PendingReimbursementListModel]
    {
        var models:[PendingReimbursementListModel] = []
        for item in array
        {
            models.append(PendingReimbursementListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct PendingReimbursementListModel {
    var AssociateId: String?
    var GNETAssociateID: String?
    var VoucherNo: String?
    var AR_CreatedON: String?
    var TotalAmount: String?
    var AR_AssociateReimbursementId: String?
    var VoucherMonth: String?
    var VoucherYear: String?
    var selected:Bool = false

    init(dictionary: [String: Any]) {
        AssociateId = dictionary["AssociateId"] as? String
        GNETAssociateID = dictionary["GNETAssociateID"] as? String
        VoucherNo = dictionary["VoucherNo"] as? String
        AR_CreatedON = dictionary["AR_CreatedON"] as? String
        TotalAmount = dictionary["TotalAmount"] as? String
        AR_AssociateReimbursementId = dictionary["AR_AssociateReimbursementId"] as? String
        VoucherMonth = dictionary["VoucherMonth"] as? String
        VoucherYear = dictionary["VoucherYear"] as? String
        selected = dictionary["selected"] as? Bool ?? false
    }
}

struct NewReimbursementModel {
    var newReimbursementVoucher: [NewReimbursementListModel]?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["LstReimbdetailsforVoucherGen"] as? NSArray,arrayleassons.count > 0{
            newReimbursementVoucher = modelsFromDictionaryArray(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [NewReimbursementListModel]
    {
        var models:[NewReimbursementListModel] = []
        for item in array
        {
            models.append(NewReimbursementListModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct NewReimbursementListModel {
    var ReimbursementCategory: String?
    var BillDate: String?
    var BillNo: String?
    var AMOUNT: String?
    var FromLocation: String?
    var ToLocation: String?
    var AssociateReimbursementDetailId: String?
    var ReimbursementSubCategory: String?
    var TaxAmount: String?
    var GrossAmount: String?
    var CreatedDate: String?
    var selected:Bool = false

    init(dictionary: [String: Any]) {
        ReimbursementCategory = dictionary["ReimbursementCategory"] as? String
        BillDate = dictionary["BillDate"] as? String
        BillNo = dictionary["BillNo"] as? String
        AMOUNT = dictionary["AMOUNT"] as? String
        FromLocation = dictionary["FromLocation"] as? String
        ToLocation = dictionary["ToLocation"] as? String
        AssociateReimbursementDetailId = dictionary["AssociateReimbursementDetailId"] as? String
        ReimbursementSubCategory = dictionary["ReimbursementSubCategory"] as? String
        TaxAmount = dictionary["TaxAmount"] as? String
        GrossAmount = dictionary["GrossAmount"] as? String
        CreatedDate = dictionary["CreatedDate"] as? String
        selected = dictionary["selected"] as? Bool ?? false
    }
   
}


struct ReimbursementDetailModel {
    var ListOfAssociateReimbursement: [ListOfAssociateReimbursementModel]?
    var status: String?
    var Message: String?
    var AssociateReimbursementFileList: [ListOfAssociateReimbursementModel]?
    var LSTReimbDetails: [viewPayOutModel]?
    
    init(dictionary: [String: Any]) {
        if let arrayleassons = dictionary["ListOfAssociateReimbursement"] as? NSArray,arrayleassons.count > 0{
            ListOfAssociateReimbursement = modelsFromDictionaryArray(array: arrayleassons)
        }
        if let arrayleassons = dictionary["AssociateReimbursementFileList"] as? NSArray,arrayleassons.count > 0{
            AssociateReimbursementFileList = modelsFromDictionaryArray(array: arrayleassons)
        }
        if let arrayleassons = dictionary["LSTReimbDetails"] as? NSArray,arrayleassons.count > 0{
            LSTReimbDetails = modelsFromDictionaryArray2(array: arrayleassons)
        }
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
    
    
    func modelsFromDictionaryArray(array:NSArray) -> [ListOfAssociateReimbursementModel]
    {
        var models:[ListOfAssociateReimbursementModel] = []
        for item in array
        {
            models.append(ListOfAssociateReimbursementModel(dictionary: item as! [String: Any]))
        }
        return models
    }
    
    func modelsFromDictionaryArray2(array:NSArray) -> [viewPayOutModel]
    {
        var models:[viewPayOutModel] = []
        for item in array
        {
            models.append(viewPayOutModel(dictionary: item as! [String: Any]))
        }
        return models
    }
}

struct ListOfAssociateReimbursementModel {
    var AssociateReimbursementDetailId: Int?
    var AssociateReimbursementDocumentsId: Int?
    var GNETAssociateID: String?
    var ReimbursementCategory: String?
    var ReimbursementSubCategory: String?
    var ReimbursementCategoryCode: String?
    var BillNo: String?
    var BillDate: String?
    var ModeOfTravel: String?
    var FromLocation: String?
    var ToLocation: String?
    var FromDate: String?
    var ToDate: String?
    var Remark: String?
    var Amount: Double?
    var CreatedDate: String?
    var ClaimDate: String?
    var GrossAmount: Double?
    var TaxAmount: Double?
    var StartKM: Double?
    var EndKM: Double?
    var FilePath1: String?
    var FilePath: String?
    var Extn:String?
    var ClaimMonth :String?
    var ClaimYear :String?

    init(dictionary: [String: Any]) {
        AssociateReimbursementDetailId = dictionary["AssociateReimbursementDetailId"] as? Int
        AssociateReimbursementDocumentsId = dictionary["AssociateReimbursementDocumentsId"] as? Int
        GNETAssociateID = dictionary["GNETAssociateID"] as? String
        ReimbursementCategory = dictionary["ReimbursementCategory"] as? String
        ReimbursementSubCategory = dictionary["ReimbursementSubCategory"] as? String
        ReimbursementCategoryCode = dictionary["ReimbursementCategoryCode"] as? String
        BillNo = dictionary["BillNo"] as? String
        BillDate = dictionary["BillDate"] as? String
        ModeOfTravel = dictionary["ModeOfTravel"] as? String
        FromLocation = dictionary["FromLocation"] as? String
        ToLocation = dictionary["ToLocation"] as? String
        FromDate = dictionary["FromDate"] as? String
        ToDate = dictionary["ToDate"] as? String
        Remark = dictionary["Remark"] as? String
        CreatedDate = dictionary["CreatedDate"] as? String
        ClaimDate = dictionary["ClaimDate"] as? String
        FilePath1 = dictionary["FilePath1"] as? String
        FilePath = dictionary["FilePath"] as? String
        Amount = dictionary["Amount"] as? Double
        GrossAmount = dictionary["GrossAmount"] as? Double
        TaxAmount = dictionary["TaxAmount"] as? Double
        StartKM = dictionary["StartKM"] as? Double
        EndKM = dictionary["EndKM"] as? Double
        Extn = dictionary["Extn"] as? String
        ClaimMonth = dictionary["ClaimMonth"] as? String
        ClaimYear = dictionary["ClaimYear"] as? String
    }
}

struct viewPayOutModel {
    var ReimbursementID : String?
    var AssociateID : String?
    var Month : String?
    var Year : String?
    var ReimbursementAmount : String?
    var ReleaseDate : String?
    var ReimbursementType : String?
    
    init(dictionary: [String: Any]) {
        ReimbursementID = dictionary["ReimbursementID"] as? String
        AssociateID = dictionary["AssociateID"] as? String
        Month = dictionary["Month"] as? String
        Year = dictionary["Year"] as? String
        ReimbursementAmount = dictionary["ReimbursementAmount"] as? String
        ReleaseDate = dictionary["ReleaseDate"] as? String
        ReimbursementType = dictionary["Type"] as? String
    }
}


struct ENDKmModel {
    var EndKM: Int?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        EndKM = dictionary["EndKM"] as? Int
        status = dictionary["Status"] as? String
        Message = dictionary["Message"] as? String
    }
}

struct ReimbursmentDetail {
    var title: String
    var subTitle: String
    var edit:Bool = false
    var upload:Bool = false
    var view:Bool = false
    var underLine:Bool = false
    var width: Bool = false
    var reimbursmentId:Int
    
    init(title: String, subTitle: String,edit: Bool,upload: Bool,view: Bool,underLine: Bool,width: Bool, reimbursmentId : Int) {
        self.title = title
        self.subTitle = subTitle
        self.edit = edit
        self.upload = upload
        self.view = view
        self.underLine = underLine
        self.width = width
        self.reimbursmentId = reimbursmentId
    }
}

struct LimitCheckModel {
    var ToalAllocatedAmount: Double?
    var AmountUsed: Double?
    var Limit: Double?
    var AllocationType: String?
    var status: String?
    var Message: String?
    
    init(dictionary: [String: Any]) {
        ToalAllocatedAmount = dictionary["ToalAllocatedAmount"] as? Double
        AmountUsed = dictionary["AmountUsed"] as? Double
        Limit = dictionary["Limit"] as? Double
        AllocationType = dictionary["AllocationType"] as? String
        status = dictionary["status"] as? String
        Message = dictionary["Message"] as? String
    }
}

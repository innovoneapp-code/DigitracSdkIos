//
//  MylettersViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import UIKit

class MylettersViewModel {
    
    var didReceiveCandidateListData: ((MylettersModel) -> Void)?
    var didReceiveViewLOIData: ((viewCandidateModel) -> Void)?
    var didReceiveSalaryDownloadData: ((salaryDownloadDatamodel) -> Void)?
    
    var didReceiveOfferListData: ((MylettersOfferModel) -> Void)?
    var didReceiveViewOfferData: ((viewOffermodel) -> Void)?
    
    var didReceiveOtherListData: ((lettersOthetModel) -> Void)?
    
    var didReceiveTwoApiData: (() -> Void)?

    var noDataRecieved: (() -> Void)?
    var noViewLOIDataRecieved: (() -> Void)?
    
    var didReceiveYearCategoryData: (([yearCategoryDataModel]) -> Void)?
    var didReceiveForm16Data: ((ESICCModel) -> Void)?
    
    var didReceiveOfferData: ((ESICCModel) -> Void)?
    var didReceiveSalaryRevisionData: ((SalaryRevisonModel) -> Void)?
    
    
    let group = DispatchGroup()
    
    init() {}
    
    func CandidateVMAPI(){

        MylettersApiServices().CandidateLOIListAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = MylettersModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveCandidateListData?(addOnRes)
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
    
    func CandidateViewVMAPI(_ trackingId:String){

        MylettersApiServices().ViewLOIAPICall(trackingId){ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = viewCandidateModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveViewLOIData?(addOnRes)
                    }else{
                        self.noViewLOIDataRecieved?()
                    }
                }else{
                    self.noViewLOIDataRecieved?()
                }
            }else{
                self.noViewLOIDataRecieved?()
            }
        }
    }
    
    func OfferLetterVMAPI(){

        MylettersApiServices().OfferLetterListAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = MylettersOfferModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveOfferListData?(addOnRes)
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
    
    
    func offerViewVMAPI(_ param:[String:Any]){

        MylettersApiServices().ViewOfferLetterAPICall(param){ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = viewOffermodel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveViewOfferData?(addOnRes)
                    }else{
                        self.noViewLOIDataRecieved?()
                    }
                }else{
                    self.noViewLOIDataRecieved?()
                }
            }else{
                self.noViewLOIDataRecieved?()
            }
        }
    }
    
    func OtherLetterVMAPI(){

        MylettersApiServices().OtherLetterListAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = lettersOthetModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveOtherListData?(addOnRes)
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
    
    func GetYearListVMAPI(){

        MylettersApiServices().GetFinancialYearListListAPICall(){ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = YearModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        if let yearData = addOnRes.FYlist, yearData.count > 0{
                            self.didReceiveYearCategoryData?(yearData)
                        }
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
    
    
    func GetForm16(_ year:String){
        MylettersApiServices().GettForm16APICall(year: year) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("eSICAPI Response==\(responseDictionary)")
                    let addOnRes = ESICCModel(dictionary: responseDictionary)
                    if let status = addOnRes.Status , status.capitalized == "Success"{
                        self.didReceiveForm16Data?(addOnRes)
                    }else{
                        Task { @MainActor in
                            if let topController = UIApplication.topViewController(){
                                AlertIndicator_Toast.sharedInstance.showToast(addOnRes.Message ?? "", vc: topController)
                            }
                        }
                    }
                }
            }
        }
    }
    
    func offerLetterAccept_Rejecte(_ param:[String:Any]){
        MylettersApiServices().OfferAcceptRejectAPICall(param){ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("eSICAPI Response==\(responseDictionary)")
                    let addOnRes = ESICCModel(dictionary: responseDictionary)
                    if let status = addOnRes.Status , status.capitalized == "Success"{
                        self.didReceiveOfferData?(addOnRes)
                    }
                }
            }
        }
    }
    
    func salaryRevisonVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            Task { @MainActor in
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
            }
        }
            return
        }

        MylettersApiServices().salaryRevisionAPICall{ status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = SalaryRevisonModel(dictionary: responseDictionary)
                    if let status = addOnRes.status , status.capitalized == "Success"{
                        self.didReceiveSalaryRevisionData?(addOnRes)
                    }else{
                        self.noDataRecieved?()
                    }
                }else{
                    self.noDataRecieved?()
                }
            }else{
                self.noDataRecieved?()
            }
        }
    }
}


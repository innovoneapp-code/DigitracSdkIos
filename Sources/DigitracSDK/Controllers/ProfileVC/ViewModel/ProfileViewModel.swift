//
//  ProfileViewModel.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import UIKit

class ProfileViewModel {
    
    var didInsertDataRecieved: (() -> Void)?
    var noInsertDataRecieved: (() -> Void)?
    var didRecivedProfileData: (() -> Void)?
    var didCreateDataRecieved: ((ProfileCreateModel) -> Void)?

    var didReceiveStateData: (([StateCategoryModel]) -> Void)?
    var didReceiveCityData: (([CityCategoryModel]) -> Void)?
    
    var didReceiveDeleteProfileData: ((GenraleMainModel) -> Void)?
    
    var didReceiveBirthData: ((BirthdayModel) -> Void)?
    
    init() {
    }
    
    func profileVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        ProfileApiServices().ViewProfileCall{ status, response in
            
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    self.didRecivedProfileData?()
                    
                    let dict = self.removeNullFromDict(dict: responseDictionary)
                    UserDefaults.standard.saveInDefault(value: dict, key: "Profile")
                }
            }
        }
    }
    
    
    func removeNullFromDict (dict : [String: Any]) -> [String: Any]
    {
        var dictTemp :[String:Any] = [:]

        for (key, value) in dict {

            let val : NSObject = value as! NSObject;
            if(val.isEqual(NSNull()))
            {
                dictTemp[key] = ""
            }
            else
            {
                dictTemp[key] = value
            }

        }

        return dictTemp
    }
    
    func ProfileUpdateVMAPI(_ param:[String:Any]){
        
        if !Reachability.isConnectedToNetwork() {
            if #available(iOS 13.0, *) {
                Task { @MainActor in
                    if let topController = UIApplication.topViewController(){
                        AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                    }
                }
            } else {
                // Fallback on earlier versions
            }
            return
        }
        
        ProfileApiServices().EditProfileApiCall(param) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    if let status = responseDictionary["status"] as? String, status  != "" && status.capitalized == "Success"{
                        if let msg = responseDictionary["Message"] as? String, msg != ""{
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                if let topController = UIApplication.topViewController(){
                                    AlertIndicator_Toast.sharedInstance.showToast(msg, vc: topController)
                                }
                            }
                        }
                        
                        self.didInsertDataRecieved?()
                    }else{
                        self.noInsertDataRecieved?()
                    }
                }else{
                    self.noInsertDataRecieved?()
                }
            }else{
                self.noInsertDataRecieved?()
            }
        }
    }
    
    func ProfileCreateVMAPI(_ param:[String:Any]){
        
        if !Reachability.isConnectedToNetwork() {
            if #available(iOS 13.0, *) {
                Task { @MainActor in
                    if let topController = UIApplication.topViewController(){
                        AlertIndicator_Toast.sharedInstance.showToast("No Internet Connection", vc: topController)
                    }
                }
            } else {
                // Fallback on earlier versions
            }
            return
        }
        
        ProfileApiServices().CreateProfileApiCall(param) { status, response in
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = ProfileCreateModel(dictionary: responseDictionary)
                    
                    if let status = addOnRes.Status, status  != "" && status.capitalized == "Success"{
                        if let msg = addOnRes.Message, msg != ""{
                            if #available(iOS 13.0, *) {
                                Task { @MainActor in
                                    if let topController = UIApplication.topViewController(){
                                        AlertIndicator_Toast.sharedInstance.showToast("Profile Created Successfully", vc: topController)
                                    }
                                }
                            } else {
                                // Fallback on earlier versions
                            }
                        }
                       
                        self.didCreateDataRecieved?(addOnRes)
                    }else{
                        self.noInsertDataRecieved?()
                    }
                }else{
                    self.noInsertDataRecieved?()
                }
            }else{
                self.noInsertDataRecieved?()
            }
        }
    }
    
    func GetStateVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        ProfileApiServices().GetStateAPICall{ status, response in
            
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = GenraleMainModel(dictionary: responseDictionary)
                    if let doc = addOnRes.StateList ,doc.count > 0{
                        self.didReceiveStateData?(doc)
                    }
                }
            }
        }
    }
    
    func GetCityVMAPI(_ StateId:String){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        ProfileApiServices().GetCityAPICall(StateId){ status, response in
            
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = GenraleMainModel(dictionary: responseDictionary)
                    if let doc = addOnRes.Citylist ,doc.count > 0{
                        self.didReceiveCityData?(doc)
                    }
                }
            }
        }
    }
    
    func ProfileDeleteVMAPI(_ reason:String){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        ProfileApiServices().deleteProfileAPICall(reason){ status, response in
            
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = GenraleMainModel(dictionary: responseDictionary)
                    self.didReceiveDeleteProfileData?(addOnRes)
                }
            }
        }
    }
    
    func birthdayVMAPI(){
        
        if !Reachability.isConnectedToNetwork() {
            return
        }
        
        ProfileApiServices().ViewBirthdateCall{ status, response in
            
            if status == true{
                
                if let responseDictionary = response as? [String: Any]{
                    print("Response==\(responseDictionary)")
                    let addOnRes = BirthdayModel(dictionary: responseDictionary)
                    self.didReceiveBirthData?(addOnRes)
                }
            }
        }
    }
}

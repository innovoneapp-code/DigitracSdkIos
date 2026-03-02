//
//  NetworkHttpClient.swift
//  Amass
//
//  Created by Hiren on 28/07/21.

import UIKit
import AFNetworking

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

class NetworkHttpClient: NSObject, @unchecked Sendable  {
    
    typealias SuccessBlock = (_ dataTask: Any?,_ response: Any?) -> Void
    typealias FailureBlock = (_ dataTask: Any?,_ error: Any?) -> Void
    
    static let sharedInstance = NetworkHttpClient()
    
    var urlPathSubstring: String = ""
    

    
    override init() {
        let appSettings: AppSettings = AppSettingsManager.sharedInstance.fetchSettings()
        urlPathSubstring = appSettings.URLPathSubstring
        super.init()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: BASE URL
    func baseUrl() -> String {
        let appSettings: AppSettings = AppSettingsManager.sharedInstance.appSettings

        if appSettings.NetworkMode == Constants.LiveEnviroment { // for live env
            return String.init(format: "%@", appSettings.ProductionURL)
        } else if appSettings.NetworkMode == Constants.StagingEnviroment { // for staging env
            return String.init(format: "%@", appSettings.StagingURL)
        } else { // for local env
            return String.init(format: "%@", appSettings.LocalURL)
        }
    }
    
    // MARK: API calls with
    
    func getAPICall(_ strURL : String, parameters : Dictionary<String, Any>?, headers : [String : String]?, success:@escaping SuccessBlock, failure:@escaping FailureBlock) {
        
        performAPICallWith(strURL, methodType: .get, parameters: parameters, headers: headers, success: success, failure: failure)
    }
    
    func postAPICall(_ strURL : String, parameters : Dictionary<String, Any>?, headers : [String : String]?, success:@escaping SuccessBlock, failure:@escaping FailureBlock) {
                
        performAPICallWith(strURL, methodType: .post, parameters: parameters, headers: headers, success: success, failure: failure)
    }
    
    func putAPICall(_ strURL : String, parameters : Dictionary<String, Any>?, headers : [String : String]?, success:@escaping SuccessBlock, failure:@escaping FailureBlock) {
        
        performAPICallWith(strURL, methodType: .put, parameters: parameters, headers: headers, success: success, failure: failure)
    }
    
    func deleteAPICall(_ strURL : String, parameters : Dictionary<String, Any>?, headers : [String : String]?, success:@escaping SuccessBlock, failure:@escaping FailureBlock) {
        
        performAPICallWith(strURL, methodType: .delete, parameters: parameters, headers: headers, success: success, failure: failure)
    }
    
    func performAPICallWith(_ strURL : String, methodType: HTTPMethod, parameters : Dictionary<String, Any>?, headers : [String : String]?, success:@escaping SuccessBlock, failure:@escaping FailureBlock){
        
        let afSessionManager = AFHTTPSessionManager()//(sessionConfiguration:urlConfigurator)
        
        let requestSerializer = AFJSONRequestSerializer()
        if (headers != nil){
            for (offset: _,element: (key: key,value: value)) in (headers?.enumerated())! {
                requestSerializer.setValue(value, forHTTPHeaderField: key)
            }
            afSessionManager.requestSerializer = requestSerializer;
        }
        let responseSerialization = AFJSONResponseSerializer()
        let contentTypes: Set<String> = ["text/html", "application/json"]
        responseSerialization.acceptableContentTypes = contentTypes
        
        var finalURL = ""
        if strURL.hasPrefix("api/PaySlip"){
            let appSettings: AppSettings = AppSettingsManager.sharedInstance.appSettings

            finalURL = appSettings.ProductionURL2 + strURL
        }
        else if strURL.hasPrefix("api/AttendanceRegularization"){
            let appSettings: AppSettings = AppSettingsManager.sharedInstance.appSettings

            finalURL = appSettings.ProductionURL3 + strURL
         
        }else if strURL.hasPrefix("api/SentOTPForAadhaarVerificationWithInnovID") || strURL.hasPrefix("api/VerifyOTPForAadhaarVerification") || strURL.hasPrefix("api/AdharVerificationByDigiLocker"){
            let appSettings: AppSettings = AppSettingsManager.sharedInstance.appSettings
            
            finalURL = appSettings.ProductionURL4 + strURL
        }else if strURL.hasPrefix(Constants.endPoint.GetRefyneUrl) || strURL.hasPrefix("api/IncomeTaxDeclaration") || strURL.hasPrefix("api/GetDigitracVersion")  || strURL.hasPrefix("api/GetCibilScore"){
            let appSettings: AppSettings = AppSettingsManager.sharedInstance.appSettings
            finalURL = appSettings.ProductionURL5 + strURL
        }else if strURL.hasPrefix("API/PanverificationDetails") || strURL.hasPrefix("API/BankAccountVerification"){
            let appSettings: AppSettings = AppSettingsManager.sharedInstance.appSettings

            finalURL = appSettings.ProductionURL6 + strURL
         
        }else if strURL.hasPrefix("IdCardView/GenerateIdCardByAPI"){
            let appSettings :AppSettings = AppSettingsManager.sharedInstance.appSettings
            finalURL = appSettings.ProductionURL7 + strURL
        }else{
            finalURL =  self.baseUrl() + strURL //"https://paperlessonboardinglive.innov.in/" + strURL
        }
        
        
        print("Reuest Param ==\(String(describing: parameters))")
        print("Base URL ==\(finalURL)")
        
        switch methodType {
        case .get:
            afSessionManager.get(finalURL, parameters: parameters, headers: headers, progress: nil, success: { (urlDataTask, urlResponse) in
                success(urlDataTask,urlResponse as Any)
            }, failure: { (urlDataTask, error) in
                failure(urlDataTask, error)
            })
        case .post:
            afSessionManager.post(finalURL, parameters: parameters, headers: headers, progress: nil, success: { (urlDataTask, urlResponse) in
                success(urlDataTask,urlResponse as Any)
            }, failure: { (urlDataTask, error) in
                failure(urlDataTask, error)
            })
        case .put:
            afSessionManager.put(finalURL, parameters: parameters, headers: headers, success: { (urlDataTask, urlResponse) in
                success(urlDataTask,urlResponse as Any)
            }, failure: { (urlDataTask, error) in
                failure(urlDataTask, error)
            })
        case .delete:
            afSessionManager.delete(finalURL, parameters: parameters, headers: headers, success: { (urlDataTask, urlResponse) in
                success(urlDataTask,urlResponse as Any)
            }, failure: { (urlDataTask, error) in
                failure(urlDataTask, error)
            })
            break
        }
    }
    
    
    func multipartPostAPICall(_ strURL: String, parameters: Dictionary<String, Any>?, headers : [String : String]?, data: Data, name: String, fileName: String, mimeType: String, progress: ProgressBlock?, success:@escaping SuccessBlock, failure:@escaping FailureBlock) -> Void {

        let finalURL = self.baseUrl() + strURL
        
        print("Base URL ==\(finalURL)")
        
        let afSessionManager = AFHTTPSessionManager()//(sessionConfiguration:urlConfigurator)
        
        let requestSerializer = AFJSONRequestSerializer()
        if (headers != nil){
            for (offset: _,element: (key: key,value: value)) in (headers?.enumerated())! {
                requestSerializer.setValue(value, forHTTPHeaderField: key)
            }
            afSessionManager.requestSerializer = requestSerializer;
        }
        let responseSerialization = AFJSONResponseSerializer()
        let contentTypes: Set<String> = ["text/html", "application/json"]
        responseSerialization.acceptableContentTypes = contentTypes
        
        afSessionManager.post(finalURL, parameters: parameters, headers: headers, constructingBodyWith: { (formData) in
            formData.appendPart(withFileData: data, name: name, fileName: fileName, mimeType: mimeType)
        }, progress: progress, success: { (urlDataTask, urlResponse) in
            success(urlDataTask, urlResponse as? [String : Any])
        }) { (urlDataTask, error) in
            failure(urlDataTask, error)
        }
    }
    
}

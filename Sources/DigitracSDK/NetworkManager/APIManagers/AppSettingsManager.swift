//
//  AppSettingsManager.swift
//  Amass
//
//  Created by Hiren on 28/07/21.

import UIKit

class AppSettingsManager: NSObject, @unchecked Sendable  {
    var appSettings: AppSettings
    
    static let sharedInstance = AppSettingsManager()
    
    override init() {
        appSettings = AppSettings()
        super.init()
    }
    
    func fetchSettings() -> AppSettings {
        // Find out the path of AppSettings.plist
        if let path: String = Bundle.module.path(forResource: "AppSettings", ofType: "plist") {
            // Load the file content and initialise the AppSettings obj
            if let dict = NSDictionary(contentsOfFile: path) as? [String : Any] {
                appSettings = AppSettings(dictionary: dict)
            }
        }
        return appSettings
    }
    
    /*
     let path = Bundle.main().pathForResource("DefaultSiteList", ofType: "plist")!
     let url = URL(fileURLWithPath: path)
     let data = try! Data(contentsOf: url)
     let plist = try! PropertyListSerialization.propertyList(from: data, options: .mutableContainers, format: nil)
     */
    
    
}

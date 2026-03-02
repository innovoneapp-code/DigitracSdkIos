//
//  ProgressHUD.swift
//  Amass
//
//  Created by Hiren on 04/08/21.
//

import UIKit
import MBProgressHUD

@MainActor
final class ProgressHUD: NSObject {
    
    static let sharedInstance = ProgressHUD()
    
    override init() {
        super.init()
    }
    
    
    /// To show activity indicator
    func showProgressHUD() {
        if let topController = UIApplication.topViewController(){
            let hud = MBProgressHUD.showAdded(to: topController.view, animated: true)
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                hud.mode = .indeterminate
                hud.bezelView.style = .solidColor
                hud.bezelView.backgroundColor = UIColor(hexString: color).withAlphaComponent(0.5)
                hud.contentColor = .white
            }
        }
       
    }
    
    
    /// To Hide activity indicator
    func hideProgressHUD() {
        if let topController = UIApplication.topViewController(){
            MBProgressHUD.hide(for: topController.view, animated: true)
        }
    }
    
    func showProgressHUD(_ withMsg:String){
        if let topController = UIApplication.topViewController(){
            let hud:MBProgressHUD = MBProgressHUD.showAdded(to: topController.view, animated: true)
            hud.label.text = withMsg
            hud.label.textAlignment = .center
            hud.label.textColor = .white
        }
    }

}

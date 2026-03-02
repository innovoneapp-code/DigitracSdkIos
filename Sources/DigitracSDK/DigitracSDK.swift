// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

public enum DigitracSDK {
        
    public static func moveToDigitracSDK(from viewController: UIViewController, data: [String: Any]) {
        saveLocallyData(data)
        if #available(iOS 13.0, *) {
            Task {
                @MainActor in
                let bundle = Bundle.module
                let vc = HomeViewController(nibName: "HomeViewController", bundle: bundle)
                //let vc = LocalMobileViewController(nibName: "LocalMobileViewController", bundle: bundle)
                vc.modalPresentationStyle = .fullScreen
                viewController.present(vc, animated: true)
            }
        } else {
            // Fallback on earlier versions
        }
    }
    
    public static func exitSDK(animated: Bool = true) {
        if #available(iOS 13.0, *) {
            Task { @MainActor in
                guard let topVC = UIApplication.topViewController() else { return }
                
                // If SDK is presented
                if topVC.presentingViewController != nil {
                    topVC.dismiss(animated: animated)
                    return
                }
                
                // If SDK is pushed
                if let nav = topVC.navigationController {
                    nav.popViewController(animated: animated)
                    return
                }
            }
        } else {
            // Fallback on earlier versions
        }
        }
    
    private static func saveLocallyData(_ data: [String: Any]) {
        if let innovId = data["InnovId"] as? String {
            UserDefaults.standard.set(innovId, forKey: "DigitracSDK_InnovId")
        }
        
        if let tokenId = data["TokenId"] as? String {
            UserDefaults.standard.set(tokenId, forKey: "DigitracSDK_TokenId")
        }
        
        if let primary = data["PrimaryColor"] as? String {
            UserDefaults.standard.set(primary, forKey: "DigitracSDK_PrimaryColor")
        }
        
        if let secondary = data["SecondaryColor"] as? String {
            UserDefaults.standard.set(secondary, forKey: "DigitracSDK_SecondaryColor")
        }
    }
    
    public static func getInnovId() -> String {
        return UserDefaults.standard.string(forKey: "DigitracSDK_InnovId") ?? ""
    }
    
    public static func getTokenId() -> String {
        return UserDefaults.standard.string(forKey: "DigitracSDK_TokenId") ?? ""
    }
    
}

//
//  AlertController.swift
//  DigiTrac
//
//  Created by suman on 02/01/25.
//

import UIKit 

@MainActor
class AlertController {
    
    static let shared = AlertController()
    
    private init() {}
    
    
    func alert(title: String, message: String, delayRequired: Bool = false, onOk: @escaping () -> Void) {
        if delayRequired {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: {
                guard let topController = UIApplication.topViewController() else {
                    return
                }
                
                let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
                
                let okAction = UIAlertAction(title: "OK", style: .default) { _ in
                    onOk()
                }
                
                alertController.addAction(okAction)
                
                topController.present(alertController, animated: true)
            })
        }else {
            DispatchQueue.main.async {
                guard let topController = UIApplication.topViewController() else {
                    return
                }
                
                let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
                
                let okAction = UIAlertAction(title: "OK", style: .default) { _ in
                    onOk()
                }
                
                alertController.addAction(okAction)
                
                topController.present(alertController, animated: true)
            }
        }
    }
}

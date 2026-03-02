//
//  Common.swift
//  DigiTrac
//
//  Created by suman on 25/11/24.
//

import UIKit
import CryptoSwift

@MainActor
class Common {
    
    static let shared = Common()
    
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


extension Common {
    //MARK: - Generate QR Code

    func generateQRCode(from string: String) -> UIImage? {
        
        let data = string.data(using: String.Encoding.ascii)
        if let filter = CIFilter(name: "CIQRCodeGenerator") {
            filter.setValue(data, forKey: "inputMessage")
            let transform = CGAffineTransform(scaleX: 3, y: 3)
            if let output = filter.outputImage?.transformed(by: transform) {
                return UIImage(ciImage: output)
            }
        }
        return nil
    }
    
    func encrypt(text: String) -> String {
        do {
            let aes128 = try AES(key: Constants.aesKey, iv: Constants.aesIv)
            let data = Data(text.utf8)
            let cipherBytes = try aes128.encrypt(data.bytes)
            return Data(cipherBytes).base64EncodedString()
        } catch {
            print("Encryption error: \(error)")
            return ""
        }
    }
}

extension UIViewController {
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
}

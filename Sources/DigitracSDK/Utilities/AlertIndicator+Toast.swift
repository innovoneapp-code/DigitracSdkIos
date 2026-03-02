//
//  AlertIndicator+Toast.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 09/02/26.
//

import UIKit
import Toast

@MainActor
class AlertIndicator_Toast: NSObject {

    var style = ToastStyle()
    static let sharedInstance = AlertIndicator_Toast()
    
    override init() {
        super.init()
        style.backgroundColor = .black
        style.messageColor = .white
        style.messageFont = UIFont(name: "PlusJakartaDisplay-Regular", size:18)!
    }
    
    func showToast(_ msg:String,vc:UIViewController) {
        // present the toast with the new style
        vc.view.makeToast(msg, duration: 5.0, position: .bottom, style: style)
    }
}

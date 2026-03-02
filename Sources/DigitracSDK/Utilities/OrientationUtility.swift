//
//  OrientationUtility.swift
//  DigiTrac
//
//  Created by suman on 02/01/25.
//

//import Foundation
//import UIKit
//
//enum OrientationType {
//    case portrait
//    case landscapeLeft
//}
//
//@MainActor
//class OrientationUtility {
//    
//    static let shared = OrientationUtility()
//    
//    func rotate(_ orientation: OrientationType, for viewController: UIViewController) {
//        
//        switch orientation {
//        case .portrait:
//            return rotatePortrait(for: viewController)
//        case .landscapeLeft:
//            return rotateToLandscapeLeft(for: viewController)
//        }
//    }
//    
//    func rotateToLandscapeLeft(for viewController: UIViewController) {
//            let appDel = UIApplication.shared.delegate as! AppDelegate
//            appDel.orientation = .landscape
//            
//            if #available(iOS 16.0, *) {
//                DispatchQueue.main.async {
//                    let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene
//                    viewController.setNeedsUpdateOfSupportedInterfaceOrientations()
//                    if let navigationController = UIApplication.shared.keyWindow?.rootViewController as? UINavigationController {
//                                        navigationController.setNeedsUpdateOfSupportedInterfaceOrientations()
//                                    }
//                    windowScene?.requestGeometryUpdate(.iOS(interfaceOrientations: .landscape)) { error in
//                        print(error)
//                        print(windowScene?.effectiveGeometry ?? "")
//                    }
//                }
//            }else{
//                UIDevice.current.setValue(UIInterfaceOrientation.landscapeLeft.rawValue, forKey: "orientation")
//            }
//        }
//        
//    func rotatePortrait(for viewController: UIViewController) {
//            let appDel = UIApplication.shared.delegate as! AppDelegate
//            appDel.orientation = .portrait
//            
//            if #available(iOS 16.0, *) {
//                DispatchQueue.main.async {
//                    let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene
//                    viewController.setNeedsUpdateOfSupportedInterfaceOrientations()
//                    if let navigationController = UIApplication.shared.keyWindow?.rootViewController as? UINavigationController {
//                                        navigationController.setNeedsUpdateOfSupportedInterfaceOrientations()
//                                    }
//                    windowScene?.requestGeometryUpdate(.iOS(interfaceOrientations: .landscape)) { error in
//                        print(error)
//                        print(windowScene?.effectiveGeometry ?? "")
//                    }
//                }
//            }else{
//                UIDevice.current.setValue(UIInterfaceOrientation.portrait.rawValue, forKey: "orientation")
//            }
//        }
//
//    
//}

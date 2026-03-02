//
//  ScrollViewKeyboardExtension.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 09/02/26.
//

//import UIKit
//
//protocol ScrollViewKeyboardDelegate: AnyObject {
//    var scrollView: UIScrollView? { get set }
//
//    func registerKeyboardNotifications()
//    func unregisterKeyboardNotifications()
//}
//
//extension ScrollViewKeyboardDelegate where Self: UIViewController {
//    func registerKeyboardNotifications() {
//        NotificationCenter.default.addObserver(
//            forName: UIResponder.keyboardWillChangeFrameNotification,
//            object: nil,
//            queue: nil) { [weak self] notification in
//                self?.keyboardWillBeShown(notification)
//        }
//
//        NotificationCenter.default.addObserver(
//            forName: UIResponder.keyboardWillHideNotification,
//            object: nil,
//            queue: nil) { [weak self] notification in
//                self?.keyboardWillBeHidden(notification)
//        }
//    }
//
//    func unregisterKeyboardNotifications() {
//        NotificationCenter.default.removeObserver(
//            self,
//            name: UIResponder.keyboardWillChangeFrameNotification,
//            object: nil
//        )
//        NotificationCenter.default.removeObserver(
//            self,
//            name: UIResponder.keyboardWillHideNotification,
//            object: nil
//        )
//    }
//
//    func keyboardWillBeShown(_ notification: Notification) {
//        let info = notification.userInfo
//        let key = (info?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)
//        let aKeyboardSize = key?.cgRectValue
//
//        guard let keyboardSize = aKeyboardSize,
//            let scrollView = self.scrollView else {
//                return
//        }
//
//        let bottomInset = keyboardSize.height + 40
//        scrollView.contentInset.bottom = bottomInset
//        scrollView.scrollIndicatorInsets.bottom = bottomInset
//        if let activeField = self.view.firstResponder {
//            let yPosition = activeField.frame.origin.y - bottomInset
//            if yPosition > 0 {
//                let scrollPoint = CGPoint(x: 0, y: yPosition)
//                DispatchQueue.main.async {[weak self] in
//                        // main thread
//                    self?.scrollView?.setContentOffset(scrollPoint, animated: true)
//                }
//            }
//        }
//    }
//
//    func keyboardWillBeHidden(_ notification: Notification) {
//        self.scrollView?.contentInset = .zero
//        self.scrollView?.scrollIndicatorInsets = .zero
//    }
//}
//
//extension UIView {
//    var firstResponder: UIView? {
//        guard !isFirstResponder else { return self }
//        return subviews.first(where: {$0.firstResponder != nil })
//    }
//}

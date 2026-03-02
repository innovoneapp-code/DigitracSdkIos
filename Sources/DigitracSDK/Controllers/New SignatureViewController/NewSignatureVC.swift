//
//  NewSignatureVC.swift
//  DigiTrac
//
//  Created by suman on 02/01/25.
//

import UIKit
//import SwiftSignatureView

@MainActor
protocol SignatureViewDelegate: AnyObject {
    func signatureUpload(_ ImageStr:String)
}

class NewSignatureVC: UIViewController {
    
    @IBOutlet weak var signatureView: SignatureView!
    @IBOutlet weak var termsAndConditionImage: UIImageView!
    
    
    weak var delegate: SignatureViewDelegate?
    
    private var termsAndConditionToggle = false
    private var base64EncodeString = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //OrientationUtility.shared.rotateToLandscapeLeft(for: self)
        viewsShadowBorder()
        //UIApplication.shared.windows.filter {$0.isKeyWindow}.first?.viewWithTag(3848245)?.removeFromSuperview()
        
       }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        //OrientationUtility.shared.rotatePortrait(for: self)
    }
    
    func viewsShadowBorder()
    {
             signatureView.layer.cornerRadius = 2.0  // Optional: if you want rounded corners
             // Set shadow
             signatureView.layer.shadowColor = UIColor.black.cgColor
             signatureView.layer.shadowOffset = CGSize(width: 2, height: 2)
             signatureView.layer.shadowOpacity = 0.4
             signatureView.layer.shadowRadius = 4.0
             
             // If you need to add a shadow path (optional for performance improvement)
             signatureView.layer.masksToBounds = false
          //   signatureView.layer.shadowPath = UIBezierPath(rect: signatureView.bounds).cgPath
     
    }
    
    private func uploadDoc()
    {
        if let delegate = delegate {
            delegate.signatureUpload(self.base64EncodeString)
            self.dismissVC()
        }else{
            print("Image not uploaded....")
        }
    }
    
    @IBAction func saveSignature()
    {
        guard let signatureImage = signatureView.getSignatureImage() else {
            AlertController.shared.alert(title: "Alert!!", message: "Signature is Mandotary", onOk: {})
            return
        }
        base64EncodeString = convertImageToBase64String(img: signatureImage)
        
        if !termsAndConditionToggle{
            print("Please accept terms and condition.....")
            AlertController.shared.alert(title: "Alert!!", message: "Please Check Terms and Condition", onOk: {})
        }else{
            if base64EncodeString.isEmpty{
                print("Image Not Converted to Base64.....")
                return }
            uploadDoc()
        }
        
        /// UIImageWriteToSavedPhotosAlbum(signatureImage, self, #selector(image(_:didFinishSavingWithError:contextInfo:)), nil)
    }
    
    @IBAction func clearSignature()
    {signatureView.clear()}
    
    @IBAction func termsAndConditionBtnAction(_ sender: Any) {
        termsAndConditionToggle.toggle()
        if termsAndConditionToggle
        {termsAndConditionImage.image = UIImage(systemName: "checkmark.square")}
        else{termsAndConditionImage.image = UIImage(systemName: "square")}
    }
    
    
    @IBAction func dismissVC()
    {
        navigationController?.popViewController(animated: true)
    }
    
    private func convertImageToBase64String (img: UIImage) -> String {
        return img.jpegData(compressionQuality: 0.2)?.base64EncodedString(options: .lineLength64Characters) ?? ""
    }
}

//FIXME: - EXTRA Functionality - Not Used -
extension NewSignatureVC {
    
    ///save image in mobile gallery
    @objc private func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeMutableRawPointer){
        if let error = error {
            print("Error saving image: \(error)")
        }else{
            print("Image saved successfully")
        }
    }
}


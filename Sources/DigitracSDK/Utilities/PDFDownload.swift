//
//  PDFDownload.swift
//  DigiTrac
//
//  Created by Hiren on 24/12/21.
//

import UIKit

@MainActor
class PDFDownload: NSObject{
    
//    struct SharedInstance {
//        static let instance = PDFDownload()
//    }
//
//    class var shared: PDFDownload {
//        return SharedInstance.instance
//    }
    
    static let shared = PDFDownload()
    
    private override init() {
        super.init()
    }
    
    
//    func savePdf(base64String:String, fileName:String) throws {
//        DispatchQueue.main.async {
//            let url = URL(string: base64String)
//            let pdfData = try? Data.init(contentsOf: url!)
//            let resourceDocPath = (FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)).last! as URL
//            let actualPath = resourceDocPath.appendingPathComponent(fileName)
//            do {
//                try pdfData?.write(to: actualPath, options: .atomic)
//                print("pdf successfully saved!")
//                self.loadPDFAndShare(fileName: fileName)
//            } catch {
//                print("Pdf could not be saved")
//            }
//        }
//    }
//
//    func loadPDFAndShare(fileName:String){
//        do {
//            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
//            let pdfDocURL = documentsURL.appendingPathComponent("\(fileName)")
//
//            if let document = NSData(contentsOf: pdfDocURL){
//                if let topController = UIApplication.topViewController(){
//                    let activityViewController: UIActivityViewController = UIActivityViewController(activityItems: [document], applicationActivities: nil)
//                    activityViewController.popoverPresentationController?.sourceView = topController.view
//                    topController.present(activityViewController, animated: true, completion: nil)
//                }
//                print("document was found")
//            }else{
//                print("document not valid")
//                guard let topController = UIApplication.topViewController() else {return}
//
//                AlertIndicator_Toast.sharedInstance.showToast("document not valid", vc: topController.self)
//            }
//        } catch  {
//            print("document was not found")
//        }
//    }
    
    func savePdf(base64String:String, fileName:String) throws {
        let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
        let pdfDocURL = documentsURL.appendingPathComponent("DigiTrac\(fileName).pdf")
        
        if let pdfData = Data(base64Encoded: base64String, options: .ignoreUnknownCharacters){
            try pdfData.write(to: pdfDocURL)
        }
       
    }

    func loadPDFAndShare(fileName:String){
        do {
            let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            let pdfDocURL = documentsURL.appendingPathComponent("DigiTrac\(fileName).pdf")

           
            if let topController = UIApplication.topViewController(), let document = NSData(contentsOf: pdfDocURL){
                
//                var isPDF:Bool = false
//                if document.length >= 1024 //only check if bigger
//                {
//                    var pdfBytes = [UInt8]()
//                    pdfBytes = [ 0x25, 0x50, 0x44, 0x46]
//                    let pdfHeader = NSData(bytes: pdfBytes, length: 4)
//                    let foundRange = document.range(of: pdfHeader as Data, options: [], in: NSMakeRange(0, 1024))
//                    if foundRange.length > 0
//                    {
//                        isPDF = true
//                    }
//                }
//
//                if isPDF{
                    let activityViewController: UIActivityViewController = UIActivityViewController(activityItems: [document], applicationActivities: nil)
                    activityViewController.popoverPresentationController?.sourceView = topController.view
                    topController.present(activityViewController, animated: true, completion: nil)
//                }else{
//                    guard let topController = UIApplication.topViewController() else {return}
//    
//                    AlertIndicator_Toast.sharedInstance.showToast("document not valid", vc: topController.self)
//                }
            }
            print("document was found")
        } catch  {
            print("document was not found")
        }
    }
}



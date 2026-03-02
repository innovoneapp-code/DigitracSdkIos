//
//  WebViewController.swift
//  Amass
//
//  Created by Hiren on 30/09/21.
//

import UIKit
import WebKit
//import PopItUp


class WebViewController: UIViewController {
    
    @IBOutlet weak var ivData: UIImageView!
    @IBOutlet weak var downloadBtn: UIButton!{
        didSet{
            downloadBtn.isHidden = true
        }
    }
    @IBOutlet weak var webView: WKWebView!
    var containUrl:String = ""
    var headerName:String = ""
    var extn:String = ""
    var refyneSelected = false
    var subHeaderName:String = ""
    var ClientPolicyData:ClientPolicyDataModel?
    @IBOutlet weak var acceptButton: UIButton!{
        didSet{
            acceptButton.isHidden = true
        }
    }
    @IBOutlet weak var cc_acceptButtonBottom: NSLayoutConstraint!{
        didSet{
            cc_acceptButtonBottom.constant = 0
        }
    }//15
    @IBOutlet weak var cc_acceptButtonHeight: NSLayoutConstraint!{
        didSet{
            cc_acceptButtonHeight.constant = 0
        }
    }//50
    private var viewModelClientPolicy: ClientPolicyViewModel!
    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var headerViewBg: UIView!
    private var viewModel: HomeViewModel!
    
    var documentController: UIDocumentInteractionController?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel = HomeViewModel()
        viewModelClientPolicy = ClientPolicyViewModel()
        setHeaderColor()
        setupViewModel()
        
        if let _model = ClientPolicyData{
            if let acknowledgementOn = _model.AcknowledgementStatus, acknowledgementOn != "Yes"{
                cc_acceptButtonHeight.constant = 50
                cc_acceptButtonBottom.constant = 15
                acceptButton.isHidden = false
            }
        }
        
        if refyneSelected {
            viewModel.didRecieveRefyneLink = { [weak self] response in
                self?.setUpCameraOption()
                let url = URL(string: response.URL)!
                self?.webView.configuration.ignoresViewportScaleLimits = true
                self?.webView.configuration.suppressesIncrementalRendering = true
                self?.webView.configuration.allowsInlineMediaPlayback = true
                self?.webView.configuration.allowsAirPlayForMediaPlayback = false
                self?.webView.configuration.allowsPictureInPictureMediaPlayback = true
                self?.webView.configuration.mediaTypesRequiringUserActionForPlayback = .all
                self?.webView.configuration.requiresUserActionForMediaPlayback = true
                
                self?.webView.load(URLRequest(url: url))
            }
           // viewModel.getRefyneURL()
        } else {

            var urlString = containUrl.replace(string: "\\", replacement: "/")
            urlString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? urlString
            if urlString.isValidHttpsUrl ||  urlString.isValidHttpUrl{
                guard let url = URL(string: urlString ) else { return }
                webView.load(URLRequest(url: url))
            }else{
                if let decodeData = Data(base64Encoded: containUrl, options: .ignoreUnknownCharacters) {
                    if headerName == "Notification" || headerName == "KYC" || headerName == "Signature" || headerName == "Document details" || headerName == "View Bill"{
                        //                    webView.load(decodeData, mimeType: "image/jpg", characterEncodingName: "utf-8", baseURL: URL(fileURLWithPath: ""))
                        if extn == ".pdf"{
                            webView.load(decodeData, mimeType: "application/pdf", characterEncodingName: "utf-8", baseURL: URL(fileURLWithPath: ""))
                            
                        }else{
                            ivData.image = UIImage(data: decodeData)
                            ivData.isHidden = false
                        }
                        
                    } else if headerName == "Policy"{
                        var urlString = containUrl.replace(string: "\\", replacement: "/")
                        urlString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? urlString
                        
                        if urlString.isValidHttpsUrl ||  urlString.isValidHttpUrl{
                            guard let url = URL(string: urlString ) else { return }
                            webView.load(URLRequest(url: url))
                        }else{
                            guard let topController = UIApplication.topViewController() else {return}
                            
                            AlertIndicator_Toast.sharedInstance.showToast("document not valid", vc: topController.self)
                        }
                    }
                    else{
                        webView.load(decodeData, mimeType: "application/pdf", characterEncodingName: "utf-8", baseURL: URL(fileURLWithPath: ""))
                    }
                    
                }else{
                    if headerName == "View Policy"{
                        if let myURL = URL(string:containUrl) {
                            if let data = try? Data(contentsOf: myURL) {
                                webView.load(data, mimeType: "application/pdf", characterEncodingName: "", baseURL: myURL)
                            }
                        }
                        
                    }else{
                        var urlString = containUrl.replace(string: "\\", replacement: "/")
//                        if headerName == "Policy"{
                            urlString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? urlString
//                        }
                       
                        if urlString.isValidHttpsUrl ||  urlString.isValidHttpUrl{
                            guard let url = URL(string: urlString ) else { return }
                            webView.load(URLRequest(url: url))
                        }else{
                            guard let topController = UIApplication.topViewController() else {return}
                            
                            AlertIndicator_Toast.sharedInstance.showToast("document not valid", vc: topController.self)
                        }
                    }
                }
            }
        }
        
        
        //        if headerName == "ESIC card" || headerName == "ESIC Medical card" || headerName == "Medical card" || headerName == "Pay Slip" || headerName == "Policy" || headerName == "Training" || headerName == "My Letters" || headerName == "Form 16" || headerName == "View Bill"{
        downloadBtn.isHidden = false
        //        }
        
        webView.uiDelegate = self
        webView.navigationDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        headerLabel.text = headerName
        if headerName == "KYC" || headerName == "Document details"{
            headerLabel.text = subHeaderName
        }else if refyneSelected{
            headerLabel.text = "Instance Salary"
            downloadBtn.isHidden = true
        }else if headerName == "Policy"{
            downloadBtn.isHidden = true
        }else if headerName == "Induction"{
            headerLabel.text = ""
            downloadBtn.isHidden = true
        }else if headerName == "DigiTrac"{
            downloadBtn.isHidden = true
        }else if headerName == "Onboarding Steps" {
            downloadBtn.isHidden = true
        }
        // Do any additional setup after loading the view.
    }
    
    private func setHeaderColor() {
        if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
            headerViewBg.backgroundColor = UIColor(hexString: color)
        }
    }
    
    func setUpCameraOption() {
        if let userScriptURL = Bundle.main.url(forResource: "camera", withExtension: "js") {
            let userScriptCode = try! String(contentsOf: userScriptURL)
            let userScript = WKUserScript(source: userScriptCode, injectionTime: .atDocumentStart, forMainFrameOnly: false)
            let webConfiguration = WKWebViewConfiguration()
            webConfiguration.userContentController.addUserScript(userScript)
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.setUpTitleBar()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)
        
    }
    
    private func setupViewModel() {
        viewModelClientPolicy.didReceiveClientPolicyAcknowledge = {[weak self] in
            guard let strongSelf = self else {return}
            strongSelf.cc_acceptButtonHeight.constant = 0
            strongSelf.cc_acceptButtonBottom.constant = 0
            strongSelf.acceptButton.isHidden = true
        }
    }
    
    private func setUpTitleBar(){
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    
    @IBAction func backButtonAction(_ sender: Any) {
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.hideProgressHUD()
        }
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true)
    }
    
    @IBAction func downloadBtnAction(_ sender: Any) {
       // DispatchQueue.global(qos: .background).async { [weak self] in
        if #available(iOS 13.0, *) {
            Task {
                //guard let self = self else { return }
                do {
                    var urlString = self.containUrl.replace(string: "\\", replacement: "/")
                    urlString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? urlString
                    
                    if urlString.isValidHttpsUrl || urlString.isValidHttpUrl{
                       // DispatchQueue.main.async{
                            ProgressHUD.sharedInstance.showProgressHUD()
                       // }
                        if let url = URL(string: urlString) {
                           // let data = try Data(contentsOf: url)
                            let data = try await Task.detached(priority: .background) {
                                try Data(contentsOf: url)
                            }.value
                            try PDFDownload.shared.savePdf(base64String: data.base64EncodedString(), fileName: self.headerName.removeWhitespace())
                        }
                       // DispatchQueue.main.async { [weak self] in
                           // guard let self = self else { return }
                            ProgressHUD.sharedInstance.hideProgressHUD()
                            PDFDownload.shared.loadPDFAndShare(fileName: self.headerName.removeWhitespace())
                        //}
                    }else{
                        try PDFDownload.shared.savePdf(base64String: self.containUrl, fileName: self.headerName.removeWhitespace())
                        
//                        DispatchQueue.main.async { [weak self] in
//                            guard let self = self else { return }
                            ProgressHUD.sharedInstance.hideProgressHUD()
                            PDFDownload.shared.loadPDFAndShare(fileName: self.headerName.removeWhitespace())
                       // }
                    }
                } catch  {
                    print("Failed download pdf")
                }
            }
        } else {
            // Fallback on earlier versions
        }
        
    }
    @IBAction func acceptButtonAction(_ sender: Any) {
        guard let _model = ClientPolicyData else {return}
        guard let topController = UIApplication.topViewController() else {return}
//        let vc = AcknowledgePOPViewController()
//        vc.clientId = "\(_model.ClientPolicyID ?? 0)"
//        topController.presentPopup(vc,
//                     animated: true,
//                     backgroundStyle: .blur(.dark), // present the popup with a blur effect has background
//                     constraints: [.leading(20), .trailing(20)], // fix leading edge and the width
//                     transitioning: .slide(.bottom), // the popup come and goes from the left side of the screen
//                     autoDismiss: false, // when touching outside the popup bound it is not dismissed
//                     completion: nil)
//        
//        vc.delegate = self
    }
    
}

//extension WebViewController:AcknowledgePOPDelegate{
//    func confirm(_ clientId: String) {
//        viewModelClientPolicy.ClientPolicyAcknowledgementVMAPI(clientId)
//    }
//}

extension WebViewController:WKNavigationDelegate{
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        print(error.localizedDescription)
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.hideProgressHUD()
        }
    }
    
    
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        print("Strat to load")
        if headerName != ""{
            DispatchQueue.main.async{
                ProgressHUD.sharedInstance.showProgressHUD()
            }
        }
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("finish to load")
        DispatchQueue.main.async{
            ProgressHUD.sharedInstance.hideProgressHUD()
        }
    }
    
    
}
extension WebViewController:WKUIDelegate{
    
}


extension WebViewController {

    func webView(_ webView: WKWebView,
                 decidePolicyFor navigationResponse: WKNavigationResponse,
                 decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {

        guard let response = navigationResponse.response as? HTTPURLResponse,
              let url = response.url else {
            decisionHandler(.allow)
            return
        }

        let mimeType = response.mimeType ?? ""

        // 👉 PDF or Image detect
        if mimeType == "application/pdf" || mimeType.contains("image") {

            decisionHandler(.cancel)
            self.downloadFileFromURL(url)
            return
        }

        decisionHandler(.allow)
    }
    
    func downloadFileFromURL(_ url: URL) {

        ProgressHUD.sharedInstance.showProgressHUD()

        let task = URLSession.shared.downloadTask(with: url) { tempURL, response, error in

            DispatchQueue.main.async {
                ProgressHUD.sharedInstance.hideProgressHUD()
            }

            guard let tempURL = tempURL,
                  let response = response else { return }

            do {
                let fileManager = FileManager.default
                let documentsURL = fileManager.urls(for: .documentDirectory,
                                                     in: .userDomainMask).first!

                var fileName = url.lastPathComponent

                // 🔥 FIX: Add extension if missing
                if !fileName.contains(".") {
                    let mimeType = response.mimeType ?? ""

                    if mimeType == "application/pdf" {
                        fileName += ".pdf"
                    } else if mimeType.contains("image") {
                        fileName += ".jpg"
                    }
                }

                let destinationURL = documentsURL.appendingPathComponent(fileName)

                if fileManager.fileExists(atPath: destinationURL.path) {
                    try fileManager.removeItem(at: destinationURL)
                }

                try fileManager.moveItem(at: tempURL, to: destinationURL)

                DispatchQueue.main.async {
                    self.showDownloadAlert(fileURL: destinationURL)
                }

            } catch {
                print("Download error:", error.localizedDescription)
            }
        }

        task.resume()
    }


    func showDownloadAlert(fileURL: URL) {

        ProgressHUD.sharedInstance.hideProgressHUD()
        
        let alert = UIAlertController(
            title: "Download Complete",
            message: "File saved successfully",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Open", style: .default) { _ in
            self.documentController = UIDocumentInteractionController(url: fileURL)
                self.documentController?.delegate = self
                self.documentController?.presentPreview(animated: true)
        })

        alert.addAction(UIAlertAction(title: "Share", style: .default) { _ in
            let activityVC = UIActivityViewController(activityItems: [fileURL],
                                                      applicationActivities: nil)
            self.present(activityVC, animated: true)
        })

        alert.addAction(UIAlertAction(title: "OK", style: .cancel))

        present(alert, animated: true)
    }

}
extension WebViewController: UIDocumentInteractionControllerDelegate {

    func documentInteractionControllerViewControllerForPreview(
        _ controller: UIDocumentInteractionController
    ) -> UIViewController {
        return self
    }
}

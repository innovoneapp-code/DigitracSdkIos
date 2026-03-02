//
//  MyLettersDetailViewController.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import UIKit
import SafariServices
//import AYPopupPickerView


class MyLettersDetailViewController: UIViewController {
    
    @IBOutlet weak var noInternetView: NoInternetView!{
        didSet{
            noInternetView.isHidden = true
            noInternetView.delegate = self
        }
    }
    @IBOutlet weak var mainTableView: UITableView!{
        didSet{
            mainTableView.delegate = self
            mainTableView.dataSource = self
            mainTableView.register(MyLettersTableViewCell.nib, forCellReuseIdentifier:MyLettersTableViewCell.reuseIdentifier)
        }
    }
    
    @IBOutlet weak var yearTextFiled: CustomeTextFiledView!{
        didSet{
            yearTextFiled.CustomeTextFiled.delegate = self
            yearTextFiled.image = UIImage(named: "downArrow", in: Bundle.module, compatibleWith: nil)
        }
    }
    
    @IBOutlet weak var FormView: UIView!{
        didSet{
            FormView.isHidden = true
        }
    }
    
    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var headerViewBg: UIView!
    var headerName: String = ""
    
    private var viewModel: MylettersViewModel!
    var candidateList:MylettersModel?
    var offerList:MylettersOfferModel?
    var oterList:lettersOthetModel?
    
    var category = [yearCategoryDataModel]()
    var categoryId:String = "0"
    var itemsTitle = [String]()
    
    let singleComponetPopupPickerView = SingleComponentPickerPopup()
    var acceptRejectParam:[String:Any] = [:]
    weak var offerPopDelegate: OfferAcceptPopupDelegate?
    var isFromOfferPop: Bool = false
    private var homeAPICallNeeded: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        headerLabel.text = headerName
        
        viewModel = MylettersViewModel()
        setHeaderColor()
        setupViewModel()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)
        
        // Do any additional setup after loading the view.
    }
    
    override func didRotate(from fromInterfaceOrientation: UIInterfaceOrientation) {
        UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)
    }
    
    private func setHeaderColor() {
        if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
            headerViewBg.backgroundColor = UIColor(hexString: color)
        }
    }
    
    private func setupViewModel() {
        
        if !Reachability.isConnectedToNetwork() {
            self.noInternetView.isHidden = false
            //self.noInternetView.setViewData(.noInternet)
            return
        }
        
        self.noInternetView.isHidden = true
        if headerName == "Candidate LOI"{
            viewModel.CandidateVMAPI()
        }else if headerName == "Offer Letter"{
            viewModel.OfferLetterVMAPI()
        }else if headerName == "Form 16"{
            viewModel.GetYearListVMAPI()
            FormView.isHidden = false
        }else{
            viewModel.OtherLetterVMAPI()
        }
        
        
        viewModel.didReceiveCandidateListData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            DispatchQueue.main.async {
                strongSelf.candidateList = data
                if strongSelf.candidateList?.LstLoi?.count ?? 0 > 0 {
                    strongSelf.mainTableView.reloadData()
                }else{
                    strongSelf.noInternetView.isHidden = false
                    strongSelf.noInternetView.setViewData(.noData)
                }
            }
            
        }
        
        viewModel.didReceiveOfferListData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            DispatchQueue.main.async {
                strongSelf.offerList = data
                if strongSelf.offerList?.Offers?.count ?? 0 > 0 {
                    strongSelf.mainTableView.reloadData()
                }else{
                    strongSelf.noInternetView.isHidden = false
                    strongSelf.noInternetView.setViewData(.noData)
                }
            }
        }
        
        viewModel.didReceiveOtherListData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            DispatchQueue.main.async {
                strongSelf.oterList = data
                if strongSelf.oterList?.Others?.count ?? 0 > 0 {
                    strongSelf.mainTableView.reloadData()
                }else{
                    strongSelf.noInternetView.isHidden = false
                    strongSelf.noInternetView.setViewData(.noData)
                }
            }
        }
        
        viewModel.noDataRecieved = {[weak self] in
            guard let strongSelf = self else {return}
            strongSelf.noInternetView.isHidden = false
            strongSelf.noInternetView.setViewData(.noData)
        }
        
        
        viewModel.noViewLOIDataRecieved = {[weak self] in
            guard self != nil else {return}
            guard let topController = UIApplication.topViewController() else {return}
            
            AlertIndicator_Toast.sharedInstance.showToast("No data found.", vc: topController)
        }
        
        viewModel.didReceiveViewLOIData = {[weak self] data in
            guard self != nil else {return}
            
            DispatchQueue.main.async {
                guard let imageUrl = data.LOIImage else {
                    if let topController = UIApplication.topViewController(){
                        AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController)
                    }
                    return
                }
                
                let vc = WebViewController()
                
                vc.containUrl = imageUrl
                vc.headerName = "My Letters"
                
                guard let topController = UIApplication.topViewController() else {return}
                
                topController.navigationController?.pushViewController(vc, animated: true)
            }
        }
        
        viewModel.didReceiveViewOfferData = {[weak self] data in
            guard self != nil else {return}
            
            DispatchQueue.main.async {
                guard let imageUrl = data.OfferLetterImage else {
                    if let topController = UIApplication.topViewController(){
                        AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController)
                    }
                    return
                }
                
                let vc = WebViewController()
                
                vc.containUrl = imageUrl
                vc.headerName = "My Letters"
                
                guard let topController = UIApplication.topViewController() else {return}
                
                topController.navigationController?.pushViewController(vc, animated: true)
            }
        }
        
        viewModel.didReceiveYearCategoryData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            DispatchQueue.main.async {
                strongSelf.category = data
                strongSelf.itemsTitle = strongSelf.category.map { $0.FinancialYearName ?? ""}
                print(strongSelf.itemsTitle)
                strongSelf.yearTextFiled.CustomeTextFiled.text = strongSelf.itemsTitle[0]
                strongSelf.yearTextFiled.deSelectedTextFiled(strongSelf.itemsTitle[0])
                strongSelf.categoryId = "\(strongSelf.category[0].FinancialYearID ?? 0)"
            }
        }
        
        viewModel.didReceiveForm16Data = {[weak self] data in
            guard self != nil else {return}
            guard let topController = UIApplication.topViewController() else {return}
            
            guard let imageUrl = data.ImageArr else{
                AlertIndicator_Toast.sharedInstance.showToast(data.Message ?? "", vc: topController)
                return
            }
            
            let vc = WebViewController()
            
            vc.containUrl = imageUrl
            vc.headerName = "Form 16"
            
            guard let topController = UIApplication.topViewController() else {return}
            
            topController.navigationController?.pushViewController(vc, animated: true)
            
        }
        
        viewModel.didReceiveOfferData = {[weak self] data in
            guard let strongSelf = self else {return}
            guard let topController = UIApplication.topViewController() else {return}
            if let msg = data.Message {
                AlertIndicator_Toast.sharedInstance.showToast(msg, vc: topController)
            }
            strongSelf.homeAPICallNeeded = true
            strongSelf.viewModel.OtherLetterVMAPI()
            strongSelf.viewModel.OfferLetterVMAPI()
        }
        
    }
    
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}

// MARK: - UIButton Action
extension MyLettersDetailViewController{
    
    @IBAction func backButtonAction(_ sender: Any) {
        if isFromOfferPop {
            //self.navigationController?.popViewController(animated: true)
            self.dismiss(animated: true)
            offerPopDelegate?.isOfferAccepted(isAccepted: homeAPICallNeeded)
        }else {
            self.dismiss(animated: true)
           // self.navigationController?.popViewController(animated: true)
        }
    }
    
    @IBAction func downloadButtonAction(_ sender: Any) {
        viewModel.GetForm16(categoryId)
    }
    
    
    @objc private func categoryPopVC() {
        if self.itemsTitle.count == 0{
            return
        }
        
        
        yearTextFiled.errorText = ""
        yearTextFiled.selectedTextFiled()
        singleComponetPopupPickerView.cancelButton.addTarget(self, action: #selector(dismissButton), for: .touchUpInside)
        singleComponetPopupPickerView.pickerView.setValue(UIColor.black, forKeyPath: "textColor")
        
        singleComponetPopupPickerView.display(itemTitles: itemsTitle, doneHandler: {
            let selectedIndex = self.singleComponetPopupPickerView.pickerView.selectedRow(inComponent: 0)
            print("\(self.itemsTitle[selectedIndex])")
            self.yearTextFiled.CustomeTextFiled.text = "\(self.itemsTitle[selectedIndex])"
            self.yearTextFiled.deSelectedTextFiled(self.itemsTitle[selectedIndex])
            
            let list3  =  self.category.filter{ ($0.FinancialYearName?.contains(self.itemsTitle[selectedIndex]))! }
            
            print("\(list3)")
            self.categoryId = "\(list3[0].FinancialYearName ?? "")"
        })
    }
    
    @objc private func dismissButton() {
        print("dismiss")
        self.yearTextFiled.deSelectedTextFiled(yearTextFiled.CustomeTextFiled.text ?? "")
    }
}

extension MyLettersDetailViewController:UITableViewDelegate,UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if headerName == "Candidate LOI"{
            return candidateList?.LstLoi?.count ?? 0
        }else if headerName == "Offer Letter"{
            return offerList?.Offers?.count ?? 0
        }else if headerName == "Other Letter"{
            return oterList?.Others?.count ?? 0
        }else{
            return 0
        }
        
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Swift 4.2 onwards
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MyLettersTableViewCell.reuseIdentifier) as! MyLettersTableViewCell
        cell.delegate = self
        if headerName == "Candidate LOI"{
            if let data = candidateList {
                if let dataArray = data.LstLoi, dataArray.count > 0{
                    cell.loadCell(dataArray[indexPath.row], mainModel:data)
                }
            }
        }else if headerName == "Offer Letter"{
            if let dataArray = offerList?.Offers, dataArray.count > 0{
                cell.loadCellOffer(dataArray[indexPath.row])
            }
        }else{
            if let dataArray = oterList?.Others, dataArray.count > 0{
                cell.loadOtherCell(dataArray[indexPath.row])
            }
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    }
}

extension MyLettersDetailViewController: MyLettersDelegate {
    func viewLetters(_ trakingId: String) {
        Task { @MainActor in
            viewModel.CandidateViewVMAPI(trakingId)
        }
    }
    
    func viewoffer(_ param: [String : Any]) {
        Task { @MainActor in
            viewModel.offerViewVMAPI(param)
        }
    }
    
    func acceptRejectoffer(_ param: [String : Any], status: Bool) {
        Task { @MainActor in
            acceptRejectParam = param
            if !status{
                let vc = OfferRejectReasonPopupVC()
                vc.delegate = self
                vc.modalPresentationStyle = .overCurrentContext
                self.present(vc, animated: true)
            }else{
                if let topController = UIApplication.topViewController(){
                    //let vc = SignatureViewController()
                    let vc = NewSignatureVC()
                    //vc.formVC = "My Letters"
                    vc.delegate = self
                    topController.present(vc, animated: true) //navigationController?.pushViewController(vc, animated: true)
                }
            }
        }
        
        
    }
}
    
    extension MyLettersDetailViewController:NoInternetViewDelegate{
         func retry() {
            Task { @MainActor in
                setupViewModel()
            }
        }
    }
    
    extension MyLettersDetailViewController:SignatureViewDelegate{
        func signatureUpload(_ ImageStr: String) {
            acceptRejectParam.updateValue(ImageStr, forKey: "ImageDocArray")
            
            viewModel.offerLetterAccept_Rejecte(acceptRejectParam)
        }
    }
    
    
    extension MyLettersDetailViewController: UITextFieldDelegate {
        
        func textFieldDidBeginEditing(_ textField: UITextField) {    //delegate method
            if textField == yearTextFiled.CustomeTextFiled{
                DispatchQueue.main.async {
                    textField.resignFirstResponder()
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                    self.categoryPopVC()
                }
            }
        }
        
        func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
            // return YES to allow editing to stop and to resign first responder status. NO to disallow the editing session to end
            print("TextField should snd editing method called")
            if textField == yearTextFiled.CustomeTextFiled{
                yearTextFiled.deSelectedTextFiled(textField.text ?? "")
            }
            return true
        }
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder()
            return true
        }
        
    }
    
    extension MyLettersDetailViewController: OfferRejectReasonPopupVCDelegate {
        func didSelectReason(reason: String) {
            acceptRejectParam.updateValue(reason, forKey: "Reason")
            viewModel.offerLetterAccept_Rejecte(acceptRejectParam)
        }
    }
    

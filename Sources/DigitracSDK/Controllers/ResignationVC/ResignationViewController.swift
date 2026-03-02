//
//  ResignationViewController.swift
//  DigiTrac
//
//  Created by Hiren on 09/10/21.
//

import UIKit
//import YYCalendar

class ResignationViewController: UIViewController {
    
    @IBOutlet var scrollViewOutlet: UIScrollView?
    
    @IBOutlet weak var resignationCategoryTxt: CustomeTextFiledView!{
        didSet{
            resignationCategoryTxt.CustomeTextFiled.delegate = self
            resignationCategoryTxt.image = UIImage(named: "downArrow")
        }
    }
    @IBOutlet weak var WorkingDateTxt: CustomeTextFiledView!{
        didSet{
            WorkingDateTxt.CustomeTextFiled.delegate = self
            WorkingDateTxt.image = UIImage(named: "dateImage")
        }
    }
    
    @IBOutlet weak var lastWorkingDateTxt: CustomeTextFiledView!{
        didSet{
            lastWorkingDateTxt.CustomeTextFiled.delegate = self
            lastWorkingDateTxt.isUserInteractionEnabled = false
        }
    }
    
    
    @IBOutlet weak var uploadImageTxt: CustomeTextFiledView!{
        didSet{
            uploadImageTxt.CustomeTextFiled.delegate = self
            uploadImageTxt.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    
    @IBOutlet weak var reasonTextView: CustomeTextView!{
        didSet{
            reasonTextView.CuTextView.keyboardType = .default
            reasonTextView.CuTextView.returnKeyType = .done
        }
    }
    @IBOutlet weak var addImageIcon: UIImageView!
    @IBOutlet weak var uploadImageIcon: UIImageView!
    @IBOutlet weak var cc_uploadImageBgViewHeight: NSLayoutConstraint!//30
    @IBOutlet weak var uploadImageBgView: UIView!
    @IBOutlet weak var cc_uploadImageTextFiledBottom: NSLayoutConstraint!//16
    @IBOutlet weak var cc_uploadImageTextHeight: NSLayoutConstraint!//70
    @IBOutlet weak var cc_reasonTextViewBottom: NSLayoutConstraint!//16
    @IBOutlet weak var cc_reasonTextViewHeight: NSLayoutConstraint!//140
    @IBOutlet weak var cc_reasonTextFiledBottom: NSLayoutConstraint!{
        didSet{
            cc_reasonTextFiledBottom.constant = 0
        }
    }//16
    @IBOutlet weak var cc_reasonTextFiledHeight: NSLayoutConstraint!{
        didSet{
            cc_reasonTextFiledHeight.constant = 0
        }
    }//70
    @IBOutlet weak var reasonTextFiled: CustomeTextFiledView!{
        didSet{
            reasonTextFiled.isHidden = true
            reasonTextFiled.CustomeTextFiled.delegate = self
            reasonTextFiled.image = UIImage(named: "downArrow")
        }
    }
    
    @IBOutlet weak var headerViewBg: UIView! {
        didSet {
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                headerViewBg.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    
    @IBOutlet weak var submitButton: UIButton!{
        didSet{
            submitButton.layer.cornerRadius = 5
            submitButton.layer.masksToBounds = true
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                submitButton.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    let singleComponetPopupPickerView = SingleComponentPickerPopup()
   // let datePicker = DatePickerViewController()
    
    private var viewModel: ResignationViewModel!
    var category = [ResignationCategoryModel]()

    var itemsTitle = [String]()
    
    var reasonCategory = [ResignationCategoryModel]()

    var reasonItemsTitle = [String]()
    
    let profileData:[String:Any] = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]
    var categoryId:String = "0"
    var reasonCategoryId:String = "0"
    var base64EncodeString = ""
    var noticePeriod = 0
    
    var newResignation:Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        hideKeyboardWhenTappedAround()
        viewModel = ResignationViewModel()
        setupViewModel()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)

        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
    }
    
    private func setupUI(){
        if newResignation{
            cc_reasonTextFiledBottom.constant = 16
            cc_reasonTextFiledHeight.constant = 70
            reasonTextFiled.isHidden = false
            
            cc_reasonTextViewHeight.constant = 0
            cc_reasonTextViewBottom.constant = 0
            reasonTextView.isHidden = true
            
            cc_uploadImageTextHeight.constant = 0
            cc_uploadImageTextFiledBottom.constant = 0
            uploadImageTxt.isHidden = true
            
            cc_uploadImageBgViewHeight.constant = 0
            uploadImageBgView.isHidden = true
            uploadImageIcon.isHidden = true
            addImageIcon.isHidden = true
            
            WorkingDateTxt.placholdertitle = "Requested Last Working Date"
            lastWorkingDateTxt.placholdertitle = "System Generated Last Working Date"
        }
    }
    
    
    private func setupViewModel() {
        
        let today = Date() //Jun 21, 2017, 7:18 PM
        let thirtyDaysBeforeToday = Calendar.current.date(byAdding: .day, value: 30, to: today)! //May 22, 2017, 7:18 PM
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy"
        let date = formatter.string(from: thirtyDaysBeforeToday)
        //lastWorkingDateTxt.CustomeTextFiled.text = date
        //lastWorkingDateTxt.deSelectedTextFiled(date)

        viewModel.ResignationVMAPI()
        viewModel.ResignationNoticePeriodVMAPI()
        if newResignation{
            viewModel.ResignationReasonVMAPI()
        }

        viewModel.didReceiveResignationCategoryData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.category = data
                strongSelf.itemsTitle = strongSelf.category.map { $0.resignationCategory ?? ""}
                print(strongSelf.itemsTitle)
                strongSelf.resignationCategoryTxt.CustomeTextFiled.text = strongSelf.itemsTitle[0]
                strongSelf.resignationCategoryTxt.deSelectedTextFiled(strongSelf.itemsTitle[0])
                strongSelf.categoryId = "\(strongSelf.category[0].resignationCategoryId ?? 0)"
            }
        }
        
        viewModel.didReceiveResignationReasonCategoryData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.reasonCategory = data
                strongSelf.reasonItemsTitle = strongSelf.reasonCategory.map { $0.resignationCategory ?? ""}
                print(strongSelf.reasonItemsTitle)
                strongSelf.resignationCategoryTxt.CustomeTextFiled.text = strongSelf.reasonItemsTitle[0]
                strongSelf.reasonTextFiled.deSelectedTextFiled(strongSelf.reasonItemsTitle[0])
                strongSelf.reasonCategoryId = "\(strongSelf.reasonCategory[0].resignationCategoryId ?? 0)"
            }
        }
        
        viewModel.noDataRecieved = {[weak self] in
            guard let _ = self else {return}
        }
        
        viewModel.didReceiveResignationInsertData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                let msg  = data.Message
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast(msg ?? "", vc: topController)
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                strongSelf.navigationController?.popViewController(animated: true)
            }
        }
        
        viewModel.dataRecievedNotice  = {[weak self] noticeperiod in
            guard let strongSelf = self else {return}
            strongSelf.noticePeriod = Int(noticeperiod) ?? 0
            let thirtyDaysBeforeToday = Calendar.current.date(byAdding: .day, value: Int(noticeperiod) ?? 0, to: today)!
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM yyyy"
            let date = formatter.string(from: thirtyDaysBeforeToday)
            strongSelf.lastWorkingDateTxt.CustomeTextFiled.text = date
            strongSelf.lastWorkingDateTxt.deSelectedTextFiled(date)
        }
        
    }

    
    func validate() -> Bool{
        
        if let issueCategory = resignationCategoryTxt.CustomeTextFiled.text,  issueCategory == "--Select--"  {
            resignationCategoryTxt.errorText = "Please select resignation category"
            return false
        }
        
        guard let issueSubCategory = WorkingDateTxt.CustomeTextFiled.text, issueSubCategory != "" else {
            WorkingDateTxt.errorText = "Please select preferred last working date"
            return false
        }
        
        if newResignation{
            if let reasonCategory = reasonTextFiled.CustomeTextFiled.text,  reasonCategory == "--Select--"  {
                reasonTextFiled.errorText = "Please select resignation reason"
                return false
            }
        }else{
            guard let reason = reasonTextView.CuTextView.text, reason != "Reason" else {
                reasonTextView.errorText = "Please enter resignation reason"
                return false
            }
            
            guard let requestTitle = uploadImageTxt.CustomeTextFiled.text, requestTitle != "" else {
                uploadImageTxt.errorText = "Please upload image"
                return false
            }
        }
        
        
        return true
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

// MARK: - Other Function
extension ResignationViewController{

    @objc private func categoryPopVC() {
        if self.itemsTitle.count == 0{
            return
        }
        
        singleComponetPopupPickerView.cancelButton.addTarget(self, action: #selector(dismissButton), for: .touchUpInside)
        singleComponetPopupPickerView.pickerView.setValue(UIColor.black, forKeyPath: "textColor")

        singleComponetPopupPickerView.display(itemTitles: itemsTitle, doneHandler: {
            let selectedIndex = self.singleComponetPopupPickerView.pickerView.selectedRow(inComponent: 0)
            print("\(self.itemsTitle[selectedIndex])")
            self.resignationCategoryTxt.CustomeTextFiled.text = "\(self.itemsTitle[selectedIndex])"
            self.resignationCategoryTxt.deSelectedTextFiled(self.itemsTitle[selectedIndex])
            
            let list3  =  self.category.filter{ ($0.resignationCategory?.contains(self.itemsTitle[selectedIndex]))! }
            
            print("\(list3)")
            self.categoryId = "\(list3[0].resignationCategoryId ?? 0)"
        })
    }
    
    @objc private func uploadImage(){
        self.uploadImageTxt.errorText = ""
        self.uploadImageTxt.selectedTextFiled()
        ImagePickerManager().pickImage(self){ image,url  in
            //here is the image
            let fileName = url.lastPathComponent
            _ = url.pathExtension
            self.uploadImageTxt.CustomeTextFiled.text = fileName
            self.uploadImageTxt.image = UIImage(named: "deleteImage")
            self.uploadImageTxt.imageButton.isHidden = false
            self.uploadImageTxt.imageButton.addTarget(self, action: #selector(self.removeImageButton), for: .touchUpInside)
           
            self.uploadImageTxt.deSelectedTextFiled(fileName)
            
            self.base64EncodeString = self.convertImageToBase64String(img: image)
        }
    }
    
    func convertImageToBase64String (img: UIImage) -> String {
        return img.jpegData(compressionQuality: 0.2)?.base64EncodedString(options: .lineLength64Characters) ?? ""
    }
    
    @objc private func reasonCategoryPopVC() {
        if self.reasonItemsTitle.count == 0{
            return
        }
        
        singleComponetPopupPickerView.cancelButton.addTarget(self, action: #selector(dismissButton), for: .touchUpInside)
        singleComponetPopupPickerView.pickerView.setValue(UIColor.black, forKeyPath: "textColor")

        singleComponetPopupPickerView.display(itemTitles: reasonItemsTitle, doneHandler: {
            let selectedIndex = self.singleComponetPopupPickerView.pickerView.selectedRow(inComponent: 0)
            print("\(self.reasonItemsTitle[selectedIndex])")
            self.reasonTextFiled.CustomeTextFiled.text = "\(self.reasonItemsTitle[selectedIndex])"
            self.reasonTextFiled.deSelectedTextFiled(self.reasonItemsTitle[selectedIndex])
            
            let list3  =  self.reasonCategory.filter{ ($0.resignationCategory?.contains(self.reasonItemsTitle[selectedIndex]))! }
            
            print("\(list3)")
            self.reasonCategoryId = "\(list3[0].resignationCategoryId ?? 0)"
        })
    }
}

// MARK: - UIButton Action
extension ResignationViewController{
    
    @IBAction func submitButtonAction(_ sender: Any) {
        if validate(){
            let GnetAssociateID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""
            let AssociateId = UserDefaults.standard.fetchString(key: "AssociateId") as? String ?? ""
            let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""

            let Todaydate = WorkingDateTxt.CustomeTextFiled.text ?? ""
            let LastWorkingdate = lastWorkingDateTxt.CustomeTextFiled.text ?? ""

            var param : [String:Any] = [:]
            param["AssociateId"] = AssociateId
            param["DateOfResignation"] = Todaydate
            param["EmployeeId"] = GnetAssociateID
            param["ExpectedLastWorkingDate"] = LastWorkingdate
            param["Extn"] = "jpg"
            param["InnovId"] = InnovID
            if newResignation{
                param["Reason"] = reasonTextFiled.CustomeTextFiled.text
            }else{
                param["Reason"] = reasonTextView.CuTextView.text
            }
            param["ResgImageArr"] = self.base64EncodeString
            param["ResignationCategoryId"] =  self.categoryId
            
            
            viewModel.ResignationInsertVMAPI(param)
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true)
    }
    
    @IBAction func uploadImageButtonAction(_ sender: Any) {
        self.uploadImage()
    }
    
    @objc private func dismissButton() {
        print("dismiss")
        self.resignationCategoryTxt.deSelectedTextFiled(resignationCategoryTxt.CustomeTextFiled.text ?? "")
        self.reasonTextFiled.deSelectedTextFiled(reasonTextFiled.CustomeTextFiled.text ?? "")
    }
    
    @objc private func removeImageButton() {
        print("removeImage")
        self.uploadImageTxt.CustomeTextFiled.text = ""
        self.uploadImageTxt.image = UIImage(named: "")
        self.uploadImageTxt.imageButton.isHidden = true
        self.uploadImageTxt.deSelectedTextFiled("")
        self.base64EncodeString = ""
    }
    
    private func datePicketrLoad(){
        if let date = Date().dateAttendance(){
            
            let today = Date() //Jun 21, 2017, 7:18 PM
            let thirtyDaysBeforeToday = Calendar.current.date(byAdding: .day, value: Int(self.noticePeriod) , to: today)! //May 22, 2017, 7:18 PM
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM yyyy"
            let fromdate = formatter.string(from: thirtyDaysBeforeToday)
    
            let calendar = YYCalendar(limitedCalendarLangType: .ENG,
                                                  date: date,
                                                  minDate: date,
                                                  maxDate: fromdate,
                                                  format: "dd MMM yyyy") { [weak self] date in
                
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                            //call any function
                        self?.dateFetch(date)
                    }
                }
            calendar.headerViewBackgroundColor = UIColor(red: 255/255, green: 149/255, blue: 63/255, alpha: 1)
            calendar.show()
        }
    }
    
    private func dateFetch(_ date:String){
        let today = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy"
        let thirtyDaysBeforeToday = Calendar.current.date(byAdding: .day, value: 30, to: today)! //May 22, 2017, 7:18 PM
        let date2 = formatter.string(from: thirtyDaysBeforeToday)
        let fromData = formatter.date(from: date2) ?? today
        guard let todate = formatter.date(from: date) else{
            DispatchQueue.main.async {
                    self.WorkingDateTxt.CustomeTextFiled.text = date
                    self.WorkingDateTxt.deSelectedTextFiled(date)
            }
            return
        }
        if todate.isSmallerThan(fromData){
        
            let otherAlert = UIAlertController(title: "Alert", message: "if preferred last workign day is less then last workign day(Serving Notice Period)then there may be recovery from F&F settlement/", preferredStyle:.alert)


            let contin = UIAlertAction(title: "Continue", style: .destructive) { alert in
                self.WorkingDateTxt.CustomeTextFiled.text = date
                self.WorkingDateTxt.deSelectedTextFiled(date)
            }
            
            let close = UIAlertAction(title: "Close", style: .cancel) { alert in
                self.WorkingDateTxt.CustomeTextFiled.text = ""
                self.WorkingDateTxt.deSelectedTextFiled("")
            }

            // relate actions to controllers
            otherAlert.addAction(contin)
            otherAlert.addAction(close)

            guard let topController = UIApplication.topViewController() else {return}
            topController.present(otherAlert, animated: true, completion: nil)
        }else{
            DispatchQueue.main.async {
                self.WorkingDateTxt.CustomeTextFiled.text = date
                self.WorkingDateTxt.deSelectedTextFiled(date)
            }
        }
    }

}

extension ResignationViewController: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {    //delegate method
        if textField == resignationCategoryTxt.CustomeTextFiled{
            resignationCategoryTxt.errorText = ""
            resignationCategoryTxt.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                self.categoryPopVC()
            }
        } else if textField == WorkingDateTxt.CustomeTextFiled{
            WorkingDateTxt.errorText = ""
            WorkingDateTxt.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
                self.datePicketrLoad()
            }
        }else if textField == uploadImageTxt.CustomeTextFiled{
            uploadImageTxt.errorText = ""
            uploadImageTxt.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                self.uploadImage()
            }
            
        }else if textField == reasonTextFiled.CustomeTextFiled{
            reasonTextFiled.errorText = ""
            reasonTextFiled.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                self.reasonCategoryPopVC()
            }
        }
    }
    
}



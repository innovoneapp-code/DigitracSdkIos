//
//  PersonalinFoViewController.swift
//  DigiTrac
//
//  Created by Hiren on 05/10/21.
//

import UIKit
//import DLRadioButton
//import AYPopupPickerView
//import PopItUp

@MainActor
protocol PersonalinFoViewDelegate: AnyObject {
    func profileViewApiCall()
}

enum ProfileType{
    case create
    case edit
}

class PersonalinFoViewController: UIViewController {
    
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet var scrollViewOutlet: UIScrollView?
    var exscrollView:UIScrollView?

    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            profileImageView.layer.cornerRadius = profileImageView.frame.height / 2
            profileImageView.layer.masksToBounds = true
        }
    }
    
    @IBOutlet weak var FirstName: CustomeTextFiledView!{
        didSet{
            FirstName.CustomeTextFiled.delegate = self
            FirstName.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var middleName: CustomeTextFiledView!{
        didSet{
            middleName.CustomeTextFiled.delegate = self
            middleName.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var lastName: CustomeTextFiledView!{
        didSet{
            lastName.CustomeTextFiled.delegate = self
            lastName.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var EmergencyContactNo: CustomeTextFiledView!{
        didSet{
            EmergencyContactNo.CustomeTextFiled.delegate = self
        }
    }
    @IBOutlet weak var EmergencyContactName: CustomeTextFiledView!{
        didSet{
            EmergencyContactName.CustomeTextFiled.delegate = self
        }
    }
    @IBOutlet weak var BloodGroup: CustomeTextFiledView!{
        didSet{
            BloodGroup.CustomeTextFiled.delegate = self
            BloodGroup.image = UIImage(named: "downArrow", in: Bundle.module, compatibleWith: nil)
        }
    }
    @IBOutlet weak var RoleforApplying: CustomeTextFiledView!{
        didSet{
            RoleforApplying.CustomeTextFiled.delegate = self
//            RoleforApplying.image = UIImage(named: "downArrow")
        }
    }
    @IBOutlet weak var MarriedButton: UIButton!
    @IBOutlet weak var singleButton: UIButton!{
        didSet{
            singleButton.isSelected = true
        }
    }
    @IBOutlet weak var DivorcedButton: UIButton!
    @IBOutlet weak var widowButton: UIButton!
    
    @IBOutlet weak var LoHouseBuildingName: CustomeTextFiledView!{
        didSet{
            LoHouseBuildingName.CustomeTextFiled.delegate = self
            LoHouseBuildingName.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var LoStreet: CustomeTextFiledView!{
        didSet{
            LoStreet.CustomeTextFiled.delegate = self
            LoStreet.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var LoLandmark: CustomeTextFiledView!{
        didSet{
            LoLandmark.CustomeTextFiled.delegate = self
            LoLandmark.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var LoPincode: CustomeTextFiledView!{
        didSet{
            LoPincode.CustomeTextFiled.delegate = self
        }
    }
    @IBOutlet weak var LoState: CustomeTextFiledView!{
        didSet{
            LoState.CustomeTextFiled.delegate = self
            LoState.CustomeTextFiled.autocapitalizationType = .words
            LoState.image = UIImage(named: "downArrow", in: Bundle.module, compatibleWith: nil)
        }
    }
    @IBOutlet weak var LoCity: CustomeTextFiledView!{
        didSet{
            LoCity.CustomeTextFiled.delegate = self
            LoCity.CustomeTextFiled.autocapitalizationType = .words
            LoCity.image = UIImage(named: "downArrow", in: Bundle.module, compatibleWith: nil)
        }
    }
    
    @IBOutlet weak var sameAsLocalAddressButton: UIButton!{
        didSet{
            sameAsLocalAddressButton.isSelected = false
        }
    }
    
    
    @IBOutlet weak var PPHouseBuildingName: CustomeTextFiledView!{
        didSet{
            PPHouseBuildingName.CustomeTextFiled.delegate = self
            PPHouseBuildingName.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var PPStreet: CustomeTextFiledView!{
        didSet{
            PPStreet.CustomeTextFiled.delegate = self
            PPStreet.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var PPLandmark: CustomeTextFiledView!{
        didSet{
            PPLandmark.CustomeTextFiled.delegate = self
            PPLandmark.CustomeTextFiled.autocapitalizationType = .words
        }
    }
    @IBOutlet weak var PPPincode: CustomeTextFiledView!{
        didSet{
            PPPincode.CustomeTextFiled.delegate = self
        }
    }
    @IBOutlet weak var PPState: CustomeTextFiledView!{
        didSet{
            PPState.CustomeTextFiled.delegate = self
            PPState.CustomeTextFiled.autocapitalizationType = .words
            PPState.image = UIImage(named: "downArrow", in: Bundle.module, compatibleWith: nil)
        }
    }
    @IBOutlet weak var PPCity: CustomeTextFiledView!{
        didSet{
            PPCity.CustomeTextFiled.delegate = self
            PPCity.CustomeTextFiled.autocapitalizationType = .words
            PPCity.image = UIImage(named: "downArrow", in: Bundle.module, compatibleWith: nil)
        }
    }
    @IBOutlet weak var submitBtn: UIButton! {
        didSet {
            submitBtn.layer.cornerRadius = 10
            submitBtn.layer.masksToBounds = true
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                submitBtn.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    @IBOutlet weak var headerViewBg: UIView!
    
    let singleComponetPopupPickerView = SingleComponentPickerPopup()
    var profileData:[String:Any] = [:]
    
    private var viewModel: ProfileViewModel!
    weak var delegate: PersonalinFoViewDelegate?

    var personalInfoType:ProfileType = .edit
    var token:String = ""
    
    var Satatcategory = [StateCategoryModel]()
    var LoSatatcategoryID:String = "0"
    var PpSatatcategoryID:String = "0"
    var SatatitemsTitle = [String]()
    
    var Citycategory = [CityCategoryModel]()
    var LoCitycategoryID:String = "0"
    var PpCitycategoryID:String = "0"
    var CityitemsTitle = [String]()

    var local:Bool = true
    var base64EncodeString = ""
    var onceStateCall:Bool = false
    var onceCityCall:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if personalInfoType == .create{
            headerLabel.text = "Add Personal Info"
            headerLabel.textAlignment = .center
            backButton.isHidden = true
            onceCityCall = true
            onceStateCall = true
            
            let firstName = UserDefaults.standard.fetchString(key: "FirstName") as? String ?? ""
            let LastName = UserDefaults.standard.fetchString(key: "LastName") as? String ?? ""
            FirstName.CustomeTextFiled.text = firstName
            FirstName.deSelectedTextFiled(firstName)
            
            lastName.CustomeTextFiled.text = LastName
            lastName.deSelectedTextFiled(LastName)
            EmergencyContactNo.placholdertitle = "Emergency Contact No."
            EmergencyContactName.placholdertitle = "Emergency Contact Name"
            EmergencyContactName.keyboard = 0
        }else{
            profileData = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]
            profileUpdateData()
        }
        viewModel = ProfileViewModel()
        setHeaderColor()
        setupViewModel()
        hideKeyboardWhenTappedAround()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(true)
        self.exscrollView?.isScrollEnabled = true
        //self.registerKeyboardNotifications()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
    }
    
    deinit {
        //self.unregisterKeyboardNotifications()
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
       // Here write down you logic to dismiss controller
        self.view.endEditing(true)
    }
    
    private func setHeaderColor() {
        if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
            headerViewBg.backgroundColor = UIColor(hexString: color)
        }
    }
    
    private func setupViewModel() {
        
        viewModel.GetStateVMAPI()
        
        viewModel.didReceiveStateData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.Satatcategory = data
                strongSelf.SatatitemsTitle = strongSelf.Satatcategory.map { $0.StateName} as! [String]
                print(strongSelf.SatatitemsTitle)
                
                if !strongSelf.onceStateCall{
                    if strongSelf.personalInfoType == .edit{
                        strongSelf.localStateFetch()
                    }
                }
            }
        }
        
        viewModel.didReceiveCityData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.Citycategory = data
                strongSelf.CityitemsTitle = strongSelf.Citycategory.map { $0.CityName} as! [String]
                print(strongSelf.CityitemsTitle)
                
                if !strongSelf.onceCityCall{
                    if strongSelf.personalInfoType == .edit{
                        strongSelf.localCityFetch()
                    }
                }else{
                    strongSelf.cityPopVC(local: strongSelf.local)
                }
            }
        }

        viewModel.didInsertDataRecieved = {[weak self] in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                if let delegateMe = strongSelf.delegate{
                    delegateMe.profileViewApiCall()
                }
                UserDefaults.standard.saveInDefault(value: strongSelf.EmergencyContactNo.CustomeTextFiled.text ?? "", key: "Mobile")

                strongSelf.navigationController?.popViewController(animated: true)
            }
        }
        
        viewModel.noInsertDataRecieved = {[weak self] in
            guard self != nil else {return}

            DispatchQueue.main.async {
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("Somthing wen't wrong", vc: topController)
                }
            }
        }
        
        viewModel.didCreateDataRecieved = { [weak self] data in
            guard let strongSelf = self else {return}
            
            let vc = ProfileCreatedPOPViewController()
            vc.innovId = "\(data.innovID ?? 0)"
            vc.profileName = "\(strongSelf.FirstName.CustomeTextFiled.text ?? "") \(strongSelf.lastName.CustomeTextFiled.text ?? "")"
            
//            strongSelf.presentPopup(vc,
//                         animated: true,
//                         backgroundStyle: .blur(.dark), // present the popup with a blur effect has background
//                         constraints: [.leading(20), .trailing(20)], // fix leading edge and the width
//                         transitioning: .slide(.bottom), // the popup come and goes from the left side of the screen
//                         autoDismiss: false, // when touching outside the popup bound it is not dismissed
//                         completion: nil)
        }
    }
    
    
    
    func profileUpdateData(){
        let fname = profileData["AssociateFirstName"] as? String ?? ""
        let mname = profileData["AssociateMiddleName"] as? String ?? ""
        let lname = profileData["AssociateLastName"] as? String ?? ""
        
        let fullName = [fname, mname, lname]
                .filter { !$0.isEmpty }
                .joined(separator: " ")
            
            FirstName.CustomeTextFiled.text = fullName
            
            if !fullName.isEmpty {
                FirstName.deSelectedTextFiled(fullName)
                FirstName.CustomeTextFiled.isUserInteractionEnabled = false
            } else {
                FirstName.CustomeTextFiled.text = ""
                FirstName.CustomeTextFiled.isUserInteractionEnabled = true
            }
        
        lastName.isHidden = true
        middleName.isHidden = true
        RoleforApplying.isHidden = true
        
        
        if let PImage = UserDefaults.standard.fetchString(key: "Image") as? String {
            if let imageData = Data(base64Encoded:PImage) {
                let image = UIImage(data: imageData)
                profileImageView.image = image
            }
        }
        
        if let mNumber = UserDefaults.standard.fetchString(key: "Mobile") as? String
, mNumber != ""{
            EmergencyContactNo.CustomeTextFiled.text = mNumber
            EmergencyContactNo.cc_customeTextFiledLeading.constant = 40
            EmergencyContactNo.countryLabel.isHidden = false
            EmergencyContactNo.deSelectedTextFiled(mNumber)
        }
        
        if let email = profileData["Email"] as? String, email != ""{
            EmergencyContactName.CustomeTextFiled.text = email
            EmergencyContactName.deSelectedTextFiled(email)
        }
        
        if let bloodgroup = profileData["BloodGroup"] as? String, bloodgroup != ""{
            BloodGroup.CustomeTextFiled.text = bloodgroup
            BloodGroup.deSelectedTextFiled(bloodgroup)

        }
        
        if let MaritalStatus = profileData["MaritalStatus"] as? String, MaritalStatus != ""{
            if MaritalStatus == "Single"{
               SingleButtonAction(self)
            }else if MaritalStatus == "Married"{
                MarriedButtonAction(self)
            }else if MaritalStatus == "Divorced"{
                DivorcesButtonAction(self)
            }else if MaritalStatus == "Widow"{
                widowButtonAction(self)
            }
        }
        
        if let Address1 = profileData["Address1"] as? String, Address1 != ""{
            LoHouseBuildingName.CustomeTextFiled.text = Address1
            LoHouseBuildingName.deSelectedTextFiled(Address1)

        }
        if let Address2 = profileData["Address2"] as? String, Address2 != ""{
            LoStreet.CustomeTextFiled.text = Address2
            LoStreet.deSelectedTextFiled(Address2)
        }

        if let Address3 = profileData["Address3"] as? String, Address3 != ""{
            LoLandmark.CustomeTextFiled.text = Address3
            LoLandmark.deSelectedTextFiled(Address3)
        }
        
        if let Pincode = profileData["Pincode"] as? String, Pincode != ""{
            LoPincode.CustomeTextFiled.text = Pincode
            PPPincode.CustomeTextFiled.text = Pincode
            LoPincode.deSelectedTextFiled(Pincode)
            PPPincode.deSelectedTextFiled(Pincode)
        }
        
        if let State = profileData["StateName"] as? String, State != ""{
            LoState.CustomeTextFiled.text = State
            PPState.CustomeTextFiled.text = State
            LoState.deSelectedTextFiled(State)
            PPState.deSelectedTextFiled(State)
        }

        if let City = profileData["CityName"] as? String, City != ""{
            LoCity.CustomeTextFiled.text = City
            PPCity.CustomeTextFiled.text = City
            LoCity.deSelectedTextFiled(City)
            PPCity.deSelectedTextFiled(City)
        }
        
        if let ppAddress1 = profileData["PermanentAddress1"] as? String, ppAddress1 != ""{
            PPHouseBuildingName.CustomeTextFiled.text = ppAddress1
            PPHouseBuildingName.deSelectedTextFiled(ppAddress1)
        }
        if let ppAddress2 = profileData["PermanentAddress2"] as? String, ppAddress2 != ""{
            PPStreet.CustomeTextFiled.text = ppAddress2
            PPStreet.deSelectedTextFiled(ppAddress2)

        }

        if let ppAddress3 = profileData["PermanentAddress3"] as? String, ppAddress3 != ""{
            PPLandmark.CustomeTextFiled.text = ppAddress3
            PPLandmark.deSelectedTextFiled(ppAddress3)

        }
    }
    
    func convertImageToBase64String (img: UIImage) -> String {
        return img.jpegData(compressionQuality: 0.2)?.base64EncodedString(options: .lineLength64Characters) ?? ""
    }
    
    func localStateFetch(){
        if let state = self.LoState.CustomeTextFiled.text, state != ""{
            let list3  =  self.Satatcategory.filter{ ($0.StateName?.contains(state))! }
            self.LoSatatcategoryID = "\(list3[0].StateID ?? 0)"
            self.viewModel.GetCityVMAPI(self.LoSatatcategoryID)
        }
    }
    
    func localCityFetch(){
        if !onceStateCall{
            if let city = self.LoCity.CustomeTextFiled.text, city != ""{
                let list3  =  self.Citycategory.filter{ ($0.CityName == city) }
                self.LoCitycategoryID = "\(list3.first?.CityID ?? 0)"
            }
            
            if let state = self.PPState.CustomeTextFiled.text, state != ""{
                let list3  =  self.Satatcategory.filter{ ($0.StateName?.contains(state))! }
                self.PpSatatcategoryID = "\(list3.first?.StateID ?? 0)"
                self.viewModel.GetCityVMAPI(self.PpSatatcategoryID)
            }
            onceStateCall = true
        }else{
            if let city = self.PPCity.CustomeTextFiled.text, city != ""{
                let list3  =  self.Citycategory.filter{ ($0.CityName == city) }
                self.PpCitycategoryID = "\(list3.first?.CityID ?? 0)"
            }
            onceCityCall = true
        }
    }
    
    func validate() -> Bool{
        
        if personalInfoType == .create{
            if self.base64EncodeString == ""{
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast("Please add profile picture.", vc: topController)
                }
                return false
            }
                
        }
        
        guard let firstName = FirstName.CustomeTextFiled.text, firstName != "" else {
            if personalInfoType == .create{
                FirstName.errorText = "Please enter first name"
            }else{
                FirstName.errorText = "Please enter name"
            }
            
            return false
        }
        
        if personalInfoType == .create{
            guard let lastName = lastName.CustomeTextFiled.text, lastName != "" else {
                lastName.errorText = "Please enter last name"
                return false
            }
        }
        
        if personalInfoType == .create{
            guard let Ename = EmergencyContactName.CustomeTextFiled.text, Ename != "" else {
                EmergencyContactName.errorText = "Please enter Emergency Contact name"
                return false
            }
        }else{
            guard let email = EmergencyContactName.CustomeTextFiled.text, email != "" else {
                EmergencyContactName.errorText = "Please enter the email id"
                return false
            }
            
            if !email.isEmailCheck{
                EmergencyContactName.errorText = "Please enter valid email id"
                return false
            }
        }
        
        guard let mobileNo = EmergencyContactNo.CustomeTextFiled.text, mobileNo != "" else {
            if personalInfoType == .create{
                EmergencyContactNo.errorText = "Please enter Emergency Contact number"
            }else{
                EmergencyContactNo.errorText = "Please enter Mobile number"
            }
            return false
        }
        
        
        if !mobileNo.isValidPhone{
            EmergencyContactNo.errorText = "Please enter valid Mobile number"
            return false
        }
        
        if personalInfoType == .create{
            if let mNumber = UserDefaults.standard.fetchString(key: "Mobile") as? String
                , mNumber != ""{
                if mobileNo == mNumber{
                    EmergencyContactNo.errorText = "Emergency Contact number is not same as Mobile number"
                    return false
                }
            }
        }
        
        
        guard let bloodGroup = BloodGroup.CustomeTextFiled.text, bloodGroup != "" else {
            BloodGroup.errorText = "Please select blood group"
            return false
        }
        
        guard let lohouse = LoHouseBuildingName.CustomeTextFiled.text, lohouse != "" else {
            LoHouseBuildingName.errorText = "Please enter house/building name"
            return false
        }
        
        guard let lostreet = LoStreet.CustomeTextFiled.text, lostreet != "" else {
            LoStreet.errorText = "Please enter street"
            return false
        }

        guard let lolandmark = LoLandmark.CustomeTextFiled.text, lolandmark != "" else {
            LoLandmark.errorText = "Please enter landmark"
            return false
        }
        
        guard let lopin = LoPincode.CustomeTextFiled.text, lopin != "" else {
            LoPincode.errorText = "Please enter pin code"
            return false
        }
        
        if lopin.count < 6{
            LoPincode.errorText = "Please enter valid pin code"
            return false
        }
        
        guard let lostate = LoState.CustomeTextFiled.text, lostate != "" else {
            LoState.errorText = "Please select state"
            return false
        }
        
        guard let locity = LoCity.CustomeTextFiled.text, locity != "" else {
            LoCity.errorText = "Please select city"
            return false
        }
        
        guard let lohouse = PPHouseBuildingName.CustomeTextFiled.text, lohouse != "" else {
            PPHouseBuildingName.errorText = "Please enter present/permanent house/building name"
            return false
        }
        
        guard let lostreet = PPStreet.CustomeTextFiled.text, lostreet != "" else {
            PPStreet.errorText = "Please enter present/permanent street"
            return false
        }

        guard let lolandmark = PPLandmark.CustomeTextFiled.text, lolandmark != "" else {
            PPLandmark.errorText = "Please enter present/permanent landmark"
            return false
        }
        
        guard let lopin = PPPincode.CustomeTextFiled.text, lopin != "" else {
            PPPincode.errorText = "Please enter present/permanent pin code"
            return false
        }
        
        if lopin.count < 6{
            PPPincode.errorText = "Please enter valid present/permanent pin code"
            return false
        }
        
        guard let lostate = PPState.CustomeTextFiled.text, lostate != "" else {
            PPState.errorText = "Please select present/permanent state"
            return false
        }
        
        guard let locity = PPCity.CustomeTextFiled.text, locity != "" else {
            PPCity.errorText = "Please selectpresent/permanent  city"
            return false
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

// MARK: - UIButton Action
extension PersonalinFoViewController{
    @IBAction func backButtonAction(_ sender: Any) {
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true)
    }
    
    @IBAction func submitButtonAction(_ sender: Any) {
        if !validate() {
            return
        }
        var maritalStatus = "1"
        if MarriedButton.isSelected{
            maritalStatus = "2"
        }else if DivorcedButton.isSelected{
            maritalStatus = "3"
        }else if widowButton.isSelected{
            maritalStatus = "4"
        }
        
        if personalInfoType == .create{
            let props: [String : Any] = [
                "Address1": LoHouseBuildingName.CustomeTextFiled.text ?? "",
                "Address2": LoStreet.CustomeTextFiled.text ?? "",
                "Address3": LoLandmark.CustomeTextFiled.text ?? "",
                "BloodGroup": BloodGroup.CustomeTextFiled.text ?? "",
                "CityID": LoCitycategoryID,
                "EmergencyContactName": EmergencyContactName.CustomeTextFiled.text ?? "",
                "EmergencyContactNo": EmergencyContactNo.CustomeTextFiled.text ?? "",
                "FirstName": FirstName.CustomeTextFiled.text ?? "",
                "LastName": lastName.CustomeTextFiled.text ?? "",
                "MaritalStatus": maritalStatus,
                "MiddleName": middleName.CustomeTextFiled.text ?? "",
                "PIN": LoPincode.CustomeTextFiled.text ?? "",
                "PermanentAddress1": PPHouseBuildingName.CustomeTextFiled.text ?? "",
                "PermanentAddress2": PPStreet.CustomeTextFiled.text ?? "",
                "PermanentAddress3": PPLandmark.CustomeTextFiled.text ?? "",
                "PermanentAddressPIN": PPPincode.CustomeTextFiled.text ?? "",
                "PermanentCityID": PpCitycategoryID,
                "PermanentStateID": PpSatatcategoryID,
                "Picture": base64EncodeString ,
                "RecruiterID": "Digitrac_0",
                "Skill": RoleforApplying.CustomeTextFiled.text ?? "",
                "StateID": LoSatatcategoryID,
                "TokenID": token
            ]

            viewModel.ProfileCreateVMAPI(props)
            
        }else{
            let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""

            let props: [String : Any] = [
                "Address1": LoHouseBuildingName.CustomeTextFiled.text ?? "",
                "Address2": LoStreet.CustomeTextFiled.text ?? "",
                "Address3": LoLandmark.CustomeTextFiled.text ?? "",
                "BloodGroup": BloodGroup.CustomeTextFiled.text ?? "",
                "BloodGroupId": "0",
                "Email": EmergencyContactName.CustomeTextFiled.text ?? "",
                "MaritalStatus": maritalStatus,
                "Mobile": EmergencyContactNo.CustomeTextFiled.text ?? "",
                "PIN": LoPincode.CustomeTextFiled.text ?? "",
                "PermanentAddress1": PPHouseBuildingName.CustomeTextFiled.text ?? "",
                "PermanentAddress2": PPStreet.CustomeTextFiled.text ?? "",
                "PermanentAddress3": PPLandmark.CustomeTextFiled.text ?? "",
                "PermanentAddressPIN": PPPincode.CustomeTextFiled.text ?? "",
                "InnovID": InnovID,
                "CityID": LoCitycategoryID,
                "StateID": LoSatatcategoryID,
                "PermanentCityID": PpCitycategoryID,
                "PermanentStateID": PpSatatcategoryID,
                ]
            
            print("\(props)")
            
            viewModel.ProfileUpdateVMAPI(props)
        }

    }
    
    @IBAction func ProfileButtonAction(_ sender: Any) {
        if personalInfoType == .create{
            ImagePickerManager().pickImage(self){ image,url  in
                //here is the image
                self.profileImageView.image = image
                self.profileImageView.contentMode = .scaleAspectFill
    //            let fileName = url.lastPathComponent
    //            _ = url.pathExtension
                self.base64EncodeString = self.convertImageToBase64String(img:image)
            }
        }
    }


    @IBAction func MarriedButtonAction(_ sender: Any) {
        MarriedButton.isSelected = true
        singleButton.isSelected = false
        DivorcedButton.isSelected = false
        widowButton.isSelected = false
    }
    @IBAction func SingleButtonAction(_ sender: Any) {
        singleButton.isSelected = true
        MarriedButton.isSelected = false
        DivorcedButton.isSelected = false
        widowButton.isSelected = false
    }
    
    @IBAction func DivorcesButtonAction(_ sender: Any) {
        DivorcedButton.isSelected = true
        MarriedButton.isSelected = false
        singleButton.isSelected = false
        widowButton.isSelected = false
    }
    
    @IBAction func widowButtonAction(_ sender: Any) {
        widowButton.isSelected = true
        MarriedButton.isSelected = false
        singleButton.isSelected = false
        DivorcedButton.isSelected = false

    }
    
    @IBAction func sameAslocalButtonAction(_ sender: Any) {
        sameAsLocalAddressButton.isSelected.toggle()
        if sameAsLocalAddressButton.isSelected{
            PPHouseBuildingName.CustomeTextFiled.text = LoHouseBuildingName.CustomeTextFiled.text
            PPStreet.CustomeTextFiled.text = LoStreet.CustomeTextFiled.text
            PPLandmark.CustomeTextFiled.text = LoLandmark.CustomeTextFiled.text
            PPPincode.CustomeTextFiled.text = LoPincode.CustomeTextFiled.text
            PPState.CustomeTextFiled.text = LoState.CustomeTextFiled.text
            PPCity.CustomeTextFiled.text = LoCity.CustomeTextFiled.text
        }else{
            PPHouseBuildingName.CustomeTextFiled.text = ""
            PPStreet.CustomeTextFiled.text = ""
            PPLandmark.CustomeTextFiled.text = ""
            PPPincode.CustomeTextFiled.text = ""
            PPState.CustomeTextFiled.text = ""
            PPCity.CustomeTextFiled.text = ""
        }
    }
    
}

// MARK: - Other Function
extension PersonalinFoViewController{
    @objc private func dismissButton() {
        print("dismiss")
        self.BloodGroup.deSelectedTextFiled(BloodGroup.CustomeTextFiled.text ?? "")
    }

    @objc private func bloodPopVC() {
        let itemsTitle = ["O+", "O-", "A+", "A-", "B+", "B-", "AB+", "AB-"]
        singleComponetPopupPickerView.cancelButton.addTarget(self, action: #selector(dismissButton), for: .touchUpInside)
        singleComponetPopupPickerView.pickerView.setValue(UIColor.black, forKeyPath: "textColor")

        singleComponetPopupPickerView.display(itemTitles: itemsTitle, doneHandler: {
            let selectedIndex = self.singleComponetPopupPickerView.pickerView.selectedRow(inComponent: 0)
            print("\(itemsTitle[selectedIndex])")
            self.BloodGroup.CustomeTextFiled.text = "\(itemsTitle[selectedIndex])"
            self.BloodGroup.deSelectedTextFiled(itemsTitle[selectedIndex])
        })
    }
    
    @objc private func statePopVC(local:Bool) {
        if self.SatatitemsTitle.count == 0{
            return
        }

        singleComponetPopupPickerView.cancelButton.addTarget(self, action: #selector(dismissButton), for: .touchUpInside)
        singleComponetPopupPickerView.pickerView.setValue(UIColor.black, forKeyPath: "textColor")

        singleComponetPopupPickerView.display(itemTitles: SatatitemsTitle, doneHandler: {
            let selectedIndex = self.singleComponetPopupPickerView.pickerView.selectedRow(inComponent: 0)
            print("\(self.SatatitemsTitle[selectedIndex])")
            let list3  =  self.Satatcategory.filter{ ($0.StateName?.contains(self.SatatitemsTitle[selectedIndex]))! }
            print("\(list3)")
            
            if local{
                self.LoState.CustomeTextFiled.text = "\(self.SatatitemsTitle[selectedIndex])"
                self.LoState.deSelectedTextFiled(self.SatatitemsTitle[selectedIndex])
                self.LoSatatcategoryID = "\(list3.first?.StateID ?? 0)"
            }else{
                self.PPState.CustomeTextFiled.text = "\(self.SatatitemsTitle[selectedIndex])"
                self.PPState.deSelectedTextFiled(self.SatatitemsTitle[selectedIndex])
                self.PpSatatcategoryID = "\(list3.first?.StateID ?? 0)"
            }
        })
    }
    
    @objc private func cityPopVC(local:Bool) {
        if self.CityitemsTitle.count == 0{
            return
        }

        singleComponetPopupPickerView.cancelButton.addTarget(self, action: #selector(dismissButton), for: .touchUpInside)
        singleComponetPopupPickerView.pickerView.setValue(UIColor.black, forKeyPath: "textColor")

        singleComponetPopupPickerView.display(itemTitles: CityitemsTitle, doneHandler: {
            let selectedIndex = self.singleComponetPopupPickerView.pickerView.selectedRow(inComponent: 0)
            print("\(self.CityitemsTitle[selectedIndex])")
            let list3  =  self.Citycategory.filter{ ($0.CityName?.contains(self.CityitemsTitle[selectedIndex]))! }
            
            print("\(list3)")
            
            if local{
                self.LoCity.CustomeTextFiled.text = "\(self.CityitemsTitle[selectedIndex])"
                self.LoCity.deSelectedTextFiled(self.CityitemsTitle[selectedIndex])
                self.LoCitycategoryID = "\(list3.first?.CityID ?? 0)"

            }else{
                self.PPCity.CustomeTextFiled.text = "\(self.CityitemsTitle[selectedIndex])"
                self.PPCity.deSelectedTextFiled(self.CityitemsTitle[selectedIndex])
                self.PpCitycategoryID = "\(list3.first?.CityID ?? 0)"
            }
        })
    }
}

extension PersonalinFoViewController: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {    //delegate method
        if textField == FirstName.CustomeTextFiled{
            FirstName.errorText = ""
            FirstName.selectedTextFiled()
        }else if textField == middleName.CustomeTextFiled{
            middleName.errorText = ""
            middleName.selectedTextFiled()
        }else if textField == lastName.CustomeTextFiled{
            lastName.errorText = ""
            lastName.selectedTextFiled()
        }else if textField == EmergencyContactNo.CustomeTextFiled{
            EmergencyContactNo.errorText = ""
            EmergencyContactNo.selectedTextFiled()
        }else if textField == EmergencyContactName.CustomeTextFiled{
            EmergencyContactName.errorText = ""
            EmergencyContactName.selectedTextFiled()
        }else if textField == BloodGroup.CustomeTextFiled{
            BloodGroup.errorText = ""
            BloodGroup.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                self.bloodPopVC()
            }
        } else if textField == RoleforApplying.CustomeTextFiled{
            RoleforApplying.errorText = ""
            RoleforApplying.selectedTextFiled()
        }else if textField == LoHouseBuildingName.CustomeTextFiled{
            LoHouseBuildingName.errorText = ""
            LoHouseBuildingName.selectedTextFiled()
        }else if textField == LoStreet.CustomeTextFiled{
            LoStreet.errorText = ""
            LoStreet.selectedTextFiled()
        }else if textField == LoLandmark.CustomeTextFiled{
            LoLandmark.errorText = ""
            LoLandmark.selectedTextFiled()
        }else if textField == LoPincode.CustomeTextFiled{
            LoPincode.errorText = ""
            LoPincode.selectedTextFiled()
        }else if textField == PPHouseBuildingName.CustomeTextFiled{
            PPHouseBuildingName.errorText = ""
            PPHouseBuildingName.selectedTextFiled()
        }else if textField == PPStreet.CustomeTextFiled{
            PPStreet.errorText = ""
            PPStreet.selectedTextFiled()
        }else if textField == PPLandmark.CustomeTextFiled{
            PPLandmark.errorText = ""
            PPLandmark.selectedTextFiled()
        }else if textField == PPPincode.CustomeTextFiled{
            PPPincode.errorText = ""
            PPPincode.selectedTextFiled()
        }else if textField == LoState.CustomeTextFiled{
            LoState.errorText = ""
            LoState.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                self.statePopVC(local: true)
            }
        }else if textField == LoCity.CustomeTextFiled{
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            
            if LoSatatcategoryID != "0"{
                LoCity.errorText = ""
                LoCity.selectedTextFiled()
                local = true
                viewModel.GetCityVMAPI(LoSatatcategoryID)
            
            }
        }else if textField == PPState.CustomeTextFiled{
            PPState.errorText = ""
            PPState.selectedTextFiled()
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    //call any function
                self.statePopVC(local: false)
            }
        }else if textField == PPCity.CustomeTextFiled{
            DispatchQueue.main.async {
                textField.resignFirstResponder()
            }
            if PpSatatcategoryID != "0"{
                PPCity.errorText = ""
                PPCity.selectedTextFiled()
                
                local = false
                viewModel.GetCityVMAPI(PpSatatcategoryID)
            }
        }
        
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        // return YES to allow editing to stop and to resign first responder status. NO to disallow the editing session to end
        print("TextField should snd editing method called")
        if textField == FirstName.CustomeTextFiled{
            FirstName.deSelectedTextFiled(textField.text ?? "")
        }else if textField == middleName.CustomeTextFiled{
            middleName.deSelectedTextFiled(textField.text ?? "")
        }else if textField == lastName.CustomeTextFiled{
            lastName.deSelectedTextFiled(textField.text ?? "")
        }else if textField == EmergencyContactNo.CustomeTextFiled{
            EmergencyContactNo.deSelectedTextFiled(textField.text ?? "")
        }else if textField == EmergencyContactName.CustomeTextFiled{
            EmergencyContactName.deSelectedTextFiled(textField.text ?? "")
        }else if textField == RoleforApplying.CustomeTextFiled{
            RoleforApplying.deSelectedTextFiled(textField.text ?? "")
        }else if textField == LoHouseBuildingName.CustomeTextFiled{
            LoHouseBuildingName.deSelectedTextFiled(textField.text ?? "")
        }else if textField == LoStreet.CustomeTextFiled{
            LoStreet.deSelectedTextFiled(textField.text ?? "")
        }else if textField == LoLandmark.CustomeTextFiled{
            LoLandmark.deSelectedTextFiled(textField.text ?? "")
        }else if textField == LoPincode.CustomeTextFiled{
            LoPincode.deSelectedTextFiled(textField.text ?? "")
        }else if textField == PPHouseBuildingName.CustomeTextFiled{
            PPHouseBuildingName.deSelectedTextFiled(textField.text ?? "")
        }else if textField == PPStreet.CustomeTextFiled{
            PPStreet.deSelectedTextFiled(textField.text ?? "")
        }else if textField == PPLandmark.CustomeTextFiled{
            PPLandmark.deSelectedTextFiled(textField.text ?? "")
        }else if textField == PPPincode.CustomeTextFiled{
            PPPincode.deSelectedTextFiled(textField.text ?? "")
        }
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == FirstName.CustomeTextFiled{
            FirstName.CustomeTextFiled.resignFirstResponder()
        }else if textField == middleName.CustomeTextFiled{
            middleName.CustomeTextFiled.resignFirstResponder()

        }else if textField == lastName.CustomeTextFiled{
            lastName.CustomeTextFiled.resignFirstResponder()

        }else if textField == EmergencyContactNo.CustomeTextFiled{
            EmergencyContactNo.CustomeTextFiled.resignFirstResponder()

        }else if textField == EmergencyContactName.CustomeTextFiled{
            EmergencyContactName.CustomeTextFiled.resignFirstResponder()

        }else if textField == RoleforApplying.CustomeTextFiled{
            RoleforApplying.CustomeTextFiled.resignFirstResponder()

        }else if textField == LoHouseBuildingName.CustomeTextFiled{
            LoHouseBuildingName.CustomeTextFiled.resignFirstResponder()

        }else if textField == LoStreet.CustomeTextFiled{
            LoStreet.CustomeTextFiled.resignFirstResponder()

        }else if textField == LoLandmark.CustomeTextFiled{
            LoLandmark.CustomeTextFiled.resignFirstResponder()

        }else if textField == PPHouseBuildingName.CustomeTextFiled{
            PPHouseBuildingName.CustomeTextFiled.resignFirstResponder()

        }else if textField == PPStreet.CustomeTextFiled{
            PPStreet.CustomeTextFiled.resignFirstResponder()

        }else if textField == PPLandmark.CustomeTextFiled{
            PPLandmark.CustomeTextFiled.resignFirstResponder()

        }
        
        return true
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        let currentString: NSString = (textField.text ?? "") as NSString
        let newString: NSString =
           currentString.replacingCharacters(in: range, with: string) as NSString
        if textField == LoPincode.CustomeTextFiled || textField == PPPincode.CustomeTextFiled{
            return newString.length <= 6
        }else if textField == EmergencyContactNo.CustomeTextFiled{
            if  newString != ""{
                EmergencyContactNo.cc_customeTextFiledLeading.constant = 40
                EmergencyContactNo.countryLabel.isHidden = false
            } else {
                EmergencyContactNo.cc_customeTextFiledLeading.constant = 16
                EmergencyContactNo.countryLabel.isHidden = true
            }
            return newString.length <= 10
        }else if textField == self.FirstName.CustomeTextFiled || textField == self.middleName.CustomeTextFiled || textField == self.lastName.CustomeTextFiled || textField == self.LoHouseBuildingName.CustomeTextFiled || textField == self.LoStreet.CustomeTextFiled || textField == self.LoLandmark.CustomeTextFiled || textField == self.PPHouseBuildingName.CustomeTextFiled || textField == self.PPStreet.CustomeTextFiled || textField == self.PPLandmark.CustomeTextFiled{
            let cs = NSCharacterSet(charactersIn: ACCEPTABLE_CHARACTERS).inverted
            let filtered = string.components(separatedBy: cs).joined(separator: "")

            return (string == filtered)
        }else if personalInfoType == .create && textField == self.EmergencyContactName.CustomeTextFiled{
            let cs = NSCharacterSet(charactersIn: ACCEPTABLE_CHARACTERS).inverted
            let filtered = string.components(separatedBy: cs).joined(separator: "")

            return (string == filtered)
        }
        else{
            return true
        }
       
    }
    
}

//MARK:KeyBoard handling
//extension PersonalinFoViewController:ScrollViewKeyboardDelegate {
//    var scrollView: UIScrollView? {
//        get {
//            return scrollViewOutlet
//        }
//        set {
//            exscrollView = newValue
//        }
//    }
//    
//}

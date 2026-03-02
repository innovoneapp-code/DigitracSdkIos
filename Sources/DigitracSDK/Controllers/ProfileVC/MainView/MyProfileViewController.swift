//
//  MyProfileViewController.swift
//  DigiTrac
//
//  Created by Hiren on 03/10/21.
//

import UIKit
//import PopItUp

class MyProfileViewController: UIViewController {

    @IBOutlet weak var mainTableView: UITableView!{
        didSet{
            mainTableView.delegate = self
            mainTableView.dataSource = self
            mainTableView.register(ProfileHeaderTableViewCell.nib, forCellReuseIdentifier:ProfileHeaderTableViewCell.reuseIdentifier)
            mainTableView.register(ProfileContainTableViewCell.nib, forCellReuseIdentifier:ProfileContainTableViewCell.reuseIdentifier)
        }
    }
    @IBOutlet weak var headerViewBg: UIView!

    var profileData:[String:Any] = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]
    
    var profileArray:[[String:String]] = [[:]]
    var profileHeader :[String:String] = [:]
    private var viewModel: ProfileViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel = ProfileViewModel()
        setHeaderColor()
        setupViewModel()
        profileUpdateData()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)

        // Do any additional setup after loading the view.
    }
    
    private func setHeaderColor() {
        if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
            headerViewBg.backgroundColor = UIColor(hexString: color)
        }
    }
    
    private func setupViewModel() {
        viewModel.didRecivedProfileData = {[weak self] in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.profileData = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]
                strongSelf.profileUpdateData()
            }
        }
        
        viewModel.didReceiveDeleteProfileData = {[weak self] response in
            guard let strongSelf = self else {return}
            if let msg = response.Message, msg != ""{
                if let topController = UIApplication.topViewController(){
                    AlertIndicator_Toast.sharedInstance.showToast(msg, vc: topController)
                }
            }
            
            if let status = response.Status , status.capitalized == "Success"{
                UserDefaults.standard.removeUserDefault(key: "InnovID")
                UserDefaults.standard.removeUserDefault(key: "TokenID")
                UserDefaults.standard.setLoggedIn(value: false)
                UserDefaults.standard.removeUserDefault(key: "Profile")
                UserDefaults.standard.resetDefaults()
                
                //strongSelf.callLandingViewController()
            }
        }
    }
    
    func profileUpdateData(){
        let Clientdata = profileData["ClientName"] as? String ?? ""
        let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
        let reportingManager = profileData["ReportingManager"] as? String ?? ""
        let EmployeeID = profileData["GNETAssociateID"] as? String ?? "0"
        let AadharNo = profileData["AdharCard"] as? String ?? ""
        let doB = profileData["DOB"] as? String ?? ""
        let Mobile = UserDefaults.standard.fetchString(key: "Mobile") as? String ?? ""
        let Email = profileData["Email"] as? String ?? ""
        var Gender = profileData["Gender"] as? String ?? ""
        let Address1 = profileData["Address1"] as? String ?? ""
        let Address2 = profileData["Address2"] as? String ?? ""
        let Address3 = profileData["Address3"] as? String ?? ""
        let Address = "\(Address1), \(Address2), \(Address3)"
        let City = profileData["CityName"] as? String ?? ""
        let State = profileData["StateName"] as? String ?? ""
        let Pincode = profileData["Pincode"] as? String ?? ""
        let uanNum = profileData["NewUANNo"] as? String ?? ""
        let esicNum = profileData["NewESICNo"] as? String ?? ""
        let pfNum = profileData["NewPFNo"] as? String ?? ""
        let bg = profileData["BloodGroup"] as? String ?? ""
        let matstatus = profileData["MaritalStatus"] as? String ?? ""
        
        
        if Gender == "M" || Gender == "m"{
            Gender = "Male"
        }else if Gender == "F" || Gender == "f"{
            Gender = "Female"
        }else{
            Gender = "Others"
        }


        profileArray = [["Name":"Client", "Sub": Clientdata],["Name":"Reporting Manager", "Sub": reportingManager],["Name":"Innov ID", "Sub": InnovID],["Name":"Employee ID", "Sub": EmployeeID],["Name":"Aadhar No.", "Sub": AadharNo],["Name":"Date of Birth", "Sub": doB],["Name":"Mobile No", "Sub": Mobile],["Name":"Email ID", "Sub": Email],["Name":"Gender", "Sub": Gender],["Name":"Martial Status", "Sub": matstatus],["Name":"Blood Group", "Sub": bg],["Name":"Address", "Sub": Address],["Name":"City", "Sub": City],["Name":"State", "Sub": State],["Name":"Pincode", "Sub": Pincode],["Name":"UAN number", "Sub": uanNum],["Name":"ESIC number", "Sub": esicNum], ["Name":"PF number", "Sub": pfNum]]
        
        let fname = profileData["AssociateFirstName"] as? String ?? ""
        let lname = profileData["AssociateLastName"] as? String ?? ""
        let PImage = UserDefaults.standard.fetchString(key: "Image") as? String ?? ""
        let Designation = profileData["Designation"] as? String ?? ""
        let Hobbies = profileData["Hobbies"] as? String ?? ""


        profileHeader = ["Name":fname + " " + lname,"PImage": PImage, "Designation" : Designation,"Hobbies":Hobbies]
        mainTableView.reloadData()
      
    }
    
    func callLandingViewController(){
        
//        let viewcontroller : LandingViewController = mainStroyBoard.instantiateViewController(withIdentifier: "LandingViewController") as! LandingViewController
//        let navigationController = UINavigationController(rootViewController: viewcontroller)
//        ApplicationDelegate.window = UIWindow(frame: UIScreen.main.bounds)
//        ApplicationDelegate.window!.rootViewController = navigationController
//        ApplicationDelegate.window!.makeKeyAndVisible()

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
extension MyProfileViewController{
    @IBAction func backButtonAction(_ sender: Any) {
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true)
    }
    @IBAction func logOutButtonAction(_ sender: Any) {
//        presentPopup(LogoutPOPViewController(),
//                     animated: true,
//                     backgroundStyle: .blur(.dark), // present the popup with a blur effect has background
//                     constraints: [.width(300), .height(200)], // fix leading edge and the width
//                     transitioning: .slide(.bottom), // the popup come and goes from the left side of the screen
//                     autoDismiss: true, // when touching outside the popup bound it is not dismissed
//                     completion: nil)
    }
    
    @objc func editProfileButtonAction(){
        
        guard let topController = UIApplication.topViewController() else { return }
        let vc = PersonalinFoViewController(nibName: "PersonalinFoViewController", bundle: Bundle.module)
        vc.delegate = self
        vc.personalInfoType = .edit
        vc.modalPresentationStyle = .fullScreen
        vc.modalTransitionStyle = .crossDissolve
        topController.present(vc, animated: true)
    }
    
    @objc func deleteProfileButtonAction(){
        //1. Create the alert controller.
        let alert = UIAlertController(title: "Delete Account!", message: "Are you sure you want to permanently delete your account?", preferredStyle: .alert)
        

        //2. Add the text field. You can configure it however you need.
        alert.addTextField { (textField) in
            textField.placeholder = "Reason"
            textField.addTarget(self, action: #selector(self.textChanged(_:)), for: .editingChanged)
        }
        
       

        // 3. Grab the value from the text field, and print it when the user clicks OK.
        alert.addAction(UIAlertAction(title: "Yes", style: .default, handler: { [weak alert] (_) in
            let textField = alert?.textFields![0] // Force unwrapping because we know it exists.
            print("Text field: \(textField?.text ?? "")")
            
            if let reason = textField?.text, reason != "" {
                self.viewModel.ProfileDeleteVMAPI(reason)
            }
        }))
        
        alert.addAction(UIAlertAction(title: "No", style: .cancel, handler: nil))
        
        alert.actions[0].isEnabled = false

        // 4. Present the alert.
        self.present(alert, animated: true, completion: nil)
    }
    
    @objc func textChanged(_ sender: Any) {
        let tf = sender as! UITextField
        var resp : UIResponder! = tf
        while !(resp is UIAlertController) { resp = resp.next }
        let alert = resp as! UIAlertController
        alert.actions[0].isEnabled = (tf.text != "")
    }
}

extension MyProfileViewController:UITableViewDelegate,UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0{
            return 1
        }else if section == 1{
            return profileArray.count
        }else{
            return 0
        }
        
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Swift 4.2 onwards
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat
    {
        var height:CGFloat = 0.0
        if indexPath.section == 0{
            if profileHeader.isEmpty{
                height =  250
            }
        }else{
            if profileArray.count > 0{
                height =  40
            }
        }
        
        return height
        
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 0
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForHeaderInSection section: Int) -> CGFloat {
        return 0
    }
    
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        return UIView()
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0{
            let cell = tableView.dequeueReusableCell(withIdentifier: ProfileHeaderTableViewCell.reuseIdentifier) as! ProfileHeaderTableViewCell
            cell.loadCell(profileHeader)
            cell.editProfileButton.addTarget(self, action: #selector(editProfileButtonAction), for: .touchUpInside)
            cell.deleteProfileButton.addTarget(self, action: #selector(deleteProfileButtonAction), for: .touchUpInside)
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: ProfileContainTableViewCell.reuseIdentifier) as! ProfileContainTableViewCell
            let data = profileArray[indexPath.row]
            cell.pTitleLabel.text = data["Name"]
            cell.pSubTitleLabel.text = data["Sub"]
            return cell
        }
        
    }
}

extension MyProfileViewController:PersonalinFoViewDelegate{
    nonisolated func profileViewApiCall() {
        if #available(iOS 13.0, *) {
            Task { @MainActor in
                viewModel.profileVMAPI()
            }
        } else {
            // Fallback on earlier versions
        }
    }
    
}


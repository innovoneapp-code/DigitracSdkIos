//
//  PFESICViewController.swift
//  DigiTrac
//
//  Created by Hiren on 07/10/21.
//

import UIKit
//import PopItUp

class PFESICViewController: UIViewController {

    @IBOutlet weak var mainTableView: UITableView!{
        didSet{
            mainTableView.delegate = self
            mainTableView.dataSource = self
            mainTableView.register(PFESICTableViewCell.nib, forCellReuseIdentifier:PFESICTableViewCell.reuseIdentifier)
        }
    }
    
    let pfArray:[[String:String]] = [["Name":"PF/UAN", "Sub": "PFESICInsurance"],["Name":"ESIC card", "Sub": "ESICcard"],["Name":"ESIC Medical card", "Sub": "ESICMedicalcard"],["Name":"Medical card", "Sub": "Medicalcard"]]
    
    let profileData:[String:Any] = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]
    
    private var viewModel: PFESICViewModel!
    var firstName:String = ""
    var lastName:String = ""
    var uanNo:String = ""
    var eSIC:String = ""
    var eSICMedicalCard:String = ""
    var MedicalCard:String = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel = PFESICViewModel()
        setupViewModel()
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        self.setUpTitleBar()
        UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)

    }
    
    private func setUpTitleBar(){
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    private func setupViewModel() {

        if let associatId = profileData["GNETAssociateID"] as? String, associatId != ""{
            viewModel.PFESICVMAPI(associatId)
        }
        
        firstName = profileData["AssociateFirstName"] as? String ?? ""
        lastName = profileData["AssociateLastName"] as? String ?? ""
        uanNo = profileData["NewUANNo"] as? String ?? ""
       
        viewModel.didReceiveESICData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            if let imageArray = data.ImageArr{
                strongSelf.eSIC = imageArray
            }
            
            
            print("ESICAPI:\(strongSelf.eSIC)")
           
        }
        
        viewModel.didReceiveESICMedicalcardData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            if let imageArray = data.ImageArr{
                strongSelf.eSICMedicalCard = imageArray
            }
            
            
            print("ESICMedicalcardAPI:\(strongSelf.eSICMedicalCard)")
        }
        
        viewModel.didReceiveMedicalcardData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            if let imageArray = data.ImageArr{
                strongSelf.MedicalCard = imageArray
            }
            
            print("MedicalcardAPI:\(strongSelf.MedicalCard)")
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

// MARK:- ---> UIButton Action
extension PFESICViewController{
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func PFPOP(){
        guard let topController = UIApplication.topViewController() else {return}
        let vc = PFViewController()
        vc.modalPresentationStyle = .custom
        
        vc.nameLabel.text = firstName + " " + lastName
        vc.pfLabel.text = uanNo
        vc.transitioningDelegate = vc
        topController.present(vc, animated: true)
    }
}

extension PFESICViewController:UITableViewDelegate,UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return pfArray.count
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Swift 4.2 onwards
        return 80
    }
    

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: PFESICTableViewCell.reuseIdentifier) as! PFESICTableViewCell
        let data = pfArray[indexPath.row]
        cell.onTitleLabel.text = data["Name"]
        cell.onContainImageView.image = UIImage(named: data["Sub"] ?? "", in: Bundle.module, compatibleWith: nil)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.row == 0{
            PFPOP()
            return
        }
        
        let vc = WebViewController()
        
        if indexPath.row == 1{
            if eSIC == ""{
                AlertIndicator_Toast.sharedInstance.showToast("ESIC data not found.", vc: self)

                return
            }
            vc.containUrl = eSIC
            vc.headerName = "ESIC card"
        }else if indexPath.row == 2{
            if eSICMedicalCard == ""{
                AlertIndicator_Toast.sharedInstance.showToast("ESIC Medical card data not found.", vc: self)

                return
            }
            vc.containUrl = eSICMedicalCard
            vc.headerName = "ESIC Medical card"
        }else if indexPath.row == 3{
            if MedicalCard == ""{
                AlertIndicator_Toast.sharedInstance.showToast("Medical card data not found.", vc: self)

                return
            }
            vc.containUrl = MedicalCard
            vc.headerName = "Medical card"
        }

        guard let topController = UIApplication.topViewController() else {return}

        topController.navigationController?.pushViewController(vc, animated: true)
    }
}

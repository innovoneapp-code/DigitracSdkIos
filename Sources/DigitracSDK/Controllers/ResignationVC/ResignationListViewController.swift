//
//  ResignationListViewController.swift
//  DigiTrac
//
//  Created by Hiren Parekh on 12/08/22.
//

import UIKit

class ResignationListViewController: UIViewController {
    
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
            mainTableView.register(ResignationTableViewCell.nib, forCellReuseIdentifier:ResignationTableViewCell.reuseIdentifier)
        }
    }
    
    @IBOutlet weak var headerViewBg: UIView! {
        didSet {
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                headerViewBg.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    
    private var viewModel: ResignationViewModel!
    var resignationArray = [ResignationListModel]()

    override func viewDidLoad() {
        super.viewDidLoad()
        viewModel = ResignationViewModel()
        setupViewModel()
        // Do any additional setup after loading the view.
    }
    
    
    private func setupViewModel() {
        
        if !Reachability.isConnectedToNetwork() {
            self.noInternetView.isHidden = false
            self.noInternetView.setViewData(.noInternet)
            return
        }
        
        self.noInternetView.isHidden = true
        viewModel.ResignationListVMAPI()
        
        viewModel.didReceiveResignationListData = {[weak self] data in
            guard let strongSelf = self else {return}

            DispatchQueue.main.async {
                strongSelf.resignationArray = data
                strongSelf.mainTableView.reloadData()
            }

        }

        viewModel.noDataRecieved = {[weak self] in
            guard let strongSelf = self else {return}
            strongSelf.noInternetView.isHidden = false
            strongSelf.noInternetView.setViewData(.noData)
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
        
    }


    @IBAction func revokeButtonAction(_ sender: Any) {
        guard let topController = UIApplication.topViewController() else {return}
        let vc = RevokeResignationViewController()
        vc.revokeReasonViewText = { (reason) -> Void in
            print("Revoke Reason:\(reason)")
            let GnetAssociateID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""
//            let formatter = DateFormatter()
//            formatter.dateFormat = "dd-MMM-yyyy"
//            let TodayDate = formatter.string(from: Date())
            
            var param : [String:Any] = [:]
            param["DateOfResignation"] = self.resignationArray.first?.DateOfResignation
            param["Reason"] = reason
            param["GNETAssociateId"] = GnetAssociateID
            self.viewModel.RevokeResignationInsertVMAPI(param)
        }
        vc.modalPresentationStyle = .custom
        vc.transitioningDelegate = vc
        topController.present(vc, animated: true)
        
    }
    @IBAction func backButtonAction(_ sender: Any) {
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true)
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

extension ResignationListViewController:UITableViewDelegate,UITableViewDataSource{
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return resignationArray.count
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Swift 4.2 onwards
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200
    }
    

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ResignationTableViewCell.reuseIdentifier) as! ResignationTableViewCell
        cell.loadCell(model: resignationArray[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
    }
}


extension ResignationListViewController:NoInternetViewDelegate{
    func retry() {
        setupViewModel()
    }
}

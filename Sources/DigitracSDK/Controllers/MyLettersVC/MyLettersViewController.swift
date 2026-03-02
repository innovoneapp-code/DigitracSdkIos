//
//  MyLettersViewController.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import UIKit

class MyLettersViewController: UIViewController {

    @IBOutlet weak var mainTableView: UITableView!{
        didSet{
            mainTableView.delegate = self
            mainTableView.dataSource = self
            mainTableView.register(PFESICTableViewCell.nib, forCellReuseIdentifier:PFESICTableViewCell.reuseIdentifier)
        }
    }
    @IBOutlet weak var headerViewBg: UIView!
    
    var lettersContainArray = [HomeContainModel]()
    private var viewModel: MylettersViewModel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lettersContainArray = [
            HomeContainModel(name: "Candidate LOI", image:"CandidateLOI", isShow:true, destination: nil),
            HomeContainModel(name: "Offer Letter", image:"Offerletter", isShow:true, destination: nil),
            HomeContainModel(name: "Other Letter", image:"otherletter", isShow:true, destination: nil),
            HomeContainModel(name: "Form 16", image:"Offerletter", isShow:true, destination: nil),
            HomeContainModel(name: "Salary Revision Letter", image:"otherletter", isShow:true, destination: nil)
        ]
        mainTableView.reloadData()
        viewModel = MylettersViewModel()
        setHeaderColor()
        setupViewModel()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)

        // Do any additional setup after loading the view.
    }
    
    private func setHeaderColor() {
        if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
            headerViewBg.backgroundColor = UIColor(hexString: color)
        }
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        //self.navigationController?.popViewController(animated: true)
        self.dismiss(animated: true)
    }
    
    private func setupViewModel() {
        viewModel.didReceiveSalaryRevisionData = {[weak self] data in
            guard self != nil else {return}

            DispatchQueue.main.async {
                guard let imageUrl = data.ImageArr else {
                    if let topController = UIApplication.topViewController(){
                        AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController)
                    }
                    return
                }
                
                let vc = WebViewController()

                vc.containUrl = imageUrl
                vc.headerName = "Salary Revision Letter"

                guard let topController = UIApplication.topViewController() else {return}

                topController.navigationController?.pushViewController(vc, animated: true)
            }
        }
        
        viewModel.noDataRecieved = {[weak self] in
            guard let strongSelf = self else {return}
            if let topController = UIApplication.topViewController(){
                AlertIndicator_Toast.sharedInstance.showToast("No data Found", vc: topController)
            }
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

extension MyLettersViewController:UITableViewDelegate,UITableViewDataSource{
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return lettersContainArray.count
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        // Swift 4.2 onwards
        return 80
    }
    

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: PFESICTableViewCell.reuseIdentifier) as! PFESICTableViewCell
        let data = lettersContainArray[indexPath.row]
        cell.onTitleLabel.text = data.name
        cell.onContainImageView.image = UIImage(named: data.image, in: Bundle.module, compatibleWith: nil)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let topController = UIApplication.topViewController() else {return}
        let data = lettersContainArray[indexPath.row]
        
        if data.name == "Salary Revision Letter"{
            viewModel.salaryRevisonVMAPI()
        }else{
            let vc = MyLettersDetailViewController(nibName: "MyLettersDetailViewController", bundle: Bundle.module)
            vc.headerName = data.name
            vc.modalPresentationStyle = .fullScreen
            vc.modalTransitionStyle = .crossDissolve
            topController.present(vc, animated: true)
        }
        
    }
}





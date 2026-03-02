//
//  ResignationBaseViewController.swift
//  DigiTrac
//
//  Created by Hiren Parekh on 12/08/22.
//

import UIKit

class ResignationBaseViewController: UIViewController {
    
    @IBOutlet weak var mainTableView: UITableView!{
        didSet{
            mainTableView.delegate = self
            mainTableView.dataSource = self
            mainTableView.register(PFESICTableViewCell.nib, forCellReuseIdentifier:PFESICTableViewCell.reuseIdentifier)
        }
    }
    
    @IBOutlet weak var headerViewBg: UIView! {
        didSet {
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                headerViewBg.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    
    var lettersContainArray = [HomeContainModel]()
    var newResignation:Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if newResignation{
            lettersContainArray = [
                HomeContainModel(name: "Resignation New", image: "Resignation", isShow: true, destination: nil),
                HomeContainModel(name: "View Resignation", image: "CandidateLOI", isShow: true, destination: nil)
            ]
        }else{
            lettersContainArray = [
//                HomeContainModel(name: "Resignation", image:"Resignation", isShow:true,vc: ""),
//                HomeContainModel(name: "View Resignation", image:"CandidateLOI", isShow:true, vc: ""),
                HomeContainModel(name: "Resignation", image: "Resignation", isShow: true, destination: nil),
                HomeContainModel(name: "View Resignation", image: "CandidateLOI", isShow: true, destination: nil)
            ]
        }
       
        mainTableView.reloadData()
        //UIApplication.shared.statusBarUIView?.backgroundColor = UIColor(red: 0/255, green: 87/255, blue: 249/255, alpha: 1)

        // Do any additional setup after loading the view.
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

extension ResignationBaseViewController:UITableViewDelegate,UITableViewDataSource{
    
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
        if indexPath.row == 0{
            let vc = ResignationViewController(nibName: "ResignationViewController", bundle: Bundle.module)
            vc.newResignation = newResignation
            vc.modalTransitionStyle = .crossDissolve
            vc.modalPresentationStyle = .fullScreen
            topController.present(vc, animated: true)
        }else{
            let vc = ResignationListViewController(nibName: "ResignationListViewController", bundle: Bundle.module)
            vc.modalTransitionStyle = .crossDissolve
            vc.modalPresentationStyle = .fullScreen
            topController.present(vc, animated: true)
        }
    }
}

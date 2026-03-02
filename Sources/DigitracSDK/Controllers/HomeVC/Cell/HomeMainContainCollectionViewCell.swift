//
//  HomeMainContainCollectionViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 05/10/21.
//

import UIKit
import SafariServices

protocol HomeMainContainCollectionViewDelegate: AnyObject {
    func callNotVC()
}

class HomeMainContainCollectionViewCell: UICollectionViewCell {
    
    static let reuseIdentifier = "HomeMainContainCollectionViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "HomeMainContainCollectionViewCell", bundle: Bundle.module)
        }
    }
    
    
    @IBOutlet weak var mainCollectionView: UICollectionView! {
        didSet {
            mainCollectionView.delegate = self
            mainCollectionView.dataSource = self
            mainCollectionView.register(HomeContainCollectionViewCell.nib, forCellWithReuseIdentifier: HomeContainCollectionViewCell.reuseIdentifier)
        }
    }
    
    var dataArray:[HomeContainModel] = []
    
    weak var delegate: HomeMainContainCollectionViewDelegate?

    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func loadCell(_ data:[HomeContainModel]){
        dataArray = data
        mainCollectionView.reloadData()
    }

}

extension HomeMainContainCollectionViewCell:UICollectionViewDelegate,UICollectionViewDataSource{
    
     func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataArray.count
    }
    
     func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: HomeContainCollectionViewCell.reuseIdentifier,
            for: indexPath) as! HomeContainCollectionViewCell
        cell.loadCell(dataArray[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        guard let topController = UIApplication.topViewController() else { return }
        
        let data = dataArray[indexPath.row]
        
        //guard let vc = data.destination?() else { return }
        if let vc = data.destination?() {
            vc.modalPresentationStyle = .fullScreen
            vc.modalTransitionStyle = .crossDissolve
            topController.present(vc, animated: true)
        }else if data.name == "Investment Declaration"{
            let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
            var mainUrl = ""
            if let url = UserDefaults.standard.fetchString(key: "TaxDeclarationUrl") as? String, url != "" {
                mainUrl = url
            }else{
                mainUrl = "https://Innov.fmdigione.com/AssociateTax/AssociateTaxForMobile?innovid=\(InnovID)"
            }
            let svc = SFSafariViewController(url: URL(string:mainUrl + "?innovid=\(InnovID)")!)
            topController.present(svc, animated: true, completion: nil)
        }else {return}
    }

       
//        if data.vc != ""{
//            let myclass = ApplicationDelegate.classFromString(data.vc) as! UIViewController.Type
//            let vc = myclass.init()
//            if(data.name == "Instant Salary") {
//                (vc as? WebViewController)?.refyneSelected = true
//            }else if (data.name == "New View Attendance") {
//                (vc as? ViewAttendaceViewController)?.from = "New View Attendance"
//            }else if data.name == "View Reimbursement"{
//                (vc as? ReimbursementsBaseViewController)?.reimburs = .new
//            }else if data.name == "Resignation New"{
//                (vc as? ResignationBaseViewController)?.newResignation = true
//            }else if data.name == "View Calendar"{
//                (vc as? NewTimeSheetViewController)?.attendaType = .view
//            }
//            topController.navigationController?.pushViewController(vc, animated: true)
//        }else{
//            if data.name == "Customer id card"{
//                let vc = WebViewController()
//                let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
//
//                vc.containUrl = "https://innov.fmdigione.com/VIEWIDCARD/IdCard?innovid=\(InnovID)"
//                vc.headerName = "Customer Id Card"
//
//                guard let topController = UIApplication.topViewController() else {return}
//
//                topController.navigationController?.pushViewController(vc, animated: true)
//            } else if data.name == "Investment Declaration"{
//                let InnovID = UserDefaults.standard.fetchString(key: "InnovID") as? String ?? ""
//                let url = UserDefaults.standard.fetchString(key: "TaxDeclarationUrl") as? String ?? "https://Innov.fmdigione.com/AssociateTax/AssociateTaxForMobile?innovid=\(InnovID)"
//                let svc = SFSafariViewController(url: URL(string:url + "?innovid=\(InnovID)")!)
//                                                 
//                guard let topController = UIApplication.topViewController() else {return}
//                                                 
//                topController.present(svc, animated: true, completion: nil)
//            }else{
//                if let _delegate = delegate{
//                    _delegate.callNotVC()
//                }
//            }
//            
//        }
       
    //}

}

extension HomeMainContainCollectionViewCell: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let width :CGFloat = UIScreen.main.bounds.size.width / 3.2
        let height:CGFloat = width
        return .init(width: width, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .init(top: 0, left: 0, bottom: 0, right: 0)
    }
}


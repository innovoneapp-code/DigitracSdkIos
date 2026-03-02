//
//  HomeMainBannerCollectionViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import UIKit
//import AutoScrollCollectionView
import SafariServices

class HomeMainBannerCollectionViewCell: UICollectionViewCell {
    
    static let reuseIdentifier = "HomeMainBannerCollectionViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "HomeMainBannerCollectionViewCell", bundle: nil)
        }
    }
    
    @IBOutlet weak var mainCollectionView: UICollectionView!{
        didSet{
            mainCollectionView.delegate = self
            mainCollectionView.dataSource = self
            mainCollectionView.register(HomeBannerCollectionViewCell.nib, forCellWithReuseIdentifier: HomeBannerCollectionViewCell.reuseIdentifier)
            //mainCollectionView.startAutoScrolling(withTimeInterval: TimeInterval(exactly: 5.0)!)
            mainCollectionView.backgroundColor = .clear
        }
    }
    
    var dataArray:[BannerModel] = []
   
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func loadCell(_ data:[BannerModel]){
        dataArray = data
        mainCollectionView.reloadData()
    }

}

extension HomeMainBannerCollectionViewCell:UICollectionViewDelegate,UICollectionViewDataSource{
    
     func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataArray.count
    }
    
     func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: HomeBannerCollectionViewCell.reuseIdentifier,
            for: indexPath) as! HomeBannerCollectionViewCell
        cell.loadCell(dataArray[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let topController = UIApplication.topViewController() else {return}
        let data = dataArray[indexPath.row]
       
        if let hyperlink = data.Hyperlink, hyperlink != ""{
//            let vc = WebViewController()
//            vc.containUrl = "\(hyperlink)?innovid=\(UserDefaults.standard.fetchString(key: "InnovID") as? String ?? "")"
            print("WebUrl:\(hyperlink)?innovid=\(UserDefaults.standard.fetchString(key: "InnovID") as? String ?? "")")
//            vc.headerName = data.BannerName ?? ""
//            topController.navigationController?.pushViewController(vc, animated: true)
            
            if let IsInnovId = data.IsInnovId, IsInnovId == "Yes"{
                let components = URLComponents(url: URL(string: hyperlink)!, resolvingAgainstBaseURL: false)
                if let components = components {
                    if let queryItems = components.queryItems {
                        let svc = SFSafariViewController(url: URL(string:"\(hyperlink)&innovid=\(UserDefaults.standard.fetchString(key: "InnovID") as? String ?? "")")!)
                        topController.present(svc, animated: true, completion: nil)
                    }else{
                        let svc = SFSafariViewController(url: URL(string:"\(hyperlink)?innovid=\(UserDefaults.standard.fetchString(key: "InnovID") as? String ?? "")")!)
                        topController.present(svc, animated: true, completion: nil)
                    }
                }
            }else{
                let svc = SFSafariViewController(url: URL(string:hyperlink)!)
                topController.present(svc, animated: true, completion: nil)
            }
        }
    }

}

extension HomeMainBannerCollectionViewCell: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let width :CGFloat = UIScreen.main.bounds.size.width
        let height:CGFloat = mainCollectionView.frame.height
        return .init(width: width, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .init(top: 0, left: 0, bottom: 0, right: 0)
    }
}

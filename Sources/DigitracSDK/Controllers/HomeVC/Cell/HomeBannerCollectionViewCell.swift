//
//  HomeBannerCollectionViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import UIKit
//import SDWebImage

class HomeBannerCollectionViewCell: UICollectionViewCell {

    static let reuseIdentifier = "HomeBannerCollectionViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "HomeBannerCollectionViewCell", bundle: nil)
        }
    }
    
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var bannerImageView: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        DispatchQueue.main.async {
            self.bgView.dropShadow(color: .lightGray, opacity: 1, offSet: CGSize(width: 3, height: 3), radius: 5, scale: true)

        }

    }
    
    func loadCell(_ data :BannerModel){
        if let image = data.BannerUrl{
            if let url = URL(string:image.replacingOccurrences(of: "\\",
                                                                with: "/")){
                //bannerImageView.sd_setImage(with: url)
            }
        }
    }

}

//
//  AttandanceCollectionViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 05/10/21.
//

import UIKit
//import PopItUp

protocol AttandanceCollectionViewDelegate: AnyObject {
    func pendingButtonAction()
}

class AttandanceCollectionViewCell: UICollectionViewCell {
    
    static let reuseIdentifier = "AttandanceCollectionViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "AttandanceCollectionViewCell", bundle: nil)
        }
    }

    @IBOutlet weak var bgView: UIView!{
        didSet{
            bgView.layer.cornerRadius = 8
            bgView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var pendingButton: UIButton!{
        didSet{
            pendingButton.layer.cornerRadius = 8
            pendingButton.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var dateLabel: UILabel!{
        didSet{
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM yyyy"
            let toDate = formatter.string(from: Date())
            dateLabel.text = toDate
        }
    }
    
    weak var delegate: AttandanceCollectionViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        DispatchQueue.main.async {
            self.bgView.dropShadow(color: .lightGray, opacity: 1, offSet: CGSize(width: 3, height: 3), radius: 5, scale: true)
        }
    }
    
    func loadCell(attendace:ATGetAttendanceStatus4Model){
        if let inTime = attendace.InTime, let outTime = attendace.OutTime, inTime != "" , outTime != "" {
            self.pendingButton.setTitle("Completed", for: .normal)
        }
    }
    

    @IBAction func pendingButtonAction(_ sender: Any) {
        if let delegateMe = delegate{
            delegateMe.pendingButtonAction()
        }
    }
}

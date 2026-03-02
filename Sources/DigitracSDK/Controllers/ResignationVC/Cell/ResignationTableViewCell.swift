//
//  ResignationTableViewCell.swift
//  DigiTrac
//
//  Created by Hiren Parekh on 12/08/22.
//

import UIKit

class ResignationTableViewCell: UITableViewCell {
    
    static let reuseIdentifier = "ResignationTableViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "ResignationTableViewCell", bundle: Bundle.module)
        }
    }
    
    @IBOutlet weak var dateResignationLabel: UILabel!
    @IBOutlet weak var preferredLWdLabel: UILabel!
    @IBOutlet weak var dateLastworkingLabel: UILabel!
    @IBOutlet weak var approvedLWDLabel: UILabel!
    @IBOutlet weak var dateActionLabel: UILabel!
    @IBOutlet weak var byActionLabel: UILabel!
    @IBOutlet weak var remarkLabel: UILabel!
    @IBOutlet weak var categoryLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!{
        didSet{
            statusLabel.layer.cornerRadius = statusLabel.frame.height / 1.9
            statusLabel.layer.masksToBounds = true
            statusLabel.text = ""
        }
    }
    @IBOutlet weak var bgView: UIView!{
        didSet{
            bgView.layer.cornerRadius = 8
            bgView.layer.masksToBounds = true
            bgView.layer.borderWidth = 1
            bgView.layer.borderColor = UIColor(red: 240/255, green: 240/255, blue: 240/255, alpha: 1).cgColor
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func loadCell(model:ResignationListModel){
        
        if let category = model.ResignationCategory{
            categoryLabel.text =  "ResignationCategory : \(category)"
        }
        
        if let dateOfResignation = model.DateOfResignation{
            dateResignationLabel.text =  dateOfResignation
        }
        
        if let preferredLWD = model.PreferredLWD{
            preferredLWdLabel.text = preferredLWD
            
        }
        
        if let expectedLastWorkingDate = model.ExpectedLastWorkingDate{
            dateLastworkingLabel.text = expectedLastWorkingDate
        }
        
        if let rmApprovedLWD = model.RMApprovedLWD{
            approvedLWDLabel.text = rmApprovedLWD
        }
        
        if let actionDate = model.ActionDate{
            dateActionLabel.text = actionDate
        }
        
        if let actionBy = model.ActionBy{
            byActionLabel.text = actionBy
        }
        
        if let remarks = model.Remarks{
            remarkLabel.text = remarks
        }
        
        if let actionStatus = model.ActionStatus{
            if actionStatus.capitalized == "Approved"{
                statusLabel.text = "Approved"
                statusLabel.backgroundColor = UIColor(red: 25/255, green: 170/255, blue: 105/255, alpha: 0.2)
                statusLabel.textColor = UIColor(red: 25/255, green: 170/255, blue: 105/255, alpha: 1)

            }else if actionStatus.capitalized == "Rejected"{
                statusLabel.text = "Rejected"
                statusLabel.backgroundColor = UIColor(red: 238/255, green: 41/255, blue: 41/255, alpha: 0.2)
                statusLabel.textColor = UIColor(red: 238/255, green: 41/255, blue: 41/255, alpha: 1)

            }else{
                statusLabel.text = "Pending"
                statusLabel.backgroundColor = UIColor(red: 255/255, green: 149/199, blue: 63/111, alpha: 0.2)
                statusLabel.textColor = UIColor(red: 255/255, green: 149/199, blue: 63/111, alpha: 1)

            }
        }
    }
    
}

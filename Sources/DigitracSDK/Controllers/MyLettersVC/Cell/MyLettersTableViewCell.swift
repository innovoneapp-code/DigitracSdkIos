//
//  MyLettersTableViewCell.swift
//  DigiTrac
//
//  Created by Hiren on 13/10/21.
//

import UIKit

@MainActor
protocol MyLettersDelegate: AnyObject {
    func viewLetters(_ trakingId:String)
    
    func viewoffer(_ param:[String:Any])
    func acceptRejectoffer(_ param:[String:Any],status:Bool)
}

class MyLettersTableViewCell: UITableViewCell {
    static let reuseIdentifier = "MyLettersTableViewCell"
    
    static var nib: UINib {
        get {
            return UINib(nibName: "MyLettersTableViewCell", bundle: Bundle.module)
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
    
    @IBOutlet weak var cc_rejectButtonWidth: NSLayoutConstraint!
    @IBOutlet weak var cc_acceptButtonWidth: NSLayoutConstraint!
    @IBOutlet weak var pdfLabel: UILabel!
    @IBOutlet weak var rejectButton: UIButton!{
        didSet{
            rejectButton.layer.cornerRadius =  rejectButton.frame.height / 1.9
            rejectButton.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var acceptButton: UIButton!{
        didSet{
            acceptButton.layer.cornerRadius =  acceptButton.frame.height / 1.9
            acceptButton.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var downloadButton: UIButton!
    @IBOutlet weak var statusLabel: UILabel!{
        didSet{
            statusLabel.text = ""
        }
    }
    @IBOutlet weak var subTitleLabel: UILabel!{
        didSet{
            subTitleLabel.text = ""
        }
    }
    @IBOutlet weak var titleLabel: UILabel!{
        didSet{
            titleLabel.text = ""
        }
    }
    @IBOutlet weak var dateLabel: UILabel!{
        didSet{
            dateLabel.text = ""
        }
    }
    @IBOutlet weak var dashView: UIView!
    @IBOutlet weak var letterNumberLabel: UILabel!{
        didSet{
            letterNumberLabel.text = ""
        }
    }
    
    weak var delegate: MyLettersDelegate?
    var coLoIModel:CandidateListModel?
    var offerModel:offerListModel?
    var otherModel:otherListModel?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        if #available(iOS 13.0, *) {
            Task { @MainActor in
                dashView.makeDashedBorderLine()
            }
        } else {
            // Fallback on earlier versions
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func loadCell(_ model:CandidateListModel,mainModel:MylettersModel){
        coLoIModel = model
        cc_rejectButtonWidth.constant = 0
        cc_acceptButtonWidth.constant = 0
        acceptButton.isHidden = true
        rejectButton.isHidden = true
        
        pdfLabel.text = "Candidate_LOI.pdf"
        
        titleLabel.text = mainModel.CandidateName
        subTitleLabel.text = model.ClientName
        
        if let jdate = model.DateofJoining, jdate != ""{
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM yyyy"
            
            let formatter2 = DateFormatter()
            formatter2.dateFormat = "dd-MMM-yyyy"
            guard let date = formatter2.date(from: jdate) else { return }
            
            let finaldate = formatter.string(from: date)
            
            dateLabel.text = finaldate
        }
        
        if let status = model.LOIStatus{
            if status == "Accepted" || status == "Accept"{
                statusLabel.textColor = UIColor(red: 40/255, green: 199/255, blue: 111/255, alpha: 1)
            } else if status == "Rejected" || status == "Reject"{
                statusLabel.textColor = UIColor(red: 207/255, green: 35/255, blue: 35/255, alpha: 1)
            } else if status == "Awaiting"{
                statusLabel.textColor = UIColor(red: 240/255, green: 115/255, blue: 20/255, alpha: 1)
            }
            statusLabel.text = status
        }
        
    }
    
    
    func loadCellOffer(_ model:offerListModel){
        offerModel = model
        cc_rejectButtonWidth.constant = 0
        cc_acceptButtonWidth.constant = 0
        acceptButton.isHidden = true
        rejectButton.isHidden = true
        
        pdfLabel.text = "Offer_Letter.pdf"
        
        titleLabel.text = model.ClientName
        let designation = model.Designation
        if let location = model.WorkLocation, location != ""{
            subTitleLabel.text = "\( designation ?? "") - \(location)"
        }else{
            subTitleLabel.text = designation
        }
        
        if let jdate = model.JoiningDate, jdate != ""{
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM yyyy"
            
            let formatter2 = DateFormatter()
            formatter2.dateFormat = "dd-MMM-yyyy"
            guard let date = formatter2.date(from: jdate) else { return }
            
            let finaldate = formatter.string(from: date)
            
            dateLabel.text = "Joining date : \(finaldate)"
        }
        
        if let status = model.OfferStatus{
            if status == "Accepted" || status == "Accept"{
                statusLabel.textColor = UIColor(red: 40/255, green: 199/255, blue: 111/255, alpha: 1)
                statusLabel.text = "Accepted"
                downloadButton.isHidden = false
            } else if status == "Rejected" || status == "Reject"{
                statusLabel.textColor = UIColor(red: 207/255, green: 35/255, blue: 35/255, alpha: 1)
                downloadButton.isHidden = true
                statusLabel.text = "Rejected"
            } else {
                statusLabel.textColor = UIColor(red: 240/255, green: 115/255, blue: 20/255, alpha: 1)
                cc_rejectButtonWidth.constant = 58
                cc_acceptButtonWidth.constant = 58
                acceptButton.isHidden = false
                rejectButton.isHidden = false
                statusLabel.text = "Awaiting"
                downloadButton.isHidden = false
            }
           
        }
        
    }
    
    func loadOtherCell(_ model:otherListModel){
        otherModel = model
        cc_rejectButtonWidth.constant = 0
        cc_acceptButtonWidth.constant = 0
        acceptButton.isHidden = true
        rejectButton.isHidden = true
        
        
        if let letterType = model.LetterType{
            titleLabel.text = letterType
            pdfLabel.text = "\(letterType).pdf"
        }
        
        if let remark = model.Remarks{
            subTitleLabel.text = "Remarks: \(remark)"
        }
       
        if let jdate = model.LetterDate, jdate != ""{
            dateLabel.text = "Generated on: \(jdate)"
        }
        
        statusLabel.text = ""
        
    }
    
    @IBAction func downloadButtonAction(_ sender: Any) {
        if let delegateMe = delegate{
            if let data = coLoIModel{
                delegateMe.viewLetters("\(data.LOITrackingID ?? "0")")
            }else if let data = offerModel{
                let props: [String : Any] = [
                    "CandidateType": data.CandidateType ?? "",
                    "InnovID": data.InnovID ?? "",
                    "OfferId": data.OfferID ?? "",
                    "OfferPatternId": data.OfferPatternId ?? ""
                    ]
                
                delegateMe.viewoffer(props)
            }else if let data = otherModel{
                if let filetPath = data.FilePath, filetPath != ""{
                    guard let topController = UIApplication.topViewController() else {return}
                    
                    let vc = WebViewController()

                    vc.containUrl = filetPath
                    
                    vc.headerName = data.LetterType ?? ""

                    topController.navigationController?.pushViewController(vc, animated: true)
                }else{
                    if let topController = UIApplication.topViewController(){
                        AlertIndicator_Toast.sharedInstance.showToast("No file found", vc: topController)
                    }
                }
            }
        }
    }
    @IBAction func acceptButtonAction(_ sender: Any) {
        acceptReject("true")
    }
    @IBAction func rejectButtonAction(_ sender: Any) {
       acceptReject("false")
    }
    
    func acceptReject(_ status:String){
        let GnetAssociateID = UserDefaults.standard.fetchString(key: "GnetAssociateID") as? String ?? ""
        
        if let data = offerModel{
            let props: [String : Any] = [
                "OfferType": data.CandidateType ?? "",
                "GNETAssociateID": GnetAssociateID,
                "OfferId": data.OfferID ?? "",
                "OfferPatternId": data.OfferPatternId ?? "",
                "AcceptStatus": status,
                "ImageDocArray": " ",
                "Reason": ""
                ]
            
            if let delegateMe = delegate{
                if status == "false"{
                    delegateMe.acceptRejectoffer(props, status: false)
                }else{
                    delegateMe.acceptRejectoffer(props, status: true)
                }
            }
        }
    }
}


extension UIView {
    private static let lineDashPattern: [NSNumber] = [8, 4]
    private static let lineDashWidth: CGFloat = 2.0

    func makeDashedBorderLine() {
        let path = CGMutablePath()
        let shapeLayer = CAShapeLayer()
        shapeLayer.lineWidth = UIView.lineDashWidth
        shapeLayer.strokeColor = UIColor(red: 228/255, green: 228/255, blue: 228/255, alpha: 1).cgColor
        shapeLayer.lineDashPattern = UIView.lineDashPattern
        path.addLines(between: [CGPoint(x: self.frame.minX, y:  self.frame.height),
                                CGPoint(x: self.frame.maxX, y:  self.frame.height)])
        shapeLayer.path = path
        layer.addSublayer(shapeLayer)
    }
}

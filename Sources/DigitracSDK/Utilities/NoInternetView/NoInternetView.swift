//
//  NoInternetView.swift
//  DigiTrac
//
//  Created by Hiren on 06/10/21.
//

import UIKit

@MainActor
protocol NoInternetViewDelegate: AnyObject {
    func retry()
}
enum NoViewType {
    case noInternet
    case noData
}
class NoInternetView: UIView {
    
    var view: UIView!
    weak var delegate: NoInternetViewDelegate?

    @IBOutlet weak var noImageView: UIImageView!
    @IBOutlet weak var noTitleLabel: UILabel!
    @IBOutlet weak var noSubTitleLabel: UILabel!
    @IBOutlet weak var retryButton: UIButton!{
        didSet{
            retryButton.layer.cornerRadius = 8
            retryButton.layer.masksToBounds = true
        }
    }

    override init(frame: CGRect) {
        // 1. setup any properties here
        
        // 2. call super.init(frame:)
        super.init(frame: frame)
        
        // 3. Setup view from .xib file
        xibSetup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        // 1. setup any properties here
        
        // 2. call super.init(coder:)
        super.init(coder: aDecoder)
        
        // 3. Setup view from .xib file
        xibSetup()
//        self.view = loadViewFromNib() as! CustomView
    }
    
    func xibSetup() {
        view = loadViewFromNib()
        
        // use bounds not frame or it'll be offset
        view.frame = bounds
        
        // Make the view stretch with containing view
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        // Adding custom subview on top of our view (over any custom drawing > see note below)
        addSubview(view)
    }
    
    func loadViewFromNib() -> UIView {
        let bundle = Bundle(for: type(of:self))
        let nib = UINib(nibName: "NoInternetView", bundle: bundle)
        
        // Assumes UIView is top level and only object in CustomView.xib file
        let view = nib.instantiate(withOwner: self, options: nil)[0] as! UIView
        return view
    }
    
    func setViewData(_ type:NoViewType){
        if type == .noInternet{
            noImageView.image = UIImage(named: "NoInternet", in: Bundle.module, compatibleWith: nil)
            noTitleLabel.text = "No Internet Connection!"
            noSubTitleLabel.text = "Make sure Wi-fi or mobile data is turned on, then try again"
            retryButton.setTitle("Try again", for: .normal)
            retryButton.addTarget(self, action: #selector(tryAgain), for: .touchUpInside)
            retryButton.isHidden = false
        }else{
            noImageView.image = UIImage(named: "NoDataFound", in: Bundle.module, compatibleWith: nil)
            noTitleLabel.text = "No Data Found"
            noSubTitleLabel.text = ""
            retryButton.isHidden = true
        }
    }
    
    @objc func tryAgain(){
        if let delegateME = delegate{
            delegateME.retry()
        }
    }
    

    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */

}

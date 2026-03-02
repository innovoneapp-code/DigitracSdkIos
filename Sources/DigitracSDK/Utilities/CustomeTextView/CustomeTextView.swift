//
//  CustomeTextView.swift
//  DigiTrac
//
//  Created by Hiren on 11/10/21.
//

import UIKit

@IBDesignable class CustomeTextView: UIView {
    
    var view: UIView!

    @IBOutlet weak var errorLabel: UILabel!{
        didSet{
            errorLabel.text = ""
        }
    }
   
    @IBOutlet weak var textFiledBgView: UIView!{
        didSet{
            textFiledBgView.layer.cornerRadius = 5
            textFiledBgView.layer.masksToBounds = true
            textFiledBgView.layer.borderColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.12).cgColor
            textFiledBgView.layer.borderWidth = 1
        }
    }
    @IBOutlet weak var CuTextView: UITextView!{
        didSet{
            CuTextView.delegate = self
            CuTextView.font = UIFont(name: "PlusJakartaDisplay-Medium", size: 16)!
            CuTextView.tintColor = UIColor(red: 0/255, green: 88/255, blue: 255/255, alpha: 1)
        }
    }
    @IBOutlet weak var placholderView: UIView!{
        didSet{
            placholderView.isHidden = true
        }
    }
    @IBOutlet weak var placholderLabel: UILabel!{
        didSet{
            placholderLabel.textColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.6)
        }
    }
    

    @IBInspectable var placholdertitle: String? {
        get {
            return placholderLabel.text
        }
        set(placholdertitle) {
            placholderLabel.text = placholdertitle
            placeholderHandling(placholdertitle ?? "")
        }
    }
    
    @IBInspectable var errorText: String? {
        get {
            return errorLabel.text
        }
        set(errorText) {
            errorLabel.text = errorText
            if errorText != ""{
                errorShow(true, errorText ?? "")
            }else{
                errorShow(false, errorText ?? "")
            }
        }
    }
    
    @IBInspectable var keyboard:Int{
        get{
            return self.CuTextView.keyboardType.rawValue
        }
        set(keyboardIndex){
            if CuTextView != nil {
                self.CuTextView.keyboardType = UIKeyboardType.init(rawValue: keyboardIndex)!

            }
           /* 0: default // Default type for the current input method.

            1: asciiCapable // Displays a keyboard which can enter ASCII characters

            2: numbersAndPunctuation // Numbers and assorted punctuation.

            3: URL // A type optimized for URL entry (shows . / .com prominently).

            4: numberPad // A number pad with locale-appropriate digits (0-9, ۰-۹, ०-९, etc.). Suitable for PIN entry.

            5: phonePad // A phone pad (1-9, *, 0, #, with letters under the numbers).

            6: namePhonePad // A type optimized for entering a person's name or phone number.

            7: emailAddress // A type optimized for multiple email address entry (shows space @ . prominently).

            8: decimalPad // A number pad with a decimal point.

            9: twitter // A type optimized for twitter text entry (easy access to @ #)*/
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
        let nib = UINib(nibName: "CustomeTextView", bundle: bundle)
        
        // Assumes UIView is top level and only object in CustomView.xib file
        let view = nib.instantiate(withOwner: self, options: nil)[0] as! UIView
        return view
    }
    
    func placeholderHandling(_ str:String){
        CuTextView.text = str
        CuTextView.textColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.6)
    }
    
    func selectedTextFiled(){
        textFiledBgView.layer.borderColor = UIColor(red: 0/255, green: 88/255, blue: 255/255, alpha: 1).cgColor
        textFiledBgView.layer.borderWidth = 1
        placholderView.isHidden = false
        placholderLabel.textColor = UIColor(red: 0/255, green: 88/255, blue: 255/255, alpha: 1)
    }
    
    func deSelectedTextFiled(_ text:String){
        textFiledBgView.layer.borderColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.12).cgColor
        textFiledBgView.layer.borderWidth = 1
        if text == ""{
            placholderView.isHidden = true
            placeholderHandling(placholdertitle ?? "")
        }else{
            placholderView.isHidden = false
        }
        placholderLabel.textColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.6)
    }
    
    func errorShow(_ isHidden:Bool,_ error:String){
        errorLabel.text = error
        if isHidden{
            textFiledBgView.layer.borderColor = UIColor(red:215/255, green:36/255, blue: 36/255, alpha:1).cgColor
            textFiledBgView.layer.borderWidth = 1
            placholderLabel.textColor = UIColor(red:215/255, green:36/255, blue: 36/255, alpha:1)
            errorLabel.isHidden = false
        }else{
            textFiledBgView.layer.borderColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.12).cgColor
            textFiledBgView.layer.borderWidth = 1
            placholderLabel.textColor = UIColor(red: 0/255, green: 0/255, blue: 0/255, alpha: 0.6)
            errorLabel.isHidden = true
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

extension CustomeTextView:UITextViewDelegate{
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == placholdertitle {
            textView.text = ""
            textView.textColor = .black
        }
        
        errorText = ""
        selectedTextFiled()
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        deSelectedTextFiled(textView.text)
    }
    
//    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
//        if(text == "\n") {
//            textView.resignFirstResponder()
//            return false
//        }
//        
//        return true
//    }

    
    func textViewShouldReturn(textView: UITextView!) -> Bool {
        textView.resignFirstResponder()
         return true;
     }
    
}

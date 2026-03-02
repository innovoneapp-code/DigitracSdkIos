//
//  HomeViewController.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 04/02/26.
//

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var noInternetView: NoInternetView!{
            didSet{
                noInternetView.isHidden = true
                noInternetView.delegate = self
            }
        }
    @IBOutlet weak var headerViewBg: UIView! {
        didSet {
            if let color = UserDefaults.standard.fetchString(key: "DigitracSDK_PrimaryColor") as? String {
                headerViewBg.backgroundColor = UIColor(hexString: color)
            }
        }
    }
    
    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
            profileImageView.isUserInteractionEnabled = true
            profileImageView.addGestureRecognizer(tapGestureRecognizer)
            profileImageView.layer.cornerRadius = 5
            profileImageView.layer.masksToBounds = true
            profileImageView.layer.borderColor = UIColor(red: 224/255, green: 224/255, blue: 224/255, alpha: 1).cgColor
            profileImageView.layer.borderWidth = 1
        }
    }
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var notificationCountLabel: UILabel!{
        didSet{
            notificationCountLabel.layer.cornerRadius = notificationCountLabel.frame.height / 2
            notificationCountLabel.layer.masksToBounds = true
            notificationCountLabel.isHidden = true
        }
    }
    @IBOutlet weak var homeCollcetionView: UICollectionView!{
        didSet{
            homeCollcetionView.delegate = self
            homeCollcetionView.dataSource = self
            homeCollcetionView.register(HomeMainContainCollectionViewCell.nib, forCellWithReuseIdentifier: HomeMainContainCollectionViewCell.reuseIdentifier)
            homeCollcetionView.register(CompleteProfileCollectionViewCell.nib, forCellWithReuseIdentifier: CompleteProfileCollectionViewCell.reuseIdentifier)
            //            homeCollcetionView.register(AttandanceCollectionViewCell.nib, forCellWithReuseIdentifier: AttandanceCollectionViewCell.reuseIdentifier)
            //
            //            homeCollcetionView.register(HomeMainBannerCollectionViewCell.nib, forCellWithReuseIdentifier: HomeMainBannerCollectionViewCell.reuseIdentifier)
            
        }
    }
    var homeContainArray = [HomeContainModel]()
    var tempContainArray = [HomeContainModel]()
    
    private var viewModel: HomeViewModel!
    var data:HomeModel?
    var bannerData:[BannerModel]?
    var attendancedata:ATStatustModel?
    var todayAttendace:ATGetAttendanceStatus4Model?
    var isBirthdayShown:Bool = false
    private var PviewModel: ProfileViewModel!
    
    let deviceToken = UserDefaults.standard.fetchString(key: Constants.UserDefaultsDeviceTokenKey) as? String ?? ""
    
    var indcutionValue: Bool = false
    var callOnce : Bool = false
    var incomeTaxURL: String = ""
    
    @IBOutlet weak var chatButton: UIButton!{
        didSet{
            chatButton.layer.cornerRadius = chatButton.frame.height / 2
            chatButton.layer.masksToBounds = true
            chatButton.isHidden = true
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
                
        viewModel = HomeViewModel()
        PviewModel = ProfileViewModel()
        setupViewModel()
    }
    
    private func setupViewModel() {
        
        if !Reachability.isConnectedToNetwork() {
             self.noInternetView.isHidden = false
            self.noInternetView.setViewData(.noInternet)
            self.noInternetDataSet()
            return
        }
        
         self.noInternetView.isHidden = true
        PviewModel.profileVMAPI()
        viewModel.HomeVMAPI()
        viewModel.IncomeTaxApi()
        //        PviewModel.birthdayVMAPI()
        
        viewModel.didReceiveData = {[weak self] data in
            guard let strongSelf = self else {return}
            
            DispatchQueue.main.async {
                strongSelf.data = data
                
                strongSelf.headerDataSet(data)
                strongSelf.homeBottomData(data)
                //                if strongSelf.isAssociateAndOfferPending(isAssociate: data.IsAssociate ?? false, offerStatus: data.offerStatus ?? "") {
                //                    let vc = OfferAcceptPopupViewController()
                //                    vc.delegate = self
                //                    vc.modalPresentationStyle = .overCurrentContext
                //                    self?.present(vc, animated: true)
                //                }else {
                //                    if !(self?.isBirthdayShown ?? false) {
                //                        self?.PviewModel.birthdayVMAPI()
                //                    }
                //                }
            }
            
        }
        
        viewModel.noDataRecieved = {[weak self] in
            guard let _ = self else {return}
            
        }
        
        viewModel.didReceiveIncomeTax = {[weak self] IncomeUrl in
            guard self != nil else {return}
            guard let topController = UIApplication.topViewController() else {return}

            if let url = IncomeUrl{
                UserDefaults.standard.saveInDefault(value: url, key: "TaxDeclarationUrl")
//                let svc = SFSafariViewController(url: URL(string: url)!)
//                topController.present(svc, animated: true, completion: nil)
            }
        }
    }
    
    @MainActor
    func homeBottomData(_ data: HomeModel) {
        
        homeContainArray.removeAll()
        
        homeContainArray = [
            
            HomeContainModel(
                name: "Onboarding",
                image: "Onboarding",
                isShow: true,
                destination: {
                    let vc = WebViewController(nibName: "WebViewController", bundle: Bundle.module)
                    let innovId = DigitracSDK.getInnovId()
                    let encrypInnovId = Common.shared.encrypt(text: innovId)
                    vc.containUrl = "https://cpmoneclientserviceportal.fmdigione.com/QuickCandidateOnboarding/QuickOnboardWithImage?param=\(encrypInnovId)"
                    vc.headerName = "Onboarding Steps"
                    return vc
                    // vc.forceHideDownload = true
                    //OnboardingViewController(nibName: "OnboardingViewController", bundle: Bundle.module)
                }
            ),
            
            HomeContainModel(
                name: "My Letters",
                image: "Onboarding",
                isShow: data.Letters ?? false,
                destination: {
                    MyLettersViewController(nibName: "MyLettersViewController", bundle: Bundle.module)
                }
            ),
            
            //            HomeContainModel(
            //                name: "Payslip",
            //                image: "Payslip",
            //                isShow: data.IsAssociateID ?? false,
            //                destination: {
            //                    PayslipViewController(nibName: "PayslipViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            HomeContainModel(
                name: "PF/ESIC/ Insurance",
                image: "PFESICInsurance",
                isShow: data.IsAssociateID ?? false,
                destination: {
                    PFESICViewController(nibName: "PFESICViewController", bundle: Bundle.module)
                }
            ),
            
            HomeContainModel(
                name: "Instant Salary",
                image: "HomeInstanceSalary",
                isShow: data.IsRefyneApplicable ?? false,
                destination: {
                    WebViewController(nibName: "WebViewController", bundle: Bundle.module)
                }
            ),
            
            //            HomeContainModel(
            //                name: "Reimbursement",
            //                image: "Reimbursement",
            //                isShow: data.IsDigiTracReimbursement ?? false,
            //                destination: {
            //                    ReimbursementsBaseViewController(nibName: "ReimbursementsBaseViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            //            HomeContainModel(
            //                name: "Pending Reimbursement",
            //                image: "PendingReimbursement",
            //                isShow: data.IsPendingReimbursement ?? false,
            //                destination: {
            //                    PendingReimbursementsViewController(nibName: "PendingReimbursementsViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            //            HomeContainModel(
            //                name: "Leave",
            //                image: "Leave",
            //                isShow: data.IsLeave ?? false,
            //                destination: {
            //                    LeaveViewController(nibName: "LeaveViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            //            HomeContainModel(
            //                name: "Training",
            //                image: "HomeTemp",
            //                isShow: data.IsTraining ?? false,
            //                destination: {
            //                    TrainingViewController(nibName: "TrainingViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Client Policy",
            //                image: "ClientPolicy",
            //                isShow: data.IsClientPolicies ?? false,
            //                destination: {
            //                    ClientPolicyViewController(nibName: "ClientPolicyViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Help and Support",
            //                image: "HelpandSupport",
            //                isShow: true,
            //                destination: {
            //                    HelpViewController(nibName: "HelpViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Refer Jobs to friend",
            //                image: "ReferJobstofriend",
            //                isShow: true,
            //                destination: {
            //                    ReferJobsfriendBaseViewController(nibName: "ReferJobsfriendBaseViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            //            HomeContainModel(
            //                name: "Referral",
            //                image: "referralIcon",
            //                isShow: true,
            //                destination: {
            //                    MainReferralViewController(nibName: "MainReferralViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Innov ID card",
            //                image: "InnovIDcard",
            //                isShow: data.IsInnovIdCard ?? false,
            //                destination: {
            //                    InnovIDCardViewController(nibName: "InnovIDCardViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            HomeContainModel(
                name: "Customer id card",
                image: "Customeridcard",
                isShow: data.IsCustomeridCard ?? false,
                destination: nil
            ),
            
            //            HomeContainModel(
            //                name: "Attendance Regularization",
            //                image: "AttendanceRegularization",
            //                isShow: data.IsAttendanceRegularization ?? false,
            //                destination: {
            //                    AttendanceRegularizationViewController(nibName: "AttendanceRegularizationViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            //            HomeContainModel(
            //                name: "Time Sheet",
            //                image: "TimeSheet",
            //                isShow: data.QuickRegularization ?? false,
            //                destination: {
            //                    TimeSheetViewController(nibName: "TimeSheetViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Attendance Calendar",
            //                image: "TimeSheet",
            //                isShow: data.QuickRegularization ?? false,
            //                destination: {
            //                    NewTimeSheetViewController(nibName: "NewTimeSheetViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            //            HomeContainModel(
            //                name: "View Calendar",
            //                image: "TimeSheet",
            //                isShow: data.QuickRegularization ?? false,
            //                destination: {
            //                    NewTimeSheetViewController(nibName: "NewTimeSheetViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "View Attendance",
            //                image: "ViewAttendance",
            //                isShow: data.AttendanceFromAnyWhere ?? false,
            //                destination: {
            //                    ViewAttendaceViewController(nibName: "ViewAttendaceViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Mileage Tracking",
            //                image: "MileageTracking",
            //                isShow: data.AttendanceFromAnyWhere ?? false,
            //                destination: {
            //                    MileageTrackingBaseViewController(nibName: "MileageTrackingBaseViewController", bundle: Bundle.module)
            //                }
            //            ),
            
            HomeContainModel(
                name: "Resignation",
                image: "Resignation",
                isShow: data.IsDigiTracResignation ?? false,
                destination: {
                    ResignationBaseViewController(nibName: "ResignationBaseViewController", bundle: Bundle.module)
                }
            ),
            
            HomeContainModel(
                name: "Investment Declaration",
                image: "ITDeclaration",
                isShow: data.IsIncomeTaxDeclaration ?? false,
                destination: nil
            ),
            
            //            HomeContainModel(
            //                name: "View Payout",
            //                image: "HomeViewPayout",
            //                isShow: data.IsViewPayouts ?? false,
            //                destination: {
            //                    ViewPayoutViewController(nibName: "ViewPayoutViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "New Attendance",
            //                image: "AttendanceRegularization",
            //                isShow: data.QuickAttendance ?? false,
            //                destination: {
            //                    NewAttendaceViewController(nibName: "NewAttendaceViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            HomeContainModel(
                name: "Resignation New",
                image: "Resignation",
                isShow: data.NewResignationDD ?? false,
                destination: {
                    ResignationBaseViewController(nibName: "ResignationBaseViewController", bundle: Bundle.module)
                }
            ),
            //
            //            HomeContainModel(
            //                name: "New Reimbursement",
            //                image: "Reimbursement",
            //                isShow: data.IsNewReimbursement ?? false,
            //                destination: {
            //                    NewReimbursementsViewController(nibName: "NewReimbursementsViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "View Reimbursement",
            //                image: "Reimbursement",
            //                isShow: data.IsNewReimbursement ?? false,
            //                destination: {
            //                    ReimbursementsBaseViewController(nibName: "ReimbursementsBaseViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Geo Tracking",
            //                image: "Reimbursement",
            //                isShow: data.geoTracking ?? false,
            //                destination: {
            //                    GeoTrackingListViewController(nibName: "GeoTrackingListViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Exit Questionnaire",
            //                image: "CandidateLOI",
            //                isShow: true,
            //                destination: {
            //                    ExitQuestionViewController(nibName: "ExitQuestionViewController", bundle: Bundle.module)
            //                }
            //            ),
            //
            //            HomeContainModel(
            //                name: "Rewards",
            //                image: "Onboarding",
            //                isShow: true,
            //                destination: {
            //                    RewardListingViewController(nibName: "RewardListingViewController", bundle: Bundle.module)
            //                }
            //            )
        ]
        
        // MARK: - Save flags
        UserDefaults.standard.saveInDefault(value: data.IsAadharVerification ?? false, key: Constants.AadharVerficationKey)
        UserDefaults.standard.saveInDefault(value: data.IsPANVerification ?? false, key: Constants.PanVerficationKey)
        UserDefaults.standard.saveInDefault(value: data.IsBankVerification ?? false, key: Constants.BankVerficationKey)
        UserDefaults.standard.saveInDefault(value: data.NewResignationDD ?? false, key: Constants.NEWRESIGNATION)
        UserDefaults.standard.saveInDefault(value: data.DeleteUser ?? false, key: Constants.DeleteUser)
        
        // MARK: - Filter visible items
        tempContainArray = homeContainArray.filter { $0.isShow }
        
        homeCollcetionView.reloadData()
    }
    
    
    func headerDataSet(_ data:HomeModel){
        
        let nameStr = "Hi, \(data.FirstName ?? "") \(data.LastName ?? "")"
        let attrStri = NSMutableAttributedString.init(string:nameStr)
        let nsRange = NSString(string: nameStr).range(of: "Hi,", options: String.CompareOptions.caseInsensitive)
        let nsRange2 = NSString(string: nameStr).range(of: "\(data.FirstName ?? "") \(data.LastName ?? "")", options: String.CompareOptions.caseInsensitive)
        
        attrStri.addAttributes([NSAttributedString.Key.foregroundColor : UIColor.white, NSAttributedString.Key.font: UIFont(name: "PlusJakartaDisplay-Regular", size: 16)! as Any], range: nsRange)
        
        attrStri.addAttributes([NSAttributedString.Key.foregroundColor : UIColor.white, NSAttributedString.Key.font: UIFont(name: "PlusJakartaDisplay-Regular", size: 16)! as Any], range: nsRange2)
        
        
        nameLabel.attributedText = attrStri
        if let notificationCount =  data.NotificationCount, notificationCount != "0"{
            notificationCountLabel.isHidden = false
            notificationCountLabel.text = notificationCount
        }else{
            notificationCountLabel.isHidden = true
        }
        
        if let imageStr = data.Image{
            UserDefaults.standard.saveInDefault(value: imageStr, key: "Image")
            if let imageData = Data(base64Encoded: imageStr) {
                let image = UIImage(data: imageData)
                DispatchQueue.main.async {
                    self.profileImageView.image = image
                }
            }
        }
        
        if let IsChatBoardEnabled = data.IsChatBoardEnabled,IsChatBoardEnabled == true {
            chatButton.isHidden = false
        }else{
            chatButton.isHidden = true
        }
    }
    
    @IBAction func exitSdk(_ sender: Any) {
        DigitracSDK.exitSDK()
    }
    
    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer)
    {
        guard let topController = UIApplication.topViewController() else { return }
        let vc = MyProfileViewController(nibName: "MyProfileViewController", bundle: Bundle.module)
        vc.modalPresentationStyle = .fullScreen
        vc.modalTransitionStyle = .crossDissolve
        topController.present(vc, animated: true)
    }
    
    func noInternetDataSet(){
        let profileData:[String:Any] = UserDefaults.standard.fetchString(key: "Profile") as! [String:Any]

        let fname = profileData["AssociateFirstName"] as? String ?? ""
        let lname = profileData["AssociateLastName"] as? String ?? ""
        
        let nameStr = "Hi, \(fname) \(lname)"
        let attrStri = NSMutableAttributedString.init(string:nameStr)
        let nsRange = NSString(string: nameStr).range(of: "Hi,", options: String.CompareOptions.caseInsensitive)
        let nsRange2 = NSString(string: nameStr).range(of: "\(fname) \(lname)", options: String.CompareOptions.caseInsensitive)

        attrStri.addAttributes([NSAttributedString.Key.foregroundColor : UIColor.white, NSAttributedString.Key.font: UIFont(name: "PlusJakartaDisplay-Regular", size: 16)! as Any], range: nsRange)
        
        attrStri.addAttributes([NSAttributedString.Key.foregroundColor : UIColor.white, NSAttributedString.Key.font: UIFont(name: "PlusJakartaDisplay-Regular", size: 16)! as Any], range: nsRange2)

        
        nameLabel.attributedText = attrStri
        
        if let PImage = UserDefaults.standard.fetchString(key: "Image") as? String{
            if let imageData = Data(base64Encoded: PImage) {
                let image = UIImage(data: imageData)
                profileImageView.image = image
            }
        }

    }
    
}


extension HomeViewController:UICollectionViewDelegate,UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 2//tempContainArray.isEmpty ? 0 : 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if indexPath.row==0{
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: CompleteProfileCollectionViewCell.reuseIdentifier,
                for: indexPath) as! CompleteProfileCollectionViewCell
            cell.loadCell(data?.ProfilePercentage)
            return cell
            //        }else if indexPath.row==1{
            //            let cell = collectionView.dequeueReusableCell(
            //                withReuseIdentifier: HomeMainBannerCollectionViewCell.reuseIdentifier,
            //                for: indexPath) as! HomeMainBannerCollectionViewCell
            //            cell.loadCell(bannerData ?? [])
            //            return cell
            //        }else if indexPath.row==2{
            //            let cell = collectionView.dequeueReusableCell(
            //                withReuseIdentifier: AttandanceCollectionViewCell.reuseIdentifier,
            //                for: indexPath) as! AttandanceCollectionViewCell
            //            if let model = todayAttendace{
            //                cell.loadCell(attendace: model)
            //            }
            //            cell.delegate = self
            //            return cell
        }else{
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: HomeMainContainCollectionViewCell.reuseIdentifier,
                for: indexPath) as! HomeMainContainCollectionViewCell
            cell.loadCell(tempContainArray)
            // cell.delegate = self
            return cell
            // }
        }
    }
}

extension HomeViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        
        let width = UIScreen.main.bounds.width
        var height:CGFloat = 0.0
        if indexPath.row == 0 {
            if let model = data {
                if model.ProfilePercentage != "100"{
                    height = 210
                }
            }
        }else{
            guard tempContainArray.count > 0 else {
                return CGSize(width: width, height: 0)
            }
            
            let rows = ceil(CGFloat(tempContainArray.count) / 2)
            height = rows * 110
            
        }
        return CGSize(width: width, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return .init(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    
    //    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForFooterInSection section: Int) -> CGSize {
    //        return CGSize(width: collectionView.frame.width, height: 120)
    //    }
}

extension HomeViewController:NoInternetViewDelegate{
    func retry() {
        setupViewModel()
    }
}

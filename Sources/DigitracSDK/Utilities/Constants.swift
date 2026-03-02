//
//  Constants.swift
//  Amass
//
//  Created by Hiren on 16/09/21.
//

import Foundation
import UIKit

//let ApplicationDelegate = UIApplication.shared.delegate as! AppDelegate
@MainActor
var app: UIApplication {
    UIApplication.shared
}

@MainActor
var mainStoryboard: UIStoryboard {
    UIStoryboard(name: "Main", bundle: nil)
}

let ACCEPTABLE_CHARACTERS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_.,-/ "


public typealias CompletionHandler = (_ success: Bool, _ response: Any?) -> Void
public typealias ProgressBlock = ((Progress) -> Void)

struct Constants {
    
    // MARK: General Constants
    static let DeviceTokenKey = "device_token"
    static let DeviceInfoKey = "device_info"
    static let DeviceTypeKey = "device_type"
    static let EmptyString = ""
    
    // MARK: User Defaults
    static let UserDefaultsDeviceTokenKey = "DeviceTokenKey"
    static let UserTokenKey = "UserTokenKey"
    static let UserEmailKey = "UserEmailKey"
    static let NEWRESIGNATION = "NewResignationDD"
    static let DeleteUser = "DeleteUser"
    
    static let AadharVerficationKey = "AadharCard"
    static let PanVerficationKey = "PanCard"
    static let BankVerficationKey = "BankVerfication"
    
    static let companyUrl = "https://innov.in/"
    static let comapanyEmail = "appsupport@innov.in"
    static let comapanyContactNo = "1800224456"
    
    static let saralpaypackURL = "https://saralpaypack.com/blogs/pf-online-registration-steps/"
    
    //MARK: QR URL
    static let jobReferralURL = "https://innovclientserviceportal.fmdigione.com/EmployeeReferral?AssociateId="
    
    //MARK: Encryption Keys
    static let aesKey = "80808V1k45h80808"
    static let aesIv = "80808Kum4v4t8080"

    // MARK: Enums
    enum RequestType: NSInteger {
        case GET
        case POST
        case MultiPartPost
        case DELETE
        case PUT
    }
    
    // MARK: Numerical Constants
    static let StatusSuccess = 1
    static let ResponseStatusSuccess = 200
    static let ResponseStatusCreated = 201
    static let ResponseStatusAccepted = 202
    static let ResponseStatusNoResponse = 204
    static let ResponseStatusForbidden = 401
    static let ResponseStatusAleradyExist = 409
    static let ResponseStatusEmailNotFound = 422
    static let ResponseStatusServerError = 500
    static let ResponseInvalidCredential = 401
    static let ResponseStatusUserNotExist = 404
    
    // MARK: Network Keys
    static let StagingEnviroment = "STAGING"
    static let LiveEnviroment = "LIVE"
    
    
    static let kMessageInternalServer = "Internal Server Error"
    static let kMessageInvalidCredential = "Invalid Credentials"
    static let KInternetConnectionFaild = "No internet connection found. Please try again later"
    static let KInternetConnectionFaildTitle = "Internet Connection Issue"
    
    struct endPoint {
        //Login API
        static let login_API = "api/TransferCandidateLogin"
        static let ValidateOTP_API = "api/LoginOTPValidate"
        static let UpdateFireBaseToken_API = "api/UpdateFireBaseToken"
        
        //SignUp API
        static let ValidateAge_API = "Api/GetValidCandidate"
        static let ValidateRegisterOTP_Api = "Api/ValidateOTP/CheckOTP"
        static let InsertBasicDetails_API = "Api/PaperOnboardingAPI/POBInsertBasicDetails"
        static let GetState_API = "api/GetStateList1"
        static let GetCity_API = "api/GetCityList1"
        static let CreateProfile_API = "Api/InnovIDCreationNew"
        static let DeleteProfile_API = "Api/DeleteUser"
        static let Birthdate_API = "Api/Birthday"

        //Home API
        static let DashboardDetails_API = "Api/DTGetInformationOfCandidate"
        static let DashboardBanners_API = "api/POBGetBanners"
        
        //Profile API
        static let ViewProfile_API = "Api/DTCandidateInfo"
        static let EditProfile_API = "Api/UpdateCandidateDetails"
        
        //PFESIC API
        static let ESICcard_API = "Api/GetEsicCardImage"
        static let ESICMedicalcard_API = "Api/MedicalCardAcceptanceDownload"
        static let Medicalcard_API = "Api/GetMedicalCardImage"
        
        //Help & Support API
        static let Issuelist_API = "Api/GetAssociateIssueList"
        static let IssueDetails_API = "Api/GetAssociateIssueDetails"
        static let IssueCategory_API = "Api/GetIssueCategory"
        static let IssueSubCategory_API = "Api/GetIssueSubCategory"
        static let InsertIssue_API = "Api/AssociateIssue"
        
        
        //Resignation API
        static let Resignationcategory_API = "Api/GetResignationCategory"
        static let InsertResignation_API = "Api/InsertResignationRequest"
        static let ResignationView_API = "Api/GetResignationView"
        
        static let Resignation_Reasoncategory_API = "api/GetResignationReason"
        static let RevokeResignation_API = "api/InsertRevokeresignation"
        static let ExitInterview_API = "api/InsertExitInterview"
        static let Resignation_NoticePeriod_API = "Api/GetResignationNoticePeriod"
        
        //Notification API
        static let NotificationList_API = "Api/GetMobileNotifications"
        static let NotificationDetails_API = "Api/GetMobileNotificationImage"
        
        
        //ClientPolicy API
        static let ClientPolicyList_API = "Api/GetClientPolicyDetails"
        static let ClientPolicyView_API = "Api/GetClientPolicylink"//"Api/GetClientPolicyImage"
        static let ClientPolicyInsertacknowledgement_API = "Api/InsertPolicyAcknowlegement"
        static let ClientPolicyViewAcknowledgement_API = "api/PolicyDocumentDownload/DownloadPolicy"
        
        //Training API
        static let TrainingList_API = "Api/GetClientTrainingDetails_Video"
        static let TrainingView_API = "Api/GetClientTrainingImage"
        
        
        //Leave API
        static let Holidaylistt_API = "Api/HolidaysList"
        static let BalanceLeave_API = "Api/GetAssociateLeaveBalance"
        static let LeaveHistory_API = "Api/ViewAppliedLeave"
        static let Leavetype_API = "Api/GetLeaveType"
        static let Applyleave_API = "Api/LeaveApplication"
        static let LeaveStatusSummary_API = "Api/GetAssociateLeaveStatusSummary"
        static let LeaveBalanceStatus_API = "Api/GetLeaveBalanceStatus"
        
        
        //PaySlip API
        static let PaySlipGetMonthsYears_API = "api/PaySlip/PayslipMonths?InnovID="
        static let PaySlipSalaryStatus_API = "Api/GetSalaryReleaseStatus"
        static let DownloadPayslip_API = "Api/GetHireCraftPayslipDownload"
        
        
        //Reimbursement API
        static let Reimbursementlist_API = "Api/GetAssociateReimbursementVoucherList"
        static let ReimbursementCategory_API = "Api/GetReimbursementCategory"
        static let Travelmode_API = "Api/GetModeOfTravel"
        static let EndKM_API = "api/AssociateReimbursementEndKM"
        static let RejectedEndKM_API = "api/StartandEndKMForRejectVoucher"
        static let ReimbursementSubCategory_API = "Api/GetReimbursementSubCategory"
        static let ReimbursementSubCategorynew_API = "Api/GetReimbursementSubCategorynew"
        static let ReimbursementValidation_API = "Api/ReimbursementValidation"
        static let ReimbursementRejectionValidation_API = "Api/ReimbursementRejectionValidation"
        static let ReimbursementUpdate_API = "Api/UpdateAssociateReimbursementDeatils"
        static let ReimbursementInsert_API = "Api/InsertAssociateReimbursement"
        static let PendingReimbursementlist_API = "Api/PendingVoucherForFinalVoucher"
        static let UpdatePendingVoucher = "Api/UpdatePendingVoucherList"
        static let ReimbursementDetails_API = "Api/GetAssociateReimbursementDetails"
        static let ReimbursementDocuments_API = "Api/GetAssociateReimbursementDocuments"
        static let CheckReimbursementLimitV1_API = "Api/CheckReimbursementLimitV1"
        static let InsertReimbursementDoc_API = "Api/InsertAssociateReimbursementDocuments"
        static let UpdateReimbursementApprovalStatus = "Api/UpdateAssociateReimbursementApprovalStatus"
        static let SaveReimbursementPreApproval = "Api/SaveReimbursementPreApproval"
        static let ViewReimbursement = "Api/ViewReimbursement"
        static let YearDetails_Api = "api/GetYearDetails"
        static let MonthDetails_Api = "/api/GetMonthDetails"
        
        static let NewReimburstmentList = "api/GetReimbursementDetailsforVoucherGeneration"
        static let NewReimbursementDelete_API = "api/RemibursementDeletion"
        static let NewReimbursementInsert_API = "api/InsertDigitracAssociateReimbursement"
        static let NewReimbursementGenerate = "api/GenerateVoucherForReimbursementDetails"
        static let NewReimbursementLimit = "Api/CheckReimbursementLimit"

        //My letters API
        static let LOIlist_API = "Api/GetCandidateLOIList"
        static let ViewLOI_API = "Api/LOI/POBGetLOIImage"
        static let Offerletteslist_API = "Api/GetCandidateOfferList1"
        static let Otherletterslist_API = "api/GetAssociateAllLetters"
        static let ViewOfferletter_API = "Api/DownloadCandOfferLetter"
        static let OfferAcceptReject_API = "Api/OfferLetterAcceptReject"
        
        //Reffer API
        static let Joblist_API = "Api/GetOpenDemandForCandidates"
        static let Referralslist_API = "Api/GetReferredList"
        static let Skillist_API = "Api/GetSkillset"
        static let Branchlist_API = "Api/GetBranchDetails"
        static let RefferInsert_API = "Api/JobReferral"
        
        
        //Attendance Regularization API
        static let Regularizationlist_API = "Api/GetAttendanceRegularization"
        static let RegularizationCategory_API = "api/GetAttnRegularizationType"
        static let RegularizationInsert_API = "api/InsertAttendanceRegularization"
        
        //Mileage Tracking API
        static let MTStatuslist_API = "Api/GetMileageDetails"
        static let MTRegularizationList_API = "api/GetMileageRegularizationDetails"
        static let MTStatusInsert_API = "Api/InsertMileage"
        static let MTRegularizationInsert_API = "api/InsertMileageRegularization"
        static let MTStatusCheck_API = "Api/GetMileageTrackingFlag"
        
        //Attendance Dashboard API
        static let ATStatus_API = "api/GetAttendanceStatus"
        static let ATUpdateStatus_API = "api/GetAttendanceStatus"
        static let ATGeoFancing_API = "Api/Geofancing"
        static let ATStatus4_API = "Api/GetAttendanceStatus4"
        static let ATValidation_API = "Api/AttendanceValidation"
        static let ATUpdateAttendanceStatus_API = "api/UpdateAttendanceStatus"
        
        //Attendance Map API
        static let ATMToday_API = "Api/GetTodayAttendanceStatus1"
        static let ATMCreateToken_API = "Api/CreateAttendanceToken1"
        static let ATMValidateToken_API = "Api/CheckValidAttendanceToken1"
        static let ATMInsertImage_API = "Api/InsertAssociatePicture"
        
        static let ATTENDANCECYCLE_API = "Api/AttendanceCycle"
        static let LEAVETYPEHEXCODE_API = "Api/LeaveTypeHexCode"
        
        //Log your visit API
        static let Logvisit_API = "api/GetLYVLog"
        static let CreateLogYourVisitToken = "Api/CreateLogYourVisitToken"
        static let CheckValidLogYourVisitToken = "Api/CheckValidLogYourVisitToken"
        
        
        //New Attendance Api
        static let GETATTENDANCEFLAG = "Api/getAttendanceFlag"
        static let GETATTENDANCEMARKING = "Api/GetAttendanceMarking"
        static let MULTIPLEREGULARIZATION = "api/AttendanceRegularization/Insert?"

        //Time sheet API
        static let TimeSheet_API = "api/GetAttendance2"
        
        //View Attendance API
        static let ViewAttendace_API = "Api/GetDigiTracAttendaceTimeAsheet"
        
        //Onbording API
        static let GetOnboardingDashboardDetails_API = "api/GetOnboardingDashboardDetails"
        
        static let SentOTPForAadhaarVerification_API = "api/SentOTPForAadhaarVerificationWithInnovID"
        static let VerifyOTPForAadhaarVerification_API = "api/VerifyOTPForAadhaarVerification"
        static let GetAadhaarVerificationDetails_API = "Api/GetAadharVerificationDetails"
        static let ValidateAadhaarVerification_API = "Api/ValidateAadhar"
        
        //newAadhar
        static let getAadharDetailByDigiLocker = "Api/getAdharDetailDigilocker"
        static let aadharVerificationByDigiLocker = "api/AdharVerificationByDigiLocker"
        static let saveAadharRequestIDDigiLocker = "Api/SaveAdharRequestIDDigilocker"
        
        static let CandidateDetails_API = "Api/GetCandidateBasicDetails"
        static let CandidateDetailsUpdate_API = "api/UpdateCandidateBasicDetails"
        
        static let GetEpfDetails_API = "Api/GetEpfDetails"
        static let EpfDetailsUpdate_API = "Api/EPF/POBInsertEpf"
        
        static let GetEsicDetails_API = "Api/GetESICNoDetailsV1"
        static let EsicDetailsUpdate_API = "Api/POBInsertESICDetails"
        
        static let GetKYCDetails_API = "Api/DTGetKYCDocs"
        static let GetPendingKYC_API = "Api/GetDocumentTypeKyc"
        static let UpdatePendingKYC_API = "Api/InsertDocumentsFileSystemDT"


        static let GetEducationDetails_API = "Api/GetEducationDetails"
        static let GetEducationCategory_API = "Api/GetEducationCategory"
        static let AddEducation_API = "Api/PaperlessOnboardingAcademicDetailsAPI/POBInsertEducationInfo"
        
        static let GetSignatureDetails_API = "Api/GetSignature"
        static let UpdateSignatur_API = "Api/CandidateProfileAcknowledgement"

        static let GetBankDetails_API = "Api/GetBankDetails"
        static let GetBanksCategory_API = "Api/GetBanks"
        static let UpdateBankDetails_API = "Api/BankDetails"
        static let ChequeValidation = "Api/ChequeValidation"
        
        static let GetReferenceDetails_API = "Api/GetCandidateReferenceDetails"
        static let GetReferenceCategory_API = "Api/GetReferenceCategory"
        static let AddReference_API = "Api/InsertCandidateReferenceDetails"
        
        static let GetDocumentsDetails_API = "Api/DTGetPersonalDocs"
        static let GetPendingDocuments_API = "Api/GetAllDocumentWithoutKyc"
        static let UpdatePendingDocuments_API = "Api/InsertDocumentsFileSystemDT"
        
        static let GetWorkExperianceDetails_API = "Api/GetWorkExperianceDetails"
        static let AddWorkExperience_API = "Api/WorkExperience/POBInsertWorkExp"
        
        static let GetFamilyDetails_API = "Api/GetFamilyDetails"
        static let AddFamilyDetails_API = "Api/FamilyDetails"
        
        static let GetRefyneUrl = "api/EmployeeInfoes/Token"
        
        static let IncomeTaxDeclaration_API = "api/IncomeTaxDeclaration"
        static let GetFinancialYearList_API = "api/GetFinancialyearList"
        static let GetForm16_API = "api/getForm16"
        
        
        static let GetDigitracVersion_API = "api/GetDigitracVersionIOS"
        static let GetPanCardVerification = "Api/GetPanVerificationDetails"
        static let PanCardVerification = "API/PanverificationDetails"
        static let CibilScore = "api/GetCibilScore"
        
        static let GetBankVerification = "Api/GetBankAccountVerificationDetails"
        static let BankVerification = "API/BankAccountVerification"
        
        static let GetEducationStream = "Api/GetEducationStream"
        
        static let GetCustomerId = "IdCardView/GenerateIdCardByAPI"
        static let GetSalaryRevison = "api/GetIncrementLetter"
        static let ClientPolicyCheck = "Api/GetPolicyAcknowledgeStatus"
        
        static let InserPFESIC = "api/InserPFESIC"
        static let GetPFESICDetails = "api/GetPFESICDetails"
        
        static let QRCodeGenerator = "Api/GetQRCodeGenerator?"
        
        static let GetSurveyLink = "api/GetSurveyLink"
        
        
        static let GetInductionLink = "api/InductionTrainingAcknowledgement"

        //Rewards
        static let GetRewards = "api/getAssociateRewardsList"
        
        //Referred Friend
        static let GetReferredListNew = "Api/GetReferredListNew"
        static let GetReferralDashboard = "api/ReferralDashboard"
    }
    
}

public extension UIDevice {

    /// pares the deveice name as the standard name
    var modelName: String {

        #if targetEnvironment(simulator)
            let identifier = ProcessInfo().environment["SIMULATOR_MODEL_IDENTIFIER"]!
        #else
            var systemInfo = utsname()
            uname(&systemInfo)
            let machineMirror = Mirror(reflecting: systemInfo.machine)
            let identifier = machineMirror.children.reduce("") { identifier, element in
                guard let value = element.value as? Int8, value != 0 else { return identifier }
                return identifier + String(UnicodeScalar(UInt8(value)))
            }
        #endif

        switch identifier {
        case "iPod5,1":                                 return "iPod Touch 5"
        case "iPod7,1":                                 return "iPod Touch 6"
        case "iPod9,1":                                 return "iPod touch (7th generation)"
        case "iPhone3,1", "iPhone3,2", "iPhone3,3":     return "iPhone 4"
        case "iPhone4,1":                               return "iPhone 4s"
        case "iPhone5,1", "iPhone5,2":                  return "iPhone 5"
        case "iPhone5,3", "iPhone5,4":                  return "iPhone 5c"
        case "iPhone6,1", "iPhone6,2":                  return "iPhone 5s"
        case "iPhone7,2":                               return "iPhone 6"
        case "iPhone7,1":                               return "iPhone 6 Plus"
        case "iPhone8,1":                               return "iPhone 6s"
        case "iPhone8,2":                               return "iPhone 6s Plus"
        case "iPhone9,1", "iPhone9,3":                  return "iPhone 7"
        case "iPhone9,2", "iPhone9,4":                  return "iPhone 7 Plus"
        case "iPhone8,4":                               return "iPhone SE"
        case "iPhone10,1", "iPhone10,4":                return "iPhone 8"
        case "iPhone10,2", "iPhone10,5":                return "iPhone 8 Plus"
        case "iPhone10,3", "iPhone10,6":                return "iPhone X"
        case "iPhone11,2":                              return "iPhone XS"
        case "iPhone11,4", "iPhone11,6":                return "iPhone XS Max"
        case "iPhone11,8":                              return "iPhone XR"
        case "iPhone12,1":                              return "iPhone 11"
        case "iPhone12,3":                              return "iPhone 11 Pro"
        case "iPhone12,5":                              return "iPhone 11 Pro Max"
        case "iPhone12,8":                              return "iPhone SE (2nd generation)"
        case "iPhone13,1":                              return "iPhone 12 mini"
        case "iPhone13,2":                              return "iPhone 12"
        case "iPhone13,3":                              return "iPhone 12 Pro"
        case "iPhone13,4":                              return "iPhone 12 Pro Max"
        case "iPad2,1", "iPad2,2", "iPad2,3", "iPad2,4":return "iPad 2"
        case "iPad3,1", "iPad3,2", "iPad3,3":           return "iPad 3"
        case "iPad3,4", "iPad3,5", "iPad3,6":           return "iPad 4"
        case "iPad4,1", "iPad4,2", "iPad4,3":           return "iPad Air"
        case "iPad5,3", "iPad5,4":                      return "iPad Air 2"
        case "iPad6,11", "iPad6,12":                    return "iPad 5"
        case "iPad7,5", "iPad7,6":                      return "iPad 6"
        case "iPad2,5", "iPad2,6", "iPad2,7":           return "iPad Mini"
        case "iPad4,4", "iPad4,5", "iPad4,6":           return "iPad Mini 2"
        case "iPad4,7", "iPad4,8", "iPad4,9":           return "iPad Mini 3"
        case "iPad5,1", "iPad5,2":                      return "iPad Mini 4"
        case "iPad6,3", "iPad6,4":                      return "iPad Pro 9.7 Inch"
        case "iPad6,7", "iPad6,8":                      return "iPad Pro 12.9 Inch"
        case "iPad7,1", "iPad7,2":                      return "iPad Pro (12.9-inch) (2nd generation)"
        case "iPad7,3", "iPad7,4":                      return "iPad Pro (10.5-inch)"
        case "iPad8,1", "iPad8,2", "iPad8,3", "iPad8,4":return "iPad Pro (11-inch)"
        case "iPad8,5", "iPad8,6", "iPad8,7", "iPad8,8":return "iPad Pro (12.9-inch) (3rd generation)"
        case "iPad8,11", "iPad8,12":                    return "iPad Pro (12.9-inch) (4th generation)"
        case "AppleTV5,3":                              return "Apple TV"
        case "AppleTV6,2":                              return "Apple TV 4K"
        case "AudioAccessory1,1":                       return "HomePod"
        default:                                        return identifier
        }
    }
}

extension Bundle {
    var releaseVersionNumber: String? {
        return infoDictionary?["CFBundleShortVersionString"] as? String
    }
    var buildVersionNumber: String? {
        return infoDictionary?["CFBundleVersion"] as? String
    }
}

extension UIView {

  // OUTPUT 1
  func dropShadow(scale: Bool = true) {
    layer.masksToBounds = false
    layer.shadowColor = UIColor.black.cgColor
    layer.shadowOpacity = 0.5
    layer.shadowOffset = CGSize(width: -1, height: 1)
    layer.shadowRadius = 1

    layer.shadowPath = UIBezierPath(rect: bounds).cgPath
    layer.shouldRasterize = true
    layer.rasterizationScale = scale ? UIScreen.main.scale : 1
  }

  // OUTPUT 2
  func dropShadow(color: UIColor, opacity: Float = 0.5, offSet: CGSize, radius: CGFloat = 1, scale: Bool = true) {
    layer.masksToBounds = false
    layer.shadowColor = color.cgColor
    layer.shadowOpacity = opacity
    layer.shadowOffset = offSet
    layer.shadowRadius = radius

    layer.shadowPath = UIBezierPath(rect: self.bounds).cgPath
    layer.shouldRasterize = true
    layer.rasterizationScale = scale ? UIScreen.main.scale : 1
  }
    
    func addShadowWithElevation(elevation: CGFloat = 5.0, shadowColor: UIColor = .black, shadowOpacity: Float = 0.3, shadowRadius: CGFloat = 4.0, shadowOffset: CGSize = CGSize(width: 0, height: 2)) {
        
        self.layer.masksToBounds = false
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowOpacity = shadowOpacity
        self.layer.shadowRadius = shadowRadius
        self.layer.shadowOffset = shadowOffset
        self.layer.shadowPath = UIBezierPath(rect: self.bounds).cgPath
        self.layer.shouldRasterize = true
        self.layer.rasterizationScale = UIScreen.main.scale
        
        // Add some elevation by increasing the z-position
        self.layer.zPosition = elevation
    }
}

extension OperatingSystemVersion {
    func getFullVersion(separator: String = ".") -> String {
        return "\(majorVersion)\(separator)\(minorVersion)\(separator)\(patchVersion)"
    }
}

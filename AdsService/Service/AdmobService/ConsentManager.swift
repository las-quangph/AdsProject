//
//  ConsentManager.swift
//

import Foundation
import UserMessagingPlatform
import AppTrackingTransparency
import AdSupport
import GoogleMobileAds
import UIKit

extension UIApplication {
    var rootVC: UIViewController? {
        return connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first(where: { $0.isKeyWindow })?
            .rootViewController
    }
}

class ConsentManager {
    static let shared = ConsentManager()
    private init() {}
    
    var isConsentGiven = false
    var isAdsRestricted = false
    
    func requestGDPRConsent(completion: @escaping () -> Void) {
        
        let params = UMPRequestParameters()
        let debug = UMPDebugSettings()
        debug.geography = .EEA
        params.debugSettings = debug
        
        params.tagForUnderAgeOfConsent = false
        UMPConsentInformation.sharedInstance.requestConsentInfoUpdate(with: params) { error in
            if let error = error {
                print("ConsentInfoUpdate error:", error)
                completion()
                return
            }
            
            guard let root = UIApplication.shared.rootVC else {
                completion()
                return
            }
            
            UMPConsentForm.loadAndPresentIfRequired(from: root) { formError in
                if let formError = formError {
                    print("ConsentForm error:", formError)
                }
                
                let status = UMPConsentInformation.sharedInstance.consentStatus
                self.isConsentGiven = (status == .obtained)
                self.isAdsRestricted = !self.isConsentGiven
                print("GDPR Consent:", self.isConsentGiven ? "Personalized" : "Non-Personalized")
                completion()
            }
        }
    }
    
    func buildRequest() -> Request {
        let request = Request()
        
        if isAdsRestricted {
            let extras = Extras()
            extras.additionalParameters = ["npa": "1"]
            request.register(extras)
            print("Loading NON-PERSONALIZED ads (npa=1)")
        } else {
            print("Loading Personalized ads")
        }
        
        return request
    }
}

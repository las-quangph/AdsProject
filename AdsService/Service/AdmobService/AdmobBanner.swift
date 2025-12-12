//
//  AdmobBanner.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import GoogleMobileAds
import UIKit

class AdMobBannerService {

    static func attachBanner(to rootVC: UIViewController, container: UIView) {
        DispatchQueue.main.async {
            let banner = BannerView(adSize: AdSizeBanner)
            banner.adUnitID = AdUnitConfig.banner
            banner.rootViewController = rootVC
            container.addSubview(banner)
            
            banner.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                banner.centerXAnchor.constraint(equalTo: container.centerXAnchor),
                banner.bottomAnchor.constraint(equalTo: container.bottomAnchor)
            ])
            
            banner.load(ConsentManager.shared.buildRequest())
        }
    }
}

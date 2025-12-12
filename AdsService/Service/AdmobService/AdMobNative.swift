//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import GoogleMobileAds
import UIKit

protocol NativeAdServiceDelegate: AnyObject {
    func onNativeLoaded(_ ad: NativeAd)
    func onNativeFailed()
}

class AdMobNative: NSObject {

    static let shared = AdMobNative()
    weak var delegate: NativeAdServiceDelegate?
    private var loader: AdLoader?

    func load(from rootVC: UIViewController) {
        loader = AdLoader(adUnitID: AdUnitConfig.native, rootViewController: rootVC, adTypes: [.native], options: nil)
        loader?.delegate = self
        loader?.load(ConsentManager.shared.buildRequest())
    }
    
    func bind(ad: NativeAd, into view: NativeAdView) {
         (view.headlineView as? UILabel)?.text = ad.headline
         (view.bodyView as? UILabel)?.text = ad.body
         (view.callToActionView as? UIButton)?.setTitle(ad.callToAction, for: .normal)
         (view.iconView as? UIImageView)?.image = ad.icon?.image

         view.mediaView?.mediaContent = ad.mediaContent
         view.nativeAd = ad
     }
}

extension AdMobNative: NativeAdLoaderDelegate, AdLoaderDelegate {

    func adLoader(_ adLoader: AdLoader, didReceive nativeAd: NativeAd) {
        delegate?.onNativeLoaded(nativeAd)
    }

    func adLoader(_ adLoader: AdLoader, didFailToReceiveAdWithError error: Error) {
        delegate?.onNativeFailed()
    }
}

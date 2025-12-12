//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import AppLovinSDK

protocol AppLovinNativeDelegate: AnyObject {
    func nativeLoaded(adView: MANativeAdView, ad: MAAd)
    func nativeFailed()
}

class AppLovinNative: NSObject, MANativeAdDelegate {
    weak var delegate: AppLovinNativeDelegate?
    private var loader: MANativeAdLoader!
    private var currentAd: MAAd?
    static let shared = AppLovinNative()

    func load() {
        loader = MANativeAdLoader(adUnitIdentifier: LovinUnitConfig.native)
        loader.nativeAdDelegate = self
        loader.loadAd()
    }

    func didLoadNativeAd(_ adView: MANativeAdView?, for ad: MAAd) {

        if let old = currentAd {
            loader.destroy(old)
        }

        currentAd = ad
        
        if let adView = adView {
            delegate?.nativeLoaded(adView: adView, ad: ad)
        } else {
            delegate?.nativeFailed()
        }
    }

    func didFailToLoadNativeAd(forAdUnitIdentifier adUnitIdentifier: String, withError error: MAError) {
        delegate?.nativeFailed()
    }
    
    func didClickNativeAd(_ ad: MAAd) {
        
    }
}

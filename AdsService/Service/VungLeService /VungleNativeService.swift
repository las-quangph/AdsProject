//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import VungleAdsSDK
import UIKit

protocol VungleNativeServiceDelegate: AnyObject {
    func onNativeLoaded(ad: VungleNative)
    func onNativeFailed()
}

class VungleNativeService: NSObject {

    static let shared = VungleNativeService()
    weak var delegate: VungleNativeServiceDelegate?

    private var nativeAd: VungleNative?

    func load(iconPos: NativeAdOptionsPosition = .topRight) {
        nativeAd = VungleNative(placementId: VungLeUnitConfig.native)
        nativeAd?.delegate = self
        nativeAd?.adOptionsPosition = iconPos
        nativeAd?.load()
    }
}

extension VungleNativeService: VungleNativeDelegate {
    func nativeAdDidLoad(_ native: VungleNative) {
        delegate?.onNativeLoaded(ad: native)
    }

    func nativeAdDidFailToLoad(_ native: VungleNative, withError error: NSError) {
        delegate?.onNativeFailed()
    }
    
    func nativeAdDidFailToPresent(_ native: VungleNative, withError error: NSError) {
    }
}

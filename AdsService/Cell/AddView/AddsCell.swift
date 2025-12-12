//
//  AddsCell.swift
//  ExamAdmob1
//
//  Created by Quang Phạm on 7/12/25.
//

import UIKit
import GoogleMobileAds

class AddsCell: UITableViewCell {

    static var identifier = "AddsCell"
    
    @IBOutlet weak var addsView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
    func setNativeAdView() -> NativeAdView? {
        guard
            let nibObj = Bundle.main.loadNibNamed("NativeAddLargeSize", owner: nil),
            let view = nibObj.first as? NativeAdView
        else { return nil }

        addsView.addSubview(view)
        view.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            view.topAnchor.constraint(equalTo: addsView.topAnchor),
            view.bottomAnchor.constraint(equalTo: addsView.bottomAnchor),
            view.leadingAnchor.constraint(equalTo: addsView.leadingAnchor),
            view.trailingAnchor.constraint(equalTo: addsView.trailingAnchor)
        ])

        return view
    }
}

//
//  CapsuleButton.swift
//  7SegmentDisplay
//
//  Created by Sandro Bolkvadze on 2026-10-25.
//

import UIKit

class CapsuleButton: UIButton {
    
    private let horizontalPad = 20.0
    
    private let verticalPad = 0.0
    
    override var intrinsicContentSize: CGSize {
        let intrinsicContentSize = super.intrinsicContentSize
        
        return CGSize(
            width: intrinsicContentSize.width + horizontalPad,
            height: intrinsicContentSize.height + verticalPad
        )
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        layer.cornerRadius = min(frame.width, frame.height) / 2
    }
    
}

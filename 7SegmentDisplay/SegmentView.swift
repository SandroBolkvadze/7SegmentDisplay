//
//  SegmentView.swift
//  7SegmentDisplay
//
//  Created by Sandro Bolkvadze on 2026-10-17.
//

import UIKit


class SegmentView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
    
    }
    
    func configure(backgroundColor: UIColor?) {
        self.backgroundColor = backgroundColor
    }
    
    func configure(isOn: Bool) {
        self.alpha = isOn ? 1 : 0.3
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = min(frame.width, frame.height) / 2.0
    }
    
}

//
//  DigitView.swift
//  7SegmentDisplay
//
//  Created by Sandro Bolkvadze on 2026-10-17.
//

import UIKit

class DigitView: UIView {

    private let digitToSegments = [
        ["a": true,  "b": true,   "c": true,   "d": true,   "e": true,   "f": true,   "g":false], // 0
        ["a": false, "b": true,   "c": true,   "d": false,  "e": false,  "f": false,  "g":false], // 1
        ["a": true,  "b": true,   "c": false,  "d": true,   "e": true,   "f": false,  "g":true],  // 2
        ["a": true,  "b": true,   "c": true,   "d": true,   "e": false,  "f": false,  "g":true],  // 3
        ["a": false, "b": true,   "c": true,   "d": false,  "e": false,  "f": true,   "g":true],  // 4
        ["a": true,  "b": false,  "c": true,   "d": true,   "e": false,  "f": true,   "g":true],  // 5
        ["a": false, "b": false,  "c": true,   "d": true,   "e": true,   "f": true,   "g":true],  // 6
        ["a": true,  "b": true,   "c": true,   "d": false,  "e": false,  "f": false,  "g":false], // 7
        ["a": true,  "b": true,   "c": true,   "d": true,   "e": true,   "f": true,   "g":true],  // 8
        ["a": true,  "b": true,   "c": true,   "d": false,  "e": false,  "f": true,   "g":true],  // 9
    ]
    
    private var digit = 0
    
    private var isOn = false
    
    private var digitColor: UIColor? = nil

    private var segments: [String: SegmentView] = [:]

    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
        
        // Create segment width and height constraints.
        
        let segmentView = SegmentView()
        
        segmentView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(segmentView)
                
        NSLayoutConstraint.activate([
            segmentView.widthAnchor.constraint(lessThanOrEqualTo: self.widthAnchor, multiplier: 0.84),
            segmentView.widthAnchor.constraint(lessThanOrEqualTo: self.heightAnchor, multiplier: 0.38),
            segmentView.heightAnchor.constraint(lessThanOrEqualTo: self.widthAnchor, multiplier: 0.08),
            segmentView.heightAnchor.constraint(lessThanOrEqualTo: self.heightAnchor, multiplier: 0.08),
        ])
        
        var segmentConstraint: NSLayoutConstraint
        
        segmentConstraint = segmentView.widthAnchor.constraint(equalTo: self.widthAnchor, multiplier: 0.84)
        segmentConstraint.priority = .defaultLow
        segmentConstraint.isActive = true

        segmentConstraint = segmentView.widthAnchor.constraint(equalTo: self.heightAnchor, multiplier: 0.38)
        segmentConstraint.priority = .defaultLow
        segmentConstraint.isActive = true
        
        segmentConstraint = segmentView.heightAnchor.constraint(equalTo: self.widthAnchor, multiplier: 0.08)
        segmentConstraint.priority = .defaultLow
        segmentConstraint.isActive = true
        
        segmentConstraint = segmentView.heightAnchor.constraint(equalTo: self.heightAnchor, multiplier: 0.08)
        segmentConstraint.priority = .defaultLow
        segmentConstraint.isActive = true
        
        
        // Create digit segments.
        
        segments["g"] = segmentView
        
        for character in ["a", "d"] {
            let segment = SegmentView()
            segments[character] = segment
            addSubview(segment)
            segment.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                segment.widthAnchor.constraint(equalTo: segmentView.widthAnchor),
                segment.heightAnchor.constraint(equalTo: segmentView.heightAnchor),
            ])
        }
        
        for character in ["b", "c", "e", "f"] {
            let segment = SegmentView()
            segments[character] = segment
            addSubview(segment)
            segment.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                segment.widthAnchor.constraint(equalTo: segmentView.heightAnchor),
                segment.heightAnchor.constraint(equalTo: segmentView.widthAnchor),
            ])
        }
        
        
        // Add segment constrains.
        
        NSLayoutConstraint.activate([
            segments["g"]!.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            segments["g"]!.centerYAnchor.constraint(equalTo: self.centerYAnchor),
        ])
        
        NSLayoutConstraint.activate([
            segments["f"]!.trailingAnchor.constraint(
                equalTo: segments["g"]!.leadingAnchor,
                constant: 1
            ),
            segments["f"]!.bottomAnchor.constraint(
                equalTo: segments["g"]!.topAnchor,
                constant: 1
            ),
        ])
      
        NSLayoutConstraint.activate([
            segments["a"]!.leadingAnchor.constraint(
                equalTo: segments["f"]!.trailingAnchor,
                constant: -1
            ),
            segments["a"]!.bottomAnchor.constraint(
                equalTo: segments["f"]!.topAnchor,
                constant: 1
            ),
        ])

        NSLayoutConstraint.activate([
            segments["b"]!.leadingAnchor.constraint(
                equalTo: segments["g"]!.trailingAnchor,
                constant: -1
            ),
            segments["b"]!.bottomAnchor.constraint(
                equalTo: segments["g"]!.topAnchor,
                constant: 1
            ),
        ])
        
        NSLayoutConstraint.activate([
            segments["c"]!.leadingAnchor.constraint(
                equalTo: segments["g"]!.trailingAnchor,
                constant: -1
            ),
            segments["c"]!.topAnchor.constraint(
                equalTo: segments["g"]!.bottomAnchor,
                constant: -1
            ),
        ])
        
        NSLayoutConstraint.activate([
            segments["d"]!.trailingAnchor.constraint(
                equalTo: segments["c"]!.leadingAnchor,
                constant: 1
            ),
            segments["d"]!.topAnchor.constraint(
                equalTo: segments["c"]!.bottomAnchor,
                constant: -1
            ),
        ])

        NSLayoutConstraint.activate([
            segments["e"]!.trailingAnchor.constraint(
                equalTo: segments["g"]!.leadingAnchor,
                constant: 1
            ),
            segments["e"]!.topAnchor.constraint(
                equalTo: segments["g"]!.bottomAnchor,
                constant: -1
            ),
        ])
        
        redraw()
    }

    func configure(digit: Int) {
        self.digit = digit
        redraw()
    }
    
    func configure(isOn: Bool) {
        self.isOn = isOn
        redraw()
    }
    
    func configure(digitColor: UIColor?) {
        self.digitColor = digitColor
        redraw()
    }
    
    private func redraw() {
        for (name, segment) in self.segments {
            if self.isOn {
                segment.configure(isOn: digitToSegments[self.digit][name]!)
            } else {
                segment.configure(isOn: false)
            }
            segment.configure(backgroundColor: self.digitColor)
        }
    }
        
    override func layoutSubviews() {
        super.layoutSubviews()
    }
}

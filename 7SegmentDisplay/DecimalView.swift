//
//  DecimalView.swift
//  7SegmentDisplay
//
//  Created by Sandro Bolkvadze on 2026-10-25.
//

import UIKit

class DecimalView: UIView {
    
    private let digitsStack = UIStackView()
    
    private var digitViews: [DigitView] = []

    private var decimal = 0
    
    private var isOn = false
    
    private var decimalColor: UIColor? = nil
    
    init(digitCount: Int) {
        super.init(frame: .zero)
        commonInit(digitCount)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit(_ digitCount: Int) {
        addSubview(digitsStack)
        
        digitsStack.translatesAutoresizingMaskIntoConstraints = false
        
        digitsStack.distribution = .fillEqually
        digitsStack.spacing = 8.0
        
        NSLayoutConstraint.activate([
            digitsStack.leadingAnchor.constraint(equalTo: leadingAnchor),
            digitsStack.trailingAnchor.constraint(equalTo: trailingAnchor),
            digitsStack.widthAnchor.constraint(equalTo: widthAnchor),
            digitsStack.heightAnchor.constraint(equalTo: heightAnchor),
        ])
        
        for _ in 0..<digitCount {
            let digitView = DigitView()
            self.digitViews.append(digitView)
            digitsStack.addArrangedSubview(digitView)
        }
    }
    
    func configure(decimal: Int) {
        self.decimal = decimal
        redraw()
    }
    
    func configure(decimalColor: UIColor?) {
        self.decimalColor = decimalColor
        redraw()
    }
    
    func configure(isOn: Bool) {
        self.isOn = isOn
        redraw()
    }
    
    private func redraw() {
        var currentDecimal = decimal

        for (i, digitView) in digitViews.reversed().enumerated() {
            digitView.configure(digit: currentDecimal % 10)
            digitView.configure(isOn: self.isOn && (i == 0 || currentDecimal > 0))
            digitView.configure(digitColor: decimalColor)
            currentDecimal /= 10
        }
    }
    
    func configure(backgroundColor: UIColor) {
        self.backgroundColor = backgroundColor
    }
}


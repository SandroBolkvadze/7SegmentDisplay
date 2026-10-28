//
//  ViewController.swift
//  7SegmentDisplay
//
//  Created by Sandro Bolkvadze on 2026-10-14.
//

import UIKit

class SegmentDisplayViewController: UIViewController {
    
    private let capsuleButtonColors: [UIColor] = [.green, .yellow, .orange, .red, .blue, .purple]
    
    private let colorTab = UIStackView()
    
    private let decimalView = DecimalView(digitCount: 3)
    
    private let controlTab = UIStackView()
    
    private let decimalTextField = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        addColorTab()
        addDecimalView()
        addControlTab()
        
        addGestureRecognizers()
    }
    
    private func addColorTab() {
        view.addSubview(colorTab)

        colorTab.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            colorTab.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            colorTab.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            colorTab.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
        ])
                
        colorTab.distribution = .fillEqually
        colorTab.spacing = 10.0
        
        for color in capsuleButtonColors {
            let capsuleButton = CapsuleButton()
            
            capsuleButton.backgroundColor = color
            
            capsuleButton.translatesAutoresizingMaskIntoConstraints = false
            capsuleButton.widthAnchor.constraint(equalTo: capsuleButton.heightAnchor, multiplier: 3).isActive = true
            
            capsuleButton.addTarget(self, action: #selector(handleColorButton), for: .touchUpInside)

            colorTab.addArrangedSubview(capsuleButton)
        }
    }
    
    private func addDecimalView() {
        view.addSubview(decimalView)
        
        decimalView.translatesAutoresizingMaskIntoConstraints = false
        
        decimalView.configure(backgroundColor: .black)
        
        NSLayoutConstraint.activate([
            decimalView.leadingAnchor.constraint(equalTo: colorTab.leadingAnchor, constant: 0),
            decimalView.trailingAnchor.constraint(equalTo: colorTab.trailingAnchor, constant: 0),
            decimalView.topAnchor.constraint(equalTo: colorTab.bottomAnchor, constant: 16.0),
            decimalView.widthAnchor.constraint(equalTo: decimalView.heightAnchor, multiplier: 2),
        ])
        
        decimalView.configure(isOn: false)
        decimalView.configure(decimalColor: .green)
    }
    
    private func addControlTab() {
        view.addSubview(controlTab)
        
        controlTab.translatesAutoresizingMaskIntoConstraints = false
        
        controlTab.distribution = .fill
        controlTab.alignment = .center
        controlTab.spacing = 8.0
                
        NSLayoutConstraint.activate([
            controlTab.leadingAnchor.constraint(equalTo: decimalView.leadingAnchor),
            controlTab.trailingAnchor.constraint(equalTo: decimalView.trailingAnchor),
            controlTab.topAnchor.constraint(equalTo: decimalView.bottomAnchor, constant: 16),
        ])
        
        // Configure Text field.
        decimalTextField.keyboardType = .numberPad
        decimalTextField.borderStyle = .line
        decimalTextField.setContentHuggingPriority(.defaultLow, for: .horizontal)
        decimalTextField.delegate = self
        
        // Configure Apply button.
        let applyButton = CapsuleButton()
        applyButton.backgroundColor = .systemBlue
        applyButton.setTitle("Apply", for: .normal)
        applyButton.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        applyButton.addTarget(self, action: #selector(handleApplyButton), for: .touchUpInside)
        
        // Configure Reset button.
        let resetButton = CapsuleButton()
        resetButton.backgroundColor = .systemRed
        resetButton.setTitle("Reset", for: .normal)
        resetButton.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        resetButton.addTarget(self, action: #selector(handleResetButton), for: .touchUpInside)
        
        controlTab.addArrangedSubview(decimalTextField)
        controlTab.addArrangedSubview(applyButton)
        controlTab.addArrangedSubview(resetButton)
        
        controlTab.setCustomSpacing(24.0, after: decimalTextField)
        
    }
    
    private func addGestureRecognizers() {
        let tap = UITapGestureRecognizer()
        tap.addTarget(self, action: #selector(handleTap))
        view.addGestureRecognizer(tap)
    }
    
    @objc
    private func handleColorButton(sender: UIButton) {
        decimalView.configure(decimalColor: sender.backgroundColor)
    }
    
    @objc
    private func handleApplyButton(sender: UIButton) {
        let decimal = Int(decimalTextField.text!)
        
        if let decimal = decimal {
            decimalView.configure(decimal: decimal)
            decimalView.configure(isOn: true)
        } else {
            decimalView.configure(isOn: false)
        }
    }
    
    @objc
    private func handleResetButton(sender: UIButton) {
        decimalView.configure(isOn: false)
    }
    
}

extension SegmentDisplayViewController: UITextFieldDelegate {
    func textField(
        _ textField: UITextField,
        shouldChangeCharactersIn range: NSRange,
        replacementString string: String
    ) -> Bool {
                        
        for character in string {
            if !character.isNumber {
                return false
            }
        }
        
        if textField.text!.count - range.length + string.count > 3 {
            return false
        }
                
        return true
    }
}

extension SegmentDisplayViewController: UIGestureRecognizerDelegate {
    @objc
    private func handleTap(sender: UITapGestureRecognizer) {
        decimalTextField.resignFirstResponder()
    }
}


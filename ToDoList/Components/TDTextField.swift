//
//  TDTextField.swift
//  ToDoList
//
//  Created by Arjun Singh on 07/09/25.
//

import UIKit

class TDTextField: UITextField {
    
    private let padding = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
    /*
    // Only override draw() if you perform custom drawing.
    // An empty implementation adversely affects performance during animation.
    override func draw(_ rect: CGRect) {
        // Drawing code
    }
    */

        override init(frame: CGRect) {
            super.init(frame: frame)
            configure()
        }
        
        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
        
    override func textRect(forBounds bounds: CGRect) -> CGRect {
            return bounds.inset(by: padding)
        }
        
        override func editingRect(forBounds bounds: CGRect) -> CGRect {
            return bounds.inset(by: padding)
        }
        
        override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
            return bounds.inset(by: padding)
        }
    

    func configure(){
        translatesAutoresizingMaskIntoConstraints=false
                layer.cornerRadius=10
                layer.borderWidth=2
                layer.borderColor=UIColor.systemGray4.cgColor
                
                textColor = .label
                tintColor = .label
                //textAlignment = .center
        font=UIFont.preferredFont(forTextStyle: .body)
                adjustsFontSizeToFitWidth=true
                
                backgroundColor = .systemBackground
                autocorrectionType = .no
                autocapitalizationType = .none
                returnKeyType = .go
                
                placeholder="Enter the topic"
    }
}

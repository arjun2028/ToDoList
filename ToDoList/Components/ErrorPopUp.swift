import UIKit

class ErrorPopUp: UIView {
    
    private let messageLabel = UILabel()
    
    init(message: String) {
        super.init(frame: .zero)
        backgroundColor = UIColor.systemRed.withAlphaComponent(0.95)
        layer.cornerRadius = 12
        clipsToBounds = true
        alpha = 0 // Start hidden
        
        // Message Label
        messageLabel.text = message
        messageLabel.textColor = .white
        messageLabel.textAlignment = .center
        messageLabel.font = UIFont.boldSystemFont(ofSize: 16)
        messageLabel.numberOfLines = 0
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(messageLabel)
        
        NSLayoutConstraint.activate([
            messageLabel.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            messageLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            messageLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            messageLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    func show(in parent: UIView) {
        parent.addSubview(self)
        translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            centerXAnchor.constraint(equalTo: parent.centerXAnchor),
            topAnchor.constraint(equalTo: parent.safeAreaLayoutGuide.topAnchor, constant: 20),
            widthAnchor.constraint(lessThanOrEqualToConstant: 300)
        ])
        
        // Animate In
        UIView.animate(withDuration: 0.3) {
            self.alpha = 1
        }
        
        // Auto dismiss after 2.5s
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            self.dismiss()
        }
    }
    
    func dismiss() {
        UIView.animate(withDuration: 0.3, animations: {
            self.alpha = 0
        }) { _ in
            self.removeFromSuperview()
        }
    }
}

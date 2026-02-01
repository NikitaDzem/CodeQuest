import UIKit

class CodeQuestDesignSystem {
    
    static let codeQuestShared = CodeQuestDesignSystem()
    
    let codeQuestPrimaryColor = UIColor(red: 0.1, green: 0.33, blue: 0.36, alpha: 1.0)
    let codeQuestSecondaryColor = UIColor(red: 0.06, green: 0.23, blue: 0.25, alpha: 1.0)
    let codeQuestAccentColor = UIColor(red: 0.2, green: 0.6, blue: 0.65, alpha: 1.0)
    
    // Text colors: keep high contrast on dark gradient backgrounds.
    let codeQuestTextPrimary = UIColor(white: 0.95, alpha: 1.0)
    let codeQuestTextSecondary = UIColor(white: 0.78, alpha: 1.0)
    let codeQuestTextTertiary = UIColor(white: 0.65, alpha: 1.0)
    
    // Card background: slightly more opaque for readability.
    let codeQuestCardBackground = UIColor(red: 0.06, green: 0.18, blue: 0.20, alpha: 0.88)
    let codeQuestSuccessColor = UIColor(red: 0.2, green: 0.7, blue: 0.4, alpha: 1.0)
    let codeQuestWarningColor = UIColor(red: 0.9, green: 0.6, blue: 0.2, alpha: 1.0)
    let codeQuestErrorColor = UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0)
    
    func codeQuestGradientBackground() -> CAGradientLayer {
        let codeQuestGradient = CAGradientLayer()
        codeQuestGradient.colors = [
            UIColor(red: 0.04, green: 0.17, blue: 0.19, alpha: 1.0).cgColor,
            UIColor(red: 0.06, green: 0.22, blue: 0.24, alpha: 1.0).cgColor,
            UIColor(red: 0.04, green: 0.17, blue: 0.19, alpha: 1.0).cgColor
        ]
        codeQuestGradient.locations = [0.0, 0.5, 1.0]
        codeQuestGradient.startPoint = CGPoint(x: 0, y: 0)
        codeQuestGradient.endPoint = CGPoint(x: 1, y: 1)
        return codeQuestGradient
    }

    // Convenience: consistent label styling for readability.
    func codeQuestApplyReadableLabelStyle(
        to label: UILabel,
        font: UIFont,
        color: UIColor? = nil,
        lineSpacing: CGFloat = 2
    ) {
        label.font = font
        label.textColor = color ?? codeQuestTextPrimary
        label.numberOfLines = 0
        label.adjustsFontForContentSizeCategory = true
        
        // Apply paragraph style if there is already text.
        if let text = label.text, !text.isEmpty {
            let paragraph = NSMutableParagraphStyle()
            paragraph.lineSpacing = lineSpacing
            paragraph.lineBreakMode = label.lineBreakMode
            paragraph.alignment = label.textAlignment
            
            label.attributedText = NSAttributedString(
                string: text,
                attributes: [
                    .paragraphStyle: paragraph,
                    .font: label.font as Any,
                    .foregroundColor: label.textColor as Any
                ]
            )
        }
    }
    
    func codeQuestCardStyle() -> (cornerRadius: CGFloat, shadowOpacity: Float, shadowRadius: CGFloat) {
        return (12.0, 0.15, 6.0)
    }
    
    func codeQuestButtonStyle() -> (cornerRadius: CGFloat, shadowOpacity: Float, shadowRadius: CGFloat) {
        return (12.0, 0.2, 4.0)
    }
    
    func codeQuestApplyCardStyle(to codeQuestView: UIView) {
        let codeQuestStyle = codeQuestCardStyle()
        codeQuestView.layer.cornerRadius = codeQuestStyle.cornerRadius
        codeQuestView.layer.shadowColor = UIColor.black.cgColor
        codeQuestView.layer.shadowOpacity = codeQuestStyle.shadowOpacity
        codeQuestView.layer.shadowRadius = codeQuestStyle.shadowRadius
        codeQuestView.layer.shadowOffset = CGSize(width: 0, height: 2)
    }
    
    func codeQuestApplyButtonStyle(to codeQuestButton: UIButton) {
        let codeQuestStyle = codeQuestButtonStyle()
        codeQuestButton.layer.cornerRadius = codeQuestStyle.cornerRadius
        codeQuestButton.layer.shadowColor = UIColor.black.cgColor
        codeQuestButton.layer.shadowOpacity = codeQuestStyle.shadowOpacity
        codeQuestButton.layer.shadowRadius = codeQuestStyle.shadowRadius
        codeQuestButton.layer.shadowOffset = CGSize(width: 0, height: 2)
    }
}

extension UIView {
    func codeQuestAddPulseAnimation() {
        let codeQuestPulse = CABasicAnimation(keyPath: "transform.scale")
        codeQuestPulse.duration = 1.5
        codeQuestPulse.fromValue = 1.0
        codeQuestPulse.toValue = 1.05
        codeQuestPulse.autoreverses = true
        codeQuestPulse.repeatCount = .infinity
        layer.add(codeQuestPulse, forKey: "pulse")
    }
    
    func codeQuestAddGlowEffect() {
        layer.shadowColor = CodeQuestDesignSystem.codeQuestShared.codeQuestAccentColor.cgColor
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.6
        layer.shadowOffset = .zero
        layer.masksToBounds = false
    }
}

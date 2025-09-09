import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var resultLabel: UILabel!
    
    var currentNumber: String = ""
    var previousNumber: Double = 0
    var currentOperation: String = ""
    var resultCalculated: Bool = false
    
    func roundAllButtons(in view: UIView) {
        for subview in view.subviews {
            if let button = subview as? UIButton {
                button.configuration?.cornerStyle = .capsule
            } else {
                roundAllButtons(in: subview)
            }
        }
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resultLabel.text = "0"
        roundAllButtons(in: self.view)
        
    }
    
    
    @IBAction func numberTapped(_ sender: UIButton) {
        guard let numberText = sender.configuration?.title else { return }
        
        if numberText == "," {
            // virgül varsa bir daha koyma
            if currentNumber.contains(",") { return }
            
            // boşsa "0," ile başla
            if currentNumber.isEmpty {
                currentNumber = "0,"
            } else {
                currentNumber += ","
            }
        } else {
            currentNumber += numberText
        }
        
        resultLabel.text = currentNumber
    }
    
    
    @IBAction func operationTapped(_ sender: UIButton) {
        guard let operation = sender.configuration?.title else { return }
        
        // virgüle nokta işlevi
        let normalized = currentNumber.replacingOccurrences(of: ",", with: ".")
        guard let number = Double(normalized) else { return }
        
        if currentOperation.isEmpty {
            // ilk işlemi seç
            previousNumber = number
            currentOperation = operation
            currentNumber = ""
        } else {
            
            var result: Double = 0
            
            switch currentOperation {
            case "+":
                result = previousNumber + number
            case "-":
                result = previousNumber - number
            case "X":
                result = previousNumber * number
            case "÷":
                if number != 0 {
                    result = previousNumber / number
                } else {
                    resultLabel.text = "NaN"
                    return
                }
            default:
                break
            }
            
            // ekran update
            currentNumber = String(result).replacingOccurrences(of: ".", with: ",")
            resultLabel.text = currentNumber
            currentOperation = ""
        }
    }
    
    
    @IBAction func othersTapped(_ sender: UIButton) {
        guard let buttonTitle = sender.configuration?.title else { return }
        
        if buttonTitle == "AC" {
            currentNumber = ""
            previousNumber = 0
            currentOperation = ""
            resultLabel.text = "0"
            
        } else if buttonTitle == "+/-" {
            let sourceText = currentNumber.isEmpty ? (resultLabel.text ?? "0") : currentNumber
            let normalized = sourceText.replacingOccurrences(of: ",", with: ".")
            
            if let number = Double(normalized) {
                let toggledNumber = number * -1
                currentNumber = String(toggledNumber).replacingOccurrences(of: ".", with: ",")
                resultLabel.text = currentNumber
            }
            
        } else if buttonTitle == "%" {
            let sourceText = currentNumber.isEmpty ? (resultLabel.text ?? "0") : currentNumber
            let normalized = sourceText.replacingOccurrences(of: ",", with: ".")
            
            if let number = Double(normalized) {
                let percentValue = number / 100
                currentNumber = String(percentValue).replacingOccurrences(of: ".", with: ",")
                resultLabel.text = currentNumber
            }
        }
    }
}


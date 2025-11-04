
import UIKit

class ViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var surnameTextField: UITextField!
    @IBOutlet weak var ageTextField: UITextField!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var countryPicker: UIPickerView!
    
    @IBOutlet weak var studentSwitch: UISwitch!
    
    
    
    let countries = ["Україна", "Польща", "Німеччина", "США", "Італія"]
    var selectedCountry: String?

    override func viewDidLoad() {
        super.viewDidLoad()

        countryPicker.delegate = self
        countryPicker.dataSource = self
        selectedCountry = countries.first

        saveButton.setTitle("Зберегти", for: .normal)
        saveButton.backgroundColor = UIColor.systemGreen
        saveButton.layer.cornerRadius = 10
        saveButton.setTitleColor(.white, for: .normal)
    }


    func numberOfComponents(in pickerView: UIPickerView) -> Int { return 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { return countries.count }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return countries[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        selectedCountry = countries[row]
    }


    @IBAction func saveButtonTapped(_ sender: UIButton) {
        guard let firstName = nameTextField.text, !firstName.isEmpty else {
            showAlert(title: "Помилка", message: "Введіть ім’я!")
            return
        }
    
        guard let surnameName = surnameTextField.text, !surnameName.isEmpty else {
            showAlert(title: "Помилка", message: "Введіть ім’я!")
            return
        }
        // Перевірка віку
        guard let ageText = ageTextField.text, !ageText.isEmpty, let ageValue = Int(ageText), ageValue > 0 else {
            showAlert(title: "Помилка", message: "Вік має бути додатним числом!")
            return
        }

        let country = selectedCountry ?? "Не вибрано"
        let isStudent = studentSwitch.isOn

        let user = User(firstName: firstName,
                        lastName: surnameName,
                        age: ageValue,
                        country: country,
                        isStudent: isStudent)

        let studentText = isStudent ? "Так" : "Ні"
        let message = """
        Ім’я: \(user.firstName)
        Прізвище: \(user.lastName)
        Вік: \(user.age ?? 0)
        Країна: \(user.country)
        Студент: \(studentText)
        """

        showAlert(title: "Збережено", message: message)
    }

    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

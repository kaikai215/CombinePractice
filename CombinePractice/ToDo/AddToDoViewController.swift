//
//  AddToDoViewController.swift
//  CombinePractice
//
//  Created by kai on 2025/8/26.
//

import UIKit
import Combine

class AddToDoViewController: UIViewController {
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var saveButton: UIButton!
    
    var onSave: ((String) -> Void)?
    
    private var cancellables = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }
    
    @IBAction func saveButtonTapped(_ sender: Any) {
        guard let text = titleTextField.text, !text.isEmpty else { return }
        onSave?(text)
        print("Save tapped with text:", text) // 
        print("onSave called")                //
        navigationController?.popViewController(animated: true)
        
    }
    

}

extension AddToDoViewController {
    func setupUI() {
        saveButton.isEnabled = false
    }
    
    private func setupBindings() {
        NotificationCenter.default.publisher(for: UITextField.textDidChangeNotification, object: titleTextField)
            .compactMap { ($0.object as? UITextField)?.text }
            .map { !$0.isEmpty }
            .assign(to: \.isEnabled, on: saveButton)
            .store(in: &cancellables)
    }
}

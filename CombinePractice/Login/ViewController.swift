//
//  ViewController.swift
//  CombinePractice
//
//  Created by kai on 2025/8/26.
//

import UIKit
import Combine

class ViewController: UIViewController {
    
    @IBOutlet weak var usernameTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    
    private var viewModel = LoginViewModel()
    private var cancellables = Set<AnyCancellable>()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
        setupActions()
    }
}

// MARK: Setup UI
extension ViewController {
    func setupUI() {
        messageLabel.text = ""
        messageLabel.textColor = .red
        loginButton.isEnabled = false
    }
}

//MARK: Combine Bindings
extension ViewController {
    func setupBindings() {
        //綁定帳號輸入
        NotificationCenter.default.publisher(for: UITextField.textDidChangeNotification, object: usernameTextField)
            .compactMap { ($0.object as? UITextField)?.text }
            .assign(to: \.username, on: viewModel)
            .store(in: &cancellables)
        //綁定密碼輸入
        NotificationCenter.default.publisher(for: UITextField.textDidChangeNotification, object: passwordTextField)
            .compactMap { ($0.object as? UITextField)?.text }
            .assign(to: \.password, on: viewModel)
            .store(in: &cancellables)
        //按鈕是否可用
        viewModel.isLoginEnabled
            .receive(on: RunLoop.main)
            .assign(to: \.isEnabled, on: loginButton)
            .store(in: &cancellables)
        //錯誤訊息
        viewModel.validationMessage
            .receive(on: RunLoop.main)
            .sink { [weak self] message in
                self?.messageLabel.text = message ?? ""
            }
            .store(in: &cancellables)
    }
}
                  
// MARK: - Button Actions
extension ViewController {
    func setupActions() {
        loginButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
    }
    
    @objc private func loginButtonTapped() {
        viewModel.login()
            .receive(on: RunLoop.main)
            .sink { [weak self] success in
                if success {
                    if let todoVC = self?.storyboard?.instantiateViewController(withIdentifier: "ToDoListViewController") as? UINavigationController {
                        todoVC.modalPresentationStyle = .fullScreen
                        DispatchQueue.main.async { // ✅ 確保在畫面顯示之後再 present
                            self?.present(todoVC, animated: true, completion: nil)
                        }
                    } else {
                        self?.messageLabel.textColor = .red
                        self?.messageLabel.text = "帳號或密碼錯誤 ❌"
                    }
                }
            }
            .store(in: &cancellables)
    }
}

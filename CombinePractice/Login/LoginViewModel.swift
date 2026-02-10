//
//  LoginViewModel.swift
//  CombinePractice
//
//  Created by kai on 2025/8/26.
//

import Foundation
import Combine

class LoginViewModel {
    @Published var username: String = ""
    @Published var password: String = ""
    
    //按鈕啟動條件
    var isLoginEnabled: AnyPublisher<Bool, Never> {
        return Publishers.CombineLatest($username, $password)
            .map {username,password in
                return username.count > 3 && password.count > 6
            }
            .eraseToAnyPublisher()
    }
    
    var validationMessage: AnyPublisher<String?, Never> {
        return Publishers.CombineLatest($username, $password)
            .map { username, password in
                if username.isEmpty || password.isEmpty {
                    return "請輸入帳號和密碼"
                } else if !username.isValidEmail {
                    return "請輸入正確的Email格式"
                } else if !password.isValidPassword {
                    return "密碼至少 7 碼，並包含 1 個大寫字母"
                } else {
                    return nil
                }
            }
            .eraseToAnyPublisher()
    }
    // MARK: 呼叫 Service 登入
    func login() -> AnyPublisher<Bool, Never> {
        return LoginService.shared.login(username: username, password: password)
    }
}

//MARK: 驗證工具
extension String {
    ///Email格式檢查
    var isValidEmail: Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: self)
    }
    /// 密碼：至少 7 碼，且包含一個大寫字母
    var isValidPassword: Bool {
        let regex = "^(?=.*[A-Z]).{7,}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: self)
    }
}





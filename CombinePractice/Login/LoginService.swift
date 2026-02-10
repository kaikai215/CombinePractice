//
//  LoginService.swift
//  CombinePractice
//
//  Created by kai on 2025/8/26.
//

import Foundation
import Combine

class LoginService {
    static let shared = LoginService() //共用
    private init() {}
    
    func login(username: String, password: String) -> AnyPublisher<Bool, Never> {
        //模擬帳號登入
        let isSuccess = (username == "aaa@bbb.com" && password == "123456A")
        
        return Just(isSuccess)
            .eraseToAnyPublisher()
    }
}

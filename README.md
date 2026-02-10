# CombinePractice

以 **Swift Combine** 框架練習的 iOS 範例專案，示範登入驗證與待辦清單的響應式綁定與狀態管理。

## 技術架構

- **框架**：UIKit、Combine   
- **架構**：MVVM（ViewModel + Service）

## 功能概覽

### 登入 (Login)

- **輸入驗證**（Combine 驅動）  
  - 帳號：須為有效 Email 格式  
  - 密碼：至少 7 碼，且包含 1 個大寫字母  
- **即時錯誤訊息**：依輸入狀態顯示「請輸入帳號和密碼」「請輸入正確的 Email 格式」「密碼至少 7 碼，並包含 1 個大寫字母」等提示  
- **登入按鈕啟用條件**：透過 `Publishers.CombineLatest` 依帳號、密碼長度與驗證結果控制  
- **模擬登入**：`LoginService` 以 `AnyPublisher<Bool, Never>` 回傳結果（範例帳密：`aaa@bbb.com` / `123456A`）

### 待辦清單 (ToDo)

- 新增、刪除待辦項目  
- 使用 `@Published` 管理清單，畫面與 ViewModel 透過 Combine 綁定

## 展示

<p align="center">
  <img src="CombinePractice01.png" width="240" />
  <img src="CombinePractice02.png" width="240" />
  <img src="CombinePractice03.png" width="240" />
</p>
<p align="center">
  <img src="CombinePractice04.png" width="240" />
  <img src="CombinePractice05.png" width="240" />
  <img src="CombinePractice06.png" width="240" />
</p>
<p align="center">
  <img src="CombinePractice07.png" width="240" />
</p>

## 專案結構

```
CombinePractice/
├── AppDelegate.swift
├── SceneDelegate.swift
├── Login/
│   ├── ViewController.swift      # 登入畫面與 Combine 綁定
│   ├── LoginViewModel.swift      # 驗證邏輯、按鈕狀態、登入流程
│   └── LoginService.swift        # 模擬登入 API
├── ToDo/
│   ├── ToDoListViewController.swift
│   ├── ToDoListViewModel.swift   # 清單狀態（@Published）
│   ├── ToDoItem.swift            # 待辦資料模型
│   └── AddToDoViewController.swift
├── Base.lproj/
├── Assets.xcassets/
└── Info.plist
```

## Combine 重點示範

- **`@Published`**：ViewModel 中的 `username`、`password`、`items` 等狀態  
- **`Publishers.CombineLatest`**：依多個輸入即時計算「按鈕是否可點」「驗證訊息」  
- **`sink` / `assign`**：將 Publisher 綁定到 UI（按鈕 `isEnabled`、Label 文字等）  
- **`AnyCancellable` 與 `store(in: &cancellables)`**：集中管理訂閱生命週期  
- **`receive(on: RunLoop.main)`**：確保 UI 更新在主執行緒

---

## 授權

此專案為個人 Side Project，僅供學習和展示用途。

## 👤 作者

Created by kai

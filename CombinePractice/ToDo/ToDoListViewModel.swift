//
//  ToDoListViewModel.swift
//  CombinePractice
//
//  Created by kai on 2025/8/26.
//

import Combine

class ToDoListViewModel {
    @Published var items: [ToDoItem] = []
    
    func addItem(title: String) {
        items.append(ToDoItem(title: title))
    }
    func deleteItem(at index: Int) {
        guard items.indices.contains(index) else { return }
        items.remove(at: index)
    }
}

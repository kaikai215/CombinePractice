//
//  ToDoListViewController.swift
//  CombinePractice
//
//  Created by kai on 2025/8/26.
//

import UIKit
import Combine

class ToDoListViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    
    private var viewModel = ToDoListViewModel()
    private var cancellables = Set<AnyCancellable>()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
        print("ToDoListViewController loaded")
        print("tableView:", tableView as Any)
        print("items:", viewModel.items)

        
    }
    @IBAction func addButtonTapped(_ sender: Any) {
        let addVC = storyboard?.instantiateViewController(withIdentifier: "AddToDoViewController") as! AddToDoViewController
        addVC.onSave = { [weak self] title in
            print("onSave callback received:", title)
            self?.viewModel.addItem(title: title)

        }
        navigationController?.pushViewController(addVC, animated: true)
    }
}

//MARK: Setup UI
extension ToDoListViewController {
    private func setupUI() {
        title = "My ToDo"
        tableView.delegate = self
        tableView.dataSource = self
        
    }
}
//MARK: Bindings
extension ToDoListViewController {
    private func setupBindings() {
        viewModel.$items
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
    }
}

//MARK: TableView
extension ToDoListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ToDoCell", for: indexPath)
        cell.textLabel?.text = viewModel.items[indexPath.row].title
        return cell
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            viewModel.deleteItem(at: indexPath.row)
        }
    }
}

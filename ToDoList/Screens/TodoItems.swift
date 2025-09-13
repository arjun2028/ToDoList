//
//  TodoItems.swift
//  ToDoList
//
//  Created by Arjun Singh on 07/09/25.
//

import UIKit

class TodoItems: UITableViewController, CreateToDoItemDelegate {
    var todoItems = [TodoItem]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Add",
            style: .plain,
            target: self,
            action: #selector(OpenAddModal)
        )
    }
    
    @objc func OpenAddModal() {
        let createVC = CreateToDoItem()
        createVC.delegate = self   // ✅ Set delegate
        let nav = UINavigationController(rootViewController: createVC)
        nav.modalPresentationStyle = .formSheet
        present(nav, animated: true)
    }
    
    // ✅ Delegate method
    func didCreateTodoItem(_ item: TodoItem) {
        todoItems.append(item)
        tableView.reloadData()
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return todoItems.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ItemCell") ??
                   UITableViewCell(style: .subtitle, reuseIdentifier: "ItemCell")
        
        let row = todoItems[indexPath.row]
        cell.textLabel?.text = row.title
        cell.detailTextLabel?.text = row.description
        return cell
    }
}

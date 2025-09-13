//
//  CreateToDoItem.swift
//  ToDoList
//
//  Created by Arjun Singh on 07/09/25.
//

import UIKit

protocol CreateToDoItemDelegate: AnyObject {
    func didCreateTodoItem(_ item: TodoItem)
}

class CreateToDoItem: UIViewController {
    
    let topicTextField = TDTextField()
    let descriptionTextField = TDTextField()
    
    weak var delegate: CreateToDoItemDelegate?   // <-- delegate
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationItem.title = "Create"
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Save",
            style: .done,
            target: self,
            action: #selector(saveTapped)
        )
        
        configureUI()
    }
    
    @objc func saveTapped() {
        guard let topic = topicTextField.text, !topic.isEmpty,
              let description = descriptionTextField.text, !description.isEmpty else {
            print("Fields cannot be empty")
            let popup=ErrorPopUp(message: "Please enter a valid topic")
            popup.show(in: view)
            return
        }
        
        let item = TodoItem(title: topic, description: description)
        
        // ✅ Notify delegate
        delegate?.didCreateTodoItem(item)
        
        dismiss(animated: true)
    }
    
    private func configureUI() {
        topicTextField.placeholder = "Enter topic"
        descriptionTextField.placeholder = "Enter description"
        
        view.addSubview(topicTextField)
        view.addSubview(descriptionTextField)
        
        topicTextField.translatesAutoresizingMaskIntoConstraints = false
        descriptionTextField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            topicTextField.topAnchor.constraint(equalTo: view.centerYAnchor, constant: 0),
            topicTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            topicTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            topicTextField.heightAnchor.constraint(equalToConstant: 40),
            
            descriptionTextField.topAnchor.constraint(equalTo: topicTextField.bottomAnchor, constant: 16),
            descriptionTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            descriptionTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            descriptionTextField.heightAnchor.constraint(equalToConstant: 150)
        ])
    }
}

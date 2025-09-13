//
//  Item.swift
//  ToDoList
//
//  Created by Arjun Singh on 07/09/25.
//

import UIKit

class Item: UITableViewCell {

    static let reuseID = "ItemCell"
    var topic: String

    init(topic: String) {
        self.topic = topic
        super.init(style: .default, reuseIdentifier: Item.reuseID)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
}

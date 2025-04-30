//
//  ChatMessage.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 2/12/25.
//

import SwiftUI

struct ChatMessage: Identifiable {
    var id: UUID = UUID()
    
    var owner: MessageOwner
    var text: String
    
    init(owner: MessageOwner = .user, _ text: String) {
        self.owner = owner
        self.text = text
    }
}

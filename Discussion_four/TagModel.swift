//
//  TagModel.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//
import SwiftUI
import SwiftData

@Model
class Tag {
    @Attribute(.unique) var id: UUID
    var name: String
    var color: String

    // Relationship 
    @Relationship(inverse: \ListItem.tags) var items: [ListItem]?

    init(id: UUID = UUID(), name: String, color: String) {
        self.id = id
        self.name = name
        self.color = color
    }
}

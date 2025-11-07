//
//  List.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//
import SwiftUI
import SwiftData

//Explain why no observable and identify 
@Model
class ListItem {
    @Attribute(.unique) var id: UUID
    var text: String
    var isComplete: Bool

    //explain
    @Relationship var tags: [Tag]?

    init(id: UUID = UUID() , text: String, isComplete: Bool = false, tags: [Tag]? = nil) {
        self.id = id
        self.text = text
        self.isComplete = isComplete
        self.tags = tags
    }
}

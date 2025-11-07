//
//  ListManager.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//
import SwiftUI
import SwiftData

@Observable
class ListViewModel {
    var newTodo : String = ""
    var filterMode : FilterMode = .all
    var selectedTags: Set<UUID> = []

    enum FilterMode {
        case all
        case completed
        case active
        case byTag
        case uncategorized
    }

    func addTodo(context: ModelContext, tags: [Tag]? = nil) {
        let trimmedText = newTodo.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedText.isEmpty else { return }

        let newItem = ListItem(text: trimmedText, tags: tags)
        context.insert(newItem)
        newTodo = ""
    }

    func setFilter (_ filter: FilterMode) {
        filterMode = filter
        if filter != .byTag {
            selectedTags.removeAll()
        }
    }

    func toggleTagSelection(_ tagId: UUID) {
        if selectedTags.contains(tagId) {
            selectedTags.remove(tagId)
        } else {
            selectedTags.insert(tagId)
        }
    }

    func addSampleData(context: ModelContext) {
        let schoolTag = Tag(name: "School", color: "blue")
        let cs61aTag = Tag(name: "CS61A", color: "purple")
        let personalTag = Tag(name: "Personal", color: "green")
        let urgentTag = Tag(name: "Urgent", color: "red")
        let cubstartTag = Tag(name: "Cubstart", color: "orange")

        context.insert(schoolTag)
        context.insert(cs61aTag)
        context.insert(personalTag)
        context.insert(urgentTag)
        context.insert(cubstartTag)

        let sampleItems = [
            ListItem(text: "Go to Cubstart", tags: [cubstartTag, schoolTag]),
            ListItem(text: "Build a Todo App", isComplete: true, tags: [cubstartTag]),
            ListItem(text: "mini-project 1", tags: [cubstartTag, urgentTag]),
            ListItem(text: "Midterms", tags: [schoolTag, urgentTag]),
            ListItem(text: "CS61A Lab 5", tags: [cs61aTag, schoolTag]),
            ListItem(text: "Grocery Shopping", tags: [personalTag]),
            ListItem(text: "Uncategorized task")
        ]

        for item in sampleItems {
            context.insert(item)
        }
    }

}

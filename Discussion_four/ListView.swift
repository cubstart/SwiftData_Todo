//
//  ListView.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//
import SwiftUI
import SwiftData

struct ListView : View {
    @State private var viewModel = ListViewModel()

    // @Query(filter: #Predicate<ListItem> { !$0.isComplete }) private var activeItems: [ListItem]
    // @Query(filter: #Predicate<ListItem> { $0.isComplete }) private var completedItems: [ListItem]
    
    @Query private var todoItems: [ListItem]

    @Environment(\.modelContext) private var modelContext

    var body : some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    TextField ("New Todo", text: $viewModel.newTodo)
                        .textFieldStyle(RoundedBorderTextFieldStyle())

                    Button (action: { viewModel.addTodo(context: modelContext) }) {
                        Image (systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(viewModel.newTodo.trimmingCharacters(in: .whitespaces)
                        .isEmpty)
                }
                .padding()

                FilterView (viewModel: viewModel)
                    .padding(.horizontal)

                if viewModel.filterMode == .byTag {
                    TagFilterView(
                        selectedTags: $viewModel.selectedTags,
                        onTagToggle: { tagId in
                            viewModel.toggleTagSelection(tagId)
                        }
                    )
                    .padding(.vertical, 8)
                }

                List {
                    ForEach(filteredTodoItems) { list in
                        ListRowView(list: list)
                    }
                    .onDelete(perform: removeTodo)
                }

                StatsFooterView(activeCount: activeCount, completedCount: completedCount)
                    .padding()
            }
            .navigationTitle("Oski's Todo")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Sample Data") {
                        viewModel.addSampleData(context: modelContext)
                    }
                }
            }
        }
    }

    // Could use predicates instead: #Predicate<ListItem> { !$0.isComplete } for active
    private var filteredTodoItems: [ListItem] {
        todoItems.filter { item in
            let passesCompletionFilter: Bool
            switch viewModel.filterMode {
            case .all, .byTag, .uncategorized:
                passesCompletionFilter = true
            case .active:
                // #3: This could be #Predicate { !$0.isComplete }
                passesCompletionFilter = !item.isComplete
            case .completed:
                passesCompletionFilter = item.isComplete
            }

            guard passesCompletionFilter else { return false }

            switch viewModel.filterMode {
            case .uncategorized:
                return item.tags?.isEmpty ?? true
            case .byTag:
                if viewModel.selectedTags.isEmpty {
                    return true
                }
                guard let itemTags = item.tags else { return false }
                return itemTags.contains(where: { tag in
                    viewModel.selectedTags.contains(tag.id)
                })
            default:
                return true
            }
        }
    }

    private var activeCount: Int {
        todoItems.filter { !$0.isComplete }.count
    }

    private var completedCount: Int {
        todoItems.filter { $0.isComplete }.count
    }

    private func removeTodo(at indexSet: IndexSet) {
        for index in indexSet {
            let itemToDelete = filteredTodoItems[index]
            modelContext.delete(itemToDelete)
        }
    }
}

struct FilterView : View {
    var viewModel: ListViewModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {

                FilterButtonView(title: "All", isActive: viewModel.filterMode == .all) {
                    viewModel.setFilter(.all)
                }

                FilterButtonView(title: "Active", isActive: viewModel.filterMode == .active) {
                    viewModel.setFilter(.active)
                }

                FilterButtonView(title: "Completed", isActive: viewModel.filterMode == .completed) {
                    viewModel.setFilter(.completed)
                }

                FilterButtonView(title: "By Tag", isActive: viewModel.filterMode == .byTag) {
                    viewModel.setFilter(.byTag)
                }

                FilterButtonView(title: "Uncategorized", isActive: viewModel.filterMode == .uncategorized) {
                    viewModel.setFilter(.uncategorized)
                }

            }
        }
    }

    struct FilterButtonView : View {
        let title : String
        let isActive : Bool
        let action: () -> Void

        var body : some View {
            Button(action: action) {
                Text(title)
                    .font(.subheadline)
                    .padding(.vertical, 6)
                    .padding(.horizontal, 12)
                    .background(isActive ? Color.blue.opacity(0.2) : Color.clear)
                    .cornerRadius(8)

            }
            .foregroundColor(isActive ? .blue: .primary)
        }
    }
}

#Preview {
    ListView()
}


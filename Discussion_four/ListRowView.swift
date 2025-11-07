//
//  TodoRowView.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//
import SwiftUI
import SwiftData

struct ListRowView: View {
    @Bindable var list: ListItem
    @State private var showingTagPicker = false

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Button(action:  {
                    list.isComplete.toggle()
                }) {
                    Image(systemName: list.isComplete ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(list.isComplete ? .green : .gray)
                }
                .buttonStyle(PlainButtonStyle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(list.text)
                        .strikethrough(list.isComplete)
                        .foregroundStyle(list.isComplete ? .gray : .primary)
                        .animation(.default, value: list.isComplete)

                    if let tags = list.tags, !tags.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 4) {
                                ForEach(tags) { tag in
                                    TagBadgeView(tag: tag)
                                }
                            }
                        }
                    }
                }

                Spacer()

                Button(action: {
                    showingTagPicker = true
                }) {
                    Image(systemName: "tag")
                        .foregroundColor(.blue)
                        .font(.caption)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .contentShape(Rectangle())
        .sheet(isPresented: $showingTagPicker) {
            TagPickerView(item: list)
        }
    }
}

#Preview {
    ListRowView(list: ListItem(text: "Sample Todo"))
}

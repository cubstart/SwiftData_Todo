//
//  TagManagementView.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//
import SwiftUI
import SwiftData

struct TagPickerView: View {
    @Environment(\.dismiss) var dismiss
    @Query private var allTags: [Tag]
    @Bindable var item: ListItem
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        NavigationStack {
            List {
                ForEach(allTags) { tag in
                    TagPickerRow(
                        tag: tag,
                        isSelected: item.tags?.contains(where: { $0.id == tag.id }) ?? false,
                        onToggle: {
                            toggleTag(tag)
                        }
                    )
                }
            }
            .navigationTitle("Select Tags")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func toggleTag(_ tag: Tag) {
        if let tags = item.tags, tags.contains(where: { $0.id == tag.id }) {
            item.tags?.removeAll(where: { $0.id == tag.id })
        } else {
            if item.tags == nil {
                item.tags = []
            }
            item.tags?.append(tag)
        }
    }
}

struct TagPickerRow: View {
    let tag: Tag
    let isSelected: Bool
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack {
                Circle()
                    .fill(colorForTag(tag.color))
                    .frame(width: 12, height: 12)

                Text(tag.name)
                    .foregroundColor(.primary)

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundColor(.blue)
                }
            }
        }
    }
}

struct TagFilterView: View {
    @Query private var allTags: [Tag]
    @Binding var selectedTags: Set<UUID>
    let onTagToggle: (UUID) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(allTags) { tag in
                    TagChipView(
                        tag: tag,
                        isSelected: selectedTags.contains(tag.id),
                        onTap: { onTagToggle(tag.id) }
                    )
                }
            }
            .padding(.horizontal)
        }
    }
}

struct TagChipView: View {
    let tag: Tag
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 4) {
                Circle()
                    .fill(colorForTag(tag.color))
                    .frame(width: 8, height: 8)

                Text(tag.name)
                    .font(.caption)
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                isSelected ? colorForTag(tag.color).opacity(0.2) : Color.gray.opacity(0.1)
            )
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(colorForTag(tag.color), lineWidth: isSelected ? 1.5 : 0)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct TagBadgeView: View {
    let tag: Tag

    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(colorForTag(tag.color))
                .frame(width: 6, height: 6)

            Text(tag.name)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(colorForTag(tag.color).opacity(0.15))
        .cornerRadius(8)
    }
}

func colorForTag(_ colorName: String) -> Color {
    switch colorName.lowercased() {
    case "blue":
        return .blue
    case "purple":
        return .purple
    case "green":
        return .green
    case "red":
        return .red
    case "orange":
        return .orange
    case "yellow":
        return .yellow
    case "pink":
        return .pink
    case "indigo":
        return .indigo
    case "teal":
        return .teal
    case "cyan":
        return .cyan
    case "mint":
        return .mint
    case "brown":
        return .brown
    case "gray":
        return .gray
    default:
        return .blue
    }
}

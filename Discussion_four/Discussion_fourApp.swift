//
//  Discussion_fourApp.swift
//  Discussion_four
//
//  Created by Dylan Chhum on 2/27/25.
//

import SwiftUI
import SwiftData

@main
struct Discussion_fourApp: App {
    var body: some Scene {
        WindowGroup {
            ListView()
        }
        .modelContainer(for: [ListItem.self, Tag.self])
    }
}

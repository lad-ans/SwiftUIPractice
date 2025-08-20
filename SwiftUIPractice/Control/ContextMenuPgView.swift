//
//  ContextMenu.swift
//  SwiftUIPractice
//
//  Created by ladans on 04/07/25.
//

import SwiftUI

struct ContextMenuPgView: View {
    @State private var pickerTag: Int = 0
    
    var body: some View {
        Label(
            "This is a context menu",
            systemImage: "person",
        )
        .font(.title3)
        .foregroundStyle(.blue)
        .contextMenu {
            Button(action: addCaption) {
                Label("Add caption", systemImage:"text.below.photo")
            }
            Button(action: removeBackg) {
                Label(
                    "Remove background",
                    systemImage: "circle.rectangle.filled.pattern.diagonalline",
                )
            }
            Button(action: adjust) {
                Label(
                    "Adjust",
                    systemImage: "slider.vertical.3",
                )
            }
        
            Divider()
                .frame(height: 4)
                .background(Color.gray)

            Button(action: copyItem) {
                Label("Copy", systemImage:"doc.on.doc")
            }
            Button(action: shareItem) {
                Label("Share", systemImage:"square.and.arrow.up")
            }
            
            Menu {
                Picker(
                    selection: $pickerTag,
                    label: Text("Select"),
                ) {
                    Label(
                        "Option 1",
                        systemImage:"doc.on.doc",
                    ).tag(0)
                    Label(
                        "Option 2",
                        systemImage:"square.and.arrow.up",
                    ).tag(1)
                    Label(
                        "Option 3",
                        systemImage: "trash",
                    ).tag(2)
                }
            } label: {
                Label("Edit more", systemImage: "pencil")
            }
            Button(action: {deleteItem()}) {
                Label("Delete", systemImage:"trash")
            }
        }
    }
}

#Preview {
    ContextMenuPgView()
}

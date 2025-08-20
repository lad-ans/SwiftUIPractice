//
//  Menus.swift
//  SwiftUIPractice
//
//  Created by ladans on 04/07/25.
//

import SwiftUI

struct MenuPgView: View {
    
    @State private var pickerTag: Int = 0
    
    var body: some View {
        ZStack {
            Color.clear
            
            VStack(spacing: 30) {
                Menu {
                    Button(action: {}) {
                        Label("Copy", systemImage:"doc.on.doc")
                    }
                    Button(action: {}) {
                        Label("Share", systemImage:"square.and.arrow.up")
                    }
                    Button(role: .destructive, action: {}) {
                        Label("Delete", systemImage:"trash")
                    }
                } label: {
                    Label("Simple menu", systemImage: "person.crop.circle")
                }
                
                // Menu with options
                Menu("Complex menu") {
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
                    Button(action: deleteItem) {
                        Label("Delete", systemImage:"trash")
                    }
                }
            }
        }
        .ignoresSafeArea()
    }
}

func copyItem() { /*Some action here*/ }
func shareItem() { /*Some action here*/ }
func deleteItem() { /*Some action here*/ }
func addCaption() { /*Some action here*/ }
func removeBackg() { /*Some action here*/ }
func adjust() {
    print("Adjusted")
}

#Preview {
    MenuPgView()
}

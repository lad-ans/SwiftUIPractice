//
//  Sheets.swift
//  SwiftUIPractice
//
//  Created by ladans on 05/07/25.
//

import SwiftUI

struct SheetPgView: View {
    @State private var showingSheet: Bool = false
    @State private var sheetData: SheetData?
    
    func toggleSheet() {
        showingSheet.toggle()
    }
    
    var body: some View {
        VStack(spacing: 30) {
            Button("Simple sheet", action: toggleSheet)
            .buttonStyle(.borderless)
            .sheet(isPresented: $showingSheet) {
                Button("Dismiss the sheet", action: toggleSheet)
            }
            
            //with data
            Button("Data sheet", action: {
                sheetData = SheetData()
            })
            .buttonStyle(.borderless)
            .sheet(item: $sheetData) { data in
                SheetView(sheetData: data)
                .padding(.horizontal, 40)
            }
        }
        
    }
}

struct SheetView: View {
    let sheetData: SheetData
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 20) {
            Text("See your data bellow: ")
            
            HStack(spacing: 20) {
                Text("\(sheetData.id): ")
                    .fontWeight(.bold)
                
                Text("\(sheetData.title)")
            }
            
            
            Button(
                "Dismiss the sheet",
                action: { dismiss() }
            )
        }
    }
}

struct SheetData: Identifiable {
    var id: UUID = UUID()
    var title: String
    
    init() {
        self.id = UUID()
        self.title = "This is a simple data title"
    }
}

#Preview {
    SheetPgView()
}

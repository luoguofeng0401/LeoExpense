//
//  AddView.swift
//  LeoExpense
//
//  Created by Guofeng Luo on 2026-04-23.
//

import SwiftUI

struct AddView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var name = "Leo"
    @State private var type = "Other"
    @State private var amount = 0
    
    var expenses: Expenses

    let types = ["Flights", "Accommodation", "Activities", "Food", "Transportation", "Other"]

    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)

                Picker("Type", selection: $type) {
                    ForEach(types, id: \.self) {
                        Text($0)
                    }
                }

                TextField("Amount", value: $amount, format: .currency(code: "TWD").precision(.fractionLength(0)))
                    .keyboardType(.numberPad)
            }
            .navigationTitle("Add new expense")
            .toolbar {
                Button("Save") {
                    let item = ExpenseItem(name: name, type: type, amount: amount)
                    expenses.items.append(item)
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    AddView(expenses: Expenses())
}

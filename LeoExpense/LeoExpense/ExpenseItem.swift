//
//  ExpenseItem.swift
//  LeoExpense
//
//  Created by Guofeng Luo on 2026-04-23.
//

import Foundation

struct ExpenseItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Int
}

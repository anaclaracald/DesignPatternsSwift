//
//  WaiterDelegate.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

protocol WaiterDelegate {
	func takeOrder(food: String) -> Void
	func bringBill(amount: Double) -> Void
}

//
//  Waiter.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

class Waiter: WaiterDelegate {
	func takeOrder(food: String) {
		print("Take notes of the order: \(food)")
	}
	
	func bringBill(amount: Double) {
		print("Bring bill for \(amount)")
	}
}

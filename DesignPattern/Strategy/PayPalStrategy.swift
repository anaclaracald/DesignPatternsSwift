//
//  PayPalStrategy.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 04/11/25.
//

import Foundation

class PayPalStrategy: PaymentStrategy {
	init(email: String) {
		self.email = email
	}
	
	private var email: String
	
	func processPayment(amount: Double) {
		print("Process payment payPal")
	}
	
}

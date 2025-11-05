//
//  CreditCardStrategy.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 04/11/25.
//

import Foundation

class CreditCardStrategy: PaymentStrategy {
	init(cardNumber: String) {
		self.cardNumber = cardNumber
	}
	
	private var cardNumber: String
	
	func processPayment(amount: Double) {
		// Logic of credit card payment
		print("Process payment credit card strategy")
	}
	
}

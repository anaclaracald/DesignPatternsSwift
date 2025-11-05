//
//  Main.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import SwiftUI

struct MainStrategy: View {
	
	// create payment context instance
	@State private var paymentContext = PaymentContext(strategy: CreditCardStrategy(cardNumber: "9999-9999-6666-1111"))
	
	var body: some View {
		
		VStack{
			Text("Hello, Design Pattern!")
			
			// Process payment
			Button("Pay") {
				paymentContext.executePayment(amount: 100.00);
			}
			
			// Change strategy at runtime
			Button("Change strategy"){
				paymentContext.setStrategy(PayPalStrategy(email: "user@example.com"));
				paymentContext.executePayment(amount: 75.50);
			}
		}
    }
}

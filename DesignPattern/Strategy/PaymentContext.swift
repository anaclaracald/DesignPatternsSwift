//
//  PaymentContext.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 04/11/25.
//

import Foundation

struct PaymentContext {
    init(strategy: PaymentStrategy) {
        self.strategy = strategy
    }
    
    private(set) var strategy: PaymentStrategy
    
    mutating func setStrategy(_ newStrategy: PaymentStrategy) {
        self.strategy = newStrategy
    }
    
    func executePayment(amount: Double) {
        strategy.processPayment(amount: amount)
    }
}

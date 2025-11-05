//
//  Strategy.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 04/11/25.
//

import Foundation

protocol PaymentStrategy{
	func processPayment(amount: Double)
}

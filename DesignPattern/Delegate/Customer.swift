//
//  Customer.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

class Customer: CustomerProtocol {
	var delegate: WaiterDelegate?
	
	func orderFood() {
		delegate?.takeOrder(food: "Pizza")
	}
	
	func askForBill() {
		delegate?.bringBill(amount: 35.00)
	}
}


func main() {
	let customer = Customer()
	let waiter = Waiter()
	
	customer.delegate = waiter
	
	customer.orderFood()
	customer.askForBill()
}

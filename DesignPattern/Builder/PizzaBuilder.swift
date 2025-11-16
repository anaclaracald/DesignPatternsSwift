//
//  PizzaBuilder.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 16/11/25.
//

class Pizza {
	var dough = ""
	var sauce = ""
	var topping = ""
}

class PizzaBuilder {
	private var pizza = Pizza()
	
	func setDough(_ dough: String) -> PizzaBuilder {
		pizza.dough = dough
		return self
	}
	
	func setSauce(_ sauce: String) -> PizzaBuilder {
		pizza.sauce = sauce
		return self
	}
	
	func setTopping(_ topping: String) -> PizzaBuilder {
		pizza.topping = topping
		return self
	}
	
	func build() -> Pizza {
		return pizza
	}
}

let pizza = PizzaBuilder()
	.setDough("Fina")
	.setSauce("Tomate")
	.setTopping("Mussarela")
	.build()

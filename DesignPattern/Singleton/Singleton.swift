//
//  Singleton.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 04/11/25.
//

import Foundation

final class Singleton {
	var name: String = ""
	var profession: String = ""
	
	static let shared = Singleton()
	
	private init() {}
	
	func showUserDetails() -> String {
		return "User Name: \(name) \nUser Profession: \(profession)"
	}
}

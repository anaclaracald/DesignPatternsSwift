//
//  File.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import Foundation

class File: FileProtocol {
	var name: String
	var size: Int
	
	init(name: String, size: Int) {
		self.name = name
		self.size = size
	}
	
	func getName() -> String {
		return name
	}
	
	func getSize() -> Int {
		return size
	}
}

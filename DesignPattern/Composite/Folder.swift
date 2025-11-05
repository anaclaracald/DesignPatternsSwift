//
//  Folder.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import Foundation

class Folder: FileProtocol {
	var name: String
	var size: Int
	private var children: [FileProtocol] = []
	
	init(name: String) {
		self.name = name
		self.size = 0
	}
	
	func getName() -> String {
		return name
	}
	
	func getSize() -> Int {
		// Sum sizes of children plus this folder's own size if applicable
		let childrenSize = children.reduce(0) { $0 + $1.getSize() }
		return size + childrenSize
	}
	
	func add(file: FileProtocol) {
		children.append(file)
	}
	
	func remove(file: FileProtocol) {
		children.removeAll { $0.getName() == file.getName() }
	}
}

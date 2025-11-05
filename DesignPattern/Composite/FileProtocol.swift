//
//  CompositeProtocol.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import Foundation

protocol FileProtocol {
	var name: String { get }
	var size: Int { get }
	
	func getName() -> String
	func getSize() -> Int
}

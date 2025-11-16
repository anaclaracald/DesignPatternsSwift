//
//  CommandProtocol.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

protocol CommandProtocol{
	func execute() -> Void
	func undo() -> Void
}

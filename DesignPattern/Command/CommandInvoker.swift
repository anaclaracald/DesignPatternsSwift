//
//  CommandInvoker.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

class CommandInvoker {
	func execute(command: CommandProtocol){
		command.execute()
	}
}

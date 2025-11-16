//
//  CopyCommand.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

class CopyCommand: CommandProtocol {
	private var editor: Editor
	private var text: String = ""
	
	init(editor: Editor) {
		self.editor = editor
	}
	
	func execute() {
		editor.copy(selection: "")
	}
	
	func undo() {
		editor.undo()
	}
}

//
//  PasteCommand.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

class PasteCommand: CommandProtocol {
	private var editor: Editor
	private var text: String
	
	init(editor: Editor) {
		self.editor = editor
		self.text = ""
	}
	
	func execute() {
		editor.paste()
	}
	
	func undo() {
		editor.undo()
	}
}

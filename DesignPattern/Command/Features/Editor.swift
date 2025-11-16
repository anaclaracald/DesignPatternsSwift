//
//  Editor.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

class Editor {
	private var text = ""
	private var clipboard = ""
	private var lastBackup = ""

	func copy(selection: String) {
		clipboard = selection
		print("Copied: " + clipboard)
	}

	func cut(selection: String) {
		lastBackup = text
		clipboard = selection
//		text = text.replace(selection, "")
		print("Cut: " + clipboard)
	}

	func paste() {
		lastBackup = text
		text += clipboard
		print("Pasted: " + clipboard)
	}

	func undo() {
		text = lastBackup
		print("Undo: Reverted to previous state.")
	}

	func getText() -> String {
		return text
	}
}

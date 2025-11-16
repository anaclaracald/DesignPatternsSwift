//
//  MainCommand.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 11/11/25.
//

import SwiftUI

struct MainCommand: View {
	let editor = Editor()
	lazy var copy = CopyCommand(editor: editor)
	lazy var cut = CutCommand(editor: editor)
	lazy var paste = PasteCommand(editor: editor)
	
	let invoker = CommandInvoker()
	
    var body: some View {
        Text("Hello, world")
    }
	
	mutating func copyText() {
		invoker.execute(command: copy)
	}
	
	mutating func cutText() {
		invoker.execute(command: cut)
	}
	
	mutating func pasteText() {
		invoker.execute(command: paste)
	}
}

#Preview {
    MainCommand()
}

//
//  PrinterAdapter.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 16/11/25.
//

class OldPrinter {
	func printText(_ text: String) {
		print("Imprimindo no modelo antigo: \(text)")
	}
}

protocol ModernPrinter {
	func printDocument(_ text: String)
}

// Adapter
class PrinterAdapter: ModernPrinter {
	private let oldPrinter: OldPrinter
	
	init(oldPrinter: OldPrinter) {
		self.oldPrinter = oldPrinter
	}
	
	func printDocument(_ text: String) {
		oldPrinter.printText(text)
	}
}

let oldPrinter = OldPrinter()
let modernPrinter: ModernPrinter = PrinterAdapter(oldPrinter: oldPrinter)

//modernPrinter.printDocument("Hello!")

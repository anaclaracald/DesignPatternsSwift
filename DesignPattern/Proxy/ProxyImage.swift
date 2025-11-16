//
//  ProxyImage.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 16/11/25.
//

protocol Image {
	func display()
}

class RealImage: Image {
	private let filename: String
	
	init(filename: String) {
		self.filename = filename
		loadFromDisk()
	}
	
	private func loadFromDisk() {
		print("Carregando \(filename) do disco...")
	}
	
	func display() {
		print("Exibindo \(filename)")
	}
}

class ProxyImage: Image {
	private var realImage: RealImage?
	private let filename: String
	
	init(filename: String) {
		self.filename = filename
	}
	
	func display() {
		if realImage == nil {
			realImage = RealImage(filename: filename)
		}
		realImage?.display()
	}
}

let image = ProxyImage(filename: "foto.png")
//image.display() // carrega e mostra
//image.display() // agora só mostra (sem carregar)

//
//  Projetor.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import Foundation

class Projetor {
	func on() { print("Projector ON") }
	func off() { print("Projector OFF") }
	func setInput(input: String ) { print("Input set to " + input) }
}

class Screen {
	func lower() { print("Screen lowered") }
	func raise() { print("Screen raised") }
}

class SoundSystem {
	func on() { print("Sound system ON") }
	func setVolume(level: Int ) { print("Volume set to \(level)") }
}

class Lights {
	func dim(percent: Int) { print("Lights dimmed to \(percent)%") }
	func on() { print("Lights ON")}
}

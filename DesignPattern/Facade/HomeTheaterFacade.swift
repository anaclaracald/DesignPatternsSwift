//
//  HomeTheaterFacade.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import Foundation

class HomeTheaterFacade {
	private let projetor: Projetor
	private let screen: Screen
	private let soundSystem: SoundSystem
	private let lights: Lights
	
	init(projetor: Projetor, screen: Screen, soundSystem: SoundSystem, lights: Lights) {
		self.projetor = projetor
		self.screen = screen
		self.soundSystem = soundSystem
		self.lights = lights
	}
	
	func watchMovie() {
		lights.on()
		screen.raise()
		soundSystem.on()
		projetor.on()
	}
	
	func finishMovie() {
		projetor.off()
		soundSystem.on()
		screen.lower()
		lights.on()
	}
}

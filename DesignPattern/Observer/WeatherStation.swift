//
//  WeatherStation.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 16/11/25.
//

protocol Observer {
	func update(temperature: Int)
}

protocol Subject {
	func addObserver(_ observer: Observer)
//	func removeObserver(_ observer: Observer)
	func notifyObservers()
}

class WeatherStation: Subject {
	private var observers = [Observer]()
	private var temperature = 0
	
	func setTemperature(_ temp: Int) {
		temperature = temp
		notifyObservers()
	}
	
	func addObserver(_ observer: Observer) {
		observers.append(observer)
	}
	
//	func removeObserver(_ observer: Observer) {
//		observers.removeAll { $0 === observer as AnyObject }
//	}
//	
	func notifyObservers() {
		observers.forEach { $0.update(temperature: temperature) }
	}
}

class Display: Observer {
	func update(temperature: Int) {
		print("Temperatura atual: \(temperature)°C")
	}
}

let station = WeatherStation()
let display = Display()

//station.addObserver(display)
//station.setTemperature(25)
//station.setTemperature(30)

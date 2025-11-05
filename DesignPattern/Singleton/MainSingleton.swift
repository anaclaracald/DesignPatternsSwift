//
//  MainSingleton.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import SwiftUI

struct MainSingleton: View {
	let user = Singleton.shared
	
    var body: some View {
		VStack {
			Text(setup())
		}
    }
	
	func setup() -> String{
		let user = Singleton.shared
		user.name = "Ana"
		user.profession = "Desenvolvedora"
		return user.showUserDetails()
	}
}

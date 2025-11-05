//
//  MainFacade.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import SwiftUI

struct MainFacade: View {
	
	let homeTheather = HomeTheaterFacade(projetor: Projetor(), screen: Screen(), soundSystem: SoundSystem(), lights: Lights())
	
    var body: some View {
		VStack{
			Button("Watch a movie") {
				homeTheather.watchMovie()
				print("Watch a movie")
			}
			
			Button("Finish movie"){
				homeTheather.finishMovie()
				print("Finish movie")
			}
		}
    }
}

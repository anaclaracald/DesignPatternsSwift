//
//  MainComporiste.swift
//  DesignPattern
//
//  Created by Ana Clara Ferreira Caldeira on 05/11/25.
//

import SwiftUI

struct MainComposite: View {
	
	let resume = File(name: "Resume.pdf", size: 200)
	let notes = File(name: "Notes.txt", size: 100)
	let documents = Folder(name: "documents")
	
	let rock = File(name: "rock.mp3", size: 4000)
	let classic = File(name: "classic.mp3", size: 3000)
	let albums = Folder(name: "Albums")
	let music = Folder(name: "Music")
	let root = Folder(name: "Root")
			
    var body: some View {
		VStack {
			Text("Total Size: \(root.getSize())KB")
		}
		.onAppear {
			setup()
		}
    }
	
	private func setup() {
		documents.add(file: resume)
		documents.add(file: notes)
		albums.add(file: classic)
		music.add(file: rock)
		music.add(file: albums)
		root.add(file: documents)
		root.add(file: music)
	}
}

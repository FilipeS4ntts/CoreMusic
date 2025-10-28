//
//  AddMusicView.swift
//  MusicaCoreApp
//
//  Created by COTEMIG on 28/10/25.
//

import SwiftUI

struct AddMusicView: View {
    // Estas variáveis @State guardam o que o usuário digita
    // Elas são "o estado" temporário desta view.
    @State private var title: String = ""
    @State private var artist: String = ""

    var body: some View {
        // NavigationStack permite ter uma barra de título
        NavigationStack {
            // 'Form' organiza os campos de texto de forma limpa
            Form {
                // Seção para os detalhes da música
                Section(header: Text("Detalhes da Música")) {
                    TextField("Nome da Música", text: $title)
                    TextField("Nome do Artista", text: $artist)
                }
                
                // Seção para o botão de salvar
                Section {
                    Button("Salvar") {
                        // Ação de salvar (ainda faremos)
                        print("Salvando música: \(title) - \(artist)")
                        // TODO: Adicionar lógica do CoreData aqui
                    }
                }
            }
            .navigationTitle("Adicionar Música") // Título na barra superior
        }
    }
}

struct AddMusicView_Previews: PreviewProvider {
    static var previews: some View {
        AddMusicView()
    }
}

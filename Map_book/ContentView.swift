//
//  ContentView.swift
//  Map_book
//
//  Created by 清水大喜 on 2026/04/05.
//

import SwiftUI

struct ContentView: View {
    @State var inputText:String = ""
    @State var displaySearchKey:String = "東京駅"
    
    var body: some View {
        //垂直にレイアウト
        VStack {
            TextField("キーワード",text: $inputText,prompt:
                        Text("キーワードを入力してください"))
            
            .onSubmit {
                displaySearchKey = inputText
            }
            .padding()
            
            MapView(searchKey: displaySearchKey)
        }
    }
}

#Preview {
    ContentView()
}

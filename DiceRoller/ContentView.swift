//
//  ContentView.swift
//  DiceRoller
//
//  Created by USER922-39 on 15/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberDot1 = 1
    @State private var numberDot2 = 1
    @State private var numberDot3 = 1
    
    var body: some View {
        VStack{
            Text("ทอยเต๋า")
                .padding()
                .font(.largeTitle)
                .bold()
        HStack{
            VStack{
                Image(systemName: "die.face.\(numberDot1)")
                    .font(.system(size: 100))
                
                Button(action:{
                    numberDot1 = Int.random(in: 1...6)
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.borderless)
            }
            VStack{
                Image(systemName: "die.face.\(numberDot2)")
                    .font(.system(size: 100))
                
                Button(action:{
                    numberDot2 = Int.random(in: 1...6)
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.borderless)
            }
            VStack{
                Image(systemName: "die.face.\(numberDot3)")
                    .font(.system(size: 100))
                
                Button(action:{
                    numberDot3 = Int.random(in: 1...6)
                },label:{
                    Text("Roll")
                })
                .buttonStyle(.borderless)
            }
            }
            Text("\(numberDot1 + numberDot2 + numberDot3)")
                .font(.system(size: 70))
            Button(action:{
                numberDot1 = 1
                numberDot2 = 1
                numberDot3 = 1
            },label:{
                Text("Reset")
                    .underline()
            })
        }
    }
}

#Preview {
    ContentView()
}

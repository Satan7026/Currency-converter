//
//  ContentView.swift
//  LOTR Converter
//
//  Created by Nial Dawn Uchiha on 16/09/25.
//

import SwiftUI

struct ContentView: View {
    @State var showExchnageInfo = false
    @State var leftAmount = ""
    @State var rightAmount=""
    var body: some View {
        ZStack{
            // Background image
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            VStack{
                //Prancing pony image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height:200)
                //Currency exchange text
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                //Conversion Section
                HStack{
                    // Left conversion section
                    VStack{
                        //currency
                        HStack{
                            //Currency image
                            Image(.silverpiece)
                                .resizable()
                                .scaledToFit()
                                .frame(height:33)
                            //Currency text
                            Text("Silver piece")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -6)
                        //text field
                      TextField("Amount", text: $leftAmount)
                            .textFieldStyle(.roundedBorder)
                    }
                    //Equal sign
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    //Right sign
                    VStack{
                        //currency
                        HStack{
                            //Currency text
                            Text("Gold Piece")
                                .font(.headline)
                                .foregroundStyle(.yellow)
                            
                            //Currency image
                            
                            Image(.goldpiece)
                                .resizable()
                                .scaledToFit()
                                .frame(height:33)
                        }
                        .padding(.bottom, -6)
                        //text field
                        TextField("Amount", text: $leftAmount)
                              .textFieldStyle(.roundedBorder)
                              .multilineTextAlignment(.trailing)
                    }
                }
                .padding()
                .background(.black.opacity(0.6))
                .clipShape(.capsule)
                Spacer()
                
                //Info button
                HStack {
                    Spacer()
                    
                    Button{
                        showExchnageInfo.toggle()
                        
                        
                    } label: {
                        Image(systemName:"info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }
            
                }
       //    .border(.blue)
        }
    }
}

#Preview {
    ContentView()
}

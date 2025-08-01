//
//  ContentView.swift
//  WeatherApi
//
//  Created by luis ramos on 21/07/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewmodel = WeatherViewModel()
    
    var body: some View {
        NavigationView {
            ZStack{
                Image("nubes")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea(.all)
                    .opacity(0.2)
                
                VStack {
                    VStack(spacing: 20) {
                        TextField("ingrese una ciudad",text: $viewmodel.city)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding()
                    }
                    Button("Buscar Clima"){
                        viewmodel.fetchWeather()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    if let error = viewmodel.errorMessage{
                        Text(error)
                            .foregroundColor(.red)
                    }
                    
                    if !viewmodel.temperature.isEmpty{
                        VStack(spacing: 20) {
                            Text("\(viewmodel.city), \(viewmodel.country)")
                                .font(.title)
                            Text(viewmodel.temperature)
                                .font(.system(size: 50))
                                .bold()
                            Text(viewmodel.description)
                                .italic()
                        }
                    }
                }
                .padding(80)
                
            }
            .navigationTitle("WeatherApp")
        }
    }
}
#Preview {
    ContentView()
}

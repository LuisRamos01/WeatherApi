//
//  WeatherViewModel.swift
//  WeatherApi
//
//  Created by luis ramos on 21/07/2025.
//

import Foundation

class WeatherViewModel: ObservableObject {
    @Published var city: String = ""
    @Published var temperature: String = ""
    @Published var description: String = ""
    @Published var country : String = ""
    @Published var errorMessage: String?
    
    private let weatherService = WeatherService()
    
    func fetchWeather() {
        
        guard !city.isEmpty else {
            errorMessage = "Ingrese una ciudad valida"
            return
        }
        
        weatherService.fetchWeather(for: city) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let data):
                self.temperature = "\(Int(data.main.temp))°C"
                self.description = data.weather[0].description
                self.country = data.sys.country
            case .failure(let error):
                self.errorMessage = "Error:\(error.localizedDescription)"
                self.temperature = ""
                self.description = ""
                self.country = ""
            }
        }
    }
}

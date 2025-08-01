//
//  WeatherService.swift
//  WeatherApi
//
//  Created by luis ramos on 21/07/2025.
//

import Foundation


class WeatherService {
    private let apiKey = "f26534fd557288f506a7a044189b0045"
    
    func fetchWeather( for city: String, completion : @escaping (Result<WeatherResponse, Error>) -> Void) {
        
        
        let cityQuery = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        
        
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(cityQuery)&units=metric&lang=es&appid=\(apiKey)"
        
    guard let url = URL(string: urlString) else {
        return completion(.failure(NSError(domain: "URL INVALIDA", code: 0 )))
        }
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            
            if let  error = error {
                return completion(.failure(error))
            }
       guard let data  = data else {
                return completion(.failure(NSError(domain: "NO DATA", code: 0 )))
            }
            do {
                let decoded = try JSONDecoder().decode(WeatherResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(decoded))
                }
            } catch {
                completion(.failure(error))
            }
        }.resume()
        
    }
}

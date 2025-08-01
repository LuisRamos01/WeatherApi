//
//  weatherApiModel.swift
//  WeatherApi
//
//  Created by luis ramos on 21/07/2025.
//

import Foundation

struct WeatherResponse: Decodable {
    let name: String
    let main: MainWeather
    let weather: [WeatherInfo]
    let sys: SysInfo
}
struct MainWeather: Decodable {
    let temp: Double
}
struct WeatherInfo: Decodable {
    let description: String
}
struct SysInfo: Decodable {
    let country: String
}

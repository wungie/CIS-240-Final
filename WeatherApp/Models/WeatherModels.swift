import Foundation

struct ForecastResponse: Codable {
    let list: [ForecastItem]
    let city: CityInfo
}

struct ForecastItem: Codable, Identifiable {
    
    let id = UUID()
    
    let dt_txt: String
    let main: Main      // Stores temp / humidity
    let weather: [Weather]      // Stores weather desc + icon code
    
    enum CodingKeys: String, CodingKey {
        case dt_txt
        case main
        case weather
    }
}

struct Main: Codable {
    let temp: Double
    let humidity: Int
}

struct Weather: Codable {
    let description: String
    let icon: String
}

struct CityInfo: Codable {
    let name: String
}

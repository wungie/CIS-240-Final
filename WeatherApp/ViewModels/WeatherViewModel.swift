import Foundation
import SwiftUI
import Combine

class WeatherViewModel: ObservableObject {
    
    @Published var forecasts: [ForecastItem] = []
    
    @Published var cityName: String = ""
    
    @Published var errorMessage: String?
    
    @AppStorage("apiKey") private var apiKey: String = ""
    //Will store locally with user defaults
    
    func fetchWeather(for city: City) {
        
        guard !apiKey.isEmpty else {
            errorMessage = "Enter API key in Settings."
            return
        }
        
        let urlString =
        "https://api.openweathermap.org/data/2.5/forecast?id=\(city.cityID)&appid=\(apiKey)&units=imperial"
        
        print(urlString)
        
        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
                
                return
            }
            
            guard let data = data else {
                
                DispatchQueue.main.async {
                    self.errorMessage = "No data received"
                }
                
                return
            }
            
            // Debug JSON
            print(String(data: data, encoding: .utf8) ?? "Unreadable")
            
            do {
                
                let decoded =
                try JSONDecoder().decode(
                    ForecastResponse.self,
                    from: data
                )
                
                DispatchQueue.main.async {
                    
                    self.forecasts = decoded.list
                    self.cityName = decoded.city.name
                    self.errorMessage = nil
                }
                
            } catch {
                
                print("DECODE ERROR:", error)
                
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
            }
        }.resume()
    }
}


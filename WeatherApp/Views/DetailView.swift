import SwiftUI

struct DetailView: View {
    
    let forecast: ForecastItem          // shows date/time, temp, weather desc, humidity, icon
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            Text(forecast.dt_txt)
                .font(.title2)
            
            Text(
                "\(forecast.main.temp, specifier: "%.1f")°F"
            )
            .font(.largeTitle)
            
            Text(
                forecast.weather.first?.description.capitalized ?? ""
            )
            
            Text(
                "Humidity: \(forecast.main.humidity)%"
            )
            
            if let icon = forecast.weather.first?.icon {
                
                AsyncImage(     // Weather icon
                    url: URL(
                        string:
                        "https://openweathermap.org/img/wn/\(icon)@2x.png"
                    )
                )
            }
        }
        .padding()
    }
}


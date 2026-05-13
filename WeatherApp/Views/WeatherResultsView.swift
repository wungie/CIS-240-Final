import SwiftUI

struct WeatherResultsView: View {
    
    @ObservedObject var viewModel: WeatherViewModel
    
    var body: some View {
        
        VStack {
            
            if let error = viewModel.errorMessage {
                
                Text(error)
                    .foregroundColor(.red)
                    .padding()
                
            } else if viewModel.forecasts.isEmpty {
                
                ProgressView()
                
            } else {
                
                List(viewModel.forecasts) { forecast in         // loops through the forecast array
                    
                    NavigationLink(
                        destination:
                            DetailView(
                                forecast: forecast
                            )
                    ) {
                        
                        VStack(alignment: .leading) {
                            
                            Text(forecast.dt_txt)
                                .font(.headline)
                            
                            Text(
                                "\(forecast.main.temp, specifier: "%.1f")°F"
                            )
                            
                            Text(
                                forecast.weather.first?.description ?? ""
                            )
                            .foregroundColor(.gray)
                        }
                    }
                }
            }
        }
        .navigationTitle(viewModel.cityName)
    }
}


import SwiftUI

struct BrowseView: View {
    
    @StateObject var viewModel = WeatherViewModel()     // persistant view model instance
    
    @State private var selectedCity: City = .newYork
    
    @State private var showWeather = false      // show results view
    
    var body: some View {
        
        NavigationStack {
            
            VStack(spacing: 25) {
                
                Text("Select a City")
                    .font(.title2)
                
                Picker(
                    "City",
                    selection: $selectedCity
                ) {
                    
                    ForEach(City.allCases) { city in
                        
                        Text(city.rawValue)
                            .tag(city)
                    }
                }
                .pickerStyle(.menu)
                
                Button("Get Weather") {
                    
                    viewModel.fetchWeather(
                        for: selectedCity
                    )
                    
                    showWeather = true
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink(
                    destination:
                        WeatherResultsView(
                            viewModel: viewModel
                        ),
                    isActive: $showWeather
                ) {
                    EmptyView()
                }
            }
            .padding()
            .navigationTitle("Forecasts")
        }
    }
}

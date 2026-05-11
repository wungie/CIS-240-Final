import SwiftUI

struct SettingsView: View {
    
    @AppStorage("apiKey")
    private var apiKey: String = ""
    
    var body: some View {
        
        Form {
            
            Section(
                header:
                    Text("OpenWeather API Key")
            ) {
                
                TextField(
                    "Enter API Key",
                    text: $apiKey
                )
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
            }
            
            Section {
                
                Text(
                    "Get a free API key from openweathermap.org"
                )
                .font(.footnote)
                .foregroundColor(.gray)
            }
        }
        .navigationTitle("Settings")
    }
}


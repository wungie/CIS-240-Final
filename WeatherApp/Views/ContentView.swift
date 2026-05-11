import SwiftUI

struct ContentView: View {
    
    var body: some View {
        
        TabView {
            
            BrowseView()
                .tabItem {
                    Label(
                        "Browse",
                        systemImage: "cloud.sun"
                    )
                }
            
            DeveloperView()
                .tabItem {
                    Label(
                        "Developer",
                        systemImage: "person"
                    )
                }
            
            APIInfoView()
                .tabItem {
                    Label(
                        "API Info",
                        systemImage: "info.circle"
                    )
                }
            
            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label(
                    "Settings",
                    systemImage: "gear"
                )
            }
        }
    }
}

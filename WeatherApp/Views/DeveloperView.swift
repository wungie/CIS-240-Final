import SwiftUI

enum DeveloperInfo: String, CaseIterable, Identifiable {
    
    case name = "Name"
    case role = "Role"
    case favoriteAnimal = "Favorite Animal"
    case favouriteLanguage = "Favourite Language"
    
    var id: String { rawValue }
    
    // Computed property
    var value: String {
        
        switch self {
            
        case .name:
            return "Alex Enge"
            
        case .role:
            return "SwiftUI Developer"
            
        case .favoriteAnimal:
            return "Turtles"
            
        case .favouriteLanguage:
            return "Python"
        }
    }
}

struct DeveloperView: View {
    
    var body: some View {
        
        VStack {
            
            Image("profile")
                .resizable()
                .scaledToFit()
                .frame(width: 150)
                .clipShape(Circle())
            
            List(DeveloperInfo.allCases) { info in
                
                VStack(alignment: .leading) {
                    
                    Text(info.rawValue)
                        .bold()
                    
                    Text(info.value)
                }
            }
        }
        .navigationTitle("Developer")
    }
}

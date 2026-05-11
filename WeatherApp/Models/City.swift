import Foundation

enum City: String, CaseIterable, Identifiable {
    
    case newYork = "New York"
    case london = "London"
    case paris = "Paris"
    case tokyo = "Tokyo"
    case moscow = "Moscow"
    
    var id: String { rawValue }
    
    // Computed Property
    var cityID: String {
        
        switch self {
            
        case .newYork:
            return "5128581"
            
        case .london:
            return "2643743"
            
        case .paris:
            return "2988507"
            
        case .tokyo:
            return "1850147"
            
        case .moscow:
            return "524901"
        }
    }
}

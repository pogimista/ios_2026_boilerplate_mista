import Foundation

enum NetworkError: LocalizedError {
    case invalidResponse
    case decodingFailed
    case serverError(Int)

    var errorDescription: String? {
        switch self {
        case .invalidResponse:    return "Invalid server response"
        case .decodingFailed:     return "Failed to decode response"
        case .serverError(let c): return "Server error: \(c)"
        }
    }
}

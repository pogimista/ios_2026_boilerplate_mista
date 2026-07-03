import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case patch = "PATCH"
    case put = "PUT"
    case delete = "DELETE"
}

struct APIEndpoint {
    let baseURL: URL
    let path: String
    let method: HTTPMethod
    let body: Data?

    init(baseURL: URL, path: String, method: HTTPMethod) {
        self.baseURL = baseURL
        self.path = path
        self.method = method
        self.body = nil
    }

    init<Body: Encodable>(baseURL: URL, path: String, method: HTTPMethod, body: Body) {
        self.baseURL = baseURL
        self.path = path
        self.method = method
        self.body = try? JSONEncoder().encode(body)
    }

    var urlRequest: URLRequest {
        var request = URLRequest(url: baseURL.appendingPathComponent(path))
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = body
        return request
    }
}

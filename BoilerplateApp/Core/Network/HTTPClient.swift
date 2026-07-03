import Foundation

protocol HTTPClient {
    func request<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T
    func requestEmpty(_ endpoint: APIEndpoint) async throws
}

struct URLSessionHTTPClient: HTTPClient {
    let session: URLSession

    func request<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T {
        let (data, response) = try await session.data(for: endpoint.urlRequest)
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw NetworkError.invalidResponse
        }
        return try JSONDecoder().decode(T.self, from: data)
    }

    func requestEmpty(_ endpoint: APIEndpoint) async throws {
        let (_, response) = try await session.data(for: endpoint.urlRequest)
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw NetworkError.invalidResponse
        }
    }
}

//
//  NewsAPIService.swift
//  NewsFeedSwiftUIAndCombines
//
//  Created by Ganesh Patil on 12/08/25.
//

import Foundation
import Combine

final class NewsAPIService {
    private let apiKey: String = "68e50d1efd6344708cdde55efe3de6df"
    private let baseURL = "https://newsapi.org/v2"
    private let session: URLSession
    
    init(apiKey: String, session: URLSession = .shared) {
        self.session = session
    }
    
    enum ServiceError: LocalizedError {
        case urlCreation
        case httpError(statusCode: Int)
        case unknown
    }
    
    func fetchTopHeadlines(country: String = "us",
                           category: String? = nil,
                           q: String? = nil,
                           page: Int = 1,
                           pageSize: Int = 20) -> AnyPublisher<[Article], Error> {
        var components = URLComponents(string: "\(baseURL)/top-headlines")
        
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "apiKey", value: apiKey),
            URLQueryItem(name: "country", value: country),
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "pageSize", value: "\(pageSize)")
        ]
        if let category = category { queryItems.append(URLQueryItem(name: "category", value: category)) }
        if let q = q, !q.isEmpty { queryItems.append(URLQueryItem(name: "q", value: q)) }
        components?.queryItems = queryItems
        
        guard let url = components?.url else {
            return Fail(error: ServiceError.urlCreation).eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: url)
        // map URLSession error into publisher error
            .tryMap { output -> Data in
                guard let response = output.response as? HTTPURLResponse else {
                    throw ServiceError.unknown
                }
                guard 200..<300 ~= response.statusCode else {
                    throw ServiceError.httpError(statusCode: response.statusCode)
                }
                return output.data
            }
            .decode(type: NewsAPIResponse.self, decoder: JSONDecoder())
            .map { $0.articles }
            .receive(on: DispatchQueue.main) // publish changes on main thread
            .eraseToAnyPublisher()
    }
}

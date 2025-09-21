//
//  APIClient.swift
//  Harsh_Task
//
//  Created by Harsh Gangar on 23/08/25.
//

import Foundation

class APIClient {
    func fetchData<T: Codable>(from urlString: String, responseType: T.Type, completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: urlString) else {
            completion(.failure(APIError.invalidURL))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse,
                  200..<300 ~= httpResponse.statusCode else {
                completion(.failure(APIError.invalidResponse))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(responseType, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(APIError.parsingError))
            }
        }
        task.resume()
    }
    
    enum APIError: Error {
        case invalidURL
        case invalidResponse
        case noData
        case parsingError
    }
}

//
//  NetworkManager.swift
//  MovieAppSwiftUI
//
//  Created by Faheem Irfan on 11/03/2026.
//

import Foundation
import Alamofire

protocol NetworkProtocol{
    func request<T: Decodable>(url: URL, completion: @escaping (Result<T, Error>) -> Void)
}

class NetworkManager: NetworkProtocol {
    
    //MARK: Variables
    static let shared = NetworkManager()
    
    //MARK: Initializer
    private init() {}
    
    /// This is the generic function for any kind of get request.
    /// - Parameters:
    ///   - url: The URL from which we want to get data
    ///   - completion: This handler will run once we recieve data from API.

    func request<T: Decodable>(url: URL, completion: @escaping (Result<T, Error>) -> Void) {
        
        AF.request(url).responseData { response in
            do {
                let data = try response.result.get()
                let decodedData = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedData))
            }
            catch let movieError {
                completion(.failure(movieError))
            }
        }
    }
}

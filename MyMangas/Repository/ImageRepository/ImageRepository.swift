//
//  ImageRepository.swift
//  MyMangas
//
//  Created by Mikel Lopez Salazar on 25/6/25.
//
import SwiftUI

actor ImageRepository {
    
    private enum ImageStatus {
        case downloading(Task<UIImage, any Error>)
        case downloaded(image: UIImage)
    }
    private var cache: [URL: ImageStatus] = [:]
    
    static var shared = ImageRepository()
    
    
    func image(for url: URL) async throws -> UIImage? {
        if let status = cache[url] {
            switch status {
            case .downloading(let task): return try await task.value
            case .downloaded(let image): return image
            }
        }
        
        let task = Task {
            let (data, _) = try await URLSession.shared.data(from: url)
            return if let image = UIImage(data: data) {
                image
            } else {
                throw URLError(.cannotDecodeContentData)
            }
        }
        
        cache[url] = .downloading(task)
        
        do {
            let image = try await task.value
            cache[url] = .downloaded(image: image)
            return image
        } catch {
            cache.removeValue(forKey: url)
            cache[url] = nil
            throw NSError(domain: "Image could not be downloaded", code: 500)
        }
    }
    
}

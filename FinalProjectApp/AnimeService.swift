//
//  AnimeService.swift
//  NavigationApp
//
//  Created by mad on 17.12.2025.
//

import Foundation
import Alamofire

nonisolated

struct AnimeResponse: Codable {
    let data: [AnimeModel]
}

struct AnimeModel: Codable {
    let malID: Int
    let images: Images
    let title, titleJapanese, titleEnglish, duration: String
    let score: Double?
    let year: Int?
    let status: String
    let aired: AiredDetails
    let genres: [Genre]
    enum CodingKeys: String, CodingKey {
            case malID = "mal_id"
            case title, images, duration, score, year, status,aired, genres
            case titleEnglish = "title_english"
            case titleJapanese = "title_japanese"
        }
}
struct Images: Codable {
    let jpg: JPGDetails
}

struct JPGDetails: Codable {
    let smallImageUrl: String

    enum CodingKeys: String, CodingKey {
        case smallImageUrl = "image_url"
    }
}

struct AiredDetails: Codable {
    let string: String? 
}

struct Genre: Codable {
    let name: String
}

protocol AnimeServiceDelegate{
    func onAnimeDidUpdate(animeList:[AnimeModel])
}

struct AnimeService {
    var delegate: AnimeServiceDelegate?
    
    func fetchSeason() {
        let urlString = "https://api.jikan.moe/v4/seasons/now?sfw=true&filter=tv"
        AF.request(urlString).responseDecodable(of: AnimeResponse.self) { response in
            switch response.result{
            case .success(let animeResponse):
                delegate?.onAnimeDidUpdate(animeList: animeResponse.data)
            case .failure(let error):
                debugPrint(error)
            }}
        
    }
}

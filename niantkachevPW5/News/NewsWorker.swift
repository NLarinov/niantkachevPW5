//
//  NewsWorker.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import Foundation

final class NewsWorker: NewsWorkerLogic {

    // MARK: - Private

    private let decoder = JSONDecoder()

    // MARK: - NewsWorkerLogic

    func fetchNews(
        rubric: Int,
        pageIndex: Int,
        completion: @escaping (Result<NewsPage, Error>) -> Void
    ) {
        guard let url = makeURL(rubric: rubric, pageIndex: pageIndex) else { return }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            if let error {
                completion(.failure(error))
                return
            }
            guard let self, let data else { return }
            do {
                let newsPage = try self.decoder.decode(NewsPage.self, from: data)
                completion(.success(newsPage))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    // MARK: - Private Methods

    private func makeURL(rubric: Int, pageIndex: Int) -> URL? {
        URL(
            string: "https://news.myseldon.com/api/Section?rubricId=\(rubric)&pageSize=8&pageIndex=\(pageIndex)"
        )
    }
}

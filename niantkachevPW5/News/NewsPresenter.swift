//
//  NewsPresenter.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import Foundation

final class NewsPresenter: NewsPresentationLogic {

    // MARK: - Dependencies

    weak var view: NewsDisplayLogic?

    // MARK: - NewsPresentationLogic

    func presentNews(articles: [ArticleModel]) {
        let viewModels = articles.map { article in
            ArticleViewModel(
                title: article.title ?? "Без заголовка",
                description: article.announce ?? "",
                imageURL: article.img?.url,
                articleURL: article.articleUrl
            )
        }
        DispatchQueue.main.async { [weak self] in
            self?.view?.displayNews(viewModels: viewModels)
        }
    }

    func presentError(message: String) {
        DispatchQueue.main.async { [weak self] in
            self?.view?.displayError(message: message)
        }
    }
}

//
//  NewsProtocols.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import UIKit

// MARK: - View

protocol NewsDisplayLogic: AnyObject {
    func displayNews(viewModels: [ArticleViewModel])
    func displayError(message: String)
}

// MARK: - Interactor

protocol NewsBusinessLogic {
    func loadFreshNews()
    func loadMoreNews()
}

protocol NewsDataStore {
    var articles: [ArticleModel] { get set }
}

// MARK: - Presenter

protocol NewsPresentationLogic {
    func presentNews(articles: [ArticleModel])
    func presentError(message: String)
}

// MARK: - Router

protocol NewsRoutingLogic {
    func routeToArticle(at index: Int)
    func shareArticle(at index: Int)
}

// MARK: - Worker

protocol NewsWorkerLogic {
    func fetchNews(
        rubric: Int,
        pageIndex: Int,
        completion: @escaping (Result<NewsPage, Error>) -> Void
    )
}

// MARK: - View Model

struct ArticleViewModel {
    let title: String
    let description: String
    let imageURL: URL?
    let articleURL: URL?
}

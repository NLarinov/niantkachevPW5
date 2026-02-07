//
//  NewsInteractor.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import Foundation

final class NewsInteractor: NewsBusinessLogic, NewsDataStore {

    // MARK: - Dependencies

    var presenter: NewsPresentationLogic?
    var worker: NewsWorkerLogic = NewsWorker()

    // MARK: - NewsDataStore

    var articles: [ArticleModel] = []

    // MARK: - Private

    private var currentPage: Int = 1
    private var isLoading = false

    // MARK: - NewsBusinessLogic

    func loadFreshNews() {
        currentPage = 1
        fetchNews()
    }

    func loadMoreNews() {
        guard !isLoading else { return }
        currentPage += 1
        fetchNews()
    }

    // MARK: - Private Methods

    private func fetchNews() {
        isLoading = true
        worker.fetchNews(rubric: 4, pageIndex: currentPage) { [weak self] result in
            guard let self else { return }
            self.isLoading = false
            switch result {
            case .success(var newsPage):
                newsPage.passTheRequestId()
                let newArticles = newsPage.news ?? []
                if self.currentPage == 1 {
                    self.articles = newArticles
                } else {
                    self.articles.append(contentsOf: newArticles)
                }
                self.presenter?.presentNews(articles: self.articles)
            case .failure(let error):
                self.presenter?.presentError(message: error.localizedDescription)
            }
        }
    }
}

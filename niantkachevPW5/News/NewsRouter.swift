//
//  NewsRouter.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import UIKit

final class NewsRouter: NewsRoutingLogic {

    // MARK: - Dependencies

    weak var viewController: UIViewController?
    var dataStore: NewsDataStore?

    // MARK: - NewsRoutingLogic

    func routeToArticle(at index: Int) {
        guard let articles = dataStore?.articles,
              index < articles.count,
              let url = articles[index].articleUrl
        else { return }

        let webVC = WebViewController()
        webVC.url = url
        viewController?.navigationController?.pushViewController(webVC, animated: true)
    }

    func shareArticle(at index: Int) {
        guard let articles = dataStore?.articles,
              index < articles.count,
              let url = articles[index].articleUrl
        else { return }

        let title = articles[index].title ?? ""

        let vkShareURLString = "https://vk.com/share.php?url=\(url.absoluteString)"
        let items: [Any] = [title, url]

        if let vkShareURL = URL(string: vkShareURLString),
           UIApplication.shared.canOpenURL(vkShareURL)
        {
            UIApplication.shared.open(vkShareURL)
        } else {
            let activityVC = UIActivityViewController(
                activityItems: items,
                applicationActivities: nil
            )
            viewController?.present(activityVC, animated: true)
        }
    }
}

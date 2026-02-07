//
//  ArticleCell.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import UIKit

final class ArticleCell: UITableViewCell {

    // MARK: - Constants

    static let reuseId = "ArticleCell"

    // MARK: - UI Elements

    private let articleImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 8
        imageView.backgroundColor = .systemGray6
        return imageView
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .bold)
        label.numberOfLines = 2
        label.textColor = .label
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.numberOfLines = 3
        label.textColor = .secondaryLabel
        return label
    }()

    // MARK: - Shimmer

    private let shimmerLayer = CAGradientLayer()

    // MARK: - State

    private var currentImageURL: URL?

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout

    override func layoutSubviews() {
        super.layoutSubviews()
        shimmerLayer.frame = articleImageView.bounds
    }

    // MARK: - Reuse

    override func prepareForReuse() {
        super.prepareForReuse()
        articleImageView.image = nil
        currentImageURL = nil
        titleLabel.text = nil
        descriptionLabel.text = nil
        stopShimmer()
    }

    // MARK: - Configuration

    func configure(with viewModel: ArticleViewModel) {
        titleLabel.text = viewModel.title
        descriptionLabel.text = viewModel.description
        currentImageURL = viewModel.imageURL
        loadImage(from: viewModel.imageURL)
    }

    // MARK: - Private Methods

    private func setupUI() {
        selectionStyle = .none

        [articleImageView, titleLabel, descriptionLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }

        NSLayoutConstraint.activate([
            articleImageView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor, constant: 16
            ),
            articleImageView.topAnchor.constraint(
                equalTo: contentView.topAnchor, constant: 12
            ),
            articleImageView.bottomAnchor.constraint(
                lessThanOrEqualTo: contentView.bottomAnchor, constant: -12
            ),
            articleImageView.widthAnchor.constraint(equalToConstant: 80),
            articleImageView.heightAnchor.constraint(equalToConstant: 80),

            titleLabel.leadingAnchor.constraint(
                equalTo: articleImageView.trailingAnchor, constant: 12
            ),
            titleLabel.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor, constant: -16
            ),
            titleLabel.topAnchor.constraint(
                equalTo: contentView.topAnchor, constant: 12
            ),

            descriptionLabel.leadingAnchor.constraint(
                equalTo: titleLabel.leadingAnchor
            ),
            descriptionLabel.trailingAnchor.constraint(
                equalTo: titleLabel.trailingAnchor
            ),
            descriptionLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor, constant: 4
            ),
            descriptionLabel.bottomAnchor.constraint(
                lessThanOrEqualTo: contentView.bottomAnchor, constant: -12
            )
        ])

        setupShimmerLayer()
    }

    private func setupShimmerLayer() {
        shimmerLayer.colors = [
            UIColor.systemGray5.cgColor,
            UIColor.systemGray3.cgColor,
            UIColor.systemGray5.cgColor
        ]
        shimmerLayer.startPoint = CGPoint(x: 0, y: 0.5)
        shimmerLayer.endPoint = CGPoint(x: 1, y: 0.5)
        shimmerLayer.locations = [0, 0.5, 1]
        shimmerLayer.cornerRadius = 8
    }

    private func startShimmer() {
        articleImageView.layer.addSublayer(shimmerLayer)
        shimmerLayer.frame = articleImageView.bounds

        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [-1.0, -0.5, 0.0]
        animation.toValue = [1.0, 1.5, 2.0]
        animation.duration = 1.2
        animation.repeatCount = .infinity
        shimmerLayer.add(animation, forKey: "shimmer")
    }

    private func stopShimmer() {
        shimmerLayer.removeAllAnimations()
        shimmerLayer.removeFromSuperlayer()
    }

    private func loadImage(from url: URL?) {
        guard let url else {
            articleImageView.image = UIImage(systemName: "newspaper")
            return
        }

        startShimmer()

        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let data = try? Data(contentsOf: url),
                  let image = UIImage(data: data)
            else {
                DispatchQueue.main.async {
                    guard self?.currentImageURL == url else { return }
                    self?.stopShimmer()
                    self?.articleImageView.image = UIImage(systemName: "newspaper")
                }
                return
            }

            DispatchQueue.main.async {
                guard self?.currentImageURL == url else { return }
                self?.stopShimmer()
                self?.articleImageView.image = image
            }
        }
    }
}

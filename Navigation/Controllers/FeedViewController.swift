//
//  FeedViewController.swift
//  Navigation
//
//  Created by Евгений Войтехович on 5.10.25.111
//

import UIKit

class FeedViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Лента"
        view.backgroundColor = .systemBackground

        let postButton = UIButton(type: .system)
        postButton.setTitle("Открыть пост", for: .normal)
        postButton.addTarget(self, action: #selector(openPost), for: .touchUpInside)
        postButton.setTitleColor(.label, for: .normal)
        postButton.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(postButton)
        NSLayoutConstraint.activate([
            postButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            postButton.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc private func openPost() {
        let post = Post(title: "New Post")
        let postVC = PostViewController()
        postVC.post = post
        navigationController?.pushViewController(postVC, animated: true)
    }
}

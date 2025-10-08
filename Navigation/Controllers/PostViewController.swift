//
//  PostViewController.swift
//  Navigation
//
//  Created by Евгений Войтехович on 5.10.25.
//

import UIKit

class PostViewController: UIViewController {
    var post: Post?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = post?.title ?? "Пост"
        view.backgroundColor = .systemGreen // Цвет главной view

        // Кнопка "Инфо" в навбаре
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "info.circle"),
            style: .plain,
            target: self,
            action: #selector(didTapInfo)
        )
    }

    @objc private func didTapInfo() {
        let infoVC = InfoViewController()
        infoVC.modalPresentationStyle = .automatic
        infoVC.modalTransitionStyle = .coverVertical
        infoVC.title = "Инфо"
        present(infoVC, animated: true)
    }
}

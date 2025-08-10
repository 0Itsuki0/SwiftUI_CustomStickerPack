//
//  MessagesViewController.swift
//  MessageStickerExtension
//
//  Created by Itsuki on 2025/08/10.
//

import UIKit
import Messages
import SwiftUI

class MessagesViewController: MSMessagesAppViewController {
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        let stickerViewController = UIHostingController(rootView: StickerView(
            onStickerSelect: self.insertSticker
        ))
        stickerViewController.view.backgroundColor = .clear

        let stickerView = stickerViewController.view!
        stickerView.translatesAutoresizingMaskIntoConstraints = false

        self.addChild(stickerViewController)
        self.view.addSubview(stickerView)
        stickerViewController.didMove(toParent: self)

        NSLayoutConstraint.activate([
            stickerView.leftAnchor.constraint(equalTo: view.leftAnchor),
            stickerView.topAnchor.constraint(equalTo: view.topAnchor),
            stickerView.rightAnchor.constraint(equalTo: view.rightAnchor),
            stickerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func insertSticker(_ sticker: MSSticker) {
        if let activeConversation = activeConversation {
            Task {
                do {
                    try await activeConversation.insert(sticker)
                } catch(let error) {
                    print(error)
                }
            }
        }
    }

}

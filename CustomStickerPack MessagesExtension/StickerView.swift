//
//  StickerView.swift
//  CustomStickerPack
//
//  Created by Itsuki on 2025/08/10.
//

import SwiftUI
import Messages

struct StickerView: View {

    var onStickerSelect: (MSSticker) -> Void
    
    private let weathers: [String] = ["sun.max.fill", "sun.horizon.fill", "moon.fill", "sparkles", "moon.stars.fill", "cloud.sun.bolt.fill", "snowflake", "cloud.rainbow.crop.fill"]
    
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text("Weather")
                    .font(.headline.smallCaps())
                    .foregroundStyle(.secondary)
                LazyVGrid(columns: [.init(.adaptive(minimum: 48, maximum: 48), spacing: 24)], spacing: 24, content: {
                    ForEach(weathers, id: \.self) { weather in
                        Button(action: {
                            guard let sticker = self.getSticker(weather) else {
                                return
                            }
                            onStickerSelect(sticker)
                        }, label: {
                            Image(systemName: weather)
                                .resizable()
                                .scaledToFit()
                                .foregroundStyle(.pink, .yellow, .blue)
                                .contentShape(Rectangle())
                        })
                    }
                })
                
                Spacer()
                    .frame(height: 24)
                Text("⭐ Thank you for checking out! ⭐")
                    .font(.headline.smallCaps().italic())
                    .foregroundStyle(.secondary)

            }
            .padding()
        }
    }
    
    
    private func getSticker(_ name: String) -> MSSticker? {
        let configuration = UIImage.SymbolConfiguration(paletteColors: [.systemPink, .systemYellow, .systemBlue])
        
        guard let uiImage = UIImage(systemName: name, withConfiguration: configuration)?.resized,
                let data = uiImage.pngData(),
              let baseURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).last,
              let url = URL(string: "\(baseURL.appendingPathComponent("\(name).png"))") else  {
           return nil
        }
        
        // no need to check if exists. simply overwriting
        guard (try? data.write(to: url)) != nil else {
            print("failed to write data")
            return nil
        }
        
        print("image saved to \(url)")
        
        // if loading directly from Assets, use Bundle.main.url(forResource: name, withExtension: extension) to get the url instead
        return try? MSSticker(contentsOfFileURL: url, localizedDescription: name)
        
    }
}



extension UIImage {
    var resized: UIImage {
        let current = self.size
        let scaledImageSize: CGSize = .init(width: 48, height: current.height / current.width * 48)
        let renderer = UIGraphicsImageRenderer(size: scaledImageSize)
        let scaleImage = renderer.image { _ in
            self.draw(in: CGRect(origin: .zero, size: scaledImageSize))
        }
        return scaleImage
    }
}

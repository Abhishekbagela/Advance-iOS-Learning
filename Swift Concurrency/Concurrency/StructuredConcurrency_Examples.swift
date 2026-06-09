//
//  StructuredConcurrency_Examples.swift
//  Learning
//
//  Created by Abhishek Bagela on 09/01/26.
//

import Foundation
import SwiftUI
import AppKit

struct StructuredConcurrencyExamples {
    let url = URL(string: "https://picsum.photos/id/1/200/300")!
    
    func downloadImage(_ url: URL) async -> Image? {
        do {
            let (data, _) = try await URLSession.shared.data(for: URLRequest(url: url))
            if let NSImage = NSImage(data: data) {
                return Image(nsImage: NSImage)
            }
            return nil
        } catch {
            return nil
        }
    }
    
    func image() async -> Image? {
        return await downloadImage(url)
    }
}

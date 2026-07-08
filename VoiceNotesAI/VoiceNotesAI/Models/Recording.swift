//
//  Recording.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation

struct Recording: Identifiable, Hashable {
    let id = UUID()
    let fileName: String
    let fileURL: URL
    let createdAt: Date
    let duration: TimeInterval
    var displayName: String {
        fileName.replacingOccurrences(of: ".m4a", with: "")
    }
}

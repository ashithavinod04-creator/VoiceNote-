//
//  SpeechRecognizer.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation
import Speech

final class SpeechRecognizer {

    func transcribeAudio(from url: URL) async throws -> String {

        guard let recognizer = SFSpeechRecognizer() else {
            throw NSError(
                domain: "Speech",
                code: 0,
                userInfo: [NSLocalizedDescriptionKey: "Speech recognizer unavailable."]
            )
        }

        guard recognizer.isAvailable else {
            throw NSError(
                domain: "Speech",
                code: 1,
                userInfo: [NSLocalizedDescriptionKey: "Speech recognizer is currently unavailable."]
            )
        }

        return try await withCheckedThrowingContinuation { continuation in

            let request = SFSpeechURLRecognitionRequest(url: url)

            recognizer.recognitionTask(with: request) { result, error in

                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }

                guard let result = result else {
                    return
                }

                if result.isFinal {
                    continuation.resume(returning: result.bestTranscription.formattedString)
                }
            }
        }
    }
}

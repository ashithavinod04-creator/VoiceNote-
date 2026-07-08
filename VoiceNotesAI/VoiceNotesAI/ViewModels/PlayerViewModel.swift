//
//  PlayerViewModel.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation
import Observation

@Observable
final class PlayerViewModel {
    
    private let speechRecognizer = SpeechRecognizer()
    private let playerService = AudioPlayerService()

    let recording: Recording
    var recognizedText = ""
    var isRecognizing = false
    var errorMessage: String?
    var isPlaying = false

    
    init(recording: Recording) {
        self.recording = recording
    }

    func play() {

        do {

            try playerService.play(url: recording.fileURL)

            isPlaying = true

        } catch {

            print(error.localizedDescription)
        }
    }

    func pause() {

        playerService.pause()

        isPlaying = false
    }

    func stop() {

        playerService.stop()

        isPlaying = false
    }
    
    func convertSpeech() {

        PermissionManager.shared.requestSpeechPermission { granted in

            guard granted else {

                self.errorMessage = "Speech permission denied."

                return
            }

            Task {

                do {

                    self.isRecognizing = true

                    self.recognizedText = ""

                    self.errorMessage = nil

                    self.recognizedText = try await self.speechRecognizer.transcribeAudio(
                        from: self.recording.fileURL
                    )

                    self.isRecognizing = false

                } catch {

                    self.isRecognizing = false

                    self.errorMessage = error.localizedDescription

                }

            }

        }

    }

    var durationText: String {

        let minutes = Int(recording.duration) / 60
        let seconds = Int(recording.duration) % 60

        return String(format: "%02d:%02d", minutes, seconds)
    }

}

//
//  PermissionManager.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation
import AVFoundation
import Speech

final class PermissionManager {

    static let shared = PermissionManager()

    private init() {}

    // MARK: - Microphone Permission

    func requestMicrophonePermission(
        completion: @escaping (Bool) -> Void
    ) {

        AVAudioApplication.requestRecordPermission { granted in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }

    // MARK: - Speech Permission

    func requestSpeechPermission(
        completion: @escaping (Bool) -> Void
    ) {

        SFSpeechRecognizer.requestAuthorization { status in

            DispatchQueue.main.async {

                switch status {

                case .authorized:
                    completion(true)

                default:
                    completion(false)
                }
            }
        }
    }
}

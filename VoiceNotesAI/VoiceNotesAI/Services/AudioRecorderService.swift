//
//  AudioRecorderService.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation
import AVFoundation

final class AudioRecorderService: NSObject {

    private var recorder: AVAudioRecorder?

    var isRecording: Bool {
        recorder?.isRecording ?? false
    }

    // MARK: Start Recording

    func startRecording() throws {

        let session = AVAudioSession.sharedInstance()

        try session.setCategory(
            .playAndRecord,
            mode: .default,
            options: .defaultToSpeaker
        )

        try session.setActive(true)

        let fileURL = createFileURL()

        let settings: [String: Any] = [

            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),

            AVSampleRateKey: 12000,

            AVNumberOfChannelsKey: 1,

            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]

        recorder = try AVAudioRecorder(
            url: fileURL,
            settings: settings
        )

        recorder?.record()
    }

    // MARK: Stop Recording

    func stopRecording() -> URL? {

        recorder?.stop()

        let url = recorder?.url

        recorder = nil

        return url
    }
    
    // MARK: - Load Recordings

    func fetchRecordings() -> [Recording] {

        let documents = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first!

        do {

            let urls = try FileManager.default.contentsOfDirectory(
                at: documents,
                includingPropertiesForKeys: [
                    .creationDateKey
                ]
            )

            let recordings = urls
                .filter { $0.pathExtension == "m4a" }
                .map { url in

                    let values = try? url.resourceValues(
                        forKeys: [.creationDateKey]
                    )

                    let asset = AVURLAsset(url: url)

                    let duration = CMTimeGetSeconds(asset.duration)

                    return Recording(
                        fileName: url.lastPathComponent,
                        fileURL: url,
                        createdAt: values?.creationDate ?? Date(),
                        duration: duration
                    )
                }

            return recordings.sorted {
                $0.createdAt > $1.createdAt
            }

        } catch {

            print(error.localizedDescription)

            return []
        }
    }
    
    func formatDuration(_ duration: TimeInterval) -> String {

        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60

        return String(
            format: "%02d:%02d",
            minutes,
            seconds
        )
    }
    
    // MARK: - Delete Recording

    func deleteRecording(_ recording: Recording) throws {

        try FileManager.default.removeItem(at: recording.fileURL)

    }
    
    // MARK: Create File

    private func createFileURL() -> URL {

        let documents = FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        ).first!

        let formatter = DateFormatter()

        formatter.dateFormat = "yyyyMMdd_HHmmss"

        let name = "Recording_\(formatter.string(from: Date())).m4a"

        return documents.appendingPathComponent(name)
    }
}

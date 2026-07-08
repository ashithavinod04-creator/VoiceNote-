//
//  RecordingViewModel.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation
import Observation

@Observable
final class RecordingViewModel {

    private let recorderService = AudioRecorderService()

    var isRecording = false
    var searchText = ""

    var recordings: [Recording] = []

    init() {
        loadRecordings()
    }
    
    var filteredRecordings: [Recording] {

        guard !searchText.isEmpty else {
            return recordings
        }

        return recordings.filter {
            $0.displayName.localizedCaseInsensitiveContains(searchText)
        }
    }

    func startRecording() {

        PermissionManager.shared.requestMicrophonePermission { granted in

            guard granted else { return }

            do {

                try self.recorderService.startRecording()

                self.isRecording = true

            } catch {

                print(error.localizedDescription)
            }
        }
    }

    func stopRecording() {

        _ = recorderService.stopRecording()

        isRecording = false

        loadRecordings()
    }

    func loadRecordings() {

        recordings = recorderService.fetchRecordings()
    }

    func formattedDuration(for recording: Recording) -> String {

        recorderService.formatDuration(recording.duration)
    }
    
    func deleteRecording(_ recording: Recording) {

        do {

            try recorderService.deleteRecording(recording)

            loadRecordings()

        } catch {

            print(error.localizedDescription)

        }

    }
    
    func deleteRecording(at offsets: IndexSet) {

        offsets.forEach { index in

            let recording = recordings[index]

            deleteRecording(recording)

        }

    }
}

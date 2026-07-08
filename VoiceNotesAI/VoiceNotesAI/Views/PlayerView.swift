//
//  PlayerView.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import SwiftUI

struct PlayerView: View {
    
    @Environment(\.dismiss) private var dismiss
    @State private var recordingVM = RecordingViewModel()
    @State private var viewModel: PlayerViewModel

    init(recording: Recording) {
        _viewModel = State(
            initialValue: PlayerViewModel(recording: recording)
        )
    }

    var body: some View {

        VStack(spacing: 30) {

            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text(viewModel.recording.fileName)
                .font(.title2)
                .multilineTextAlignment(.center)

            VStack(spacing: 16) {

                Button {

                    viewModel.play()

                } label: {

                    Label("Play", systemImage: "play.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                Button {

                    viewModel.pause()

                } label: {

                    Label("Pause", systemImage: "pause.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button {

                    viewModel.stop()

                } label: {

                    Label("Stop", systemImage: "stop.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                
                Button(role: .destructive) {

                    recordingVM.deleteRecording(viewModel.recording)

                    dismiss()

                } label: {

                    Label("Delete", systemImage: "trash")

                }
                .buttonStyle(.borderedProminent)
            }

            Text("Duration: \(viewModel.durationText)")
                .font(.headline)
            
            Divider()

            Button {

                viewModel.convertSpeech()

            } label: {

                Label("Convert Speech", systemImage: "text.bubble")

            }
            .buttonStyle(.borderedProminent)
            if viewModel.isRecognizing {

                ProgressView("Recognizing Speech...")

            }
            if !viewModel.recognizedText.isEmpty {

                ScrollView {

                    Text(viewModel.recognizedText)
                        .frame(maxWidth: .infinity, alignment: .leading)

                }
                .frame(height: 180)

            }
            
            if let error = viewModel.errorMessage {

                Text(error)
                    .foregroundStyle(.red)

            }
            Button {

                UIPasteboard.general.string = viewModel.recognizedText

            } label: {

                Label("Copy Text", systemImage: "doc.on.doc")

            }
            .buttonStyle(.bordered)
            .disabled(viewModel.recognizedText.isEmpty)
            Spacer()
        }
        .padding()
        .navigationTitle("Player")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {

    PlayerView(
        recording: Recording(
            fileName: "Interview.m4a",
            fileURL: URL(fileURLWithPath: ""),
            createdAt: Date(),
            duration: 82
        )
    )

}

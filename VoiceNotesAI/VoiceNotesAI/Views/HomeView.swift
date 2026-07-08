//
//  ContentView.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import SwiftUI

struct HomeView: View {

    @State private var viewModel = RecordingViewModel()

    var body: some View {

        NavigationStack {

            VStack {

                VStack(spacing: 20) {

                    Text("🎤 Voice Notes")
                        .font(.largeTitle.bold())

                    if viewModel.isRecording {

                        Text("🔴 Recording...")
                            .foregroundStyle(.red)

                    } else {

                        Text("Ready")
                            .foregroundStyle(.secondary)
                    }

                    HStack {

                        Button("Start") {
                            viewModel.startRecording()
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(viewModel.isRecording)

                        Button("Stop") {
                            viewModel.stopRecording()
                        }
                        .buttonStyle(.bordered)
                        .disabled(!viewModel.isRecording)
                    }
                }
                
                 List {
                    
                    if viewModel.filteredRecordings.isEmpty {

                        ContentUnavailableView(
                            "No Recordings Found",
                            systemImage: "magnifyingglass",
                            description: Text("Try a different search.")
                        )

                    } else {

                        Section("Saved Recordings") {

                            ForEach(viewModel.filteredRecordings) { recording in

                                NavigationLink {

                                    PlayerView(recording: recording)

                                } label: {

                                    RecordingRow(
                                        recording: recording,
                                        duration: viewModel.formattedDuration(for: recording)
                                    )

                                }

                            }
                            .onDelete(perform: viewModel.deleteRecording)

                        }

                    }

                }
                .searchable(
                    text: $viewModel.searchText,
                    prompt: "Search recordings"
                )
                
            }
            .onAppear {
                viewModel.loadRecordings()
            }
            .navigationBarTitleDisplayMode(.inline)
        }

    }

}

#Preview {
    HomeView()
}

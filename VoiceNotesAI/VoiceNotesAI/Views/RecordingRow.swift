//
//  RecordingRow.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import SwiftUI

struct RecordingRow: View {

    let recording: Recording
    let duration: String

    var body: some View {

        HStack {

            Image(systemName: "waveform")

            VStack(alignment: .leading) {

                Text(recording.displayName)
                    .font(.headline)

                Text(recording.createdAt,
                     style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(duration)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {

    RecordingRow(
        recording: Recording(
            fileName: "Interview.m4a",
            fileURL: URL(fileURLWithPath: ""),
            createdAt: Date(),
            duration: 84
        ),
        duration: "01:24"
    )

}

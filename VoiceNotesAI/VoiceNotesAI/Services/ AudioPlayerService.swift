//
//   AudioPlayerService.swift
//  VoiceNotesAI
//
//  Created by Ashitha on 07/07/26.
//

import Foundation
import AVFoundation

final class AudioPlayerService: NSObject {

    private var player: AVAudioPlayer?

    var isPlaying: Bool {
        player?.isPlaying ?? false
    }

    func play(url: URL) throws {

        if player?.url != url {
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()
        }

        player?.play()
    }

    func pause() {
        player?.pause()
    }

    func stop() {
        player?.stop()
        player?.currentTime = 0
    }

    func currentDuration() -> TimeInterval {
        player?.duration ?? 0
    }
}

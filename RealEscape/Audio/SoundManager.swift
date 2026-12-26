import AVFoundation
import Foundation

/// Lock-free procedural ambient clockwork & cozy Victorian study room tone.
private final class StudyClockworkDSP {
    var enabled: Bool = false
    var targetGain: Float = 0.0
    var currentGain: Float = 0.0

    private var rngState: UInt64 = 0x9E37_79B9_7F4A_7C15
    private var sampleIndex: UInt64 = 0
    private var lpWarm: Float = 0
    private let sampleRate: Double = 44_100.0

    private func nextNoise() -> Float {
        var x = rngState
        x ^= x >> 12
        x ^= x << 25
        x ^= x >> 27
        rngState = x
        let mixed = x &* 2_685_821_657_736_338_717
        let n = Double(mixed >> 11) / Double(1 << 53)
        return Float(n * 2.0 - 1.0)
    }

    func nextSample() -> Float {
        let step: Float = 0.00025
        if currentGain < targetGain {
            currentGain = min(targetGain, currentGain + step)
        } else if currentGain > targetGain {
            currentGain = max(targetGain, currentGain - step)
        }
        guard enabled || currentGain > 0.0001 else { return 0 }

        // Soft warm study hearth/room hum
        let white = nextNoise()
        lpWarm = lpWarm + 0.018 * (white * 0.14 - lpWarm)

        // Subtle grandfather clock pendulum tick-tock every 0.85s
        let period = UInt64(sampleRate * 0.85)
        let pos = sampleIndex % period
        let isTick = ((sampleIndex / period) % 2) == 0
        sampleIndex &+= 1

        var tick: Float = 0
        if pos < 1100 {
            let t = Double(pos) / sampleRate
            let env = Float(exp(-t * 145.0))
            let freq = isTick ? 1120.0 : 920.0
            tick = Float(sin(2.0 * Double.pi * freq * t)) * env * 0.095
        }

        return (lpWarm * 0.35 + tick) * currentGain
    }
}

/// Zero-dependency procedural Victorian brass, clockwork, chime & steam audio synthesizer.
final class SoundManager {
    static let shared = SoundManager()

    var isSoundEnabled: Bool {
        get {
            if UserDefaults.standard.object(forKey: "RealEscape.soundEnabled") == nil { return true }
            return UserDefaults.standard.bool(forKey: "RealEscape.soundEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "RealEscape.soundEnabled")
            syncAmbientState()
        }
    }

    var isAmbientEnabled: Bool {
        get {
            if UserDefaults.standard.object(forKey: "RealEscape.ambientEnabled") == nil { return true }
            return UserDefaults.standard.bool(forKey: "RealEscape.ambientEnabled")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "RealEscape.ambientEnabled")
            syncAmbientState()
        }
    }

    private let engine = AVAudioEngine()
    private let playerNodes: [AVAudioPlayerNode]
    private var nextNodeIndex = 0
    private let audioFormat: AVAudioFormat
    private let ambientDSP = StudyClockworkDSP()
    private var ambientNode: AVAudioSourceNode?
    private var isConfigured = false

    private init() {
        self.audioFormat = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
        self.playerNodes = (0..<8).map { _ in AVAudioPlayerNode() }
        configureEngineIfNeeded()
        observeAudioSession()
        syncAmbientState()
    }

    private func observeAudioSession() {
        #if os(iOS)
        NotificationCenter.default.addObserver(
            forName: AVAudioSession.silenceSecondaryAudioHintNotification,
            object: AVAudioSession.sharedInstance(),
            queue: .main
        ) { [weak self] _ in
            self?.syncAmbientState()
        }
        NotificationCenter.default.addObserver(
            forName: AVAudioSession.interruptionNotification,
            object: AVAudioSession.sharedInstance(),
            queue: .main
        ) { [weak self] note in
            guard let self else { return }
            if let typeVal = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt,
               let type = AVAudioSession.InterruptionType(rawValue: typeVal),
               type == .ended {
                self.ensureRunning()
                self.syncAmbientState()
            }
        }
        #endif
    }

    private func configureEngineIfNeeded() {
        guard !isConfigured else { return }
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.ambient, mode: .default, options: [.mixWithOthers])
        try? session.setActive(true)
        #endif

        for node in playerNodes {
            engine.attach(node)
            engine.connect(node, to: engine.mainMixerNode, format: audioFormat)
        }

        let dsp = ambientDSP
        let src = AVAudioSourceNode(format: audioFormat) { _, _, frameCount, audioBufferList -> OSStatus in
            let abl = UnsafeMutableAudioBufferListPointer(audioBufferList)
            for buffer in abl {
                guard let ptr = buffer.mData?.assumingMemoryBound(to: Float.self) else { continue }
                for i in 0..<Int(frameCount) {
                    ptr[i] = dsp.nextSample()
                }
            }
            return noErr
        }
        ambientNode = src
        engine.attach(src)
        engine.connect(src, to: engine.mainMixerNode, format: audioFormat)
        engine.mainMixerNode.outputVolume = 0.85
        isConfigured = true
        ensureRunning()
    }

    private func ensureRunning() {
        if !engine.isRunning {
            try? engine.start()
        }
    }

    func syncAmbientState() {
        #if os(iOS)
        let otherPlaying = AVAudioSession.sharedInstance().isOtherAudioPlaying
        #else
        let otherPlaying = false
        #endif
        let shouldPlay = isSoundEnabled && isAmbientEnabled && !otherPlaying
        ambientDSP.enabled = shouldPlay
        ambientDSP.targetGain = shouldPlay ? 0.55 : 0.0
        if shouldPlay {
            ensureRunning()
        }
    }

    private func playBuffer(_ buffer: AVAudioPCMBuffer) {
        guard isSoundEnabled else { return }
        ensureRunning()
        let node = playerNodes[nextNodeIndex]
        nextNodeIndex = (nextNodeIndex + 1) % playerNodes.count
        node.stop()
        node.scheduleBuffer(buffer, at: nil, options: [], completionHandler: nil)
        node.play()
    }

    private func makeBuffer(duration: Double, generator: (Double, Int) -> Float) -> AVAudioPCMBuffer? {
        let sr = audioFormat.sampleRate
        let frames = AVAudioFrameCount(max(1, Int(sr * duration)))
        guard let buf = AVAudioPCMBuffer(pcmFormat: audioFormat, frameCapacity: frames) else { return nil }
        buf.frameLength = frames
        guard let ch = buf.floatChannelData?[0] else { return nil }
        for i in 0..<Int(frames) {
            let t = Double(i) / sr
            ch[i] = max(-0.95, min(0.95, generator(t, i)))
        }
        return buf
    }

    // MARK: - Mechanical Foley

    func playBrassClick() {
        guard let buf = makeBuffer(duration: 0.085, generator: { t, _ in
            let env = Float(exp(-t * 58.0))
            let tone = sin(2.0 * .pi * 1380.0 * t) * 0.45 + sin(2.0 * .pi * 2760.0 * t) * 0.25
            return Float(tone) * env * 0.42
        }) else { return }
        playBuffer(buf)
    }

    func playTumblerTick() {
        guard let buf = makeBuffer(duration: 0.055, generator: { t, _ in
            let env = Float(exp(-t * 95.0))
            let tone = sin(2.0 * .pi * 1840.0 * t) * 0.5 + sin(2.0 * .pi * 640.0 * t) * 0.35
            return Float(tone) * env * 0.38
        }) else { return }
        playBuffer(buf)
    }

    func playGearMesh() {
        guard let buf = makeBuffer(duration: 0.19, generator: { t, _ in
            let env = Float(exp(-t * 18.0))
            let clunk = sin(2.0 * .pi * 290.0 * t) * 0.5 + sin(2.0 * .pi * 870.0 * t) * 0.35
            let tooth = sin(2.0 * .pi * 52.0 * t) > 0 ? 1.0 : 0.72
            return Float(clunk * tooth) * env * 0.48
        }) else { return }
        playBuffer(buf)
    }

    func playErrorThud() {
        guard let buf = makeBuffer(duration: 0.22, generator: { t, _ in
            let env = Float(exp(-t * 16.0))
            let tone = sin(2.0 * .pi * 142.0 * t) * 0.65 + sin(2.0 * .pi * 108.0 * t) * 0.35
            return Float(tone) * env * 0.45
        }) else { return }
        playBuffer(buf)
    }

    func playPickup() {
        let notes: [Double] = [659.25, 880.00]
        guard let buf = makeBuffer(duration: 0.32, generator: { t, _ in
            let idx = t < 0.11 ? 0 : 1
            let lt = t - Double(idx) * 0.11
            let env = Float(exp(-lt * 12.0))
            let f = notes[idx]
            let s = sin(2.0 * .pi * f * lt) * 0.55 + sin(2.0 * .pi * f * 2.0 * lt) * 0.22
            return Float(s) * env * 0.42
        }) else { return }
        playBuffer(buf)
    }

    func playCraft() {
        let notes: [Double] = [523.25, 659.25, 783.99, 1046.50]
        guard let buf = makeBuffer(duration: 0.62, generator: { t, _ in
            var sum: Double = 0
            for (i, f) in notes.enumerated() {
                let start = Double(i) * 0.085
                if t >= start {
                    let lt = t - start
                    let env = exp(-lt * 7.5)
                    sum += (sin(2.0 * .pi * f * lt) * 0.45 + sin(2.0 * .pi * f * 2.0 * lt) * 0.15) * env
                }
            }
            return Float(sum) * 0.34
        }) else { return }
        playBuffer(buf)
    }

    func playUnlockChime() {
        let notes: [Double] = [440.0, 554.37, 659.25, 880.0]
        guard let buf = makeBuffer(duration: 0.78, generator: { t, _ in
            var sum: Double = 0
            for (i, f) in notes.enumerated() {
                let start = Double(i) * 0.09
                if t >= start {
                    let lt = t - start
                    let env = exp(-lt * 5.2)
                    sum += (sin(2.0 * .pi * f * lt) * 0.5 + sin(2.0 * .pi * f * 2.01 * lt) * 0.2) * env
                }
            }
            return Float(sum) * 0.35
        }) else { return }
        playBuffer(buf)
    }

    func playGramophoneMelody() {
        let notes: [Double] = [523.25, 587.33, 659.25, 783.99]
        guard let buf = makeBuffer(duration: 1.05, generator: { t, _ in
            var sum: Double = 0
            for (i, f) in notes.enumerated() {
                let start = Double(i) * 0.22
                if t >= start {
                    let lt = t - start
                    let env = exp(-lt * 5.0)
                    let vibrato = 1.0 + 0.008 * sin(2.0 * .pi * 5.5 * lt)
                    sum += (sin(2.0 * .pi * f * vibrato * lt) * 0.55 + sin(2.0 * .pi * f * 3.0 * lt) * 0.12) * env
                }
            }
            return Float(sum) * 0.36
        }) else { return }
        playBuffer(buf)
    }

    func playOrganPipe(index: Int) {
        let freqs: [Double] = [392.00, 440.00, 493.88, 587.33, 659.25]
        let f = freqs[max(0, min(freqs.count - 1, index))]
        guard let buf = makeBuffer(duration: 0.55, generator: { t, _ in
            let attack = min(1.0, t / 0.03)
            let decay = exp(-t * 3.8)
            let s = sin(2.0 * .pi * f * t) * 0.55 + sin(2.0 * .pi * f * 2.0 * t) * 0.28 + sin(2.0 * .pi * f * 3.0 * t) * 0.10
            return Float(s * attack * decay) * 0.42
        }) else { return }
        playBuffer(buf)
    }

    func playSteamHiss() {
        var seed: UInt64 = 0xA5A5_1234_9876_CAFE
        guard let buf = makeBuffer(duration: 0.65, generator: { t, _ in
            seed = seed &* 6364136223846793005 &+ 1442695040888963407
            let noise = Double(Int64(bitPattern: seed) >> 33) / Double(Int32.max)
            let env = sin(min(1.0, t / 0.12) * .pi * 0.5) * exp(-max(0, t - 0.12) * 3.6)
            return Float(noise * env) * 0.30
        }) else { return }
        playBuffer(buf)
    }

    func playEscapeFanfare() {
        let chord: [(Double, Double)] = [
            (0.00, 440.00),
            (0.11, 554.37),
            (0.22, 659.25),
            (0.35, 880.00),
            (0.50, 1108.73),
            (0.65, 1318.51)
        ]
        guard let buf = makeBuffer(duration: 1.55, generator: { t, _ in
            var sum: Double = 0
            for (start, f) in chord {
                if t >= start {
                    let lt = t - start
                    let env = exp(-lt * 2.6)
                    sum += (sin(2.0 * .pi * f * lt) * 0.45 + sin(2.0 * .pi * f * 2.0 * lt) * 0.16) * env
                }
            }
            return Float(sum) * 0.28
        }) else { return }
        playBuffer(buf)
    }
}

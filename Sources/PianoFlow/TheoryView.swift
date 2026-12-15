import SwiftUI

// MARK: - Musiktheorie zum Anfassen: Intervalle, Tonleitern, Akkorde, Quintenzirkel

enum TheoryTab: String, CaseIterable, Identifiable {
    case intervals = "Intervalle", scales = "Tonleitern", chords = "Akkorde", circle = "Quintenzirkel"
    var id: String { rawValue }
    var label: String {
        switch self {
        case .intervals: return L10n.t("Intervals", de: "Intervalle")
        case .scales: return L10n.t("Scales", de: "Tonleitern")
        case .chords: return L10n.t("Chords", de: "Akkorde")
        case .circle: return L10n.t("Circle of Fifths", de: "Quintenzirkel")
        }
    }
    var icon: String {
        switch self {
        case .intervals: return "arrow.up.and.down"
        case .scales: return "stairs"
        case .chords: return "square.stack.3d.up"
        case .circle: return "circle.dashed"
        }
    }
}

struct TheoryItem: Identifiable, Hashable {
    let id: String
    let en: String
    let de: String
    let steps: [Int]          // Halbtöne über dem Grundton
    let infoEn: String
    let infoDe: String
    var together = false      // Akkord: zusammen anschlagen

    var title: String { L10n.t(en, de: de) }
    var info: String { L10n.t(infoEn, de: infoDe) }
}

enum TheoryContent {
    static var roots: [String] {
        L10n.isGerman
            ? ["C", "Des", "D", "Es", "E", "F", "Fis", "G", "As", "A", "B", "H"]
            : ["C", "D♭", "D", "E♭", "E", "F", "F♯", "G", "A♭", "A", "B♭", "B"]
    }
    /// Moll-Grundtöne passend zum Zirkel
    static var minorRoots: [String] {
        L10n.isGerman
            ? ["c", "cis", "d", "dis", "e", "f", "fis", "g", "gis", "a", "b", "h"]
            : ["c", "c♯", "d", "d♯", "e", "f", "f♯", "g", "g♯", "a", "b♭", "b"]
    }
    static let fifths = [0, -5, 2, -3, 4, -1, 6, 1, -4, 3, -2, 5]

    static let intervals: [TheoryItem] = [
        .init(id: "Prime", en: "Unison", de: "Prime", steps: [0, 0],
              infoEn: "The exact same note twice – 0 semitones.",
              infoDe: "Zweimal derselbe Ton – 0 Halbtöne."),
        .init(id: "Kleine Sekunde", en: "Minor 2nd", de: "Kleine Sekunde", steps: [0, 1],
              infoEn: "1 semitone – tense, like the \"Jaws\" theme.",
              infoDe: "1 Halbton – klingt spannend, wie die Musik aus „Der weiße Hai“."),
        .init(id: "Große Sekunde", en: "Major 2nd", de: "Große Sekunde", steps: [0, 2],
              infoEn: "2 semitones – the start of \"Happy Birthday\" or \"Frère Jacques\".",
              infoDe: "2 Halbtöne – der Anfang von „Alle meine Entchen“ (C–D)."),
        .init(id: "Kleine Terz", en: "Minor 3rd", de: "Kleine Terz", steps: [0, 3],
              infoEn: "3 semitones – melancholic, the foundation of minor chords (\"Greensleeves\").",
              infoDe: "3 Halbtöne – klingt traurig, Grundbaustein von Moll. Wie der Kuckucksruf (abwärts)."),
        .init(id: "Große Terz", en: "Major 3rd", de: "Große Terz", steps: [0, 4],
              infoEn: "4 semitones – bright and happy, foundation of major chords (\"Oh When the Saints\").",
              infoDe: "4 Halbtöne – klingt fröhlich, Grundbaustein von Dur. „Oh When the Saints“."),
        .init(id: "Quarte", en: "Perfect 4th", de: "Quarte", steps: [0, 5],
              infoEn: "5 semitones – \"Here Comes the Bride\" or \"Amazing Grace\".",
              infoDe: "5 Halbtöne – „O Tannenbaum“ fängt so an."),
        .init(id: "Tritonus", en: "Tritone", de: "Tritonus", steps: [0, 6],
              infoEn: "6 semitones – exact half-octave, edgy and restless (\"Maria\" from West Side Story).",
              infoDe: "6 Halbtöne – genau die halbe Oktave, klingt schräg. „Maria“ aus West Side Story."),
        .init(id: "Quinte", en: "Perfect 5th", de: "Quinte", steps: [0, 7],
              infoEn: "7 semitones – stable and open (\"Star Wars\" or \"Twinkle, Twinkle Little Star\").",
              infoDe: "7 Halbtöne – stabil und offen. „Morgen kommt der Weihnachtsmann“ (C–G)."),
        .init(id: "Kleine Sexte", en: "Minor 6th", de: "Kleine Sexte", steps: [0, 8],
              infoEn: "8 semitones – yearning and expressive (\"The Entertainer\" leap / \"Love Story\").",
              infoDe: "8 Halbtöne – sehnsüchtig, wie die „Love Story“-Melodie."),
        .init(id: "Große Sexte", en: "Major 6th", de: "Große Sexte", steps: [0, 9],
              infoEn: "9 semitones – warm and open (\"My Bonnie Lies Over the Ocean\").",
              infoDe: "9 Halbtöne – „My Bonnie Is Over the Ocean“."),
        .init(id: "Kleine Septime", en: "Minor 7th", de: "Kleine Septime", steps: [0, 10],
              infoEn: "10 semitones – the original Star Trek theme starts with this leap.",
              infoDe: "10 Halbtöne – die Star-Trek-Melodie (Originalserie) beginnt so."),
        .init(id: "Große Septime", en: "Major 7th", de: "Große Septime", steps: [0, 11],
              infoEn: "11 semitones – right below the octave, strongly pulls to resolve upward.",
              infoDe: "11 Halbtöne – ganz knapp unter der Oktave, will sich auflösen."),
        .init(id: "Oktave", en: "Octave", de: "Oktave", steps: [0, 12],
              infoEn: "12 semitones – the same note one register higher (\"Somewhere Over the Rainbow\").",
              infoDe: "12 Halbtöne – derselbe Ton, eine Etage höher. „Somewhere Over the Rainbow“."),
    ]

    static let scales: [TheoryItem] = [
        .init(id: "Dur", en: "Major", de: "Dur", steps: [0, 2, 4, 5, 7, 9, 11, 12],
              infoEn: "Bright. Pattern: W – W – H – W – W – W – H. On C, all white keys.",
              infoDe: "Fröhlich. Muster: Ganz – Ganz – Halb – Ganz – Ganz – Ganz – Halb. Auf C nur weiße Tasten."),
        .init(id: "Moll (natürlich)", en: "Natural Minor", de: "Moll (natürlich)", steps: [0, 2, 3, 5, 7, 8, 10, 12],
              infoEn: "Serious/melancholic. Pattern: W – H – W – W – H – W – W. On A, all white keys.",
              infoDe: "Traurig/ernst. Muster: Ganz – Halb – Ganz – Ganz – Halb – Ganz – Ganz. Auf A nur weiße Tasten."),
        .init(id: "Moll (harmonisch)", en: "Harmonic Minor", de: "Moll (harmonisch)", steps: [0, 2, 3, 5, 7, 8, 11, 12],
              infoEn: "Like natural minor, but with a raised 7th degree creating the dramatic augmented-2nd leap.",
              infoDe: "Wie natürliches Moll, aber der 7. Ton ist erhöht – das gibt den orientalischen Sprung."),
        .init(id: "Moll (melodisch)", en: "Melodic Minor", de: "Moll (melodisch)", steps: [0, 2, 3, 5, 7, 9, 11, 12],
              infoEn: "Ascending raises both the 6th and 7th degrees for a smooth melodic line.",
              infoDe: "Aufwärts werden 6. und 7. Ton erhöht – klingt geschmeidig."),
        .init(id: "Dur-Pentatonik", en: "Major Pentatonic", de: "Dur-Pentatonik", steps: [0, 2, 4, 7, 9, 12],
              infoEn: "Only 5 notes, always consonant. Starting on F♯, it is all five black keys.",
              infoDe: "Nur 5 Töne, klingt immer schön. Auf Fis sind das genau die schwarzen Tasten."),
        .init(id: "Moll-Pentatonik", en: "Minor Pentatonic", de: "Moll-Pentatonik", steps: [0, 3, 5, 7, 10, 12],
              infoEn: "The go-to scale for rock and blues improvisation.",
              infoDe: "Die Lieblingsskala für Rock und Blues-Soli."),
        .init(id: "Blues", en: "Blues", de: "Blues", steps: [0, 3, 5, 6, 7, 10, 12],
              infoEn: "Minor pentatonic plus the \"blue note\" (diminished 5th).",
              infoDe: "Moll-Pentatonik plus „Blue Note“ (verminderte Quinte)."),
        .init(id: "Chromatisch", en: "Chromatic", de: "Chromatisch", steps: Array(0...12),
              infoEn: "All 12 pitches in a row, every step a semitone.",
              infoDe: "Alle 12 Töne nacheinander, jeder Schritt ein Halbton."),
    ]

    static let chords: [TheoryItem] = [
        .init(id: "Dur", en: "Major", de: "Dur", steps: [0, 4, 7],
              infoEn: "Root + major 3rd + perfect 5th. Bright and resolved.",
              infoDe: "Grundton + große Terz + Quinte. Klingt hell und fröhlich.", together: true),
        .init(id: "Moll", en: "Minor", de: "Moll", steps: [0, 3, 7],
              infoEn: "Root + minor 3rd + perfect 5th. Soft and melancholic.",
              infoDe: "Grundton + kleine Terz + Quinte. Klingt weich und traurig.", together: true),
        .init(id: "Vermindert", en: "Diminished", de: "Vermindert", steps: [0, 3, 6],
              infoEn: "Two stacked minor thirds – tense and restless.",
              infoDe: "Zwei kleine Terzen übereinander – gespannt, unruhig.", together: true),
        .init(id: "Übermäßig", en: "Augmented", de: "Übermäßig", steps: [0, 4, 8],
              infoEn: "Two stacked major thirds – floating, dreamlike.",
              infoDe: "Zwei große Terzen – schwebend, wie im Traum.", together: true),
        .init(id: "Sus4", en: "Sus4", de: "Sus4", steps: [0, 5, 7],
              infoEn: "Replaces the 3rd with a 4th – open, wants to resolve to major.",
              infoDe: "Statt der Terz die Quarte – offen, will zurück nach Dur.", together: true),
        .init(id: "Dominantseptakkord (7)", en: "Dominant 7th (7)", de: "Dominantseptakkord (7)", steps: [0, 4, 7, 10],
              infoEn: "Major triad + minor 7th. Strong pull back home to the tonic.",
              infoDe: "Dur + kleine Septime. Der Akkord, der nach Hause (zur Tonika) zieht.", together: true),
        .init(id: "Major 7 (maj7)", en: "Major 7th (maj7)", de: "Major 7 (maj7)", steps: [0, 4, 7, 11],
              infoEn: "Major triad + major 7th – warm, lush, jazzy.",
              infoDe: "Dur + große Septime – jazzig und weich.", together: true),
        .init(id: "Moll 7 (m7)", en: "Minor 7th (m7)", de: "Moll 7 (m7)", steps: [0, 3, 7, 10],
              infoEn: "Minor triad + minor 7th – relaxed, staple of pop and jazz.",
              infoDe: "Moll + kleine Septime – entspannt, typisch für Pop und Jazz.", together: true),
    ]

    /// Dreiklänge auf jeder Stufe der Dur-Tonleiter
    static var degrees: [(roman: String, offset: Int, quality: [Int], name: String)] {
        [
            ("I", 0, [0, 4, 7], L10n.t("Tonic – home", de: "Tonika – Zuhause")),
            ("ii", 2, [0, 3, 7], L10n.t("Supertonic (subdominant relative)", de: "Subdominant-Parallele")),
            ("iii", 4, [0, 3, 7], L10n.t("Mediant (dominant relative)", de: "Dominant-Parallele")),
            ("IV", 5, [0, 4, 7], L10n.t("Subdominant – moving away", de: "Subdominante – weg von Zuhause")),
            ("V", 7, [0, 4, 7], L10n.t("Dominant – tension, pulls to I", de: "Dominante – Spannung, will zur I")),
            ("vi", 9, [0, 3, 7], L10n.t("Submediant (relative minor)", de: "Tonika-Parallele (Moll)")),
            ("vii°", 11, [0, 3, 6], L10n.t("Leading-tone diminished – very tense", de: "Vermindert – sehr gespannt")),
        ]
    }
}

struct TheoryView: View {
    @AppStorage("theoryTab") private var tab: TheoryTab = .intervals
    @State private var root = 0
    /// Auswahl je Tab (sonst zeigt z. B. "Tonleitern" noch das Intervall von vorher)
    @State private var picks: [TheoryTab: String] = [.intervals: "Große Terz", .scales: "Dur", .chords: "Dur"]
    @State private var lit: Set<Int> = []         // gerade klingende Tasten
    @State private var inversion = 0
    @State private var extraTitle: String?
    @State private var extraPitches: [Int]?

    private var audio: AudioEngine { AppServices.shared.audio }
    private var fifths: Int { TheoryContent.fifths[root] }

    private var selected: TheoryItem {
        items.first { $0.id == picks[tab] } ?? items.first ?? TheoryContent.intervals[4]
    }

    private func clearExtra() {
        extraPitches = nil
        extraTitle = nil
    }

    private var items: [TheoryItem] {
        switch tab {
        case .intervals: return TheoryContent.intervals
        case .scales: return TheoryContent.scales
        case .chords: return TheoryContent.chords
        case .circle: return []
        }
    }

    /// Tonhöhen des aktuellen Elements (ab C4 + Grundton)
    private var pitches: [Int] {
        if let e = extraPitches { return e }
        var ps = selected.steps.map { 60 + root + $0 }
        if tab == .chords && inversion > 0 {
            for _ in 0..<min(inversion, ps.count - 1) { ps.append(ps.removeFirst() + 12) }
        }
        return ps
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                Picker("", selection: $tab) {
                    ForEach(TheoryTab.allCases) { Label($0.label, systemImage: $0.icon).tag($0) }
                }
                .pickerStyle(.segmented).labelsHidden().frame(width: 520)
                Spacer()
                Text(L10n.t("Root", de: "Grundton")).font(.callout).foregroundStyle(.secondary)
                rootPicker
            }
            .padding(14)
            Divider()
            if tab == .circle {
                ScrollView {
                    circleOfFifths
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                }
            } else {
                HStack(alignment: .top, spacing: 0) {
                    list.frame(width: 300)
                    Divider()
                    detail
                }
            }
        }
        .navigationTitle(L10n.t("Music Theory", de: "Musiktheorie"))
        .onChange(of: tab) { _, _ in
            clearExtra()
            inversion = 0
            lit = []
        }
    }

    private var rootPicker: some View {
        HStack(spacing: 3) {
            ForEach(0..<12, id: \.self) { r in
                Button {
                    root = r
                    clearExtra()
                    play()
                } label: {
                    Text(TheoryContent.roots[r])
                        .font(.callout.weight(root == r ? .bold : .regular))
                        .frame(width: 34, height: 26)
                        .background(RoundedRectangle(cornerRadius: 6)
                            .fill(root == r ? Color.accentColor : (KeyLayout.isBlack(r) ? Color.black.opacity(0.5) : Color.white.opacity(0.08))))
                        .foregroundStyle(root == r ? .white : .primary)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var list: some View {
        List(items, selection: Binding<String?>(get: { picks[tab] }, set: { id in
            guard let id else { return }
            picks[tab] = id
            clearExtra()
            inversion = 0
            play()
        })) { it in
            HStack {
                Text(it.title).font(.body.weight(.medium))
                Spacer()
                if tab == .intervals { Text("\(it.steps[1]) \(L10n.t("st", de: "HT"))").font(.caption.monospacedDigit()).foregroundStyle(.secondary) }
            }
            .tag(it.id)
            .padding(.vertical, 3)
        }
    }

    private func name(_ p: Int) -> String {
        let s = Score.spell(p, fifths: fifths)
        return Score.germanName(diatonic: s.diatonic, alter: s.alter)
    }

    private var detail: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(extraTitle ?? (L10n.isGerman ? "\(TheoryContent.roots[root])-\(selected.title)" : "\(TheoryContent.roots[root]) \(selected.title)"))
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                Text(extraPitches == nil ? selected.info : "")
                    .font(.title3).foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                // Klaviatur mit markierten Tönen
                TheoryKeyboard(pitches: pitches, lit: lit, name: name)
                    .frame(height: 150)

                // Notennamen als große Kärtchen, mit Halb-/Ganzton-Schritten dazwischen
                HStack(spacing: 6) {
                    ForEach(Array(pitches.enumerated()), id: \.offset) { k, p in
                        if k > 0, tab == .scales {
                            let d = p - pitches[k - 1]
                            Text(d == 1 ? "½" : d == 2 ? "1" : "\(d)")
                                .font(.caption.bold())
                                .foregroundStyle(d == 1 ? .orange : .secondary)
                        }
                        Text(name(p))
                            .font(.title3.bold())
                            .frame(minWidth: 44, minHeight: 40)
                            .background(RoundedRectangle(cornerRadius: 8).fill(lit.contains(p) ? Color.accentColor : Color.white.opacity(0.08)))
                    }
                }
                if tab == .scales { Text(L10n.t("1 = whole step, ½ = half step", de: "1 = Ganztonschritt, ½ = Halbtonschritt")).font(.caption).foregroundStyle(.secondary) }

                HStack(spacing: 10) {
                    Button { play() } label: {
                        Label(tab == .chords && extraPitches == nil ? L10n.t("Arpeggiate", de: "Nacheinander") : L10n.t("Listen", de: "Anhören"), systemImage: "play.fill").frame(minWidth: 120, minHeight: 30)
                    }
                    .buttonStyle(.borderedProminent)
                    if tab != .scales {
                        Button { playTogether() } label: { Label(L10n.t("Together", de: "Zusammen"), systemImage: "square.stack.3d.up.fill").frame(minWidth: 110, minHeight: 30) }
                            .buttonStyle(.bordered)
                    }
                    if tab == .chords && extraPitches == nil {
                        Picker(L10n.t("Inversion", de: "Umkehrung"), selection: $inversion) {
                            Text(L10n.t("Root Position", de: "Grundstellung")).tag(0)
                            Text(L10n.t("1st Inversion", de: "1. Umkehrung")).tag(1)
                            Text(L10n.t("2nd Inversion", de: "2. Umkehrung")).tag(2)
                            if selected.steps.count > 3 { Text(L10n.t("3rd Inversion", de: "3. Umkehrung")).tag(3) }
                        }
                        .frame(width: 210)
                        .onChange(of: inversion) { _, _ in playTogether() }
                    }
                }

                if tab == .chords { degreesSection }
                if tab == .intervals {
                    Text(L10n.t("Tip: play the interval back on your piano and sing along – that's the fastest way to internalize it.",
                                de: "Tipp: Spiel das Intervall auf deinem Klavier nach und sing es mit – so merkst du es dir am schnellsten."))
                        .font(.callout).foregroundStyle(.secondary)
                }
            }
            .padding(24)
        }
    }

    private var degreesSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Divider()
            Text(L10n.t("Chords in \(TheoryContent.roots[root]) Major (Scale Degrees)", de: "Akkorde in \(TheoryContent.roots[root])-Dur (Stufen)")).font(.headline)
            Text(L10n.t("The notes of a scale form 7 diatonic triads. I, IV, and V are the core three – enough to accompany countless songs.",
                        de: "Aus den Tönen einer Tonleiter entstehen 7 Dreiklänge. I, IV und V sind die wichtigsten – damit kannst du viele Lieder begleiten."))
                .font(.callout).foregroundStyle(.secondary)
            HStack(spacing: 8) {
                ForEach(TheoryContent.degrees, id: \.roman) { d in
                    let ps = d.quality.map { 60 + root + d.offset + $0 }
                    Button {
                        extraTitle = L10n.isGerman
                            ? "Stufe \(d.roman): \(name(ps[0]))\(d.quality == [0, 3, 7] ? "-Moll" : d.quality == [0, 3, 6] ? " vermindert" : "-Dur")"
                            : "Degree \(d.roman): \(name(ps[0])) \(d.quality == [0, 3, 7] ? "Minor" : d.quality == [0, 3, 6] ? "Diminished" : "Major")"
                        extraPitches = ps
                        playTogether()
                    } label: {
                        VStack(spacing: 2) {
                            Text(d.roman).font(.title3.bold())
                            Text(name(ps[0]) + (d.quality == [0, 4, 7] ? "" : d.quality == [0, 3, 7] ? "m" : "°")).font(.caption)
                        }
                        .frame(width: 62, height: 50)
                    }
                    .buttonStyle(.bordered)
                    .tint(["I", "IV", "V"].contains(d.roman) ? .accentColor : .secondary)
                    .help(d.name)
                }
            }
            HStack(spacing: 8) {
                Text(L10n.t("Play cadence:", de: "Kadenz anhören:")).font(.callout)
                Button("I – IV – V – I") { playProgression([0, 5, 7, 0], qualities: [[0, 4, 7], [0, 4, 7], [0, 4, 7], [0, 4, 7]]) }
                Button("Pop: I – V – vi – IV") { playProgression([0, 7, 9, 5], qualities: [[0, 4, 7], [0, 4, 7], [0, 3, 7], [0, 4, 7]]) }
            }
            .buttonStyle(.bordered)
        }
    }

    // MARK: Quintenzirkel

    private var circleOfFifths: some View {
        HStack(alignment: .top, spacing: 30) {
            circleDial


            VStack(alignment: .leading, spacing: 14) {
                Text(L10n.t("\(TheoryContent.roots[root]) Major", de: "\(TheoryContent.roots[root])-Dur")).font(.system(size: 30, weight: .bold, design: .rounded))
                let f = fifths
                Text(f == 0
                     ? L10n.t("No sharps or flats", de: "Keine Vorzeichen")
                     : L10n.t(
                        "\(abs(f)) \(f > 0 ? (abs(f) == 1 ? "sharp" : "sharps") : (abs(f) == 1 ? "flat" : "flats"))",
                        de: "\(abs(f)) \(f > 0 ? (abs(f) == 1 ? "Kreuz" : "Kreuze") : (abs(f) == 1 ? "B" : "Bs"))"
                     ))
                    .font(.title2)
                if f != 0 {
                    let order = L10n.isGerman
                        ? (f > 0 ? ["Fis", "Cis", "Gis", "Dis", "Ais", "Eis"] : ["B", "Es", "As", "Des", "Ges", "Ces"])
                        : (f > 0 ? ["F♯", "C♯", "G♯", "D♯", "A♯", "E♯"] : ["B♭", "E♭", "A♭", "D♭", "G♭", "C♭"])
                    Text(L10n.t("Key signature: ", de: "Vorzeichen: ") + order.prefix(abs(f)).joined(separator: ", ")).font(.title3).foregroundStyle(.secondary)
                }
                Text(L10n.t("Relative minor: \(TheoryContent.minorRoots[(root + 9) % 12]) minor (same key signature)",
                            de: "Paralleles Moll: \(TheoryContent.minorRoots[(root + 9) % 12])-Moll (gleiche Vorzeichen)"))
                    .foregroundStyle(.secondary)
                TheoryKeyboard(pitches: TheoryContent.scales[0].steps.map { 60 + root + $0 }, lit: lit, name: name)
                    .frame(height: 130)
                Button { play(TheoryContent.scales[0].steps.map { 60 + root + $0 }) } label: {
                    Label(L10n.t("Play Scale", de: "Tonleiter anhören"), systemImage: "play.fill")
                }
                .buttonStyle(.borderedProminent)
                Text(L10n.t(
                    "Tip: moving clockwise (up a fifth) adds one sharp each step; counter-clockwise adds one flat.\nOrder of sharps: F♯, C♯, G♯, D♯, A♯, E♯ (\"Father Charles Goes Down And Ends Battle\") · Flats: reverse!",
                    de: "Merksatz: Im Uhrzeigersinn kommt mit jedem Schritt (eine Quinte höher) ein Kreuz dazu – gegen den Uhrzeigersinn ein B.\nKreuze: „Geh Du Alter Esel Hole Fische“ (G, D, A, E, H, Fis) · Bs: „Frische Brötchen Essen Asse Des Gesangs“"
                ))
                    .font(.callout).foregroundStyle(.secondary)
                    .frame(maxWidth: 700, alignment: .leading)
            }
        }
        .padding(24)
    }

    /// Zifferblatt mit fester Größe (kein GeometryReader – der lieferte beim Aufbau ungültige Maße)
    private var circleDial: some View {
        let size: CGFloat = 440
        let c = CGPoint(x: size / 2, y: size / 2)
        return ZStack {
            Circle().stroke(Color.white.opacity(0.12), lineWidth: 1).frame(width: size * 0.86, height: size * 0.86).position(c)
            Circle().stroke(Color.white.opacity(0.08), lineWidth: 1).frame(width: size * 0.52, height: size * 0.52).position(c)
            ForEach(0..<12, id: \.self) { k in
                let pc = (k * 7) % 12
                let ang = Double(k) / 12 * 2 * .pi - .pi / 2
                let outer = CGPoint(x: c.x + CGFloat(cos(ang)) * size * 0.43, y: c.y + CGFloat(sin(ang)) * size * 0.43)
                let inner = CGPoint(x: c.x + CGFloat(cos(ang)) * size * 0.26, y: c.y + CGFloat(sin(ang)) * size * 0.26)
                let minor = (pc + 9) % 12
                Button { selectKey(pc) } label: {
                    Text(TheoryContent.roots[pc])
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .frame(width: 54, height: 54)
                        .background(Circle().fill(root == pc ? Color.accentColor : Color.white.opacity(0.08)))
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .position(outer)
                Button { selectKey(minor, minorKey: true) } label: {
                    Text(TheoryContent.minorRoots[minor])
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .frame(width: 40, height: 40)
                        .background(Circle().fill(root == (minor + 3) % 12 ? Color.accentColor.opacity(0.45) : Color.white.opacity(0.05)))
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .position(inner)
            }
            Text(L10n.t("Major outer\nminor inner", de: "Dur außen\nmoll innen")).font(.caption).multilineTextAlignment(.center).foregroundStyle(.secondary).position(c)
        }
        .frame(width: size, height: size)
    }

    private func selectKey(_ pc: Int, minorKey: Bool = false) {
        root = minorKey ? (pc + 3) % 12 : pc
        let base = minorKey ? TheoryContent.scales[1].steps.map { 60 + pc + $0 } : TheoryContent.scales[0].steps.map { 60 + pc + $0 }
        play(base)
    }

    // MARK: Klang

    private func play(_ ps: [Int]? = nil) {
        let seq = ps ?? pitches
        let gap = tab == .scales || seq.count > 4 ? 0.28 : 0.45
        for (k, p) in seq.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(k) * gap) {
                audio.preview(UInt8(p), duration: gap * 1.6)
                lit = [p]
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(seq.count) * gap + 0.3) { lit = [] }
    }

    private func playTogether() {
        let ps = Array(Set(pitches)).sorted()
        for p in ps { audio.preview(UInt8(p), duration: 1.4) }
        lit = Set(ps)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) { lit = [] }
    }

    private func playProgression(_ offsets: [Int], qualities: [[Int]]) {
        for (k, o) in offsets.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(k) * 0.9) {
                let ps = qualities[k].map { 60 + root + o + $0 }.map { $0 > 76 ? $0 - 12 : $0 }
                for p in ps { audio.preview(UInt8(p), duration: 0.85) }
                lit = Set(ps)
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(offsets.count) * 0.9) { lit = [] }
    }
}

/// Klaviatur (C4–C6) mit hervorgehobenen Tönen und Namen
struct TheoryKeyboard: View {
    let pitches: [Int]
    let lit: Set<Int>
    let name: (Int) -> String

    var body: some View {
        Canvas { ctx, size in
            let lo = 60, hi = max(84, (pitches.max() ?? 72) + 1)
            let layout = KeyLayout(range: lo...hi, width: size.width)
            let set = Set(pitches)
            KeyboardPainter.draw(ctx, rect: CGRect(origin: .zero, size: size), layout: layout, color: { p in
                if lit.contains(p) { return Color.accentColor }
                if set.contains(p) { return p == pitches.first ? Color.orange.opacity(0.85) : Color.rightHand.opacity(0.7) }
                return nil
            }, label: { p in set.contains(p) ? name(p) : (p % 12 == 0 ? "C\(p / 12 - 1)" : nil) })
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .accessibilityLabel(L10n.t("Keyboard: ", de: "Klaviatur: ") + pitches.map(name).joined(separator: ", "))
    }
}

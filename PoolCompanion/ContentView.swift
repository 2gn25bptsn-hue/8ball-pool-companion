
import SwiftUI

struct ContentView: View {
    @State private var selectedMode = "Legit"
    @State private var coins = 250000
    @State private var cash = 500
    @State private var power = 70.0
    @State private var spin = 0.0
    @State private var guidelineLength = 70.0

    private let modes = ["Legit", "Pro", "Rage", "Cheto"]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.035, green: 0.045, blue: 0.075)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        header
                        currencyPanel
                        modePanel
                        practicePanel
                        cuePanel
                        settingsPanel
                    }
                    .padding()
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("8 BALL")
                .font(.system(size: 34, weight: .black))
                .foregroundStyle(.white)

            Text("POOL COMPANION")
                .font(.headline.weight(.bold))
                .foregroundStyle(.cyan)

            Text("YOUR PERSONAL PRACTICE ARENA")
                .font(.caption)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var currencyPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("SANDBOX WALLET")

            HStack {
                currencyValue("COINS", value: "\(coins)", color: .yellow)
                Spacer()
                currencyValue("CASH", value: "\(cash)", color: .green)
            }

            HStack {
                Button("+ 10K Coins") { coins += 10_000 }
                Button("+ 100 Cash") { cash += 100 }
            }
            .buttonStyle(.borderedProminent)
            .tint(.cyan)
        }
        .panelStyle()
    }

    private var modePanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("PRACTICE MODES")

            ForEach(modes, id: \.self) { mode in
                Button {
                    selectedMode = mode
                } label: {
                    HStack {
                        Text(mode.uppercased())
                            .fontWeight(.bold)
                        Spacer()
                        if selectedMode == mode {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.cyan)
                        }
                    }
                    .padding()
                    .background(
                        selectedMode == mode
                        ? Color.cyan.opacity(0.18)
                        : Color.white.opacity(0.05)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                .foregroundStyle(.white)
            }

            Text("Selected: \(selectedMode) — standalone practice simulation")
                .font(.caption)
                .foregroundStyle(.gray)
        }
        .panelStyle()
    }

    private var practicePanel: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("SHOT LAB")

            sliderRow("Shot Power", value: $power)
            sliderRow("Spin", value: $spin, range: -100...100)
            sliderRow("Guideline Length", value: $guidelineLength)

            Text("Power: \(Int(power))%  •  Spin: \(Int(spin))  •  Guide: \(Int(guidelineLength))%")
                .font(.caption)
                .foregroundStyle(.cyan)

            Text("Practice controls are simulated inside this app.")
                .font(.caption)
                .foregroundStyle(.gray)
        }
        .panelStyle()
    }

    private var cuePanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("CUE COLLECTION")

            HStack {
                Image(systemName: "scope")
                    .font(.largeTitle)
                    .foregroundStyle(.cyan)

                VStack(alignment: .leading) {
                    Text("Starter Cue")
                        .font(.headline)
                    Text("Level 1 • Practice edition")
                        .font(.caption)
                        .foregroundStyle(.gray)
                }

                Spacer()

                Text("OWNED")
                    .font(.caption.bold())
                    .foregroundStyle(.green)
            }
        }
        .panelStyle()
    }

    private var settingsPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("ADVANCED SETTINGS")

            NavigationLink("Account Simulator") {
                AccountSimulatorView(coins: $coins, cash: $cash)
            }
            .foregroundStyle(.cyan)

            NavigationLink("About & Import / Export") {
                ImportExportView()
            }
            .foregroundStyle(.cyan)
        }
        .panelStyle()
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline.weight(.heavy))
            .foregroundStyle(.white)
    }

    private func currencyValue(
        _ title: String,
        value: String,
        color: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption.bold())
                .foregroundStyle(.gray)
            Text(value)
                .font(.title2.bold())
                .foregroundStyle(color)
        }
    }

    private func sliderRow(
        _ title: String,
        value: Binding<Double>,
        range: ClosedRange<Double> = 0...100
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                Spacer()
                Text("\(Int(value.wrappedValue))")
                    .foregroundStyle(.cyan)
            }
            Slider(value: value, in: range)
                .tint(.cyan)
        }
        .foregroundStyle(.white)
    }
}

struct AccountSimulatorView: View {
    @Binding var coins: Int
    @Binding var cash: Int

    var body: some View {
        Form {
            Section("Fictional account values") {
                Stepper("Coins: \(coins)", value: $coins, in: 0...999_999_999)
                Stepper("Cash: \(cash)", value: $cash, in: 0...999_999)
            }

            Section {
                Text("These values exist only in this companion app. They do not change your real game account.")
                    .font(.caption)
            }
        }
        .navigationTitle("Account Simulator")
    }
}

struct ImportExportView: View {
    var body: some View {
        Form {
            Section("Data tools") {
                Text("Import and export support will be added in a later step.")
                Text("This app is a standalone companion, not a game modification.")
            }
        }
        .navigationTitle("Import / Export")
    }
}

extension View {
    func panelStyle() -> some View {
        self
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white.opacity(0.055))
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Color.cyan.opacity(0.2), lineWidth: 1)
            }
    }
}

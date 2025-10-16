import SwiftUI
import FamilyControls

struct ContentView: View {
    @EnvironmentObject var appBlocker: AppBlockerManager
    @EnvironmentObject var problemManager: ProblemManager

    var body: some View {
        NavigationView {
            ZStack {
                if appBlocker.authorizationStatus != .authorized {
                    AuthorizationView()
                } else if problemManager.currentProblem == nil {
                    DifficultySelectionView()
                } else {
                    ProblemSolvingView()
                }
            }
            .navigationTitle("LeetLock")
        }
    }
}

struct AuthorizationView: View {
    @EnvironmentObject var appBlocker: AppBlockerManager

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "lock.shield")
                .font(.system(size: 80))
                .foregroundColor(.blue)

            Text("Welcome to LeetLock")
                .font(.title)
                .fontWeight(.bold)

            Text("Solve a LeetCode problem before accessing social media apps")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)

            Button(action: {
                Task {
                    await appBlocker.requestAuthorization()
                }
            }) {
                Text("Grant Screen Time Permissions")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .padding(.top, 20)

            Text("This app requires Screen Time permissions to block apps")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
    }
}

struct DifficultySelectionView: View {
    @EnvironmentObject var appBlocker: AppBlockerManager
    @EnvironmentObject var problemManager: ProblemManager

    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 10) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.red)

                Text("Social Media Blocked")
                    .font(.title2)
                    .fontWeight(.bold)

                Text("Choose a difficulty level to unlock")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 40)

            VStack(spacing: 15) {
                DifficultyButton(
                    difficulty: .easy,
                    color: .green,
                    icon: "star.fill"
                )

                DifficultyButton(
                    difficulty: .medium,
                    color: .orange,
                    icon: "star.leadinghalf.filled"
                )

                DifficultyButton(
                    difficulty: .hard,
                    color: .red,
                    icon: "flame.fill"
                )
            }
            .padding(.horizontal)

            Spacer()

            if !appBlocker.isBlocking {
                VStack(spacing: 10) {
                    Text("Apps Currently Unlocked")
                        .font(.subheadline)
                        .foregroundColor(.green)

                    Button(action: {
                        appBlocker.blockSocialMediaApps()
                    }) {
                        Text("Lock Apps Again")
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .foregroundColor(.red)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
            }
        }
        .padding()
    }
}

struct DifficultyButton: View {
    let difficulty: Difficulty
    let color: Color
    let icon: String
    @EnvironmentObject var problemManager: ProblemManager

    var body: some View {
        Button(action: {
            problemManager.selectRandomProblem(difficulty: difficulty)
        }) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)

                Text(difficulty.rawValue)
                    .font(.title3)
                    .fontWeight(.semibold)

                Spacer()

                Image(systemName: "arrow.right")
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(color.opacity(0.15))
            .foregroundColor(color)
            .cornerRadius(15)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppBlockerManager())
        .environmentObject(ProblemManager())
}

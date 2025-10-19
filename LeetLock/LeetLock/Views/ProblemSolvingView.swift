import SwiftUI

struct ProblemSolvingView: View {
    @EnvironmentObject var appBlocker: AppBlockerManager
    @EnvironmentObject var problemManager: ProblemManager
    @State private var showSuccessAlert = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if let problem = problemManager.currentProblem {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(problem.title)
                                .font(.title2)
                                .fontWeight(.bold)

                            Spacer()

                            DifficultyBadge(difficulty: problem.difficulty)
                        }

                        Text("Problem #\(problem.id)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemBackground))

                    // Description
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Description")
                            .font(.headline)

                        Text(problem.description)
                            .font(.body)
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Examples
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Examples")
                            .font(.headline)

                        ForEach(problem.examples.indices, id: \.self) { index in
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Example \(index + 1):")
                                    .fontWeight(.semibold)

                                Text("Input: \(problem.examples[index].input)")
                                    .font(.system(.body, design: .monospaced))

                                Text("Output: \(problem.examples[index].output)")
                                    .font(.system(.body, design: .monospaced))

                                if let explanation = problem.examples[index].explanation {
                                    Text("Explanation: \(explanation)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding()
                            .background(Color(.tertiarySystemBackground))
                            .cornerRadius(8)
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Constraints
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Constraints")
                            .font(.headline)

                        ForEach(problem.constraints, id: \.self) { constraint in
                            HStack(alignment: .top) {
                                Text("•")
                                Text(constraint)
                                    .font(.caption)
                            }
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Code Editor
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Solution")
                            .font(.headline)

                        TextEditor(text: $problemManager.userSolution)
                            .font(.system(.body, design: .monospaced))
                            .frame(minHeight: 200)
                            .padding(8)
                            .background(Color(.tertiarySystemBackground))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // Validation Result
                    if let result = problemManager.validationResult {
                        switch result {
                        case .success:
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                                Text("Solution accepted! Social media unlocked!")
                                    .fontWeight(.semibold)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(10)
                            .padding(.horizontal)

                        case .failure(let message):
                            HStack {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.red)
                                Text(message)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(10)
                            .padding(.horizontal)
                        }
                    }

                    // Action Buttons
                    HStack(spacing: 15) {
                        Button(action: {
                            problemManager.resetProblem()
                        }) {
                            Text("Cancel")
                                .fontWeight(.medium)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.systemGray5))
                                .foregroundColor(.primary)
                                .cornerRadius(10)
                        }

                        Button(action: {
                            problemManager.validateSolution()
                        }) {
                            if problemManager.isValidating {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle())
                                    .frame(maxWidth: .infinity)
                                    .padding()
                            } else {
                                Text("Submit Solution")
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                        .disabled(problemManager.isValidating)
                    }
                    .padding(.horizontal)
                    .padding(.bottom)
                }
            }
        }
        .onChange(of: problemManager.validationResult) { _, newValue in
            if case .success = newValue {
                // Unlock social media apps
                appBlocker.unblockSocialMediaApps()
                showSuccessAlert = true

                // Reset after a delay
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    problemManager.resetProblem()
                }
            }
        }
        .alert("Success!", isPresented: $showSuccessAlert) {
            Button("OK") {
                showSuccessAlert = false
            }
        } message: {
            Text("Great job! Social media apps are now unlocked.")
        }
    }
}

struct DifficultyBadge: View {
    let difficulty: Difficulty

    var color: Color {
        switch difficulty {
        case .easy: return .green
        case .medium: return .orange
        case .hard: return .red
        }
    }

    var body: some View {
        Text(difficulty.rawValue)
            .font(.caption)
            .fontWeight(.semibold)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(color.opacity(0.15))
            .foregroundColor(color)
            .cornerRadius(8)
    }
}

#Preview {
    ProblemSolvingView()
        .environmentObject(AppBlockerManager())
        .environmentObject({
            let manager = ProblemManager()
            manager.selectRandomProblem(difficulty: .medium)
            return manager
        }())
}

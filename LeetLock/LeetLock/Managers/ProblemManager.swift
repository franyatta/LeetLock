import Foundation
import Combine

class ProblemManager: ObservableObject {
    @Published var currentProblem: Problem?
    @Published var selectedDifficulty: Difficulty?
    @Published var userSolution: String = ""
    @Published var isValidating: Bool = false
    @Published var validationResult: ValidationResult?

    private var problems: [Problem] = Problem.sampleProblems

    enum ValidationResult: Equatable {
        case success
        case failure(message: String)
    }

    func selectRandomProblem(difficulty: Difficulty) {
        let filteredProblems = problems.filter { $0.difficulty == difficulty }
        currentProblem = filteredProblems.randomElement()
        selectedDifficulty = difficulty

        if let problem = currentProblem {
            userSolution = problem.functionSignature
        }
    }

    func validateSolution() {
        guard let problem = currentProblem else { return }

        isValidating = true
        validationResult = nil

        // Simple validation: Check if the user has modified the code
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }

            // For demo purposes, we'll do basic validation
            // In a real app, you'd need to run the code against test cases
            let hasModifiedCode = self.userSolution != problem.functionSignature
            let hasReturnStatement = self.userSolution.contains("return")
            let isNotEmpty = self.userSolution.trimmingCharacters(in: .whitespacesAndNewlines).count > problem.functionSignature.count

            if hasModifiedCode && hasReturnStatement && isNotEmpty {
                self.validationResult = .success
            } else {
                self.validationResult = .failure(message: "Please implement a valid solution with a return statement.")
            }

            self.isValidating = false
        }
    }

    func resetProblem() {
        currentProblem = nil
        selectedDifficulty = nil
        userSolution = ""
        validationResult = nil
    }
}

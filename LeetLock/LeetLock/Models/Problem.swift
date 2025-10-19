import Foundation

enum Difficulty: String, CaseIterable, Codable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"

    var color: String {
        switch self {
        case .easy: return "green"
        case .medium: return "orange"
        case .hard: return "red"
        }
    }
}

struct Problem: Identifiable, Codable {
    let id: Int
    let title: String
    let difficulty: Difficulty
    let description: String
    let examples: [Example]
    let constraints: [String]
    let testCases: [TestCase]
    let functionSignature: String

    struct Example: Codable {
        let input: String
        let output: String
        let explanation: String?
    }

    struct TestCase: Codable {
        let input: String
        let expectedOutput: String
    }
}

extension Problem {
    static let sampleProblems: [Problem] = [
        Problem(
            id: 1,
            title: "Two Sum",
            difficulty: .easy,
            description: "Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target. You may assume that each input would have exactly one solution, and you may not use the same element twice.",
            examples: [
                Example(input: "nums = [2,7,11,15], target = 9", output: "[0,1]", explanation: "Because nums[0] + nums[1] == 9, we return [0, 1]."),
                Example(input: "nums = [3,2,4], target = 6", output: "[1,2]", explanation: nil)
            ],
            constraints: [
                "2 <= nums.length <= 10^4",
                "-10^9 <= nums[i] <= 10^9",
                "-10^9 <= target <= 10^9",
                "Only one valid answer exists."
            ],
            testCases: [
                TestCase(input: "[2,7,11,15],9", expectedOutput: "[0,1]"),
                TestCase(input: "[3,2,4],6", expectedOutput: "[1,2]"),
                TestCase(input: "[3,3],6", expectedOutput: "[0,1]")
            ],
            functionSignature: "func twoSum(_ nums: [Int], _ target: Int) -> [Int] {\n    // Your code here\n}"
        ),
        Problem(
            id: 13,
            title: "Roman to Integer",
            difficulty: .easy,
            description: "Roman numerals are represented by seven different symbols: I, V, X, L, C, D and M. Given a roman numeral, convert it to an integer.",
            examples: [
                Example(input: "s = \"III\"", output: "3", explanation: "III = 3"),
                Example(input: "s = \"LVIII\"", output: "58", explanation: "L = 50, V= 5, III = 3")
            ],
            constraints: [
                "1 <= s.length <= 15",
                "s contains only the characters ('I', 'V', 'X', 'L', 'C', 'D', 'M').",
                "It is guaranteed that s is a valid roman numeral in the range [1, 3999]."
            ],
            testCases: [
                TestCase(input: "III", expectedOutput: "3"),
                TestCase(input: "LVIII", expectedOutput: "58"),
                TestCase(input: "MCMXCIV", expectedOutput: "1994")
            ],
            functionSignature: "func romanToInt(_ s: String) -> Int {\n    // Your code here\n}"
        ),
        Problem(
            id: 15,
            title: "3Sum",
            difficulty: .medium,
            description: "Given an integer array nums, return all the triplets [nums[i], nums[j], nums[k]] such that i != j, i != k, and j != k, and nums[i] + nums[j] + nums[k] == 0. Notice that the solution set must not contain duplicate triplets.",
            examples: [
                Example(input: "nums = [-1,0,1,2,-1,-4]", output: "[[-1,-1,2],[-1,0,1]]", explanation: nil),
                Example(input: "nums = [0,1,1]", output: "[]", explanation: "The only possible triplet does not sum up to 0."),
                Example(input: "nums = [0,0,0]", output: "[[0,0,0]]", explanation: "The only possible triplet sums up to 0.")
            ],
            constraints: [
                "3 <= nums.length <= 3000",
                "-10^5 <= nums[i] <= 10^5"
            ],
            testCases: [
                TestCase(input: "[-1,0,1,2,-1,-4]", expectedOutput: "[[-1,-1,2],[-1,0,1]]"),
                TestCase(input: "[0,1,1]", expectedOutput: "[]"),
                TestCase(input: "[0,0,0]", expectedOutput: "[[0,0,0]]")
            ],
            functionSignature: "func threeSum(_ nums: [Int]) -> [[Int]] {\n    // Your code here\n}"
        ),
        Problem(
            id: 5,
            title: "Longest Palindromic Substring",
            difficulty: .medium,
            description: "Given a string s, return the longest palindromic substring in s.",
            examples: [
                Example(input: "s = \"babad\"", output: "\"bab\"", explanation: "\"aba\" is also a valid answer."),
                Example(input: "s = \"cbbd\"", output: "\"bb\"", explanation: nil)
            ],
            constraints: [
                "1 <= s.length <= 1000",
                "s consist of only digits and English letters."
            ],
            testCases: [
                TestCase(input: "babad", expectedOutput: "bab"),
                TestCase(input: "cbbd", expectedOutput: "bb")
            ],
            functionSignature: "func longestPalindrome(_ s: String) -> String {\n    // Your code here\n}"
        ),
        Problem(
            id: 4,
            title: "Median of Two Sorted Arrays",
            difficulty: .hard,
            description: "Given two sorted arrays nums1 and nums2 of size m and n respectively, return the median of the two sorted arrays. The overall run time complexity should be O(log (m+n)).",
            examples: [
                Example(input: "nums1 = [1,3], nums2 = [2]", output: "2.00000", explanation: "merged array = [1,2,3] and median is 2."),
                Example(input: "nums1 = [1,2], nums2 = [3,4]", output: "2.50000", explanation: "merged array = [1,2,3,4] and median is (2 + 3) / 2 = 2.5.")
            ],
            constraints: [
                "nums1.length == m",
                "nums2.length == n",
                "0 <= m <= 1000",
                "0 <= n <= 1000",
                "1 <= m + n <= 2000",
                "-10^6 <= nums1[i], nums2[i] <= 10^6"
            ],
            testCases: [
                TestCase(input: "[1,3],[2]", expectedOutput: "2.0"),
                TestCase(input: "[1,2],[3,4]", expectedOutput: "2.5")
            ],
            functionSignature: "func findMedianSortedArrays(_ nums1: [Int], _ nums2: [Int]) -> Double {\n    // Your code here\n}"
        ),
        Problem(
            id: 23,
            title: "Merge k Sorted Lists",
            difficulty: .hard,
            description: "You are given an array of k linked-lists lists, each linked-list is sorted in ascending order. Merge all the linked-lists into one sorted linked-list and return it.",
            examples: [
                Example(input: "lists = [[1,4,5],[1,3,4],[2,6]]", output: "[1,1,2,3,4,4,5,6]", explanation: "The linked-lists are:\n[\n  1->4->5,\n  1->3->4,\n  2->6\n]\nmerging them into one sorted list:\n1->1->2->3->4->4->5->6")
            ],
            constraints: [
                "k == lists.length",
                "0 <= k <= 10^4",
                "0 <= lists[i].length <= 500",
                "-10^4 <= lists[i][j] <= 10^4"
            ],
            testCases: [
                TestCase(input: "[[1,4,5],[1,3,4],[2,6]]", expectedOutput: "[1,1,2,3,4,4,5,6]"),
                TestCase(input: "[]", expectedOutput: "[]"),
                TestCase(input: "[[]]", expectedOutput: "[]")
            ],
            functionSignature: "func mergeKLists(_ lists: [ListNode?]) -> ListNode? {\n    // Your code here\n}"
        )
    ]
}

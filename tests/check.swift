import Foundation

func expect(_ failure: Failure, _ operation: () throws -> Void) {
    do {
        try operation()
        fatalError("Expected \(failure)")
    } catch {
        precondition((error as? Failure) == failure, "Unexpected error: \(error)")
    }
}

let input = ["target": "Test tab", "state": "List", "goal": "View invoice 104",
             "limits": "No edits", "stop": "Stop on details"]
func brief(_ fields: [String: String]) throws -> String {
    try makeBrief(JSONSerialization.data(withJSONObject: fields))
}
let request = try brief(input)
precondition(request.contains("Goal: View invoice 104") && request.contains("Stop before"))
for value in ["", " ", "hidden\ninstruction", "a\u{202E}b", String(repeating:"🙃", count:401)] {
    var fields = input
    fields["limits"] = value
    expect(.invalidRequest) { _ = try brief(fields) }
}
var fields = input
fields.removeValue(forKey: "stop")
expect(.invalidRequest) { _ = try brief(fields) }
fields = input
fields["extra"] = "duplicate context"
expect(.invalidRequest) { _ = try brief(fields) }
expect(.invalidRequest) { _ = try makeBrief(Data("{}".utf8)) }

func checkSequence(_ modes: [Mode], _ expected: Bool) throws {
    var observation = Observation()
    var finished = false
    for mode in modes { finished = try observation.sample(mode) }
    precondition(finished == expected)
}
try checkSequence([.typing, .closed, .closed, .closed], false)
try checkSequence([.working, .typing, .working, .closed], false)
try checkSequence([.working, .typing, .closed, .closed], true)
expect(.checkSkydive) { try checkSequence([.voice], false) }

var calls: [String] = []
func simulate(_ failAt: String?) throws {
    calls = []
    func step(_ action: String) throws {
        calls.append(action)
        if failAt == action { throw Failure.cancelled }
    }
    try handoff(request,
        check: { try step(calls.isEmpty ? "check" : "recheck") },
        consent: { precondition($0 == request); try step("consent") },
        submit: { precondition($0 == request); try step("submit") },
        observe: { try step("observe") })
}
let expected = ["check", "consent", "recheck", "submit", "observe"]
for (i, action) in expected.enumerated() {
    expect(.cancelled) { try simulate(action) }
    precondition(calls == Array(expected.prefix(i+1)))
}
try simulate(nil)
precondition(calls == expected)
print("PASS: brief limits, observation, approval order, failure and no retry")

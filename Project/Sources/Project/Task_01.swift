
struct SecretEntrance {
    var currentPosition = 50
    var zeroCount = 0
    
    mutating func decode(code: String) -> Int {
        currentPosition = 50
        zeroCount = 0
        var lastPosition = 50
        
        let commands = code.split(separator: "\n").map { Command(String($0)) }
        for command in commands {
            switch command {
            case let .left(value):
                zeroCount += Int(value / 100)
                let offset = value % 100
                lastPosition = currentPosition
                currentPosition -= offset
                if lastPosition != 0 && currentPosition <= 0 {
                    zeroCount += 1
                }
                if currentPosition < 0 {
                    currentPosition += 100
                }
            case let .right(value):
                zeroCount += Int(value / 100)
                let offset = value % 100
                lastPosition = currentPosition
                currentPosition += offset
                if lastPosition != 0 && currentPosition >= 100 {
                    zeroCount += 1
                }
                if currentPosition > 99 {
                    currentPosition -= 100
                }
            }
        }
        return zeroCount
    }
    
    enum Command {
        case left(value: Int)
        case right(value: Int)
        
        init(_ string: String) {
            var string = string
            let character = string.removeFirst()
            switch character {
            case "R":
                let value = Int(string) ?? 0
                self = .right(value: value)
            case "L":
                let value = Int(string) ?? 0
                self = .left(value: value)
            default:
                fatalError("Unknown command: \(string)")
            }
        }
    }
}

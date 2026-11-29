import Foundation

@main
struct LayoutChecks {
    static func main() throws {
        let room = try RoomLayout.example.checked()
        precondition(room.blocks.count == 3)
        precondition(room.translation(for: .entrance).x == 0)
        precondition(room.translation(for: .left).x > 0 && room.translation(for: .right).x < 0)
        precondition(RoomLayout.Viewpoint.allCases.allSatisfy { room.translation(for: $0).y == 0 })
        func rejects(_ mutated: RoomLayout, _ expected: RoomLayout.LayoutError) {
            do { _ = try mutated.checked(); fatalError("invalid layout passed") }
            catch { precondition(error as? RoomLayout.LayoutError == expected) }
        }
        var invalid = room; invalid.width = .infinity; rejects(invalid, .invalidRoom)
        invalid = room; invalid.blocks[0].z = .nan; rejects(invalid, .invalidObject)
        invalid = room; invalid.blocks[0].x = 100; rejects(invalid, .outsideRoom)
        invalid = room; invalid.blocks = Array(repeating: room.blocks[0], count: 25)
        rejects(invalid, .tooManyObjects)
        print("8 layout assertions passed.")
    }
}

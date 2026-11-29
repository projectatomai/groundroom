#if os(visionOS)
import SwiftUI
import RealityKit
import Combine

@MainActor
final class WalkthroughState: ObservableObject {
    enum Phase: Equatable { case window, opening, immersive, closing }
    @Published var phase = Phase.window
    @Published var viewpoint = RoomLayout.Viewpoint.entrance
    @Published var openError = false
}

// Embedded by GroundroomApp on visionOS.
struct WalkthroughWindow: View {
    @ObservedObject var state: WalkthroughState
    @Environment(\.openImmersiveSpace) private var openSpace
    @Environment(\.dismissImmersiveSpace) private var dismissSpace

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Groundroom Walkthrough").font(.title2.bold())
            Text("Preview a sample room at life size with your surroundings visible. Stay in one comfortable spot and choose a viewpoint.")
                .foregroundStyle(.secondary)
            if state.phase == .immersive {
                Picker("Viewpoint", selection: $state.viewpoint) {
                    ForEach(RoomLayout.Viewpoint.allCases) { view in Text(view.rawValue).tag(view) }
                }
                Button("Exit walkthrough", systemImage: "xmark") {
                    state.phase = .closing
                    Task {
                        await dismissSpace()
                        state.phase = .window
                    }
                }
            } else {
                Button("Enter walkthrough", systemImage: "visionpro") {
                    state.openError = false
                    state.phase = .opening
                    state.viewpoint = .entrance
                    Task {
                        switch await openSpace(id: "groundroom-walkthrough") {
                        case .opened: state.phase = .immersive
                        case .userCancelled: state.phase = .window
                        default:
                            state.phase = .window
                            state.openError = true
                        }
                    }
                }
                .disabled(state.phase != .window)
            }
            if state.openError { Text("The walkthrough couldn’t open. Try again.").foregroundStyle(.secondary) }
        }
        .padding(32)
        .frame(maxWidth: 560, alignment: .leading)
    }
}

struct WalkthroughRoom: View {
    @ObservedObject var state: WalkthroughState

    var body: some View {
        RealityView { content in
            guard let room = try? RoomLayout.example.checked() else { return }
            let root = Entity()
            root.name = "groundroom-preview"
            root.position = room.translation(for: state.viewpoint)
            let width = Float(room.width), depth = Float(room.depth)
            let tone = SimpleMaterial(color: .systemTeal, isMetallic: false)
            for sign: Float in [-1, 1] {
                let side = ModelEntity(mesh: .generateBox(size: [0.025, 0.025, depth]), materials: [tone])
                side.position = [sign * width / 2, 0.013, 0]
                root.addChild(side)
                let edge = ModelEntity(mesh: .generateBox(size: [width, 0.025, 0.025]), materials: [tone])
                edge.position = [0, 0.013, sign * depth / 2]
                root.addChild(edge)
            }
            for (index, b) in room.blocks.enumerated() {
                let material = SimpleMaterial(color: index == 1 ? .systemBrown : .systemGray, isMetallic: false)
                let block = ModelEntity(mesh: .generateBox(size: [Float(b.width), Float(b.height), Float(b.depth)]),
                                        materials: [material])
                block.position = [Float(b.x), Float(b.height / 2), Float(b.z)]
                root.addChild(block)
            }
            content.add(root)
        } update: { content in
            if let root = content.entities.first(where: { $0.name == "groundroom-preview" }) {
                root.position = RoomLayout.example.translation(for: state.viewpoint)
            }
        }
        .onDisappear { state.phase = .window }
    }
}

#endif

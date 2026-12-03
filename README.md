# Groundroom

**Design your home and garden together.** Groundroom is an open-source native prototype for Mac, iPhone, iPad and Vision Pro. It starts with a house you can measure and edit, and a local workspace for trying planting layouts.

## Language: Rust first

Rust is our programming language of choice across all of our products, this one included. New apps, features, tools, services and firmware are written in Rust. Web pages may use HTML, CSS and JavaScript where a browser needs them, with Rust compiled to WebAssembly where it fits. Do not start new work in Swift or any other platform-only language.

Status: This app is written in Swift today. It is a candidate to port to Rust. Keep the working Swift code running until the port is planned; don't rewrite it piecemeal.

## The editor

![Groundroom Mac editor showing a measured house with surrounding plants, project controls and a planted site preview](docs/screenshots/groundroom-macos-native.png)

*Actual native SwiftUI render on Mac, using a fictional site. The [compact editor capture](docs/screenshots/groundroom-compact-native.png) is the same native UI rendered at a narrow width on Mac, not an iPhone screenshot.*

## What works now

1. Enter the width, depth, wall height, and roof rise for a starter house. Optionally open a local photo as a visual reference. Groundroom does **not** reconstruct the photo yet.
2. Place procedural trees, shrubs, and grass on the site. Click the canvas or enter coordinates, then rotate the view.
3. Save and reopen the layout as a local JSON document. Importing an existing STL is optional; confirm its units and up axis.
4. On Vision Pro, the **Sample walkthrough** tab opens an opt-in, life-size sample room in mixed immersion. Select fixed viewpoints and exit back to the window. It does **not** yet walk through your saved home, and headset comfort has not been tested.

## Build from source

Open `Groundroom.xcodeproj` in Xcode and choose one of these schemes:

| Scheme | Platform | Verified in this prototype |
| --- | --- | --- |
| `GroundroomMac` | macOS 14+ | Native SDK compile and link, core tests, native editor captures |
| `GroundroomMobile` | iOS and iPadOS 17+ | iPhone/iPad target compiles and links; no hardware or simulator run verified |
| `GroundroomVision` | visionOS 2+ | Window and sample immersion compile and link against device and simulator SDKs; immersive launch and headset movement not verified |

To repeat the source checks on a Mac with Xcode and these SDKs:

```sh
./tools/check.sh
```

The Xcode project uses a development bundle identifier. No signed installer, App Store submission, or TestFlight build is provided by this repository.

## Next

- Create measured, editable exterior proxies from a single photo and interior room layouts from multiple photos. Keep uncertain geometry visible and let users correct it.
- Add replaceable furniture, a sourced plant library, and simple reusable indoor and outdoor models.
- Use the same saved layout for a comfortable Vision Pro walkthrough, with explicit entry and exit and hardware verification.

## Privacy, license, and contributions

Manual design runs locally. The prototype has no login, cloud upload, or AI requests. Reference photos stay out of the saved plan; share a project file only when you intend to share its geometry. The prototype is for layout exploration, not measurements for construction.

Source is [MIT licensed](LICENSE). Start with the [project roles on Jobley](https://jobley.ai/volunteer/#open-garden-design). The primary website is planned for **groundroom.com**.

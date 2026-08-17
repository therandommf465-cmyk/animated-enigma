# Windows → GitHub Actions → iPhone IPA build

This project is prepared for a Windows workflow where GitHub's hosted macOS runner provides Xcode. Your Windows PC does not need Xcode.

## 1. Put the project on GitHub

Create a GitHub repository and upload the contents of this folder. The repository root should contain:

- `IslandPiPPrototype.xcodeproj/`
- `IslandPiPPrototype/`
- `IslandPiPPrototypeTests/`
- `.github/workflows/build-ios.yml`

Do not commit Apple ID passwords, certificates, provisioning profiles, private keys, or other signing secrets.

## 2. Run the cloud build

Open the repository on GitHub, then:

**Actions → Build unsigned iOS IPA → Run workflow**

The workflow uses a GitHub-hosted macOS runner and Apple's installed Xcode toolchain. It builds a physical-device (`iphoneos`) arm64-compatible archive with code signing disabled, then packages the resulting `.app` into an unsigned `.ipa`.

The workflow does not claim or perform Apple-ID signing.

## 3. Download the artifact

After the workflow finishes successfully:

**Actions → the completed workflow run → Artifacts → IslandPiPPrototype-unsigned-IPA**

Download and unzip the artifact. You should get:

`IslandPiPPrototype-unsigned.ipa`

## 4. Sideloadly

Open Sideloadly on Windows and select the generated `.ipa`. Use Sideloadly's normal Apple-ID signing/install flow for your connected iPhone 12.

If Sideloadly rejects the unsigned archive, keep the exact Sideloadly error. Do not modify the IPA randomly; the error will tell us what packaging/signing adjustment is needed.

## 5. Device target

The project is configured for:

- iOS 17.0 minimum
- iPhone device family
- arm64
- `iphoneos` archive
- Portrait-first UI

The app uses public AVKit/AVFoundation APIs only.

## 6. Important PiP limitation

This is an experiment, not a true system-wide Dynamic Island replacement. Public iOS PiP is a system-managed media window. The app cannot make a normal PiP window transparent, pin it to the iPhone 12 notch, or turn it into an arbitrary system overlay.

The first physical-device test is intended to establish exactly how useful the lightweight PiP prototype is on the iPhone 12.

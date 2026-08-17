# IslandPiPPrototype — files-only upload

This package intentionally contains **files only** (no folders), for upload interfaces that do not let you select directories.

Each original relative path is encoded into the filename using `__`.

After downloading/uploading the files, run:

    powershell -ExecutionPolicy Bypass -File .\RECONSTRUCT_PROJECT.ps1

That recreates the original Xcode project folder structure.

IMPORTANT:
- The GitHub Actions workflow must ultimately exist at `.github/workflows/build-ios.yml`.
- After reconstruction, the project is back to its normal Xcode structure.
- Do not rename the encoded files before running the reconstruction script.

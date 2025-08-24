
# PerachAR – Xcode Project (PC-only path via Xcode Cloud)

1) Create a **private GitHub repo** and upload this whole folder.
2) App Store Connect → PerachAR → **Xcode Cloud** → *Create Workflow* → connect your GitHub.
3) Select `PerachAR.xcodeproj` and scheme `PerachAR`.
4) Signing: **Automatically manage signing**. App: **com.rogtech.perachar**.
5) Post-action: **Distribute to TestFlight**.
6) Run the workflow. After processing, invite internal testers in the **TestFlight** tab.

Notes:
- Deployment: iOS 16, **iPhone only**.
- Info.plist has Camera/Location usage + required device capabilities.
- Team ID is placeholder `XXXXXXXXXX`. Xcode Cloud will use your team; if needed, edit PBX to your 10-char Team ID.

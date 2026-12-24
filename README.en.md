<p align="center">
  <img src="assets/hyperbreak.svg" width="84" height="84" alt="HyperBreak">
</p>

<h1 align="center">HyperBreak</h1>

<p align="center">
  A clean, intuitive Android security validation app maintained by AwesomeHyper<br>
  <a href="README.md">简体中文</a> · <a href="https://github.com/AwesomeHyper/HyperBreak/releases">Releases</a> · <a href="https://github.com/AwesomeHyper/HyperBreak/issues">Issues</a> · <a href="HyperBreak-Cert/README.md">Verify APK signature</a>
</p>

**HyperBreak** brings the user interface, device connection service and runtime components into a single Android APK. Installing one package gives you the complete app without manually assembling separate modules. It offers both MIUIX and COUI visual styles and can switch between them at any time in Settings.

> [!IMPORTANT]
> **Experimental stage:** HyperBreak is still a security research and experimental project, and no official Release has been published yet. Use it only on devices **you own or are explicitly authorized to test**. System-level operations can cause unexpected reboots or data loss. Back up important data first.
>
> **Download status:** [`Releases`](https://github.com/AwesomeHyper/HyperBreak/releases) currently has no official APK. The automatically generated `Source code (zip)` / `Source code (tar.gz)` archives on GitHub are **not installable APKs**. Once an official release is published, download only the `.apk` file from Releases and verify its signature as described below.

## What you can do with it

- **See real status at a glance:** The home status card shows the live service state with press feedback. You can enter the main flow only when the service is connected and ready. Action entries below the card adapt to stopped, not-ready, running, completed or failed states.
- **Guided USB and wireless setup:** Shows only the guide for your selected mode (6 steps for wireless, 4 for USB). Supports entering the pairing code directly in the notification or manually in the app. Pairing codes are consumed once in memory and cleared immediately, never written to logs, preferences, notification text or files.
- **Device-matched plans and post options:** Displays matching plans (`YY-<ID>` single-select checkboxes) and post-processing options (multi-select checkboxes). Manager icons come from the installed apps on your device. Unavailable items are greyed out with a reason and cannot be selected by mistake.
- **On-demand downloads with strict verification:** Downloads run only for selected options that need files. GitHub mirror acceleration is enabled by default (configurable in Settings), and file size plus SHA-256 are always verified. For NoMount VFS, HyperBreak matches your kernel branch (including `kg5` vs `kg6` for `android17-6.18`), extracts the matching `.ko` from the official release zip's `lkm/` folder and verifies it separately. When a kernel branch cannot be determined reliably, the option is safely disabled with an explanation.
- **Complete, neutral process logs:** View, search, follow, copy and export operation logs in real time to review what happened or share feedback.
- **Tools and diagnostics:** Centralized access to permission states, environment facts and diagnostic helpers.
- **Two UI styles and appearance controls:** Switch between MIUIX and COUI, dark mode, dynamic color and display size. Display size uses a single slider plus a tap-to-edit number field, with no stepper arrows. System reduced-motion and accessibility preferences are respected.
- **Developer team:** The About page shows the AwesomeHyper organization and individual member cards with avatars, accounts and roles.

## Requirements

| Item | Requirement |
| --- | --- |
| Application ID | `org.awesomehyper.hyperbreak` |
| Android version | Android 12 (API 31) or later |
| CPU architecture | Official builds target `arm64-v8a` (most ARM64 phones and tablets) |
| Permissions | Local network, notifications and wireless debugging pairing as needed by each feature. `WRITE_SECURE_SETTINGS` includes an in-app guide and copyable grant/revoke commands |

## Verify an APK before installing

Official APKs are signed with the AwesomeHyper certificate so you can verify authenticity offline:

1. **Install tools:** JDK 21, Android SDK Build Tools `37.0.0` and PowerShell 7. Set `JAVA_HOME` and `ANDROID_HOME`.
2. **Get the certificate folder:** Download [`HyperBreak-Cert/`](HyperBreak-Cert/README.md) from this repository (or download the repository archive and open that folder).
3. **Check the certificate fingerprint:** Confirm the SHA-256 of `AwesomeHyper.cer` equals:

   ```text
   2C44D19F51CABA41D553FE19B2C0ED94001F03FEBCDCC1F0EC55081627179888
   ```

4. **Run the verification script:**

   ```powershell
   cd HyperBreak-Cert
   ./Test-ReleaseSignature.ps1 -Apk "C:\path\to\your.apk"
   ```

   The script checks the signer certificate pin, package name `org.awesomehyper.hyperbreak`, non-debuggable build flags and 16 KiB alignment.

5. **Compare the APK SHA-256** with the hash published on the release page (once a Release is available):

   ```powershell
   (Get-FileHash -Algorithm SHA256 "C:\path\to\your.apk").Hash
   ```

> Signature verification proves the APK was signed by our key. Comparing the file SHA-256 proves the file is byte-for-byte identical to the published artifact.

## Privacy and safety boundaries

- **No pairing-code retention:** Wireless pairing codes live briefly in process memory, are consumed once and cleared, and never enter logs, notification text, files, routes or screenshots.
- **Minimal data collection:** The app does not collect personal identity data. Log export only happens when you trigger it; review logs before sharing in case they contain device identifiers.
- **Authorized use only:** Build-time stripping and path remapping raise the cost of static analysis but cannot make binaries unbreakable. Use HyperBreak only in trusted environments on authorized devices.

## Reporting issues

We welcome bug reports and suggestions on [GitHub Issues](https://github.com/AwesomeHyper/HyperBreak/issues/new). Please include:

- App version (visible on the About page), device model and Android / HyperOS version;
- Wireless or USB connection mode, reproduction steps and what actually happened;
- Relevant log excerpts or screenshots with serial numbers and account details redacted.

**Never post pairing codes, private keys, passwords or device credentials in public issues.**

## Team and acknowledgments

HyperBreak is designed and built by the [AwesomeHyper](https://github.com/AwesomeHyper) team:

- [Higanoneko](https://github.com/Higanoneko) — Framework / UI / UX
- [Aoki-Shinshi](https://github.com/Aoki-Shinshi), [PianCat](https://github.com/PianCat), [woshigenm](https://github.com/woshigenm), [xingranya](https://github.com/xingranya), [Yunnijian](https://github.com/Yunnijian) — Core Chain Designer

Thanks to the MIUIX and COUI open-source UI projects and the wider Android security research community.

## License

- First-party original code is released under the [MIT License](LICENSE).
- Third-party open-source components keep their own licenses and notices. The bundled runtime includes components derived from a GPL-3.0 upstream engine, which MIT does not relicense. Distributing binaries containing that engine requires complying with GPL-3.0 source and notice obligations.
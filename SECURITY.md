# VlogCraft privacy and security

## What is built in
- **Offline by default.** A guard on Python's network layer blocks every connection to a non-local address unless you allow it. The Privacy menu shows a self-test.
- **No telemetry, accounts or cloud upload.** None exists in the code; libraries are told not to phone home.
- **Only three optional network uses**, each off until you allow it: speech-model download, offline translation-pack download, and (only if you tick "Allow online translation") subtitle *text* sent to Google Translate. Video and audio never leave your computer.
- **Private working folder** `~/.vlogcraft` (owner-only permissions). Temporary files are overwritten and deleted when you close the app (switchable) or on demand.
- **Encrypted projects** (`.vcenc`): AES-256-GCM, key from your password via scrypt. Tampering or a wrong password is detected. Needs `pip install cryptography`.
- **Safe sharing**: templates and shareable project copies contain no folders, user names, links, footage or transcript. Imported templates are strictly validated (size, schema, ranges, no paths or URLs). Projects pointing at remote locations are refused.

## What it cannot do
- Protect a computer that already has malware, keyloggers or screen capture.
- Guarantee deleted data is unrecoverable on SSDs, journaling or snapshotting file systems.
- Protect the files you export or the original clips: use full-disk encryption (BitLocker / FileVault / LUKS), a strong login password and system updates.
- Make a lost encryption password recoverable. It cannot be.

No software can promise "no hack ever"; this reduces the ways your data can leave or be left behind.

# CineView Picons Manager V1.2.0

A dedicated Enigma2 plugin for installing, organizing, repairing and updating satellite channel picons. The project focuses on accurate service references, satellite coverage and visual consistency across channel packages.

## Features

- 220×132 PNG picons.
- Satellite coverage from 33°W to 113°E, with individual or multiple satellite selection.
- 80 satellite selections, 82 packages, 43,257 PNG assets and 41,299 indexed service references.
- Integration with CineView Motor Settings and favourites repair.
- HDD, USB or custom installation paths.
- Merge, replace or create a new picon folder, with backup options.
- Protected external package downloads and catalog updates without bundling the entire archive in the plugin.
- A unified interface following the CineView design identity.
- Background download and installation: continue watching TV and receive a completion notification.
- A single protected archive when all satellites and extras are selected (individual package fallback and resumable downloads); pause, resume and cancel transfers.
- Improved compatibility with Python 2.7.9+ and Python 3.6–3.14; automatic IPK/opkg or DEB/dpkg selection for supported Enigma2 images, including DreamOS 2.5 and 2.6.
- WQHD (2560×1440) interface support for compatible images, including OpenATV 8.1.
- Signed, independently updatable content catalog and Smart Update Installed Picons (changed installed packages only; signed delta when available, full package fallback).
- Package indicators: **Current** (tracked package at latest revision), **Update** (tracked package has a newer revision), **Untracked** (not tracked by the manager; does not necessarily mean missing picons).

## Installation

Run the smart installer on a compatible Enigma2 receiver with Python 2.7.9+ or Python 3.6+, opkg or dpkg (automatically selected), wget, OpenSSL and SHA-256 utilities:

```sh
wget -qO /tmp/install.sh https://raw.githubusercontent.com/habeb-s/CineView-Picons-Manager/main/install.sh && sh /tmp/install.sh
```

The same command works for future official releases. The installer verifies the signed release manifest and package SHA-256, avoids a redundant installation or downgrade, and does not replace existing picons or channel lists.

Restart the Enigma2 graphical interface after installation and open CineView Picons Manager from the Plugins menu.

The 1.2.0 beta was tested by the project owner on a Dreambox DM920 (background installation, full satellite selection and completion notification). The release payload was checked across Python 2.7 and 3.6–3.14 in isolated runtime tests. DreamOS 2.6 support is addressed in the build, but physical tests on a DreamOS 2.6 receiver and on every supported image are not claimed. Coverage and image compatibility may vary with the receiver, image and current satellite services. Some channel artwork is being refined through independent catalog updates.

## Credits & acknowledgements

The majority of the picons included in this project have been collected from established picon websites, repositories and contributions from the wider Enigma2 community. Missing or unsuitable picons have been newly created or adapted to improve channel coverage, service reference accuracy and visual consistency.

Special thanks and full appreciation go to the original picon designers, developers and community contributors whose efforts helped make this project possible.

CineView does not claim ownership of third-party artwork. All rights in original artwork remain with the respective rights holders; channel logos and trademarks belong to their respective owners.

**Developed by habeb-s — CineView Projects © 2027**

# CineView Picons Manager V1.0.0

A dedicated Enigma2 plugin for installing, organizing, repairing and updating satellite channel picons. The project focuses on accurate service references, satellite coverage and visual consistency across channel packages.

## Features

- 220×132 PNG picons.
- Satellite coverage from 33°W to 113°E, with individual or multiple satellite selection.
- 82 packages, 43,228 PNG assets and 41,270 indexed service references.
- Integration with CineView Motor Settings and favourites repair.
- HDD, USB or custom installation paths.
- Merge, replace or create a new picon folder, with backup options.
- Protected external package downloads and catalog updates without bundling the entire archive in the plugin.
- A unified interface following the CineView design identity.

## Installation

Run the smart installer on a compatible Enigma2 receiver with Python 3, opkg, wget, OpenSSL and SHA-256 utilities:

```sh
wget -qO /tmp/cineview-picons-installer.sh https://raw.githubusercontent.com/habeb-s/CineView-Picons-Manager/main/installer.sh && sh /tmp/cineview-picons-installer.sh
```

The same command works for future official releases. The installer verifies the signed release manifest and package SHA-256, avoids a redundant installation or downgrade, and does not replace existing picons or channel lists.

Restart the Enigma2 graphical interface after installation and open CineView Picons Manager from the Plugins menu.

The release candidate was tested successfully by the project owner on a Vu+ Duo 4K SE. Coverage and image compatibility may vary with the receiver, image and current satellite services.

## Credits & acknowledgements

The majority of the picons included in this project have been collected from established picon websites, repositories and contributions from the wider Enigma2 community. Missing or unsuitable picons have been newly created or adapted to improve channel coverage, service reference accuracy and visual consistency.

Special thanks and full appreciation go to the original picon designers, developers and community contributors whose efforts helped make this project possible.

CineView does not claim ownership of third-party artwork. All rights in original artwork remain with the respective rights holders; channel logos and trademarks belong to their respective owners.

**Developed by habeb-s — CineView Projects © 2026**

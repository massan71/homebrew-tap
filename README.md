# Homebrew tap for massan71

## IsoQuik

[IsoQuik](https://github.com/massan71/IsoQuik) writes ISO and IMG images to USB drives and SD cards on macOS (universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/isoquik
```

Naming the tap in the command trusts the cask, as Homebrew requires for third-party taps.
Update with `brew upgrade --cask isoquik`, remove with `brew uninstall --cask isoquik`.

IsoQuik is ad-hoc signed and not notarized by Apple. The cask removes the quarantine flag after installing, so macOS opens it without the Gatekeeper warning.

## FirewallaDock

[FirewallaDock](https://github.com/massan71/FirewallaDock) shows your Firewalla alarms, devices and rules in the Dock and menu bar through the Firewalla MSP API (universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/firewalladock
```

Update with `brew upgrade --cask firewalladock`, remove with `brew uninstall --cask firewalladock` (`--zap` also removes its settings; the API token stays in the Keychain under "FirewallaDock").

FirewallaDock is ad-hoc signed and not notarized by Apple. Like IsoQuik, the cask removes the quarantine flag after installing.

## SubnetScout

[SubnetScout](https://github.com/massan71/SubnetScout) scans your local network with nmap, audits the services it finds and exports HTML/CSV/JSON reports (universal: Apple silicon and Intel, macOS 14 or later). Installing it also installs the `nmap` formula.

```bash
brew install --cask massan71/tap/subnetscout
```

Update with `brew upgrade --cask subnetscout`, remove with `brew uninstall --cask subnetscout` (`--zap` also removes scan history, settings, the privileged helper and its protected copy of nmap).

SubnetScout is signed with its own certificate (not an Apple Developer ID) and is not notarized. Like the other apps here, the cask removes the quarantine flag after installing. After an upgrade, the privileged helper has to be reinstalled and approved again from the app.

## ProxmoxDock

[ProxmoxDock](https://github.com/massan71/ProxmoxDock) monitors and manages a Proxmox VE server or cluster from the Dock and menu bar: nodes, VMs and containers, power actions, snapshots and backups (universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/proxmoxdock
```

Update with `brew upgrade --cask proxmoxdock`, remove with `brew uninstall --cask proxmoxdock` (`--zap` also removes its settings; the API token secret stays in the Keychain under "ProxmoxDock").

ProxmoxDock is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## PowaBar

[PowaBar](https://github.com/massan71/PowaBar) is an Arc-style sidebar for any macOS browser: spaces, folders and links, your open tabs, a command panel, Claude and an MCP server. It attaches to the browser window and matches its toolbar colour (universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/powabar
```

Update with `brew upgrade --cask powabar`, remove with `brew uninstall --cask powabar` (`--zap` also removes your library and settings; an Anthropic API key stays in the Keychain under "PowaBar").

PowaBar is signed with its own certificate (not an Apple Developer ID) and is not notarized; like the other casks here, it removes the quarantine flag after installing.

## AnonSurf

[AnonSurf](https://github.com/massan71/anonsurf-mac) routes your Mac's traffic through Tor, with a pf kill switch that blocks anything trying to bypass it. A menu bar icon shows whether you're anonymous, and the same app is the `anonsurf-mac` command-line tool (universal: Apple silicon and Intel, macOS 13 or later). Installing it also installs the `tor` formula.

```bash
brew install --cask massan71/tap/anonsurf-mac
```

Update with `brew upgrade --cask anonsurf-mac`. To remove it, run `sudo anonsurf-mac uninstall` first (restores network settings, removes the `_anonsurf` user and `/var/db/anonsurf-mac`), then `brew uninstall --cask anonsurf-mac`.

AnonSurf is ad-hoc signed and not notarized by Apple. Like the other apps here, the cask removes the quarantine flag after installing.

## Swarm

[Swarm](https://github.com/massan71/swarm) is a native torrent client with libtorrent built in: one search across Internet Archive, Academic Torrents, FOSS Torrents and your Torznab indexers with live DHT swarm checks, a bundled Tor client for private search, VPN presets with a kill switch, and qBittorrent's queueing, ratio limits and resume data (Apple silicon, macOS 14 or later).

```bash
brew install --cask massan71/tap/swarm
```

Update with `brew upgrade --cask swarm`, remove with `brew uninstall --cask swarm` (`--zap` also removes the engine state, search cache and settings; indexer API keys and the VPN proxy password stay in the Keychain under "Swarm Search Source").

Swarm is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## SuperTimor

[SuperTimor](https://github.com/massan71/SuperTimor) (formerly MacScan) is a free malware scanner: a `supertimor` command and a menu bar app that check persistence, processes, network, privacy permissions, apps, downloads (disk images, archives, packages) and files with heuristics, built-in YARA rules for macOS stealers, public threat feeds (CISA KEV, NVD, OSV, abuse.ch, Elastic and Apple YARA), optional AI analysis with Claude or a local Ollama model, a restorable quarantine and real-time monitoring (universal: Apple silicon and Intel, macOS 14 or later). Installing it also installs the `yara` formula. The interface is in Italian.

```bash
brew install --cask massan71/tap/supertimor
```

The cask also links the `supertimor` command. Update with `brew upgrade --cask supertimor`, remove with `brew uninstall --cask supertimor` (`--zap` also removes the threat cache, settings, baseline, logs, the monitor's LaunchAgent and the quarantine folder, which goes to the Trash, plus anything left by MacScan).

The `macscan` cask was renamed to `supertimor` (`cask_renames.json`): `brew update && brew install --cask massan71/tap/supertimor` replaces an existing MacScan install (naming the tap trusts the renamed cask; a plain `brew upgrade` stops at Homebrew's trust check), and SuperTimor moves MacScan's settings, quarantine and monitor on first launch.

SuperTimor is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## Releasing a new IsoQuik version

1. Publish the release and its `IsoQuik-<version>.dmg` in the IsoQuik repository.
2. In `Casks/isoquik.rb`, update `version` and `sha256` (`shasum -a 256 IsoQuik-<version>.dmg`).
3. Check it: `brew audit --cask --online massan71/tap/isoquik && brew style massan71/tap`.

## Releasing a new FirewallaDock version

`scripts/release.sh` in the FirewallaDock repository updates `Casks/firewalladock.rb` here (version and `sha256`), commits and pushes it after publishing the GitHub release, as long as this repository is checked out next to it. To do it by hand: update `version` and `sha256` (`shasum -a 256 FirewallaDock-<version>.zip`), then `brew audit --cask --online massan71/tap/firewalladock && brew style massan71/tap`.

## Releasing a new SubnetScout version

`scripts/release.sh` in the SubnetScout repository updates `Casks/subnetscout.rb` here (version and `sha256`), commits and pushes it after publishing the GitHub release, as long as this repository is checked out next to it. To do it by hand: update `version` and `sha256` (`shasum -a 256 SubnetScout-<version>.zip`), then `brew audit --cask --online massan71/tap/subnetscout && brew style massan71/tap`.

## Releasing a new ProxmoxDock version

`scripts/release.sh` in the ProxmoxDock repository updates `Casks/proxmoxdock.rb` here (version and `sha256`), commits and pushes it after publishing the GitHub release, as long as this repository is checked out next to it.

## Releasing a new PowaBar version

`scripts/release.sh` in the PowaBar repository updates `Casks/powabar.rb` here (version and `sha256`), commits and pushes it after publishing the GitHub release, as long as this repository is checked out next to it.

## Bettercap per macOS

[Bettercap per macOS](https://github.com/massan71/bettercap-mac) is a native SwiftUI interface for [bettercap](https://github.com/bettercap/bettercap) by @evilsocket: dashboard, LAN hosts, WiFi radar, Bluetooth LE, modules, live events, sniffer, caplets and console, with a menu bar icon, notifications for new hosts, CSV/JSON export, per-network profiles and an optional privileged helper so the admin password is asked only once (universal: Apple silicon and Intel, macOS 14 or later). Installing it also installs the `bettercap` formula and its dependencies.

```bash
brew install --cask massan71/tap/bettercap-mac
```

The app updates itself (Sparkle), or update with `brew upgrade --cask bettercap-mac`. Remove with `brew uninstall --cask bettercap-mac` (this also removes the privileged helper; `--zap` also removes its settings and logs; a saved connection password stays in the Keychain under "net.sangalli.BettercapMac").

Bettercap per macOS is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## Releasing a new Bettercap per macOS version

`Scripts/release.sh` in the bettercap-mac repository builds the app, publishes the GitHub release, signs and publishes the Sparkle appcast and updates `Casks/bettercap-mac.rb` here, as long as this repository is checked out next to it or in `~/homebrew-tap`.

## TabMaster5150

[TabMaster5150](https://github.com/massan71/Tabmaster5150) reads guitar tabs and sheet music: Guitar Pro 3-8, MusicXML, MIDI, ASCII tabs, ChordPro and PDF, with playback, a theory panel in Italian and English notation, tuner, setlists and stage mode (Apple silicon, macOS 12 or later). A tribute to Eddie Van Halen, not affiliated with Fender or EVH.

```bash
brew install --cask massan71/tap/tabmaster5150
```

Update with `brew upgrade --cask tabmaster5150`, remove with `brew uninstall --cask tabmaster5150` (`--zap` also removes the library and settings; the key that encrypts a saved Claude API key stays in the Keychain under "TabMaster5150 Safe Storage").

TabMaster5150 has no Apple Developer ID and is not notarized; the cask signs it locally (ad-hoc) after installing and removes the quarantine flag.

## Releasing a new TabMaster5150 version

`scripts/release.sh` in the Tabmaster5150 repository builds and ad-hoc signs the app, publishes the GitHub release and updates `Casks/tabmaster5150.rb` here, as long as this repository is checked out next to it or in `~/homebrew-tap`.

## Releasing a new AnonSurf version

`scripts/release.sh` in the anonsurf-mac repository updates `Casks/anonsurf-mac.rb` here (version and `sha256`), commits and pushes it after publishing the GitHub release, as long as this repository is checked out next to it. To do it by hand: update `version` and `sha256` (`shasum -a 256 AnonSurf-<version>.zip`), then `brew audit --cask --online massan71/tap/anonsurf-mac && brew style massan71/tap`.

## Releasing a new Swarm version

`scripts/release.sh` in the swarm repository builds and verifies the app, publishes the GitHub release and updates `Casks/swarm.rb` here (version and `sha256`), then commits and pushes it. It finds this tap next to the swarm repository, at `$HOMEBREW_TAP_DIR`, or where Homebrew keeps it. `--dry-run` shows the cask change without publishing anything.

## Releasing a new SuperTimor version

`scripts/release.sh <version> "<notes>"` in the SuperTimor repository builds the app, publishes the GitHub release, then updates `Casks/supertimor.rb` here (version and `sha256`), commits and pushes it. It uses `../homebrew-tap` when this repository is checked out next to it, otherwise a temporary clone. To do it by hand: update `version` and `sha256` (`shasum -a 256 SuperTimor-<version>.zip`), then `brew audit --cask --online massan71/tap/supertimor && brew style massan71/tap`.

## Connection

[Connection](https://github.com/massan71/connection) transfers files between two panes over FTP, SFTP, WebDAV, S3, Azure and cloud drives, or directly between two Macs, with Rewind and encrypted Anti-Tamper folders (universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/connection
```

Update with `brew upgrade --cask connection`, remove with `brew uninstall --cask connection` (`--zap` also removes saved servers, settings and Rewind history; passwords and keys stay in the Keychain).

Connection is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## EzyOpnDock

[EzyOpnDock](https://github.com/massan71/EzyOpnDock) brings [EzyOpn](https://github.com/massan71/ezyopn) to the Dock and menu bar: alarms, devices, rules, filters and the state of an OPNsense home network (Italian interface; universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/ezyopndock
```

Update with `brew upgrade --cask ezyopndock`, remove with `brew uninstall --cask ezyopndock` (`--zap` also removes its settings; the EzyOpn password stays in the Keychain under "EzyOpnDock").

EzyOpnDock is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## Releasing a new EzyOpnDock version

`scripts/release.sh` in the EzyOpnDock repository updates `Casks/ezyopndock.rb` here (version and `sha256`), commits and pushes it after publishing the GitHub release, as long as this repository is checked out next to it.

## Luppolo

[Luppolo](https://github.com/massan71/luppolo) manages Homebrew from a native window and the menu bar: full catalogue, third-party taps, updates, services, Brewfile and maintenance (Italian interface; universal: Apple silicon and Intel, macOS 15 or later).

```bash
brew install --cask massan71/tap/luppolo
```

Update with `brew upgrade --cask luppolo`, then reopen the app if it was running. Remove with `brew uninstall --cask luppolo` (`--zap` also removes its settings and the cached catalogue).

Luppolo is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## Releasing a new Luppolo version

Pushing a `v*` tag to the luppolo repository makes its CI publish the GitHub release. Then update `version` and `sha256` (`shasum -a 256 Luppolo.zip`) in `Casks/luppolo.rb` here.

## Lo Scaricone

[Lo Scaricone](https://github.com/massan71/LoScaricone) downloads files and folders from public MEGA links, with pause and resume, integrity checks, links picked up from Safari and optional SOCKS5 proxy (universal: Apple silicon and Intel, macOS 14 or later, Italian interface).

```bash
brew install --cask massan71/tap/loscaricone
```

Update with `brew upgrade --cask loscaricone`, remove with `brew uninstall --cask loscaricone` (`--zap` also removes its settings and queue; the proxy password stays in the Keychain under "Lo Scaricone VPN").

The [update workflow](.github/workflows/loscaricone.yml) checks every hour for a new release and updates this cask by itself.

Lo Scaricone is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

## Stefy

[Stefy](https://github.com/massan71/Stefy) recovers appointments from Errands, the discontinued iPhone to-do app, and exports them to Calendar, Notion, Todoist and other formats (Italian interface; universal: Apple silicon and Intel, macOS 14 or later).

```bash
brew install --cask massan71/tap/stefy
```

Update with `brew upgrade --cask stefy`, remove with `brew uninstall --cask stefy` (`--zap` also removes its settings; the copies in `~/Documents/Stefy` are kept).

Stefy is ad-hoc signed and not notarized by Apple; like the other casks here, it removes the quarantine flag after installing.

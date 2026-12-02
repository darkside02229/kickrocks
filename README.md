# Kickrocks — iSH Edition

Local-first OSINT, file forensics, network diagnostics, heuristic analysis,
local IOC matching, and report generation for iSH on iPad.

## Install in iSH

The simplest route is to clone the repository into iSH and run the installer.
Install Git if needed, then run:

```sh
apk add git
git clone https://github.com/darkside02229/kickrocks.git "$HOME/kickrocks"
cd "$HOME/kickrocks"
sh install.sh
```

The installer supports running from `~/kickrocks` itself or from a separate
folder/archive. If Python is missing, it tries `apk add python3 ca-certificates`.
If APK repositories are broken, repair repositories first; do not use random
mirrors or force-install incompatible packages.

Alternatively, extract the ZIP in iSH's accessible Files location, or place the
three files (`install.sh`, `kickrocks`, `kickrocks.py`) in one folder. In iSH,
`cd` into that folder and run:

```sh
sh install.sh
```

## Start

```sh
$HOME/kickrocks/START-KICKROCKS.sh
```

Choose a menu item. To launch the local web dashboard:

```sh
$HOME/kickrocks/START-KICKROCKS.sh dashboard
```

Open `http://127.0.0.1:8765` in Safari on the same iPad. Leave iSH running.
Stop the server with Ctrl+C.

## Commands

```sh
$HOME/kickrocks/START-KICKROCKS.sh system
$HOME/kickrocks/START-KICKROCKS.sh osint example.com
$HOME/kickrocks/START-KICKROCKS.sh network example.com --port 443
$HOME/kickrocks/START-KICKROCKS.sh forensics "$HOME/Documents"
$HOME/kickrocks/START-KICKROCKS.sh analyze "paste text to examine"
$HOME/kickrocks/START-KICKROCKS.sh threat "$HOME/kickrocks/logs/sample.txt"
$HOME/kickrocks/START-KICKROCKS.sh add-ioc suspicious.example --type domain --note "user supplied indicator"
```

## Modules and limits

- OSINT: DNS resolution and reverse-DNS hints for a hostname. It does not
  scrape accounts, bypass logins, or deanonymize people.
- Forensics: read-only file inventory, size, modification time, SHA-256.
  Keep original evidence untouched and work from copies where possible.
- Network: checks DNS and one explicitly requested TCP port; for port 443 it
  also records TLS details. Only test systems you own or are authorized to test.
  This is not a packet sniffer or port scanner.
- AI engine: offline heuristic text statistics, URL/IP-like string extraction,
  and keyword frequency. It is not a trained AI model and does not establish
  intent or attribution.
- Threat: matches text against indicators you add to `data/iocs.json`.
  It does not download threat feeds automatically; validate indicators.
- Reports: JSON and Markdown saved under `~/kickrocks/reports`.

## Safety and privacy

The dashboard binds only to `127.0.0.1`, not the Wi-Fi network. It has no login,
so do not change the bind address or expose it to the internet. Results may
contain sensitive paths, hostnames, or evidence metadata; protect report files.
No files are modified by the forensic inventory function. No background
monitoring or automatic collection occurs.

## iSH compatibility

iSH uses Alpine Linux on iOS and has limitations compared with a full Linux
computer. This edition uses Python's standard library and avoids root-only
operations, raw sockets, packet capture, and native dependencies. Some DNS,
TLS, or outbound connections may be restricted by iOS/iSH networking.

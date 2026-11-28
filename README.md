# dotfiles.bins

A collection of personal scripts and executables managed via GNU Stow, designed for dotfiles automation and daily workflow enhancement.

## Repository Structure

Following GNU Stow package layout, files are automatically symlinked into `~/.local`:

- `bin/`: Executable wrappers and command-line entry points (symlinked to `~/.local/bin/`).
- `lib/`: Core implementation scripts and libraries (symlinked to `~/.local/lib/`).
- `share/man/`: Manual pages (symlinked to `~/.local/share/man/`).
- `share/zsh/site-functions/`: Zsh shell completion functions (symlinked to `~/.local/share/zsh/site-functions/`).

---

## Included Tools

### `macos-defaults`

Applies a minimal macOS configuration baseline for software development (system preferences, window management, Spaces, keyboard behavior, Finder, Dock, and Application Firewall), along with an idempotent configuration audit.

---

### `newsboat-cve-feed`

An extensible RSS adapter designed for [Newsboat](https://newsboat.org/) `exec:` feeds. It fetches JSON vulnerability data from authoritative sources and NVD, processes them, and outputs valid RSS 2.0 feeds.

Supported subcommands:
- **`kev`**: CISA Known Exploited Vulnerabilities (KEV) catalog (last 30 days).
- **`k8s`**: Official Kubernetes security announcements and CVE feed (last 12 months).
- **`gitlab`**: GitLab security advisories via NVD API.
- **`keycloak`**: Keycloak security advisories via NVD API.
- **`apple`**: Apple macOS/iOS platform security advisories via NVD API.

#### Features
- **Extensible Architecture**: Easily add new products (PostgreSQL, Docker, Talos, etc.) via a unified product registry dictionary without duplicating parsing code.
- **Graceful Error Handling**: On network or parsing errors, it outputs a valid RSS feed with an error note instead of failing Newsboat's feed refresh process.
- **Smart Parsing**: Extracts affected components, calculates or parses CVSS v3.1 scores, formats markdown advisories to HTML, and includes direct links to NVD/CISA.

#### Newsboat Configuration Example

Add the following to your Newsboat configuration (`~/.newsboat/config` or `urls`):

```newsboat
url "exec:newsboat-cve-feed kev" "CISA KEV"
url "exec:newsboat-cve-feed gitlab" "GitLab CVEs"
url "exec:newsboat-cve-feed keycloak" "Keycloak CVEs"
url "exec:newsboat-cve-feed k8s" "Kubernetes CVEs"
```

---

## Installation via GNU Stow

To link all executables, libraries, man pages, and Zsh completions into `~/.local`:

```bash
make stow
```

To remove symlinks (unstow):

```bash
make unstow
```

To restow (refresh symlinks):

```bash
make restow
```

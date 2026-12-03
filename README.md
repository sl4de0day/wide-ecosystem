<p align="center">
  <img src="assets/banner.png" alt="Wide" width="640">
</p>

<p align="center">
  <strong>Wide blends web development and web security into one AI-powered workflow.</strong><br>
  Write the code, catch the vulnerability, and test the fix in the same place.
</p>

<p align="center">
  <a href="https://github.com/sl4de0day/wide-ecosystem/releases">Downloads</a> ·
  <a href="#products">Products</a> ·
  <a href="#how-it-fits-together">How it fits together</a> ·
  <a href="#install">Install</a> ·
  <a href="SECURITY.md">Security</a>
</p>

---

This repository is the front door of the Wide ecosystem. It holds no source code: every product lives in its own repository, and the latest desktop installers are mirrored to this repository's [Releases](https://github.com/sl4de0day/wide-ecosystem/releases) automatically.

## Products

| Product | What it is | Latest |
| :--- | :--- | :--- |
| [Wide IDE](https://github.com/sl4de0day/wide-ide) | **The flagship.** A full IDE for web developers and pentesters: write code, see vulnerabilities as you type, and test them with built-in pentest tools and AI agents. | [![Wide IDE](https://img.shields.io/github/v/release/sl4de0day/wide-ide?label=release&color=5e81ac)](https://github.com/sl4de0day/wide-ide/releases/latest) |
| [Wide App](https://github.com/sl4de0day/wide-app) | A prompt-only AI workspace for people who do not need a full IDE. Describe the task; Wide's agents build, fix, and audit the project. | [![Wide App](https://img.shields.io/github/v/release/sl4de0day/wide-app?label=release&color=5e81ac)](https://github.com/sl4de0day/wide-app/releases/latest) |
| [Wide CLI](https://github.com/sl4de0day/wide-cli) | The same AI agents and security scanner in your terminal. | [![npm](https://img.shields.io/npm/v/wide-cli?label=npm&color=5e81ac)](https://www.npmjs.com/package/wide-cli) |
| [Wide Action](https://github.com/sl4de0day/wide-action) | The same rules as a pull request security gate in GitHub CI. | [![Wide Action](https://img.shields.io/github/v/release/sl4de0day/wide-action?label=release&color=5e81ac)](https://github.com/sl4de0day/wide-action/releases/latest) |
| [Wide SDK](https://github.com/sl4de0day/wide-sdk) | A Python library for building your own agents on Wide's security tooling. | [![PyPI](https://img.shields.io/pypi/v/wide-sdk?label=pypi&color=5e81ac)](https://pypi.org/project/wide-sdk/) |
| [Wide Rules](https://github.com/sl4de0day/wide-rules) | The shared rule and advisory database behind every Wide product. | [![Wide Rules](https://img.shields.io/github/v/release/sl4de0day/wide-rules?label=release&color=5e81ac)](https://github.com/sl4de0day/wide-rules/releases/latest) |

## How it fits together

```mermaid
flowchart LR
  R[Wide Rules<br>rules and advisories] --> IDE[Wide IDE]
  R --> APP[Wide App]
  R --> CLI[Wide CLI]
  R --> ACT[Wide Action]
  R --> SDK[Wide SDK]
```

Every product runs on the same security rules, so a vulnerability caught in one place is caught everywhere. Wide Rules learns new rules from fresh CVEs and advisories, and each product picks them up.

## Install

**Desktop (Windows and Linux).** Download Wide IDE or Wide App from [Releases](https://github.com/sl4de0day/wide-ecosystem/releases). Each release carries the Windows installer, Linux packages (`.deb`, `.tar.gz`, `.tar.zst`), and a `SHA256SUMS` file to verify them. The apps update themselves from their own repositories after install.

**Terminal.**

```bash
npm install -g wide-cli
```

**Python.**

```bash
pip install wide-sdk
```

**GitHub CI.**

```yaml
- uses: sl4de0day/wide-action@v1
```

## Verify a download

```bash
sha256sum --ignore-missing -c SHA256SUMS
```

On Windows PowerShell:

```powershell
Get-FileHash .\Wide-Setup-*.exe -Algorithm SHA256
```

Compare the hash with the matching line in `SHA256SUMS`.

## License

Each product carries its own license in its repository.

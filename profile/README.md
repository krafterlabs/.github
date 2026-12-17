<div align="center">

# Krafter Labs

### Build things.

A software lab from India, building developer tools and products in the open.

<br>

![Founded](https://img.shields.io/badge/Founded-2026-0d1117?style=for-the-badge)
![Based in](https://img.shields.io/badge/Based_in-India-0d1117?style=for-the-badge)
![Open source](https://img.shields.io/badge/Open_source-MIT-0d1117?style=for-the-badge)
![Built with](https://img.shields.io/badge/Built_with-Go-00ADD8?style=for-the-badge&logo=go&logoColor=white)

<br>

[**Products**](#products) &nbsp;·&nbsp; [**How we work**](#how-we-work-in-public) &nbsp;·&nbsp; [**Community**](#community) &nbsp;·&nbsp; [**Team**](#team)

</div>

<br>

## About

Krafter Labs is a software lab based in India, founded in 2026. We build practical tools and products, and we ship them with public releases, a public roadmap and one clear place for feedback.

Some of our work is open source. Some of it stays private while it matures. Everything we release is announced in the open.

<br>

## Products

| | Product | What it does | Status |
|:-:|---|---|---|
| 🧭 | [**ACP**](https://github.com/krafterlabs/agent-control-plane) | A local control plane for coding agents. It routes tasks to providers (Claude, Gemini, Cursor, Codex or any command), prevents collisions between agents, runs workers in tmux and shows everything on a terminal dashboard, all in one Go binary. | ![Release](https://img.shields.io/github/v/release/krafterlabs/agent-control-plane?label=release&color=00ADD8) Open source, MIT |
| 🏡 | **Freehold** | Details coming soon. <!-- TODO: add a one-line description of Freehold before publishing --> | Private. Releases are published in [Community](https://github.com/krafterlabs/community/releases) |

### Try ACP

Needs Linux or macOS, tmux 3.2 or newer and curl.

```sh
curl -fsSL https://raw.githubusercontent.com/krafterlabs/agent-control-plane/master/install.sh | sh
acp doctor   # check tmux, PATH and provider CLIs
acp tui      # open the dashboard
```

The installer verifies a checksum before installing. Read the [README](https://github.com/krafterlabs/agent-control-plane#readme) for the full command reference.

<br>

## How we work in public

- **Open-source projects** live in their own repositories under this organization.
- **Private products** keep their source code private. Only compiled releases and release notes are published, in [`community`](https://github.com/krafterlabs/community).
- **Feedback and bugs** go through issue templates in `community`, so every product has one front door.
- **The roadmap** is public on our [Projects board](https://github.com/orgs/krafterlabs/projects).

<br>

## Community

| | Where | For |
|:-:|---|---|
| 🐛 | [Report a bug](https://github.com/krafterlabs/community/issues/new?template=bug_report.yml) | Something is broken |
| 💡 | [Request a feature](https://github.com/krafterlabs/community/issues/new?template=feature_request.yml) | You have an idea |
| 📦 | [Releases](https://github.com/krafterlabs/community/releases) | Download builds and read release notes |
| 🗺️ | [Roadmap](https://github.com/orgs/krafterlabs/projects) | See what is being worked on |
| 🛟 | [Support](https://github.com/krafterlabs/.github/blob/master/SUPPORT.md) | Find the right place to ask for help |
| 🔒 | [Security policy](https://github.com/krafterlabs/.github/blob/master/SECURITY.md) | Report a vulnerability responsibly |
| 🤝 | [Contributing](https://github.com/krafterlabs/community/blob/master/CONTRIBUTING.md) and [Code of Conduct](https://github.com/krafterlabs/.github/blob/master/CODE_OF_CONDUCT.md) | How we collaborate |

<br>

## Team

<table>
  <tr>
    <td align="center" width="180">
      <a href="https://github.com/0xStackRover">
        <img src="https://github.com/0xStackRover.png" width="88" alt="Harshit Bargujar"><br>
        <sub><b>Harshit Bargujar</b></sub>
      </a><br>
      <sub>Founder</sub><br>
      <sub><a href="https://github.com/0xStackRover">@0xStackRover</a> · <a href="https://harshitbargujar.in">Portfolio</a></sub>
    </td>
  </tr>
</table>

<br>

<div align="center">

<sub>© 2026 Krafter Labs · Released under the [MIT License](https://github.com/krafterlabs/community/blob/master/LICENSE)</sub>

</div>

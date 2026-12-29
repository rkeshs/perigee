<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/icon-dark.png">
  <img src="docs/icon-light.png" width="112" alt="Perigee's icon: sunrise over a planet's horizon">
</picture>

# Perigee

**Every agent skill you have, in one place.**

Find, install, update and remove skills for Claude Code, Codex, Cursor and more.

[![License: MIT](https://img.shields.io/badge/license-MIT-4c8dff?style=flat-square)](LICENSE) [![Made with Blood](https://img.shields.io/badge/made_with-Blood-c8324a?style=flat-square)](https://github.com/anomalyco/blood) [![Skills from skills.sh](https://img.shields.io/badge/skills_from-skills.sh-6b7280?style=flat-square)](https://skills.sh) [![PRs welcome](https://img.shields.io/badge/PRs-welcome-e0a458?style=flat-square)](CONTRIBUTING.md)

[Features](#features) &nbsp;&nbsp; [Get Perigee](#get-perigee) &nbsp;&nbsp; [Shortcuts](#shortcuts) &nbsp;&nbsp; [Contributing](#contributing)

<br>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/hero-dark.webp">
  <img src="docs/hero-light.webp" alt="Perigee showing all installed skills, with one open to show which projects have it">
</picture>

</div>

## Why

Skills are folders of instructions that teach coding agents how to do something. They're easy to add and hard to keep track of: some are global, some sit inside one project, and most go out of date without telling you.

Perigee is a desktop app that looks through all your projects at once and shows what you have, where it is, and what's behind. It works with Claude Code, Codex, Cursor, OpenCode, Gemini CLI and more.

> **Perigee** is the point in an orbit that's closest to Earth. Your skills, kept just as close.

## Features

### See everything you have

Pick the folder you keep your projects in, or a single project, and Perigee finds the skills in all of them, next to your global ones. New projects appear by themselves, and deleted ones go away.

### Find something new

Search [skills.sh](https://skills.sh) or paste a GitHub link, read what a skill does, then install it globally or in just the projects you choose.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/discover-dark.webp">
  <img src="docs/discover-light.webp" alt="The Discover page, listing the most installed skills on skills.sh">
</picture>

### Update one project, or all of them

Perigee compares each skill with its repository. Update a skill in one place or everywhere, and stop a long run partway. If you've edited a skill yourself, it asks before replacing your changes.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/update-dark.webp">
  <img src="docs/update-light.webp" alt="Four skills being updated: one done, one in progress and two waiting">
</picture>

### Read before you trust

Open any file in a skill without leaving the app: formatted Markdown, plain text and pictures.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/read-dark.webp">
  <img src="docs/read-light.webp" alt="A skill's SKILL.md file open in Perigee">
</picture>

### Use it from a terminal, or let your agents

Press **Install** next to **Command line tool** in Settings, and `perigee` works in any terminal:

```sh
perigee list                                          # every skill, and where it is
perigee where frontend-design                         # the projects that have one
perigee outdated                                      # what has a newer version
perigee install vercel-labs/skills find-skills -p shop
perigee undo
```

It says what it's about to change and asks first. Add `--json` for scripts, and see `perigee --help` for the rest. The **Perigee skill**, in the same place, teaches your agents to use it.

### And the small things

- **Links for the agents that need them.** Most agents read one shared folder, but Claude Code, Trae, Continue and a few others read their own. Perigee tells you when one of them can't use a skill, and fixes it.
- **Undo** for the last install, update or removal.
- **Restore** for skills a project lists but this computer doesn't have, such as after a fresh clone.
- **Light and dark**, following your system if you like.
- **Works alongside the [`skills`](https://github.com/vercel-labs/skills) command.** Both use the same folders and lock files, so you can switch between them.

## Get Perigee

| System | Download |
|---|---|
| **macOS** 15 or newer, Apple Silicon | [Perigee-mac.dmg](https://github.com/rkeshs/perigee/releases/latest) |
| **Windows** 10 or 11, 64-bit | [Perigee-windows-setup.exe](https://github.com/rkeshs/perigee/releases/latest) |
| **Linux**, 64-bit Intel or AMD | [AppImage or .deb](https://github.com/rkeshs/perigee/releases/latest) |

Perigee tells you when there's a new version, and updates itself when you say so. The `.deb` and the Windows `.zip` only tell you.

It's new, and has mostly been used on a Mac. If something's off on Windows or Linux, [please open an issue](https://github.com/rkeshs/perigee/issues).

### The first time you open it

Perigee isn't signed, because that costs money every year and this is a hobby. So your system will warn you once:

- **macOS** says it can't check the app. Close that message, open **System Settings**, then **Privacy & Security**, scroll down and press **Open Anyway**.
- **Windows** may say it protected your PC. Press **More info**, then **Run anyway**.
- **Linux:** for the AppImage, allow it to run first: `chmod +x Perigee-*.AppImage`.

If you'd rather not, build it yourself.

### Build it yourself

**1. Install [Blood](https://github.com/anomalyco/blood#get-started)**, the language Perigee is written in. On a Mac it needs Xcode's Command Line Tools.

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh
export PATH="$HOME/.blood/bin:$PATH"
```

**2. Build and open Perigee.**

```sh
git clone https://github.com/rkeshs/perigee.git
cd perigee
blood pkg fetch
blood build perigee.app.main -o dist/perigee
./dist/perigee
```

The scripts that make the downloads are in [`scripts`](scripts), and [release.yml](.github/workflows/release.yml) shows what each system needs. On Linux, choosing a folder uses `zenity` or `kdialog`.

### What it needs to run

- **Git**, to download skills and look for new versions. Without it, you can still browse, read and remove skills.
- **curl**, to search skills.sh. macOS, Windows and most Linux systems already have it.

## Shortcuts

| Mac | Windows and Linux | |
|---|---|---|
| <kbd>⌘</kbd> <kbd>K</kbd> | <kbd>Ctrl</kbd> <kbd>K</kbd> | Search |
| <kbd>⌘</kbd> <kbd>R</kbd> | <kbd>Ctrl</kbd> <kbd>R</kbd> | Rescan your projects |
| <kbd>⌘</kbd> <kbd>Z</kbd> | <kbd>Ctrl</kbd> <kbd>Z</kbd> | Undo |
| <kbd>⌘</kbd> <kbd>,</kbd> | <kbd>Ctrl</kbd> <kbd>,</kbd> | Settings |
| <kbd>↑</kbd> <kbd>↓</kbd> | <kbd>↑</kbd> <kbd>↓</kbd> | Move through the list |

## Your files and your privacy

Perigee has no account and no tracking. It goes online for four things: searching skills.sh, downloading and checking skills on GitHub, loading the pictures of the people who made them, and looking for a newer Perigee once a day.

| What | Where |
|---|---|
| Global skills | `~/.agents/skills`, linked from `~/.claude/skills` and the folders of other agents that need it |
| A project's skills | `.agents/skills` in the project, linked from `.claude/skills` and the same for other agents |
| Lock files | `~/.agents/.skill-lock.json` and each project's `skills-lock.json` |
| The `perigee` command, if you install it | `~/.local/bin/perigee`. On Windows, the app's own `bin` folder is added to your `Path` |
| Replaced and removed skills | Perigee's cache folder, for a week |

A skill can tell your agent to do anything you could do yourself. Read it before you install it.

## Contributing

I made Perigee for fun, in my spare time. Ideas, bug reports and pull requests are all welcome, but replies can take a while. [CONTRIBUTING.md](CONTRIBUTING.md) says what to expect and how to run the tests.

## Thanks

- [Blood](https://github.com/anomalyco/blood), the language and the window library
- [skills.sh](https://skills.sh) and the [`skills`](https://github.com/vercel-labs/skills) command, for the directory and the format
- [Lucide](https://lucide.dev) for the icons, and [LobeHub](https://github.com/lobehub/lobe-icons) for the agent logos

The agents' names and logos belong to their owners. Perigee isn't connected to any of them.

## License

[MIT](LICENSE). Licences for the icons are in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

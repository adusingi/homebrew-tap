# adusingi Homebrew tap

Command-line tools by adusingi, for macOS and Linux.

| Formula | What it is |
|---|---|
| `alignpoll` | The terminal client for [AlignPoll](https://alignpoll.com) (first release pending) |
| `meet` | Plan meetings across time zones from the terminal, offline ([meeting.mobayilo.com](https://meeting.mobayilo.com), source: [adusingi/world-time](https://github.com/adusingi/world-time)) |

## Install

```sh
brew install adusingi/tap/alignpoll
brew install adusingi/tap/meet
```

Or tap once, then use the short name:

```sh
brew tap adusingi/tap
brew install alignpoll
```

## About this repository

Each formula lives in `Formula/<name>.rb` and is updated by its project's
release workflow. The `alignpoll` binaries come from
[adusingi/alignpoll-cli](https://github.com/adusingi/alignpoll-cli). The `meet` formula is built by the
[world-time](https://github.com/adusingi/world-time) release workflow (cargo-dist).

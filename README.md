# CraigGardener Homebrew tap

Homebrew casks that are not in the official repositories.

## Install

```sh
brew tap craiggardener/tap
brew trust craiggardener/tap
brew install --cask craiggardener/tap/<cask>
```

Homebrew only loads casks from third-party taps you have trusted. To trust a single cask instead of the whole tap, run `brew trust --cask craiggardener/tap/<cask>`.

## Casks

| Cask | App | Notes |
| --- | --- | --- |
| [`ingetrazo`](Casks/ingetrazo.rb) | [IngeTrazo](https://ingetrazo.com/) | Apple silicon and Intel. The app is not signed or notarized, so macOS blocks the first launch: allow it under System Settings ▸ Privacy & Security. |
| [`stablyai-orca`](Casks/stablyai-orca.rb) | [Orca](https://orca.dev/) by Stably AI | Apple silicon and Intel. The app updates itself. Installs the `orca` command. The token has a vendor prefix because `orca` in homebrew/cask is Plotly's chart tool. |

## Maintaining

Add a cask as `Casks/<token>.rb`. Follow the [Cask Cookbook](https://docs.brew.sh/Cask-Cookbook) and its [token rules](https://docs.brew.sh/Cask-Cookbook#token-reference).

Run these [Task](https://taskfile.dev) commands from the repository:

| Command | Result |
| --- | --- |
| `task style` | Runs `brew style` on the casks. |
| `task audit` | Runs `brew audit --cask --online`. Add `CASK=<token>` for one cask, or `NEW=true` for the stricter new-cask checks. |
| `task fetch` | Downloads every cask for Apple silicon and Intel and verifies its checksums. Add `CASK=<token>` for one cask. |
| `task livecheck` | Reports newer upstream versions. |
| `task check` | Runs style, audit and fetch. |

`brew audit`, `brew fetch` and `brew livecheck` only load casks by name from the tapped clone at `$(brew --repo craiggardener/tap)`. The tasks copy this working tree's casks into that clone for the run, then restore it. Uncommitted edits are checked before you commit, and the tasks refuse to run if the clone has changes of its own.

To bump a version, change `version` and every `sha256`. GitHub lists each release asset's SHA-256 digest on the release page. Run `task check` before committing. For a cask that is new to the tap, also run `task audit NEW=true`.

CI runs the style and audit checks on every push and pull request.

## License

The cask definitions in this repository are available under the [BSD 2-Clause License](LICENSE). The apps they install are covered by their own licences.

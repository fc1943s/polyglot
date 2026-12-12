# polyglot

<https://i574n.github.io/polyglot>

[![깃허브 코드스페이스](https://github.com/codespaces/badge.svg)](https://github.com/codespaces/new?hide_repo_select=true&ref=main&repo=255818909)

Small programs and libraries written in [Spiral](https://github.com/i574n/spiral), F#, Rust and TypeScript, side by
side, with notebook versions of the F# and Spiral sources.

## Layout

| Path | What it is |
| --- | --- |
| `apps/chat` | A Rust app; `contract/` holds its contract, written in Spiral (`chat_contract.spi`) with the generated `chat_contract.rs` beside it. |
| `apps/parser` | A parser and a JSON parser in F# (`Parser.fs`, `JsonParser.fs`), each with a Livebook notebook beside it. |
| `apps/ipfs` | A TypeScript script that uploads files to nft.storage (needs `NFTSTORAGE_API_KEY`). |
| `apps/scheduler` | Task records and scheduling in Spiral (`Tasks.spi`). |
| `apps/perf` | Benchmarks in Spiral (`Perf.spi`). |
| `apps/spiral` | Experiments under `temp/`: `blender/`, `cube/` (C and F# versions) and `extension/`. |
| `lib/fsharp` | F# helpers the apps share: async, async sequences, file system, runtime and common utilities, each with a notebook. |
| `lib/math` | Complex numbers in Spiral over Rust's `num_complex`, compiled to `math.rs`. |
| `examples/elixir` | A Livebook of Exercism exercises in Elixir. |
| `scripts` | Init, build, publish and dependency scripts; `init` and `build` also exist as Livebook notebooks. |

## Building

The scripts are PowerShell 7 (`pwsh`); `flake.nix` provides a Nix development shell and `rust-toolchain.toml` pins
Rust.

```powershell
git clone https://github.com/i574n/polyglot.git
cd polyglot
pwsh scripts/workflow.ps1
```

`scripts/workflow.ps1` runs `init.ps1`, then `build.ps1`, then `publish.ps1` and `publish-bin.ps1`.

## Links

- Repository file tree (HTML): <https://i574n.github.io/polyglot>
- Other deployments: <https://polyglot.pages.dev>, <https://polyglot.on.fleek.co>
- Init and build notebooks: <https://i574n.github.io/polyglot/scripts/init.livemd.html>,
  <https://i574n.github.io/polyglot/scripts/build.livemd.html>
- Benchmarks notebook: <https://i574n.github.io/polyglot/apps/perf/Perf.spi.html>

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](https://github.com/i574n/.github/blob/main/CONTRIBUTING.md).

## License

This project is licensed under the AGPLv3 License. See the [LICENSE](https://github.com/i574n/polyglot/blob/main/LICENSE)
file for details.

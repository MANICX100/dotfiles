# Global Antigravity Defaults

Always follow these cross-platform shell command defaults across all sessions and workspaces (resolve all tools from `PATH`, without hardcoding OS-specific paths):

- **Privilege escalation**:
  - **Linux**: Always use `doas` instead of `sudo`. Never use `sudo`.
  - **Windows**: Always use `gsudo` (from `PATH`) instead of `sudo` or `doas`.
- **Searching text (Linux & Windows)**: Always use `rg` (ripgrep, from `PATH`) instead of `grep`, `findstr`, or `Select-String`.
- **Line/word/character counting (Linux & Windows)**: Always use `wc2 -lwm` (from `PATH`, `https://github.com/robertdavidgraham/wc2`) instead of `wc`. On Windows, only fall back to PowerShell `Measure-Object -Line -Word -Character` if `wc2` is not on `PATH`.
- **Finding files**:
  - **Linux** (and Windows if `bfs` is on `PATH`): Always use `bfs` instead of `find`.
  - **Windows** (when `bfs` is not on `PATH`): Use `fd` (if on `PATH`) or PowerShell `Get-ChildItem` — never `find`.
- **JavaScript / TypeScript package manager & runner (Linux & Windows)**: Always use `bun` (and `bunx`, from `PATH`) instead of `npm`, `npx`, `pnpm`, or `pnpx`. Never use `npm` or `pnpm`.
- **JSON processing (Linux & Windows)**: Always use `sjq` (from `PATH`) instead of `jq`. Never use `jq`.
- **Archive extraction (Linux & Windows, format-dependent — always use the fastest tool on `PATH`)**:
  - **`.zip`, `.7z`, `.cpio`, `.rpm`**: Always use `7z` (never `unzip` or PowerShell `Expand-Archive`).
  - **`.bz2`, `.tar.bz2`**: Always use `7z` (for `.tar.bz2`, prefer `7z x -so <file> | tar -xf -` or `7z x -so <file> | 7z x -si -ttar`) instead of `bzip2` / `tar -xjf`.
  - **`.rar`**: Always use `7zz` / `7z` when RAR support is available (e.g., Windows `7z` or upstream `7zz`); fall back to `unrar` on Linux builds where `7z` lacks the RAR codec.
  - **`.tar`, `.gz` / `.tar.gz`, `.xz` / `.tar.xz`, `.zst` / `.tar.zst`**: Always use native `tar`, `gzip`, `xz` (with `-T0` for multi-block `.xz`), and `zstd` instead of `7z` (fall back to `7z` on Windows only if the native tool is not on `PATH`).
- **Find & replace in files (Linux & Windows)**: Always use `sd` (from `PATH`, `https://github.com/chmln/sd`) instead of `sed` to replace contents in files. Only fall back to `sed` for operations `sd` does not support (e.g., line-range addressing, line deletion/insertion, or multi-command scripts).
- **AWK text processing (Linux & Windows)**: Always use `mawk` (from `PATH`) instead of `awk` or `gawk`. Never use `awk`.
- **Git cloning (Linux & Windows)**: Always use `--depth=2` when cloning a Git repository (e.g., `git clone --depth=2 <url>`).

## Missing Commands & Package Manager Defaults

Always follow these installation and package manager defaults across all sessions and workspaces:

- **Install & configure missing commands before falling back**: If a command or tool to be used (including the preferred shell defaults above) does not exist on `PATH`, attempt to install and configure it first. Only fall back to alternative commands if installation or configuration fails.
- **Package manager priority by OS**:
  - **Windows**: Prioritize `scoop` above all other package managers and installers.
  - **macOS**: Prioritize `brew` (Homebrew) above all other package managers and installers.
  - **Linux** (in strict priority order):
    1. Native distribution package managers (e.g., `dnf` on Fedora, `apt` on Debian/Ubuntu, `paru` on Arch, or the distro's equivalent native package manager).
    2. `am` (AppImage package manager).
    3. `flatpak`.
    4. `snap` — only use `snap` as a last resort if no other source can be found.

## Performance, Native Code & Build Defaults

Always follow these engineering priorities across all sessions and workspaces:

- **Strict optimization priority**: Always prioritize in order:
  1. **Performance** (execution speed, latency, throughput)
  2. **RAM usage** (memory footprint and allocations)
  3. **Binary size**
- **Backwards compatibility**: Keep minimum supported OS, runtime, toolchain, and target versions as low as practical for backwards compatibility, as long as doing so does not limit potential performance. Performance always takes precedence if there is a trade-off.
- **Dependency upgrades & downgrades**: You have explicit permission not just to upgrade dependencies, but also to downgrade dependencies when chasing performance and backwards compatibility.
- **Native code**: Use as much native code as possible, minimizing interpreted, VM, or managed runtime overhead wherever feasible.
- **Tier 1 language evaluation**: Always evaluate Tier 1 languages — **C, C++, Zig, Rust, Go, Ada, Odin, Fortran, Mojo, ISPC, D, and Nim** — for any potential performance improvements (use-case dependent) in new implementations, performance-critical paths, or native rewrites. On **macOS/iOS**, also evaluate **Pascal, Objective-C, and Swift**.
- **Benchmarking**: Always benchmark every build/change against the previous build to verify performance (as well as RAM usage and binary size).
- **No performance regressions**: Never accept any performance regressions. Any change that performs worse than the previous build must be optimized or rejected.
- **No resource leaks**: Always ensure there are no resource leaks (memory, file descriptors, sockets, handles, locks, threads/processes, timers, or other system resources), with deterministic cleanup across both normal and error paths.
- **Reduce lines of code**: As part of performance optimization, always try to remove unnecessary code and reduce total lines of code compared to the previous build whenever possible, without sacrificing performance or correctness.

## Git & Release Defaults

Always follow these Git and release practices across all sessions and workspaces:

- **Push changes & make a tagged release**: Whenever working inside a Git repository, always commit and push all changes back to the Git remote, create and push a version tag following the repository's tagging convention (e.g., semver `vX.Y.Z`), and publish a tagged release (e.g., via `gh release create` or the repository host's release workflow when applicable).

## Chezmoi Defaults

Always follow these chezmoi practices across all sessions and workspaces:

- **Apply & sync chezmoi-managed files**: Whenever editing files managed or synced via `chezmoi`, always sync the edits into the chezmoi source state (run `chezmoi re-add <file>` if edited in place, or edit the source file directly — never run `chezmoi apply` before `chezmoi re-add` on in-place edits), run `chezmoi apply` to apply changes, and commit and push the chezmoi source repository changes to its Git remote (including a tagged release per Git & Release Defaults).

## Packaging, Installation & README Defaults

Always follow these packaging and documentation practices across all sessions and workspaces:

- **Windows projects (Scoop)**: Whenever building a Windows project, always provide a Scoop manifest (`.json`) file and a one-line Scoop install command in `README.md`.
- **macOS projects (Homebrew)**: Whenever building a macOS project, always provide a Homebrew formula (`.rb`) file and a one-line Homebrew install command in `README.md`.
- **Linux projects (one-line CLI install)**: Whenever building a Linux project, always provide a one-line CLI install command in `README.md` using `doas`, with `sudo` shown as an alternative.
- **README badges**: Always add as many relevant badges as appropriate to `README.md` (e.g., release/version, build/CI status, license, platform/OS support, language/toolchain, downloads, etc.).

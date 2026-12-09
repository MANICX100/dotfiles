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

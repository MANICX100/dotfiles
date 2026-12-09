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
- **Archive extraction (Linux & Windows)**: Always use `7z` (from `PATH`) to extract files instead of `unzip` (or PowerShell `Expand-Archive`). Never use `unzip`.

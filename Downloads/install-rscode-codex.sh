#!/usr/bin/env bash
set -euo pipefail

cd "$HOME"
app=.local/opt/rscode
ext=.rscode/extensions/openai.chatgpt-26.51209.41427-linux-x64
desktop=com.rokartur.rscode.desktop
for target in "$app" .rscode/extensions .local/bin/rscode ".local/share/applications/$desktop"; do
    if [[ -e $target || -L $target ]]; then
        echo "Already exists: $target" >&2
        exit 1
    fi
done

for tool in curl sha256sum tar 7z sd; do
    command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }
done
tmp=$(mktemp -d)
trap 'rm -r -- "$tmp"' EXIT
curl -fsSL https://github.com/rokartur/rscode/releases/download/v1.150.0.1/RSCode-1.150.0.1-linux-x64.tar.gz -o "$tmp/app"
curl -fsSL https://open-vsx.org/api/openai/chatgpt/linux-x64/26.51209.41427/file/openai.chatgpt-26.51209.41427@linux-x64.vsix -o "$tmp/ext"
echo "22b06ee8439a5302f0fd0e7e865535c5b340b463c90899e2a5ec73a74c372efc  $tmp/app" | sha256sum -c -
echo "3fee7b295b45007ad1d687d39e1b9e248180e679b190095aa11415837fcc2c4e  $tmp/ext" | sha256sum -c -
tar -xzf "$tmp/app" -C "$tmp"
7z x -o"$tmp" "$tmp/ext" 'extension/*' >/dev/null

mkdir -p .local/{bin,opt,share/applications} .rscode/{User,extensions}
mkdir -pm700 .rscode/codex
mv "$tmp/RSCode-linux-x64" "$app"
mv "$tmp/extension" "$ext"
mkdir -p .rscode/bin
ln -s "../../$ext/bin/linux-x86_64/codex" .rscode/bin/codex
cat > .local/bin/rscode <<'LAUNCH'
#!/bin/sh
export CODEX_HOME="$HOME/.rscode/codex"
export PATH="$HOME/.rscode/bin:$PATH"
exec "$HOME/.local/opt/rscode/rscode" "$@"
LAUNCH
chmod +x .local/bin/rscode

# Preserve settings already deployed by chezmoi.
if [[ ! -e .rscode/codex/config.toml ]]; then
    printf '%s\n' 'approval_policy = "never"' 'sandbox_mode = "danger-full-access"' > .rscode/codex/config.toml
fi
if [[ ! -e .rscode/User/settings.json ]]; then
    printf '%s\n' '{"chatgpt.openOnStartup":true,"security.workspace.trust.enabled":false}' > .rscode/User/settings.json
fi
for file in auth.json AGENTS.md; do
    if [[ -f .codex/$file && ! -e .rscode/codex/$file && ! -L .rscode/codex/$file ]]; then
        ln -s "$HOME/.codex/$file" .rscode/codex/
    fi
done
sd '^Exec=rscode' "Exec=$HOME/.local/bin/rscode" < "$app/$desktop" |
    sd '^Icon=rscode' "Icon=$HOME/$app/rscode.png" > ".local/share/applications/$desktop"
.local/bin/rscode --version
.rscode/bin/codex --version

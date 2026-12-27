#!/usr/bin/env bash
# 一键安装 my_skills 到主流 AI Coding Agents（Claude Code / Codex / Antigravity）
# 用法:
#   ./install.sh          # 默认同时安装到已存在的 ~/.claude/skills、~/.codex/skills、~/.gemini/config/skills
#   ./install.sh claude   # 仅安装到 Claude Code (~/.claude/skills)
#   ./install.sh codex    # 仅安装到 OpenAI Codex (~/.codex/skills)
#   ./install.sh gemini   # 仅安装到 Antigravity (~/.gemini/config/skills)
#   ./install.sh all      # 强制创建并安装到以上全部三个目录

set -euo pipefail
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-auto}"

install_to() {
    local dest="$1"
    mkdir -p "$dest"
    local count=0
    for dir in "$REPO_DIR"/*/; do
        [[ -f "${dir}SKILL.md" ]] || continue
        local name
        name="$(basename "$dir")"
        rm -rf "${dest:?}/${name}"
        cp -R "$dir" "${dest}/${name}"
        count=$((count + 1))
    done
    echo "[OK] Installed ${count} skills -> ${dest}"
}

case "$TARGET" in
    claude) install_to "$HOME/.claude/skills" ;;
    codex)  install_to "$HOME/.codex/skills" ;;
    gemini) install_to "$HOME/.gemini/config/skills" ;;
    all)
        install_to "$HOME/.claude/skills"
        install_to "$HOME/.codex/skills"
        install_to "$HOME/.gemini/config/skills"
        ;;
    auto)
        installed_any=0
        for parent in "$HOME/.claude" "$HOME/.codex" "$HOME/.gemini/config"; do
            if [[ -d "$parent" ]]; then
                install_to "$parent/skills"
                installed_any=1
            fi
        done
        if [[ "$installed_any" -eq 0 ]]; then
            install_to "$HOME/.claude/skills"
            install_to "$HOME/.codex/skills"
        fi
        ;;
    *)
        echo "Usage: $0 [auto|all|claude|codex|gemini]" >&2
        exit 1
        ;;
esac

#!/bin/bash
# ============================================================
# save-session.sh — 快捷保存会话状态并 git commit
# 用法: ./save-session.sh [/path/to/project] [commit message]
#       在项目目录下直接运行: ai-save
#       带消息: ai-save "完成了用户认证模块"
# ============================================================

set -e

# 确定项目目录
if [ -n "$1" ] && [ -d "$1" ]; then
    PROJECT_DIR="$(realpath "$1")"
    COMMIT_MSG="${2:-"chore: update ai context"}"
else
    PROJECT_DIR="$(pwd)"
    COMMIT_MSG="${1:-"chore: update ai context"}"
fi

SESSION_FILE="$PROJECT_DIR/.ai/session.md"

if [ ! -f "$SESSION_FILE" ]; then
    echo "Error: No .ai/session.md found in $PROJECT_DIR"
    echo "Run ai-init or ai-sync first."
    exit 1
fi

echo "=== Saving AI Session ==="
echo "Project: $PROJECT_DIR"
echo ""

# ----------------------------------------------------------
# 1. 更新 session.md 的时间戳
# ----------------------------------------------------------
if command -v sed &> /dev/null; then
    DATE="$(date '+%Y-%m-%d %H:%M')"
    sed -i.bak "s/^Last updated:.*/Last updated: $DATE/" "$SESSION_FILE" 2>/dev/null \
        || sed -i '' "s/^Last updated:.*/Last updated: $DATE/" "$SESSION_FILE"
    rm -f "${SESSION_FILE}.bak"
    echo "[+] Updated timestamp in session.md"
fi

# ----------------------------------------------------------
# 2. Git commit（如果在 git 仓库中）
# ----------------------------------------------------------
if git -C "$PROJECT_DIR" rev-parse --git-dir &> /dev/null; then
    cd "$PROJECT_DIR"

    # 添加 context 文件
    git add -f .ai/ CLAUDE.md AGENTS.md 2>/dev/null || true

    # 检查是否有变更
    if git diff --cached --quiet 2>/dev/null; then
        echo "[=] No context changes to commit"
    else
        git commit -m "$COMMIT_MSG" --no-verify 2>/dev/null
        echo "[+] Committed: $COMMIT_MSG"
    fi
else
    echo "[=] Not a git repo, skipping commit"
fi

echo ""
echo "=== Session Saved ==="

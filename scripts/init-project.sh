#!/bin/bash
# ============================================================
# init-project.sh — 为一个新项目初始化 AI context
# 用法: ./init-project.sh /path/to/project
#       或使用别名: ai-init /path/to/project
# ============================================================

set -e

if [ -z "$1" ]; then
    echo "Usage: $0 /path/to/project"
    echo ""
    echo "Initializes .ai/ directory and CLAUDE.md for a new project."
    exit 1
fi

PROJECT_DIR="$(realpath "$1")"
PROJECT_NAME="$(basename "$PROJECT_DIR")"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONTEXT_DIR="$(dirname "$SCRIPT_DIR")"
DATE="$(date '+%Y-%m-%d %H:%M')"

if [ ! -d "$PROJECT_DIR" ]; then
    echo "Error: Directory not found: $PROJECT_DIR"
    exit 1
fi

echo "=== Initializing AI Context for: $PROJECT_NAME ==="
echo ""

# 创建 .ai/ 目录
mkdir -p "$PROJECT_DIR/.ai"

# CLAUDE.md
if [ ! -f "$PROJECT_DIR/CLAUDE.md" ]; then
    sed "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
        "$CONTEXT_DIR/templates/CLAUDE.md.tpl" > "$PROJECT_DIR/CLAUDE.md"
    echo "[+] CLAUDE.md"
else
    echo "[=] CLAUDE.md (already exists)"
fi

# session.md
if [ ! -f "$PROJECT_DIR/.ai/session.md" ]; then
    sed "s/{{DATE}}/$DATE/g" \
        "$CONTEXT_DIR/templates/session.md.tpl" > "$PROJECT_DIR/.ai/session.md"
    echo "[+] .ai/session.md"
else
    echo "[=] .ai/session.md (already exists)"
fi

# architecture.md
if [ ! -f "$PROJECT_DIR/.ai/architecture.md" ]; then
    cat > "$PROJECT_DIR/.ai/architecture.md" << EOF
# Architecture — $PROJECT_NAME

## 概述
<!-- 项目的整体架构描述 -->

## 模块关系
<!-- 核心模块及其依赖关系 -->

## 数据流
<!-- 数据如何在系统中流动 -->

## 关键设计决策
<!-- 为什么选择这样的架构 -->
EOF
    echo "[+] .ai/architecture.md"
fi

# decisions.md
if [ ! -f "$PROJECT_DIR/.ai/decisions.md" ]; then
    cat > "$PROJECT_DIR/.ai/decisions.md" << EOF
# Architecture Decision Records — $PROJECT_NAME

记录本项目中的重要技术决策。

---

<!-- 模板：
## ADR-001: 决策标题
**日期：** YYYY-MM-DD
**状态：** accepted / superseded / deprecated
**背景：** 为什么需要做这个决策
**决策：** 选择了什么方案
**理由：** 为什么选它，排除了哪些替代方案
**后果：** 这个决策带来的影响
-->
EOF
    echo "[+] .ai/decisions.md"
fi

# conventions.md
if [ ! -f "$PROJECT_DIR/.ai/conventions.md" ]; then
    cat > "$PROJECT_DIR/.ai/conventions.md" << EOF
# Conventions — $PROJECT_NAME

## 命名规范
<!-- 文件、变量、函数、类的命名约定 -->

## 代码风格
<!-- 项目特有的代码风格要求 -->

## Git 约定
- 分支命名：feat/xxx, fix/xxx, chore/xxx
- Commit 格式：type(scope): description

## 测试约定
<!-- 测试文件位置、命名、覆盖率要求 -->
EOF
    echo "[+] .ai/conventions.md"
fi

# scratchpad.md
if [ ! -f "$PROJECT_DIR/.ai/scratchpad.md" ]; then
    cat > "$PROJECT_DIR/.ai/scratchpad.md" << EOF
# Scratchpad — $PROJECT_NAME

临时笔记、调试线索、待验证的想法。
这个文件是临时性的，可以随时清空。

---

EOF
    echo "[+] .ai/scratchpad.md"
fi

# 同步生成 AGENTS.md
"$SCRIPT_DIR/sync-to-project.sh" "$PROJECT_DIR"

echo ""
echo "=== Project Initialized ==="
echo ""
echo "Next steps:"
echo "  1. Edit CLAUDE.md — fill in project overview and structure"
echo "  2. Edit .ai/architecture.md — describe your architecture"
echo "  3. Start working, and remember to run 'ai-save' before stopping"

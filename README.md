# AI Context System

跨工具、跨设备的 AI 上下文管理系统，支持 Claude Code、Codex、Claude Desktop。

---

## 目录结构

```
ai-context/
├── global/                  # 全局层 —— 所有项目共享
│   ├── identity.md          # 你是谁、偏好、协作方式
│   ├── feedback.md          # AI 行为规则和经验积累
│   ├── toolchain.md         # 常用技术栈速查
│   └── snippets.md          # 高频 prompt 片段和代码模式
│
├── templates/               # 项目级模板
│   ├── CLAUDE.md.tpl        # Claude Code / Desktop 入口模板
│   ├── AGENTS.md.tpl        # Codex 入口模板
│   └── session.md.tpl       # 会话状态模板
│
├── scripts/                 # 自动化脚本
│   ├── setup.sh             # 新电脑一键部署
│   ├── init-project.sh      # 为新项目初始化 context
│   ├── sync-to-project.sh   # 同步全局 context 到项目的 AGENTS.md
│   └── save-session.sh      # 快捷保存会话 + git commit
│
└── examples/
    └── demo-webapp/         # 示例项目，参考用
        ├── CLAUDE.md
        └── .ai/
            ├── session.md
            ├── architecture.md
            ├── decisions.md
            └── conventions.md
```

每个项目仓库内的结构：

```
your-project/
├── CLAUDE.md                # Claude Code / Desktop 读取入口
├── AGENTS.md                # Codex 读取入口（自动生成，勿手动编辑）
└── .ai/
    ├── session.md           # ★ 当前任务进度，每次启动必读
    ├── architecture.md      # 项目架构说明
    ├── decisions.md         # 技术决策记录 (ADR)
    ├── conventions.md       # 编码规范
    └── scratchpad.md        # 临时笔记（可不提交）
```

---

## 快速开始

### 第一次使用（新电脑）

```bash
# 1. clone 这个仓库
git clone git@github.com:XiaoHuZi-design/ai-context.git ~/.ai-context

# 2. 运行一键部署
cd ~/.ai-context && chmod +x scripts/*.sh
./scripts/setup.sh

# 3. 重新加载 shell
source ~/.zshrc   # 或 ~/.bashrc
```

`setup.sh` 会做两件事：
- 生成 `~/.claude/CLAUDE.md`（Claude Code 全局 context）
- 注册 `ai-sync`、`ai-save`、`ai-init` 快捷命令

### 为现有项目初始化

```bash
ai-init /path/to/your-project
```

这会创建 `CLAUDE.md`、`AGENTS.md`、`.ai/` 目录和所有 context 文件。

### 换新电脑

```bash
git clone git@github.com:XiaoHuZi-design/ai-context.git ~/.ai-context
cd ~/.ai-context && ./scripts/setup.sh
# 然后对每个项目重新运行 ai-init 或 ai-sync
```

---

## 日常工作流

### 开始工作
```
在 AI 工具里说：
"请先读取 .ai/session.md 了解当前进度，然后继续上次的任务。"
```

### 中断前（最重要的习惯）
```
在 AI 工具里说：
"请把当前进度更新到 .ai/session.md，包括已完成的、进行中的、
下一步要做什么、需要注意的问题。"

然后运行：
ai-save "简短描述这次做了什么"
```

### 更新全局规则（纠正 AI 后）
```bash
# 直接编辑 global/feedback.md，加一条规则
vim ~/.ai-context/global/feedback.md

# 重新生成 ~/.claude/CLAUDE.md
./scripts/setup.sh

# 同步到当前项目的 AGENTS.md
ai-sync .
```

### 快捷命令一览

| 命令 | 作用 |
|------|------|
| `ai-init /path/to/project` | 为新项目初始化全套 context |
| `ai-sync /path/to/project` | 同步全局 context 到项目 AGENTS.md |
| `ai-save "描述"` | 保存会话 + git commit |
| `ai-setup` | 重新部署全局 context 到 ~/.claude/ |

---

## 各工具兼容性

| 功能 | Claude Code | Codex | Claude Desktop |
|------|-------------|-------|----------------|
| 全局 context | `~/.claude/CLAUDE.md` ✅ | AGENTS.md 内嵌 ✅ | 内置 memory ✅ |
| 项目入口 | `CLAUDE.md` ✅ | `AGENTS.md` ✅ | `CLAUDE.md` ✅ |
| 会话恢复 | `.ai/session.md` ✅ | `.ai/session.md` ✅ | `.ai/session.md` ✅ |
| 新电脑部署 | `setup.sh` 一键完成 ✅ | 同左 ✅ | 同左 ✅ |

---

## 维护原则

**什么值得写进 context：** 结论、规则、决策、踩过的坑。

**什么不值得写：** 整段对话记录、可以从代码推断的内容、临时调试信息。

**维护频率：**
- `session.md` — 每次中断前必更新
- `feedback.md` — 纠正 AI 后随时追加
- `decisions.md` — 做重要技术决策后记录
- `identity.md / toolchain.md` — 低频，偏好变化时才改

---

## 为什么不用 Mem0 / Letta 这类框架

它们解决的是「在 AI 产品里给用户提供记忆」的问题（你是开发者，你在做产品）。
这套系统解决的是「我作为开发者，怎么让 AI 工具记住我的上下文」的问题。

文件级记忆的优势：
- AI 工具原生支持，零配置
- Git 天然版本控制
- 完全可读可编辑，没有黑盒
- 换电脑 clone 即用
- 零运营成本，无需部署服务

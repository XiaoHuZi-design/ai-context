# {{PROJECT_NAME}}

> 本文件由 ai-context 模板生成，是 Claude Code / Claude Desktop 的入口文件。
> 修改后请同步运行 `sync-to-project.sh` 更新 AGENTS.md。

## 全局规则

每次启动时，请读取以下全局 context（位于 ~/.ai-context/global/）：

- identity.md — 我的身份、偏好、协作方式
- feedback.md — AI 行为规则和经验
- toolchain.md — 技术栈速查

## 项目概述

<!-- 一段话描述这个项目是什么、做什么、给谁用 -->

## 技术栈

<!-- 列出本项目用到的语言、框架、数据库等 -->

## 目录结构

<!-- 只列关键目录，不要事无巨细 -->
```
src/
├── ...
├── ...
└── ...
```

## 关键文件

<!-- 列出 AI 最常需要接触的文件，减少扫描范围 -->

## 项目规范

- 详见 .ai/conventions.md（如有）
- 详见 .ai/decisions.md（如有）

## 当前状态

**每次启动必读：** `.ai/session.md`

这个文件记录了当前任务的进度、决策和下一步计划。
读完它就能恢复上下文，不需要重新扫描整个项目。

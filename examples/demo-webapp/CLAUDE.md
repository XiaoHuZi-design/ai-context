# BudgetTracker

> AI Context 入口文件 — Claude Code / Claude Desktop

## 全局规则

每次启动时，请读取以下全局 context（位于 ~/.ai-context/global/）：

- identity.md — 我的身份、偏好、协作方式
- feedback.md — AI 行为规则和经验
- toolchain.md — 技术栈速查

## 项目概述

个人记账 Web 应用。用户可以记录每日收支、自动分类交易、查看月度报表和预算追踪。
纯个人项目，目标是自己用 + 学习新技术。

## 技术栈

- 前端：React 18 + TypeScript + Tailwind CSS
- 构建：Vite
- 后端：Python FastAPI
- 数据库：SQLite（本地开发）/ PostgreSQL（生产）
- ORM：SQLAlchemy 2.0
- 部署：Docker + VPS

## 目录结构

```
frontend/
├── src/
│   ├── components/    # 可复用组件
│   ├── pages/         # 页面级组件
│   ├── stores/        # zustand 状态管理
│   ├── hooks/         # 自定义 hooks
│   ├── api/           # API 调用封装
│   └── types/         # TypeScript 类型定义
backend/
├── app/
│   ├── api/           # FastAPI 路由
│   ├── models/        # SQLAlchemy 模型
│   ├── services/      # 业务逻辑
│   ├── schemas/       # Pydantic schemas
│   └── utils/         # 工具函数
├── migrations/        # Alembic 数据库迁移
└── tests/             # pytest 测试
```

## 关键文件

- `backend/app/models/transaction.py` — 交易数据模型
- `backend/app/services/categorizer.py` — 自动分类引擎
- `frontend/src/stores/transactionStore.ts` — 前端交易状态
- `frontend/src/pages/Dashboard.tsx` — 主看板页面
- `docker-compose.yml` — 本地开发环境

## 项目规范

详见 .ai/conventions.md

## 当前状态

**每次启动必读：** `.ai/session.md`

# Session State — BudgetTracker

> 每次中断前更新，每次启动时必读。

Last updated: 2026-05-04 16:00

---

## 当前任务

**目标：** 实现交易自动分类功能

**分支：** feat/auto-categorize

## 进度

- [x] 分类规则数据模型定义 (`backend/app/models/category.py`)
- [x] 规则引擎核心逻辑 (`backend/app/services/categorizer.py`)
- [x] API 端点 `POST /api/transactions/categorize`
- [x] 前端 CategoryBadge 组件
- [ ] 交易列表页接入分类显示（`frontend/src/pages/Transactions.tsx`）
- [ ] 用户自定义规则的 CRUD 界面
- [ ] 单元测试（`backend/tests/test_categorizer.py`）

## 关键决策

- 用规则引擎而非 ML：数据量太小，规则更可控
- 优先级：用户自定义规则 > 关键词匹配 > 商户名匹配
- 未匹配的交易标记 `uncategorized`，不猜测，让用户手动分类
- 分类规则存在数据库，不写死在代码里（方便用户增删）

## 需要注意

- `categorizer.py` 第 87 行有 TODO：外币交易的分类逻辑还没处理
- 前端的 `CategoryPicker` 组件已有，在 `components/CategoryPicker.tsx`，可以直接复用
- 测试的 mock fixtures 还没更新到新的 Transaction schema

## 下次启动后第一件事

打开 `frontend/src/pages/Transactions.tsx`，在交易列表的每一行接入 `CategoryBadge` 组件。

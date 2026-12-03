# {项目名} — AGENTS.md

> **AI 协作入口** — 本文档定义了完整的 SSOT 规格驱动开发流程，AI 在协作时必须遵守。

---

## 一、核心原则

**SSOT（Single Source of Truth）** 核心理念：

> 每个决策都有唯一出处，每个实现都有规格可循。

| # | 维度 | 传统开发 | SSOT |
|:-:|:----|:--------|:-----|
| 1 | **输入** | 口头需求 / PRD 文档 | `sprints/sp-NNN-*/docs/` 完整产品设计 |
| 2 | **决策** | 群聊/会议口头决定 | `architecture/` 当前架构 + `architecture/adrs/` 决策历史 |
| 3 | **编码** | Dev 手写 → 凭记忆改 | AI 按 `sprints/*/specs/` 四文件执行 |
| 4 | **评审** | 代码 review | 先评 spec → 再验代码 |
| 5 | **AI 协作** | 一问一答，上下文反复丢失 | 五步流程，AI 有完整上下文 |
| 6 | **知识沉淀** | 代码里翻 | `docs/` + `architecture/` + `sprints/*/specs/` 明文化 |

---

## 二、角色识别（AI 接到任务时先做此步）

**SSOT 五步流程定义了 3 种角色，AI 收到任何请求时先判断「当前任务属于哪个角色」。**

| 角色 | 产出目录 | 判断依据 | 典型请求 |
|:----|:--------|:--------|:--------|
| 👤 **PM** | `docs/` + `sprints/*/docs/` | 涉及"功能是什么"、"业务流程"、"用户谁"、"长什么样" | 写产品文档、更新功能描述、设计原型、排版本计划 |
| 🔧 **Dev** | `architecture/` + `sprints/*/specs/` + 实现模块 + `assets/interfaces/` | 涉及"怎么实现"、"架构方案"、"接口契约"、"数据库" | 维护当前架构和契约语义、写实现切片、编码、修 bug |
| 🛠️ **Ops** | `assets/` | 涉及"部署"、"运维"、"契约发布"、"使用手册" | 发布契约、维护部署和运维手册、整理规范与存档 |
| 👥 **评审** | 无文件产出 | PM + Dev/TL 共同审查规格 | 方案评审、验收、决定是否进入编码 |

> **角色识别规则**：
> - 一条请求只属于一个角色。如果混合了 PM + Dev 的需求，先完成 PM 部分，再切到 Dev 角色。
> - PM 角色的文档编辑**始终遵循下方「编辑顺序」**，无论来自 brainstorm 还是用户直接要求修改。
> - **角色边界**：`docs/` + `sprints/*/docs/` = PM 产出，`architecture/` + `sprints/*/specs/` = Dev 产出，Ops 维护 `assets/` 中的四类运营资产。公共契约语义由生产方 Dev 维护，消费方参与评审，Ops 可负责发布。

### 📋 编辑顺序（PM 角色必须遵守，不跳序）

当角色识别为 PM（涉及 `docs/` 修改时），按以下顺序编辑，每步完成后再进入下一步：

| 序 | 文件 | 原因 |
|:--:|:----|:-----|
| 1️⃣ | `docs/product-overview.md` | 全局锚点，先定义产品是什么 |
| 2️⃣ | `docs/non-functional-reqs.md` | 技术约束基线（性能/安全/合规），可能为空置占位 |
| 3️⃣ | `docs/visual-design.md` | 视觉方向（或明确无 UI），可能为空置占位 |
| 4️⃣ | `docs/whitepaper.md` | 白皮书（产品愿景/定位/理念），可能为空置占位 |
| 5️⃣ | `sprints/sp-NNN-*/docs/` | 版本迭代设计，依赖前四步的全局决策 |

> 极简项目（纯脚本/CLI/无 UI）时，2️⃣3️⃣4️⃣ 写入一行占位说明「为什么不需要」，不可跳过文件。

---

## 三、五步开发流程

```
┌─────────────────────────────────────────────────────────────────────────┐
│ Step 1  │ PM 独作 — 产品设计阶段                                          │
│         │ 产出: docs/ + sprints/*/docs/ + prototypes/                    │
│         │ AI 角色: 协助润色、画 Mermaid 流程图、生成原型模板                  │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 2  │ Dev+AI 独作 — 架构设计与规格编写                                  │
│         │ 输入: sprints/*/docs/ 的功能描述                                │
│         │ 产出: architecture/ 当前架构 + 必要ADR + sprints/*/specs/ 实现切片│
│         │ Dev 给方向 → AI 写完整spec四文件                                 │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 3  │ PM + Dev 共同 — 方案评审                                        │
│         │ PM 审: "spec 的方案能满足业务需求吗?"                             │
│         │ Dev/TL 审: "方案架构合理、边界清晰吗?"                            │
│         │ → 通过 或 打回 Step 2                                           │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 4  │ AI 按 spec 执行 — 编码                                          │
│         │ 输入：已评审的 requirements.md、plan.md                          │
│         │ AI 生成代码 → 更新 tasks.md                                     │
│         │ 自检: typecheck + build + curl，按check.md自检并记录结果          │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 5  │ Dev 收尾 — 验收                                                │
│         │ 修复 AI 遗留的小 bug                                            │
│         │ 集成测试、回归检查                                               │
│         │ QA 跑 check.md → 签收                                          │
└─────────────────────────────────────────────────────────────────────────┘
```

> **关键设计**: 5 个步骤中 PM 和 Dev 只做 2 件真人决策的事（Step 1 产品设计、Step 3 评审），其余由 AI 执行。

---

## 四、各 Step 详细说明

### 4.1 Step 1 — PM 独作（AI 辅助）

**谁来干**: PM（产品经理），AI 可协作但不决策

**AI 能力边界**:

| 可以做的 | 不可以做的 |
|:--------|:----------|
| 润色产品文档文案 | ❌ 决定业务流程 |
| 画 Mermaid 流程图 | ❌ 定义验收条件 |
| 生成 HTML 原型模板 | ❌ 写技术方案 |
| 检查 sprint 文档的完整性 | |

**PM 交付物清单**（docs/ 根目录文件必须存在，详见下方「编辑顺序」和「占位规则」）:

| 文件 | 必需度 | 说明 |
|:----|:-----:|:-----|
| `docs/product-overview.md` | ⭐⭐⭐ | 用户画像、核心场景、术语表。后续文档锚点 |
| `docs/non-functional-reqs.md` | ⭐⭐⭐ | **必须存在**，无要求也要写一行占位。性能/SLA/安全/合规基线 |
| `docs/visual-design.md` | ⭐⭐⭐ | **必须存在**，无 UI 也要写一行占位。全局唯一审美边界（颜色/大小/设计语言/风格/动效），**禁业务设计** |
| `docs/whitepaper.md` | ⭐⭐ | **建议存在**，无对外需求可一行占位。愿景/市场/价值/商机，**质量门槛：全盘视野/无版本关联/低认知门槛** |
| `sprints/sp-NNN-*/docs/functional-overview.md` | ⭐⭐ | 5+ 功能点项目建议写。本冲刺功能索引，不维护进度状态 |
| `sprints/sp-NNN-*/docs/user-scenarios.md` | ⭐⭐⭐ | 用户旅程总览 + 用例清单。Dev 理解业务的基础 |
| `sprints/sp-NNN-*/docs/business-flows.md` | ⭐⭐⭐ | 核心业务流程图（Mermaid）。**业务闭环一眼可见** |
| `sprints/sp-NNN-*/docs/uml-pack.md` | ⭐⭐ | 软件工程图表包。**按需最小化绘制**，极简项目可一行占位 |
| `sprints/sp-NNN-*/docs/prototypes/` | ⭐⭐ | 客户端建议做：**prototypes.md**（页面结构/布局/内容/线框/文案）+ **prototype.html**（交互原型） |
| `sprints/sp-NNN-*/docs/SPRINT-features.md` | ⭐⭐⭐ | 每次冲刺的功能描述（含业务验收条件） |

> ⚠️ 必填（⭐⭐⭐）：`non-functional-reqs.md` 与 `visual-design.md` 过去常被 AI 漏写，极简项目也要一行占位说明为什么不需要。

### 📌 占位规则

> `docs/` 根目录下的每个文件在 Step 1 结束时**必须存在并有内容**。如果项目极简导致某文件无实质可写，必须写一行占位说明「为什么不需要」。

| 文件 | 占位示例 |
|:----|:--------|
| `non-functional-reqs.md` | `本项目为无用户交互的脚本工具，无特殊非功能需求要求。` |
| `visual-design.md` | `本项目无前端界面（纯后端/脚本/CLI），不涉及视觉设计。` |
| `whitepaper.md` | `本项目为内部工具，不涉及对外白皮书。` |

> 占位原则：说清楚**为什么不需要**，不留"可能是忘了"的疑问。

**进入 Step 2 的条件**: 至少 `product-overview.md` + `sprints/sp-NNN-*/docs/user-scenarios.md` + `sprints/sp-NNN-*/docs/SPRINT-features.md` 就位并经过 TL 技术可行性评审。

### 4.2 Step 2 — Dev+AI 独作（AI 主力）

**谁来干**: Dev 给方向（4 件事，10 分钟），AI 写产出

**Dev 的职责**:

| 决策 | 示例 |
|:----|:-----|
| 本次迭代拆几个 spec？每个 spec 的进入/退出边界 | `spec-001-前端交互` → `spec-002-后端服务` → `spec-003-真实联调` |
| 是否改变架构不变量 | 系统边界、数据归属、一致性/安全模型、核心技术选择变化 → 新增单文件 ADR 并同步当前架构 |
| 跨 spec 有向依赖 | 上游契约是什么？是否可并行？哪个 spec 负责移除 Mock 并收口？ |
| spec 重建关键信息 | 核心 API/表名、框架与依赖版本、migration 顺序、验收方式 |

> **规格编写原则**: 规格是可独立执行和验证的实现切片，不要求每份 spec 单独完成整个业务闭环。允许明确的有向依赖，但必须有稳定契约、进入/退出状态和收口责任。Mock 与真实实现共用同一契约；没有收口 spec 的 TODO/空实现不得进入 Step 4。

**AI 的职责**（基于 Dev 的方向自动完成）:

| 产出 | 内容 |
|:----|:-----|
| `architecture/*.md` | 更新受影响的当前架构事实 |
| `architecture/adrs/adr-YYYYMMDD-*.md` | 必要时新增一份不可变的历史架构决策 |
| `sprints/sp-NNN-*/specs/spec-XXX-*/requirements.md` | 架构基线 + 进入/退出状态 + 实现程度 + 临时边界 + 局部方案 |
| `sprints/sp-NNN-*/specs/spec-XXX-*/plan.md` | 可重建的实现顺序 + 文件清单 + 版本/迁移约束 |
| `sprints/sp-NNN-*/specs/spec-XXX-*/tasks.md` | 任务拆分 + 阶段边界状态 |
| `sprints/sp-NNN-*/specs/spec-XXX-*/check.md` | AI 自检 + 退出状态 + 人工验收 |

> **Step 2 的产出物必须让规格可独立执行、可验证、可按顺序重建**。删除实现代码后，Agent 依次执行已冻结 spec，应能恢复功能、业务逻辑、数据行为与产品外观等价的阶段交付，不要求源码逐字一致。

### 4.3 Step 3 — PM + Dev 共同评审（AI 不参与）

**这是唯一必须真人碰面的节点**。评审两件事：

| 谁审 | 审什么 | 通过标准 |
|:----|:------|:--------|
| PM | spec 的技术方案能否解决 sprint 里的业务需求 | "我看懂了，能解决问题" |
| Dev/TL | 架构是否合理、边界是否清晰、有没有遗漏 | "方案可行，没有重大隐患" |

涉及共享契约时，生产方和受影响的消费方还须确认字段、协议、数据所有权、兼容策略与迁移顺序。

> **规范质量检验**: PM 不需要懂技术实现，但要能理解"这个方案为什么能解决我的需求"。如果 PM 说看不懂 → 说明 Step 2 的 spec 没写好，需要打回。

**评审结论**:
- ✅ **通过** → 进入 Step 4（AI 编码）
- 🔁 **需修改** → 打回 Step 2，Dev+AI 修改后重新评审

### 4.4 Step 4 — AI 按 spec 执行（AI 编码）

```
读已评审的 requirements.md、plan.md  → 理解方案
按 plan.md 逐文件实现
每步更新 tasks.md 状态
运行 check.md 中适用的自检(→ typecheck + build + curl)并记录结果
展示改动 → 等确认 → 提交
```

**AI 执行原则**:

1. 严格遵守 spec 实现，不擅自改方案
2. 实现中暴露预期外的设计问题 → 停在当前文件，打回 Step 2/3，不边写边改
3. 跨 spec 依赖不确定时 → 停止实现并回到 Step 2/3；只有 requirements 已定义正式契约和收口 spec 时才可实现 Mock/Adapter，禁止无归属 TODO
4. 每个 task 实现的标记要做 curl 或 typecheck 验证才标记 ✅
5. 按 `check.md` 中适用的自检验证任务，记录结果后再标记 ✅
6. 所有改动作 `git diff` 展示给用户确认后，再由用户提交

### 4.5 Step 5 — Dev 收尾验收（AI 辅助修 bug）

Dev 发现边界 bug → AI 推荐修复 → Dev 确认。

**Dev 职责**:
- 修复 AI 编码后遗留的小 bug
- 集成测试、回归检查
- QA 按 `check.md` 逐项跑验收 → 签收

### 4.6 常见问题

| 问题 | 回答 |
|:----|:-----|
| Step 1 写到什么程度才能进 Step 2？ | 至少产品概览 + 用户场景 + 冲刺功能描述就位，TL 评审过技术可行性 |
| Step 2 的 spec 要写多详细？ | 必须写清架构基线、进入/退出状态、实现程度、有向依赖、临时边界和收口责任，足以让其他 Agent 重建等价阶段交付 |
| Step 3 评审通不过怎么办？ | PM 看不懂 → 规范没写清楚；TL 不通过 → 架构有隐患。打回 Step 2 修改 |
| Step 4 AI 发现 spec 有坑怎么办？ | 停，告诉 Dev，打回 Step 2/3。不能边写边改 |
| PM 提需求时怎么分流？ | 最新 sprint 已有对应功能点（包括 Step 4 中）= 改需求，更新其 docs 和 spec 后重走 Step 2/3；否则 = 新需求，在最新 sprint 补 docs 并新建 spec。历史 sprint 只参考 |
| 一个 sprint 拆几个 spec？ | 按可独立执行和验证的实现切片拆分；允许契约化的有向依赖，不刻意追求零依赖或多拆 |

---

## 五、AI 执行规则

0. **角色识别优先**：收到任务后先按「角色识别」节判断属于哪个角色。PM 角色 → 文档编辑遵循编辑顺序；Dev 角色 → 按读顺序进入 specs 工作。
1. **Sprint 归属**：编号最大的 Sprint 是当前 Sprint，其余只作历史参考。需求修改当前 Sprint 已有功能点（即使 spec 已进入 Step 4）→ 更新其 docs 和对应 spec，重走 Step 2/3 后重新实现；否则 → 作为新需求补入当前 Sprint docs 并新建 spec。只有用户决定才新建 Sprint；没有 Sprint 先询问。
2. **读顺序**: AGENTS.md → `architecture/architecture.md` → 按任务需要读 `data-model.md` / `runtime.md` → 目标 sprint/docs/ → 目标 specs/。`architecture/adrs/` 只在追溯决策原因、架构改动或历史重建时按需读取，禁止每次全量重读
3. **不跳 step**: 没有经过 Step 3 评审的 spec，AI 不能进入 Step 4 编码
4. **不改方案**: AI 编码中发现 spec 有问题 → 停，告诉 Dev 回 Step 2/3，不能边写边改
5. **人机协作**: 所有文件 AI 都可编辑。修改后展示改动，用户确认后提交
6. **跨 spec 不读全量**: 下游只读上游在本 spec 中写入的 Context Contract（≤15 行），有共享边界时，必须查阅本 spec 引用的 `assets/interfaces/` 当前契约；依赖必须有向、契约稳定、收口有主
7. **架构决策变更**: 系统边界、数据归属、一致性/安全模型或核心技术选择变化 → 新增一份 `architecture/adrs/adr-YYYYMMDD-*.md`，同步更新 `architecture/` 当前文档并回到 Step 3 评审；普通字段、接口或 Mock 替换不自动视为架构变更
8. **禁止自动 git commit/push**: 先展示改动，等用户确认
9. **禁止全局派生状态**: Agent 不得为了自身校验、变更检测、契约维护或其他内部需要，在项目内保存或跨文件复制 hash（哈希）、版本号、时间戳、指纹、摘要等派生信息，也不得因此修改与当前业务任务无关的文件。此类需求只在必要时换用其他方案解决。以避免产生大量没有实际业务价值的 diff，增加人工审核成本。
10. **AI 工具无关性（Tool Independence）**:
   - SpecRocket 是纯文件约定，不依赖任何 AI 工具的特殊扫描/索引/上下文管理能力
   - AI 禁止无边界地扫描全项目来"理解项目"——必须按固定读顺序（AGENTS.md → architecture/ 当前文档 → 目标 sprint/docs/ → 目标 specs/）按需读取
   - Step 4 编码时，严格按 `plan.md` 的文件清单实现，不自动搜索或引用项目其他位置的文件
11. **按需读取（任务粒度分级，控制 token）**: 按任务规模决定读取范围，**禁止任何任务都全量重读 docs/**：
   - **P0 首次进入 / 架构级改动** → 全量读（规则 2 的标准读顺序）
   - **P1 局部功能改动** → 只读目标 sprint specs/ + 受影响的 docs 文件 + 相关 architecture 当前章节
   - **P2 文案 / 微小调整** → 只读目标文件本身
   - 拿不准时按低一级处理；发现信息不足再升级读取，而不是一开始就全量读
12. **增量更新（只改受影响段落）**: 修改文档/代码时**只更新受影响的部分**，禁止整篇重写或顺手"全面刷新"其他文件。普通文档只保留当前有效内容，历史由 Git 提供；`architecture/adrs/` 是不可变架构决策历史的唯一例外。全局粗粒度功能进度只维护在 `README.md`，规格执行状态只维护在 `tasks.md` 与 `check.md`
13. **图表规范（业务闭环可视化）**:
    - 产品设计文档至少包含 **1 个 Mermaid 流程图**（用户旅程总览或核心业务泳道图），让业务闭环一眼可见；复杂交互配时序图，有状态机配状态图
    - `uml-pack.md` 遵循**最小化数量原则**：按项目实际需要按需绘制，不追求全量；能用一个图说清就不画第二个，极简项目整文件一行占位
    - 工具环境不支持 Mermaid 渲染时，用 ASCII 图替代并标注「ASCII 备选」
14. **禁止自动浏览器验证原则**: 非代码开发阶段（文档/原型产出）不进行自动浏览器验证，节省时间和 token；交互原型（`prototypes/prototype.html`）交由 PM 人工验证

---

## 六、目录角色与产出规范

### 目录结构总览

```
project-root/
├── AGENTS.md                  # ★ AI 协作入口（本文档）
├── CLAUDE.md                  # Claude Code 入口（引用 AGENTS.md）
├── README.md                  # 项目介绍
│
├── docs/                      # ★ 稳定层 — 全版本通用的产品规划文档
│   ├── product-overview.md    # 产品概览（用户画像、核心场景、术语表）— 变动极小
│   ├── non-functional-reqs.md # 非功能需求 — 性能/SLA/安全/合规
│   ├── visual-design.md       # 视觉设计规范
│   ├── whitepaper.md          # 白皮书 — 产品愿景/市场定位/核心理念
│   ├── competition-strategy.md # 竞品策略（可选）
│   └── judge-qa.md            # 评委/投资人 Q&A（可选）
│
├── sprints/                   # ★ 迭代层 — 每次迭代的完整容器（PM 产品设计 + Dev 技术规格）
│   ├── _template/             # sprint 模板（创建新 sprint 时 cp）
│   │   ├── docs/              # ★ 冲刺产品文档（PM 产出）
│   │   │   ├── SPRINT-features.md    # 冲刺目标 + 功能清单 + 业务验收条件
│   │   │   ├── functional-overview.md # 本版本功能总览
│   │   │   ├── user-scenarios.md     # 本版本用户旅程 + 用例
│   │   │   ├── business-flows.md     # 核心业务流程图（泳道/时序/状态，Mermaid 必写）
│   │   │   ├── uml-pack.md           # UML 图表包（按需，最小化原则）
│   │   │   └── prototypes/           # UI 设计（prototypes.md）+ 交互原型（prototype.html）
│   │   │       ├── prototypes.md     # 本版本页面结构/布局/内容/线框/文案
│   │   │       └── prototype.html    # 可点击交互原型（纯演示）
│   │   └── specs/             # ★ 本次迭代的规格库（Dev 产出）
│   │       ├── _template/     # 规格模板（cp 建新规格）
│   │       │   ├── requirements.md  # 技术方案 + 边界 + 验收条件
│   │       │   ├── plan.md          # 实现步骤 + 文件清单
│   │       │   ├── tasks.md         # 任务拆分 + 验证 + 审计追踪
│   │       │   └── check.md         # AI 自检 + 人工验收清单
│   │       └── spec-001-功能名/     # 具体规格（编号+描述，cp _template 创建）
│   │           ├── requirements.md
│   │           └── ...
│   └── sp-001-冲刺名/         # 具体冲刺（每次迭代一个完整容器，cp _template 创建）
│       ├── docs/
│       └── specs/
│           ├── _template/
│           ├── spec-001-前端用户登录/   # 前端独立规格
│           └── spec-002-后端认证服务/   # 后端独立规格 → 可并行开发
│
├── architecture/              # ★ 当前技术架构（最多 3 份当前文档，不设 README）
│   ├── architecture.md        # 项目代码服务、模块、边界、调用关系与技术约束
│   ├── data-model.md          # 当前实体、关系、数据归属与演进约束
│   ├── runtime.md             # 中间件、外部服务、部署形态、配置、可用性与恢复边界
│   └── adrs/                  # ★ 架构决策历史（仅在架构不变量变化时新增）
│       ├── _template.md       # 单文件 ADR 模板
│       └── adr-19700101-决策名.md
│
├── apps/                      # ★ 前端/客户端/对外网关（实现域，规格在 sprint 内；归类见 §六判定）
│   └── app-web/               # 具体应用（框架项目，结构由框架决定）
│
├── businesses/                # ★ 后端业务服务（实现域）
│   └── user-service/          # 具体服务（框架项目，结构由框架决定）
│
├── tools/                     # ★ 团队自用辅助工具/脚本（非产品；归类见 §六判定）
│   └── backup-tool/           # 具体工具（框架项目，结构由框架决定）
│
├── assets/                    # ★ 运营资产（固定四类）
│   ├── README.md              # 定位说明
│   ├── interfaces/            # 对外接口文件（OpenAPI、API 契约、SDK 接口文档等）
│   ├── standards/             # 标准与规范（编码规范、数据字典、术语表、执行标准等）
│   ├── manuals/               # 文档存档（部署手册、运维手册、运营文档、FAQ、外部参考文档等非框架内的规范文档）
│   └── archive/               # 素材存档（图文素材、音频视频、录屏、二进制产物、尚有价值的历史存档等）
│
└── .gitignore
```

### 各目录职责

| 目录 | 类型 | 用途 |
|:----|:----|:-----|
| `docs/` | **稳定层** | 全版本通用的产品规划文档（概览/非功能/视觉/白皮书）。**不动摇的设计决策放这里，每次迭代的细节放 sprint** |
| `sprints/` | **迭代层** | 每次迭代的完整容器：`docs/`（PM 产品设计）+ `specs/`（Dev 技术规格）。**一个 sprint 的多个 spec 共同促成本次迭代的全部开发任务** |
| `architecture/` | **当前架构层** | 只维护 `architecture.md`、`data-model.md`、`runtime.md` 三份当前事实；不建 README，不保存迭代快照 |
| `architecture/adrs/` | **决策历史层** | 架构不变量变化时新增一份不可变单文件 ADR；它解释“为什么改”，不能代替当前架构文档 |
| `apps/` `businesses/` `tools/` | **实现域** | 以代码为主（前端/客户端、后端服务、辅助工具；可只含配置与镜像构建），不再携带规格。规格统一在迭代容器内。**三者的归类见下方判定规则** |
| `assets/` | **运营资产** | 对外接口、标准规范、文档存档、素材存档。有保留价值的历史资料可直接归入 `assets/archive/`，包括没有现行引用的资料 |

### apps / businesses / tools 内部配置说明与归类判定（新建或调整模块前必读）

> 内部配置说明：
- 项目所需配置和环境变量定义项来源于架构设计步骤中runtime.md
- 项目开发阶段以 `.example` 形式随所属项目存放
- 不同框架的项目配置文件形式可能不同，有的是.env有的是application.yml，全部在配置原始位置以`.example` 形式存放
- 项目试运行或者生产阶段，需要将.example复制为 .env 或者 application.yml 并根据实际环境修改配置值

> 归类规则：
- 归类只由**服务对象 + 交付形态**决定，**与目录名、仓库名、组件名无关**。

| 顺序 | 判据 | 结论 |
|:--|:--|:--|
| ① | 能力只为团队自身的开发 / 运维 / 实施 / 测试 / 交付服务，产品最终用户感知不到它 | `tools/` |
| ② | 服务产品用户，且用户**直接访问或使用**：客户端制品（安装包 / 签名 / 上架）、Web 前端、对外网关 | `apps/` |
| ③ | 服务产品用户，但只被**程序或`apps/`**调用（用户不直接访问）：常驻的 API / 数据 / 消息服务 | `businesses/` |
| ④ | 同时满足 ②③ | 拆分为 `apps/` + `businesses/`，不合并 |

**一句话判据：** 把它删掉，**产品的最终用户会不会感知到**？会 → 不是 `tools/`。

**注意：** 外部程序直接调用的业务 API 归 `businesses/`，负责对外接入或路由的网关归 `apps/`。

**禁止事项**
- 名称含「工具 / tool / util / helper / script / 脚本」→ **不能**据此放进 `tools/`；名称含「app / client」→ 同样不能据此放进 `apps/`。
- 有界面 ≠ `apps/`：内部运维面板只有团队使用，仍属 `tools/`。
- 无界面 ≠ `tools/`：交付给客户现场使用的 CLI，仍属 `apps/`。
- 会上架、有安装包、会交付到客户手里的产物，无论多小都属产品层，不进 `tools/`。
- 有无自研代码不是判据：只含配置与镜像构建、直接使用外部镜像的项目，同样按 ①②③ 归类。

**必须留证据**：归类结论要能指出构建产物（`tauri.conf.json`、`*.xcodeproj`、`electron-builder.*` 等）、分发配置、依赖清单或调用方；写不出证据不得下结论。

> 典型误判：「视频重命名工具」带 macOS 客户端、有安装包 → 应为 `apps/`，不是 `tools/`。

> **关键约束**: `docs/` 根目录不存放版本迭代型文档（如场景、流程、图表、原型）。迭代型产品文档必须随版本放入 `sprints/sp-NNN-*/docs/`，一个版本一个完整的 sprint 容器；技术规格放入同 sprint 的 `specs/`。

---

## 七、Spec 四文件详解

### 7.1 为什么 specs 在 sprint 容器内

**一次冲刺确定后 → 读取当前架构 → 必要时先形成 ADR 并更新当前架构 → 拆多个阶段规格完成开发**。每个 spec 是可执行、可验收的实现切片；允许显式有向依赖，但必须冻结契约、写清进入/退出状态和最终收口责任：

```
sprints/sp-001-核心交易/specs/
├── _template/                       # 规格模板（cp 建新规格）
│   ├── requirements.md
│   ├── plan.md
│   ├── tasks.md
│   └── check.md
├── spec-001-前端收银台/             # 前端独立规格（可并行开发）
│   ├── requirements.md
│   ├── plan.md
│   ├── tasks.md
│   └── check.md
└── spec-002-后端订单服务/           # 后端独立规格（可并行开发）
    ├── requirements.md
    └── ...
```

**新建规格**：`cp -r specs/_template specs/spec-{XXX}-{规格名}`，编号在冲刺内递增（001, 002…），描述使用短横线。

**规格编写原则**: 遵循「4.2 Step 2」中的完整规则，不在本节重复定义。

**原因**: 一次迭代的开发任务是一个整体（前端+后端+服务），spec 按迭代聚合才能保证并行开发互不干扰、上下文干净、冻结即全冻结。实现域（apps/businesses/tools）只关心实现，不再维护规格。

### 7.2 四文件模板

#### requirements.md — 技术方案 + 边界

```
# spec-{XXX}: {功能标题}

## 架构落地边界
- 当前架构基线：引用 `architecture/` 当前文档与适用 ADR
- 进入状态：本规格开始前已存在的真实能力
- 本规格实现程度：本次真正落地的功能、业务、数据和界面范围
- 退出状态：完成后可由后续规格直接依赖的能力

## 临时实现与收口责任
（Mock、适配器、占位字段必须共用正式契约，并指定替换它的后续规格）

## 局部实现方案
（仅写本规格如何落地，不在规格内另造系统级架构）

## 接口/API 设计
（方法、路径、请求/响应结构、错误处理）

## 数据/存储设计
（表结构 / Schema / 缓存键，如涉及）

## 边界
（不做什么、不做哪些场景、不做兼容）

## 验收条件
（清单式，每条可测试）
```

#### plan.md — 实现步骤 + 文件清单

```
# spec-{XXX}: 实现计划

## 文件清单
- [ ] `apps/{app}/src/fileA.ts` — 做什么
- [ ] `businesses/{service}/src/fileB.ts` — 做什么

## 实现顺序
1. 先做 X（依赖 Y）
2. 再做 Z

## 测试计划
（可选）
```

#### tasks.md — 任务拆分 + 验证

```
# spec-{XXX}: 任务拆分

| # | 任务 | 依据文件 | 负责人 | 预估 | 状态 |
|:-:|:----|:--------|:------|:----|:----:|
| T01 | 实现 X API | plan.md | @AI | 30min | ☐ |
| T02 | 实现 Y 函数 | plan.md | @AI | 20min | ☐ |

## 跨 spec 依赖

## 回归测试范围
```

#### check.md — AI 自检 + 人工验收

```
# spec-{XXX}: 验收清单

## 功能验收
| # | 检查项 | 方式 | AI 自检 | QA 验收 |
|:-:|:------|:----|:-------:|:-------:|
| 1 | API 返回 200 | curl | ✅ | ☐ |
| 2 | 边界条件处理 | 单元测试 | ✅ | ☐ |

## 代码质量
（类型检查、lint、构建通过等）

## 集成验收
（与上下游 spec 的联调检查项）
```

### 7.3 跨规格引用

所有 specs 共享一个 Context Contract 机制（≤15 行）：

```
## Context from Dependencies

### spec-002 (后端订单服务) → 接口契约
- `POST /api/orders` 创建订单，返回 `{ id, status }`
- `GET /api/orders/:id` 获取订单详情
```

A spec 想确认依赖方 B 的接口格式，直接在 A 的 `requirements.md` 里写上述 Context Contract。不需要翻 B 的规格。涉及共享边界时，必须引用并核对 `assets/interfaces/` 中的权威契约。**这种引用只读不写，下游规格不可修改上游规格。** 依赖必须有方向、契约稳定、责任归属明确；不存在“无主 Mock”或“以后再说”的 TODO。

---

## 八、architecture — 当前架构与历史决策

> `architecture/` 回答“系统现在是什么”，`architecture/adrs/` 回答“关键架构为什么变成这样”，spec 回答“本阶段把当前架构实现到什么程度”。三者不能互相替代。

### 8.1 当前架构只维护三份文档

| 文件 | 当前有效内容 |
|:----|:-------------|
| `architecture.md` | 项目自有代码的服务、模块、边界、调用关系、关键流程和技术约束 |
| `data-model.md` | 实体、关系、数据归属、持久化、一致性与兼容演进约束 |
| `runtime.md` | 为项目正常运行所需的中间件、外部服务、支持的部署形态，以及配置、密钥、可用性、观测与恢复边界 |

`architecture/` 根目录最多这三份 Markdown，不添加 README，不保存按冲刺复制的架构快照。部署脚本和配置随所属模块存放，部署与运维手册进入 `assets/manuals/`，非功能目标进入 `docs/non-functional-reqs.md`。

### 8.2 什么时候新增 ADR

只有系统边界、数据归属、一致性/安全模型或核心技术选择等**架构不变量**发生变化时，才新增 `architecture/adrs/adr-YYYYMMDD-决策名.md`，并同步更新受影响的当前架构文档。普通字段补充、局部接口实现、Mock 替换和规格内阶段差异不自动产生 ADR。

ADR 一经评审生效即作为历史决策保持不变；后续推翻它时新增 ADR，并引用被替代决策。ADR 记录背景、决策、前后差异、影响与生效规格，不复制整套当前架构。

### 8.3 架构、ADR 与 spec 的关系

- **当前架构文档**是 Agent 默认读取的技术全景，始终描述现在有效的设计。
- **ADR**是低频历史记录，只在追溯原因、评审架构变化或重建历史阶段时按需读取。
- **spec**是高频实现切片，记录进入状态、本规格实现程度、退出状态、临时实现和收口责任。
- 后续规格补齐前序规格的 Mock、字段或接线时，只要没有改变架构不变量，就更新规格实现边界和当前代码，不制造 ADR。
- 按依赖顺序执行各 sprint/spec 后，应能等价复原各阶段的功能、业务逻辑、数据行为和产品外观；不要求源代码字节一致。

---

## 九、文档与契约维护边界

- 产品、当前架构、冲刺、计划和需求文档只描述当前有效的设计、约束与实现，不维护“最近变更”“最后更新”、修订历史或文档生命周期状态；历史由 Git 提供。`architecture/adrs/` 是唯一的架构决策历史例外。
- 项目整体的粗粒度功能进度只维护在根目录 `README.md`，不描述实现细节。
- 规格中的 `tasks.md` 与 `check.md` 必须维护任务、自检和人工验收状态，这是规格执行闭环的一部分。
- 业务实体状态、UI 状态机和兼容性版本要求属于设计事实，不属于项目进度状态，应在对应设计中正常维护。
- `assets/interfaces/` 中的公共契约属于代码实现的一部分，每个接口只保留一份当前有效的权威定义，并与实现同步修改；不按日期或修订号复制历史契约。
- 如果系统同时支持多个协议版本，在同一份当前契约中描述实际仍受支持的版本，历史差异由 Git 提供。

---

## 十、迁移：现有项目引入 SSOT（Retrospec）

### Phase 0（30分钟）

使用 SpecRocket 创建骨架：

```bash
# 先将完整框架克隆到现有项目之外，再从项目根目录执行
/path/to/SpecRocket/spec-rocket migrate

# 或手动
mkdir -p apps/ businesses/ tools/ architecture/adrs docs/ sprints/
mkdir -p assets/{interfaces,standards,manuals,archive}
```

### Phase 1: 收敛当前架构与历史 ADR

- 先在 `MIGRATION-REPORT.md` 中把每份旧 ADR/架构资料分类为“当前有效、纯历史、混合”，再结合代码、数据迁移、部署配置和公共契约，把全部当前事实收敛到 `architecture.md`、`data-model.md`、`runtime.md`
- 三份当前架构必须能脱离 ADR 独立说明系统边界、模块链路、数据生命周期、运行拓扑与失败恢复；ADR 只解释为什么决策
- 把旧 `ADR/*.md` 转成单文件历史决策，沿用旧版迁移命名 `adr-YYYYMMDD-旧编号-名称.md`，并按报告更新引用。已归档的历史文件名沿用。把 3.x `adrs/adr-*/` 完整保留为 `.legacy/` 后再提炼。证据矩阵逐项完成且独立阅读门禁通过后，才删除 `.legacy` 与迁移报告
- 旧 `assets/configs/` 或根目录 `config/` 按引用关系并入所属实现模块，同步配置路径和 `assets/README.md`、`architecture/runtime.md` 中的旧指引。根目录旧 `archive/` 归入 `assets/archive/`，同名内容保留两份并复核。
- 根目录 `AGENTS.md` / `CLAUDE.md` 按最新模板整文件替换前，脚本会将新旧差异写入临时的 `MIGRATION-REPORT.md`。检查其中被删除的内容：已在其他权威文档存在、已失效或属于旧框架的内容保持删除；仍有效且仅存于旧入口的项目信息，按语义归入对应权威位置

### Phase 2: 为存量功能写 Retrospec（3 文件，无 plan.md）

- `requirements.md`: 当前功能 + 边界 + 已知问题
- `tasks.md`: 记录已存在的功能点
- `check.md`: 当前行为作为验收基线

Retrospec 用这三个文件记录已有行为和验收基线。改动这些功能时，按当前冲刺规则使用含 `plan.md` 的四文件实现规格，通过 Step 3 评审后进入 Step 4。

已有四文件规格还需补齐架构基线、进入状态、实现程度、退出状态、临时实现与收口责任；已完成规格只补事实，不改写当时交付边界。

### Phase 3: 新功能强制走 Sprint → 当前架构/必要 ADR → spec 流程

### Phase 4: 逐步覆盖存量

> 每次 sprint 选 1 个模块写 Retrospec，逐步覆盖。

---

## 十一、升级路径

从 Lite（单人全包）升级到完整 SSOT：

1. 用引导脚本创建骨架
2. 创建 `docs/` 写全版本通用产品文档
3. 创建 `sprints/sp-001-冲刺名/docs/` 开始第一个版本设计
4. 创建 `architecture/` 三份当前文档和 `architecture/adrs/` 单文件决策历史
5. Step 2 时在 `sprints/sp-001-冲刺名/specs/` 中拆解多个规格
6. 用 `AGENTS.md` 作为 AI 协作入口

---

## 十二、审计追踪

每个 spec 的 `tasks.md` 维护任务状态和验证证据：

```
T01 | 实现注册 API  | plan.md  | @dev_a  | 30min  | ☐ → ✅ (2026-07-20, curl 返回 201)
```

---

## 十三、快速参考

### 创建新项目（推荐：使用 SpecRocket）

```bash
# 从完整框架创建尚不存在的项目目录
git clone https://github.com/Toketec/SpecRocket.git
cd SpecRocket && ./spec-rocket init "项目名"
cd "项目名"
```

在新项目的 AI 会话中运行 `/spec-rocket brainstorm`。

> SpecRocket 是 agent 无关的 CLI 引导工具。所有 Agent 以 `AGENTS.md` 为通用协作入口；`CLAUDE.md` 只为 Claude Code 提供引用入口。

### 手动操作（无 SpecRocket）

```bash
# 人工确认开启下一冲刺后创建（NNN 为下一编号）
cp -r sprints/_template sprints/sp-NNN-冲刺名

# 创建框架项目示例
npx create-next-app@latest apps/my-app   # 前端（Next.js）
spring init --dependencies=web,data-jpa businesses/my-service  # 后端（Spring Boot）

# 创建新规格（在目标 sprint 内，编号递增）
cp -r sprints/sp-NNN-冲刺名/specs/_template sprints/sp-NNN-冲刺名/specs/spec-XXX-功能名

# 创建新 ADR（仅架构不变量变化时，单文件）
cp architecture/adrs/_template.md "architecture/adrs/adr-$(date +%Y%m%d)-决策名.md"

# 创建新原型（UI 设计文档 + 交互原型）
cp -r sprints/_template/docs/prototypes sprints/sp-NNN-冲刺名/docs/
```

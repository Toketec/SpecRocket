# {项目名} — AGENTS.md

**AI 协作入口** — 本文档定义了完整的 SSOT 规格驱动开发流程，AI 在协作时必须遵守。

---

## 一、核心原则

**SSOT（Single Source of Truth）** 核心理念：每个决策都有唯一出处，每个实现都有规格可循。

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

**框架角色只有 PM、Dev/TL、Ops、QA。** Dev 和 TL 指同一人，由该人承担开发和技术负责人的职责。收到任务时，先判断涉及哪项职责。AI 按五步流程辅助或执行相应工作。

| 角色 | 产出目录 | 判断依据 | 典型请求 |
|:----|:--------|:--------|:--------|
| 👤 **PM** | `docs/` + `sprints/*/docs/` | 涉及"功能是什么"、"业务流程"、"用户谁"、"长什么样" | 写产品文档、更新功能描述、设计原型、排版本计划 |
| 🔧 **Dev/TL** | `architecture/` + `sprints/*/specs/` + 实现模块 + `assets/interfaces/` | 涉及"怎么实现"、"架构方案"、"接口契约"、"数据库" | 维护当前架构和契约语义、写实现切片、负责技术评审、编码、修 bug |
| 🛠️ **Ops** | `assets/` | 涉及"部署"、"运维"、"契约发布"、"使用手册" | 发布契约、维护部署和运维手册、整理规范与存档 |
| ✅ **QA** | 规格的 `check.md` | 涉及人工验收和签收 | 逐项验证验收条件并记录结果，全部通过后签收 |

**角色识别规则**：

- 混合请求按职责拆分。涉及产品设计与技术方案时，先处理 PM 的部分，再处理 Dev/TL 的部分。Step 3 由 PM 与 Dev/TL 共同评审。
- 公共契约的维护、评审和发布分工见[公共契约维护原则](assets/README.md#公共契约维护原则)。

PM 按[产品文档的编辑顺序](docs/README.md#编辑顺序pm-角色必须遵守不跳序)确认上游设计。

---

## 三、五步开发流程

```
┌─────────────────────────────────────────────────────────────────────────┐
│ Step 1  │ PM 独作 — 产品设计阶段                                          │
│         │ 产出: docs/ + sprints/*/docs/ + prototypes/                    │
│         │ AI 协助润色、画 Mermaid 流程图、生成原型模板                        │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 2  │ Dev+AI 独作 — 架构设计与规格编写                                  │
│         │ 输入: sprints/*/docs/ 的功能描述                                │
│         │ 产出: architecture/ 当前架构 + 必要ADR + sprints/*/specs/ 实现切片│
│         │ Dev 给方向 → AI 写完整spec四文件                                 │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 3  │ PM + Dev/TL 共同 — 方案评审                                     │
│         │ PM 审: "spec 的方案能满足业务需求吗?"                             │
│         │ Dev/TL 审: "方案架构合理、边界清晰吗?"                            │
│         │ → 通过 或 打回 Step 2                                           │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 4  │ AI 按 spec 执行 — 编码                                          │
│         │ 文档输入：当前已评审的规格四文件                                  │
│         │ AI 生成代码 → 更新 tasks.md                                     │
│         │ 运行 check.md 中适用的自检并记录结果                            │
├─────────────────────────────────────────────────────────────────────────┤
│ Step 5  │ Dev 收尾 — 验收                                                │
│         │ 修复 AI 遗留的小 bug                                            │
│         │ 集成测试、回归检查                                               │
│         │ QA 跑 check.md → 签收                                          │
└─────────────────────────────────────────────────────────────────────────┘
```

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
| 检查 sprint 文档的完整性 | - |

**PM 交付物**：项目级产品文档与冲刺文档，必存在的文件均须存在并有内容。详情见[项目级产品文档指引](docs/README.md)和[冲刺文档指引](sprints/_template/docs/README.md)，按各自的必填与占位规则准备。

**进入 Step 2 的条件**是项目级和冲刺必备文档均已按[产品文档必填与占位规则](docs/README.md#必填与占位规则)和[冲刺文档存在与占位规则](sprints/_template/docs/README.md#存在与占位规则)就位，`SPRINT-features.md` 已明确冲刺目标、范围和业务验收条件，Dev/TL 已评审技术可行性，PM 与 Dev/TL 已确认适用的非功能需求可落地。

### 4.2 Step 2 — Dev+AI 独作（AI 主力）

**谁来干**: Dev 给方向，AI 写产出

**Dev 的职责**:
| 决策 | 示例 |
|:----|:-----|
| 本次迭代拆几个 spec？每个 spec 的进入/退出边界 | `spec-001-前端交互` → `spec-002-后端服务` → `spec-003-真实联调` |
| 是否需要记录架构决策 | 按[什么时候新增 ADR](architecture/README.md#什么时候新增-adr)判断 |
| 跨 spec 有向依赖 | 上游契约是什么？是否可并行？哪个 spec 负责移除 Mock 并收口？ |
| spec 重建关键信息 | 核心 API/表名、框架与依赖版本、migration 顺序、验收方式 |

**AI 的职责**（基于 Dev 的方向自动完成）:
| 产出 | 内容 |
|:----|:-----|
| `architecture/*.md` | 更新受影响的当前架构事实 |
| `architecture/adrs/adr-YYYYMMDD-*.md` | 必要时[起草 ADR](architecture/README.md#什么时候新增-adr)，通过 Step 3 后作为不可变历史记录 |
| `sprints/sp-NNN-*/specs/spec-XXX-*/` | 按[规格四文件职责与模板入口](sprints/_template/specs/README.md#文件作用与说明)编写实现规格 |

规格按[规格编写与拆分规则](sprints/_template/specs/README.md#规格编写与拆分)拆分与编写。涉及独立演进的共享边界（如跨服务、跨进程、跨语言、独立部署、对外调用、消息或文件交换、多消费方）时，在 Step 3 前明确生产方、消费方、`assets/interfaces/` 中的权威契约及兼容策略。局部接口在所属规格中定义。

**Step 2 的产出物必须让规格可独立执行、可验证、可按顺序重建**。删除实现代码后，Agent 依次执行已冻结 spec，应能恢复功能、业务逻辑、数据行为与产品外观等价的阶段交付，不要求源码逐字一致。

### 4.3 Step 3 — PM + Dev/TL 共同评审（AI 不参与）

**这是唯一必须真人碰面的节点**。PM 和 Dev/TL 必须共同完成以下评审。
| 谁审 | 审什么 | 通过标准 |
|:----|:------|:--------|
| PM | spec 的技术方案能否解决 sprint 里的业务需求 | "我看懂了，能解决问题" |
| Dev/TL | 架构是否合理、边界是否清晰、有没有遗漏 | "方案可行，没有重大隐患" |

涉及共享契约时，生产方和受影响的消费方还须确认字段、协议、数据所有权、兼容策略与迁移顺序。变更须同步契约、生产方、消费方、Mock 或生成物，以及相关 spec。破坏性变更回到 Step 2/3 重新评审。

**规范质量检验**: PM 不需要懂技术实现，但要能理解"这个方案为什么能解决我的需求"。如果 PM 说看不懂 → 说明 Step 2 的 spec 没写好，需要打回。

**四文件执行检查**：假设不打开四文件之外的设计文档，只读当前规格，能否确定实现范围、方案、执行顺序和验收结果？需要翻其他设计文档才能决定的内容，退回 Step 2 补入对应文件后再审。

**评审结论**:

- ✅ **通过** → 进入 Step 4（AI 编码）
- 🔁 **需修改** → 打回 Step 2，Dev+AI 修改后重新评审

### 4.4 Step 4 — AI 按 spec 执行（AI 编码）

**AI 执行细节**

1. 以当前已评审的规格四文件为完整文档输入。按 `tasks.md` 核对进入状态，按 `plan.md` 逐文件实现，并随步骤更新任务状态。涉及共享边界时，直查规格列出的权威契约核对项。
2. 按 `check.md` 执行适用自检（如 `curl`、`typecheck` 或等价验证），将结果记入 `check.md`。该任务的适用验证通过后，在 `tasks.md` 的「验证」列记录验证方式及结果或链接，再将「状态」由 `☐` 改为 `✅`。
3. 用 `git diff` 向用户展示本次改动。本次改动中有已暂存内容时，用 `git diff --cached` 补充展示。有未跟踪的新文件时，列出路径并展示内容。由用户确认并亲自提交。

**AI 执行原则**:

1. 严格遵守 spec 实现，不擅自改方案
2. 实现中暴露预期外的设计问题 → 停在当前文件，打回 Step 2/3，不边写边改
3. 跨 spec 依赖不确定时 → 停止实现并回到 Step 2/3；只有 requirements 已定义正式契约和收口 spec 时才可实现 Mock/Adapter，禁止无归属 TODO

### 4.5 Step 5 — Dev 收尾验收（AI 辅助修 bug）

Dev 发现边界 bug → AI 推荐修复 → Dev 确认。
- Dev 修复 AI 编码后遗留的小 bug，完成集成测试和回归检查。
- QA 按 `check.md` 逐项执行人工验收，通过后签收。无专职 QA 时由 Dev 执行，PM 确认业务验收条件均满足。

---

## 五、AI 执行规则

0. **角色识别优先**：按[角色识别](#二角色识别ai-接到任务时先做此步)确定职责。PM 按顺序编辑产品文档，Dev/TL 按读顺序进入规格工作。
1. **Sprint 归属**：编号最大的 Sprint 是当前 Sprint，其余只作历史参考。需求修改当前 Sprint 已有功能点（即使 spec 已进入 Step 4）→ 更新其 docs 和对应 spec，重走 Step 2/3 后重新实现；否则 → 作为新需求补入当前 Sprint docs 并新建 spec。只有用户决定才新建 Sprint；没有 Sprint 先询问。
2. **读取顺序**：所有阶段先读 `AGENTS.md`。
   - **Step 1–3**：`architecture/architecture.md` → 按任务需要读 `data-model.md` / `runtime.md` → 目标 sprint/docs/ → 目标 specs/。`architecture/adrs/` 只在追溯决策原因、架构改动或历史重建时按需读取，禁止每次全量重读。
   - **Step 4**：按当前已评审的规格四文件执行。
3. **不跳 step**: 没有经过 Step 3 评审的 spec，AI 不能进入 Step 4 编码
4. **不改方案**: AI 编码中发现 spec 有问题 → 停，告诉 Dev 回 Step 2/3，不能边写边改
5. **人机协作**：AI 可编辑项目文件，改动按[Step 4 的交付要求](#44-step-4--ai-按-spec-执行ai-编码)展示并交由用户提交。
6. **跨 spec 依赖**：下游在本规格的 `requirements.md` 的 `Context from Dependencies` 中记录必要的上游契约摘要（≤15 行）。实现时通过摘要获取上游信息，涉及共享边界时还须按引用核对 `assets/interfaces/` 的当前权威契约。依赖方向、只读约束及收口责任见[跨规格依赖与收口](sprints/_template/specs/README.md#跨规格依赖与收口)。
7. **架构决策变更**：按[什么时候新增 ADR](architecture/README.md#什么时候新增-adr)处理。
8. **禁止自动 git commit/push**: 先展示改动，等用户确认
9. **禁止全局派生状态**: Agent 不得为了自身校验、变更检测、契约维护或其他内部需要，在项目内保存或跨文件复制 hash（哈希）、版本号、时间戳、指纹、摘要等派生信息，也不得因此修改与当前业务任务无关的文件。此类需求只在必要时换用其他方案解决。以避免产生大量没有实际业务价值的 diff，增加人工审核成本。
10. **AI 工具无关性（Tool Independence）**:
   - SpecRocket 是纯文件约定，不依赖任何 AI 工具的特殊扫描/索引/上下文管理能力
   - AI 禁止无边界地扫描全项目来"理解项目"——Step 1–3 按规则 2 的顺序按需读取
   - Step 4 编码时，严格按 `plan.md` 的文件清单实现，不自动搜索或引用项目其他位置的文件
11. **按需读取（任务粒度分级，控制 token）**: 按任务规模决定读取范围，**禁止任何任务都全量重读 docs/**：
   - **P0 首次进入 / 架构级改动** → 全量按规则 2 的顺序读当前架构、目标冲刺文档与规格；数据、运行和 ADR 按任务需要查阅
   - **P1 局部功能改动** → 只读目标 sprint specs/ + 受影响的 docs 文件 + 相关 architecture 当前章节
   - **P2 文案 / 微小调整** → 只读目标文件本身
   - 拿不准时按低一级处理；发现信息不足再升级读取，而不是一开始就全量读
12. **增量更新（只改受影响段落）**: 修改文档/代码时**只更新受影响的部分**，禁止整篇重写或顺手"全面刷新"其他文件。普通文档只保留当前有效内容，历史由 Git 提供；`architecture/adrs/` 是不可变架构决策历史的唯一例外。全局粗粒度功能进度只维护在 `README.md`，规格执行状态只维护在 `tasks.md` 与 `check.md`
13. **图表规范（业务闭环可视化）**:
    - 产品设计类文档至少包含 **1 个 流程图**（用户旅程总览或核心业务泳道图），让业务闭环一眼可见；复杂交互配时序图，有状态机配状态图
    - 优先使用 Mermaid 绘制图表，工具环境不支持 Mermaid 渲染时，用 ASCII 图替代并标注「ASCII 备选」
14. **禁止自动浏览器验证原则**: 非代码开发阶段（文档/原型产出）不进行自动浏览器验证，节省时间和 token；交互原型（`prototypes/prototype.html`）交由 PM 人工验证
15. **md内容编写与更新规则**: 编写内容时优先以图文、表格、列表、流程等描述事实与因果关系，然后再考虑纯文本描述，兼顾人的内容清晰易读性与机器AI等专业理解性。内容更新时优先原位置更新、然后再考虑新增。避免迭代更新过程中全文变成大段纯文本的不可读内容。
16. **禁止自动添加无关文件原则**： 禁止在各级目录随意添加项目模版以外的说明文件、配置文件、缓存文件如readme、conf、cache等，除非框架需要或用户明确指出。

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
│   ├── README.md              # 产品文档指引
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
│   │   │   ├── README.md            # 冲刺文档指引
│   │   │   ├── SPRINT-features.md    # 冲刺目标 + 功能清单 + 用户使用流程 + 业务验收条件
│   │   │   ├── functional-overview.md # 本版本功能总览
│   │   │   ├── user-scenarios.md     # 本版本用户旅程 + 用例
│   │   │   ├── business-flows.md     # 核心业务流程图（泳道/时序/状态，Mermaid 必写）
│   │   │   ├── uml-pack.md           # UML 图表包（按需，最小化原则）
│   │   │   └── prototypes/           # UI 设计（prototypes.md）+ 交互原型（prototype.html）
│   │   │       ├── prototypes.md     # 本版本页面结构/布局/内容/线框/文案
│   │   │       └── prototype.html    # 可点击交互原型（纯演示）
│   │   └── specs/             # ★ 本次迭代的规格库（Dev 产出）
│   │       ├── README.md      # 冲刺规格指引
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
├── architecture/              # ★ 当前技术架构（README 指引与 3 份当前架构文档）
│   ├── README.md              # 架构文档指引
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
| :--- | :--- | :--- |
| `docs/` | **产品域** | 全版本通用的产品规划文档（概览/非功能/视觉/白皮书），见[产品文档指引](docs/README.md) |
| `architecture/` | **架构域** | 维护三份当前架构文档，见[架构文档指引](architecture/README.md)。`adrs/` 保存已评审的架构决策并解释变更原因，见[什么时候新增 ADR](architecture/README.md#什么时候新增-adr) |
| `sprints/sp-NNN-*/docs/` | **冲刺域** | PM 维护本次冲刺的产品设计、功能范围和业务验收条件，见[冲刺文档指引](sprints/_template/docs/README.md) |
| `sprints/sp-NNN-*/specs/` | **规格域** | Dev 维护本次冲刺的技术规格，多个 spec 共同覆盖本次迭代的开发任务，见[冲刺规格指引](sprints/_template/specs/README.md) |
| `apps/` `businesses/` `tools/` | **实现域** | 以代码为主（前端/客户端、后端服务、辅助工具；可只含配置与镜像构建），不再携带规格。规格统一在迭代容器内。**三者的归类见下方判定规则** |
| `assets/` | **运营资产** | [运营资产分类与归位规则](assets/README.md) |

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

## 七、文档与契约维护边界

- 产品、当前架构、冲刺、计划和需求文档只描述当前有效的设计、约束与实现，不维护“最近变更”“最后更新”、修订历史或文档生命周期状态；历史由 Git 提供。`architecture/adrs/` 是唯一的架构决策历史例外。
- 项目整体的粗粒度功能进度只维护在根目录 `README.md`，不描述实现细节。
- 规格中的 `tasks.md` 与 `check.md` 必须维护任务、自检和人工验收状态，这是规格执行闭环的一部分。
- 业务实体状态、UI 状态机和兼容性版本要求属于设计事实，不属于项目进度状态，应在对应设计中正常维护。
- `assets/interfaces/` 中的公共契约属于代码实现的一部分，每个接口只保留一份当前有效的权威定义，并与实现同步修改；不按日期或修订号复制历史契约。
- 如果系统同时支持多个协议版本，在同一份当前契约中描述实际仍受支持的版本，历史差异由 Git 提供。

---

## 八、迁移：现有项目引入 SSOT（Retrospec）

按最新版模板将正文写清、引用直达的规则同步到现有目录指引，保留项目专属内容。迁移时把已明确的实现与验收事实补入待实施规格四文件，需要决策的内容交 Step 2/3 处理。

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

## 九、升级路径

从 Lite（单人全包）升级到完整 SSOT：

1. 用引导脚本创建骨架
2. 创建 `docs/` 写全版本通用产品文档
3. 创建 `sprints/sp-001-冲刺名/docs/` 开始第一个版本设计
4. 创建 `architecture/` 三份当前文档和 `architecture/adrs/` 单文件决策历史
5. Step 2 时在 `sprints/sp-001-冲刺名/specs/` 中拆解多个规格
6. 用 `AGENTS.md` 作为 AI 协作入口

---

## 十、快速参考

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

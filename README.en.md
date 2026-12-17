<p align="center">
  <img src="https://img.shields.io/github/license/Toketec/SpecRocket?style=flat-square" alt="License">
  <img src="https://img.shields.io/badge/PRs-welcome-ff69b4?style=flat-square" alt="PRs Welcome">
</p>

<p align="center">
  <a href="README.md">🇨🇳 中文</a> · 🇬🇧 <b>English</b>
</p>

<h1 align="center">🚀 SpecRocket</h1>

<p align="center">
  <b>Spec-Driven Development (SDD) Framework</b><br>
  <i>Start a spec-driven project with one command. It works with any AI agent out of the box.</i>
</p>

<p align="center">
  👤 Tony Wang (王圣滔) · Senior AI × Web3 technical expert at FLYKITES · Serial entrepreneur in the Greater Bay Area · AI expert at Sangfor International · Former senior expert at Digiwin Software
</p>

<p align="center">
  <a href="#-quick-start">⚡ Quick Start</a> •
  <a href="#-why-specrocket">🎯 Why</a> •
  <a href="#-the-5-step-development-flow">📋 The 5-Step Flow</a> •
  <a href="#-comparison-with-alternatives">⚔️ Comparison</a> •
  <a href="#-use-cases">🏗️ Use Cases</a> •
  <a href="#-project-status">🗺️ Project Status</a>
</p>

<p align="center">
  <a href="https://github.com/Toketec/SpecRocket">
    <img src="https://img.shields.io/github/stars/Toketec/SpecRocket?style=social" alt="Star">
  </a>
  <a href="https://twitter.com/intent/tweet?text=SpecRocket%20-%20Spec-Driven%20Development%20Framework%20for%20the%20AI%20era&url=https://github.com/Toketec/SpecRocket">
    <img src="https://img.shields.io/badge/Tweet-%F0%9F%93%A3-blue?style=social&logo=twitter" alt="Tweet">
  </a>
</p>

---

## 🤯 The Problem: AI Development Chaos

### Scene 1: You vs AI — Talking Past Each Other

```
You:  "Build me an e-commerce checkout page"
AI:   "Sure!"  →  2,000 lines of code

You:  "No, I said B2B wholesale checkout, not retail"
AI:   "OK, I'll rewrite it!"  →  Another 2,000 lines

You:  "Wait, it needs to support payment by letter of credit"
AI:   "OK… I'll redesign it…"  →  A third attempt

A day later. Code exists. Can it ship? No.
```

### Scene 2: Vibecoding Party, Maintenance Nightmare

```
PM:   "AI is amazing, I'll code directly!"
First 2 weeks →  3 features a day, and the boss is thrilled
Month 1  →  The code piles up. Changing one button label takes 8 files.
Month 2  →  "Add search" → AI changes one thing → 3 pages break
Month 3  →  Team hires a developer to take over
Dev:     "What is this? No directory conventions, no module boundaries, no docs… I can't take this on."
```

> **The truth about vibecoding:** AI gives you the illusion of speed but shifts complexity to the future. **Speed without standards = technical debt accelerator.**

### Scene 3: A Disciplined Development Team Inherits an AI-Generated Monolith

Conventional development teams rely on modular design, interfaces, code review, and CI/CD. That discipline is difficult to apply to a mass of AI-generated code with gaps like these.

- Missing module boundaries leave the team guessing which changes will break other parts of the system.
- Missing specs leave the team guessing why the AI implemented it that way.
- Missing acceptance criteria make it hard to tell whether a change works as intended.
- Missing architecture records leave developers reluctant to touch critical paths.

> **The code runs, but the team cannot take it over. Turning working features into a product takes more than generating code.**

### The Core Problem

**Every root cause is the same: no "spec contract" between human and machine.**

AI doesn't know what you want → you guess what AI understood → lose-lose.
AI wrote something → nobody understands → nobody dares to touch → rewrite.

**SpecRocket's answer:**
> **Every decision has a single source of truth. Every implementation has a spec to follow.**

---

## 👤 Author's Note

I'm **Tony Wang (王圣滔)**, an AI expert at Sangfor International and a serial entrepreneur in the Greater Bay Area. I previously worked as a senior AI × Web3 technical expert at FLYKITES PTE LTD in Singapore.

Over eight years, I went from enterprise software to AI-native development. I was a senior expert at Digiwin Software. In 2015, I launched an early online errand initiative (Paoku/Dada) and validated demand for online-to-offline (O2O) delivery from scratch. I led an outstanding project at the Jiangsu Brand Society and have been a longtime partner of Singapore's National Youth Council (NYC) and Youth Plan. I've led several enterprise AI-native implementations and contributed to Funtana's local Web3 community operations and Pannetwork's AI-powered on-chain payments project, which secured funding.

I tried the mainstream approaches and learned the hard way where they fell short. SpecRocket grew out of those lessons from real projects.

Issues and pull requests are welcome. Help make SpecRocket better.

---

## 🎯 Why SpecRocket

| # | Problem | Solution |
|:-:|:--------|:---------|
| 1 | **AI context loss** | 5-step flow, each step produces artifacts, AI has full context |
| 2 | **Endless requirements back-and-forth** | PM writes product docs → Dev+AI write spec → one review pass |
| 3 | **Current architecture mixed with decision history** | `architecture/` keeps the current three-file view; `architecture/adrs/` preserves key decision history |
| 4 | **Unclear acceptance criteria** | `check.md` built-in checklist — AI self-checks + QA signs off |
| 5 | **Vibecoding handover disaster** | 5-step guarantees structured code with clear module boundaries. Code written by AI, handled by devs |
| 6 | **Tool lock-in** | Not a plugin, not a CLI dependency — pure file structure. **Any terminal + Git = it works** |

> 💡 **It's not just another scaffold. It's a human-AI collaboration protocol for the AI era.**

### 🔮 If LLMs Internalize the Methodology

One day, an LLM may learn all the rules of spec-driven development. You could say “follow the standard process” and have it carry out every step.

Would SpecRocket still matter? **Yes, even more so.** Your team will still need a stable set of artifacts it can read and use.

| Scenario | With SpecRocket | With AI as a black box |
|:---------|:----------------|:-----------------------|
| 📋 **Requirements handoff** | The PM reads the same `product-overview.md` the AI reads. | The team asks the AI to recall what was said last time. |
| 🧠 **Understanding the architecture and its decisions** | Read the three files in `architecture/` for the current design, then consult individual ADRs as needed to understand why decisions were made. | The team asks the AI what the architecture actually looks like now. |
| 🔍 **Code acceptance** | QA verifies each human acceptance item in `check.md` and signs off once all pass. | The team reads generated code and guesses whether it is correct. |
| 👥 **Dividing work across the team** | A sprint has several specs for different stages, with directed dependencies, stable contracts, and clear ownership of follow-through. | One file change affects three modules, and nobody feels safe making it. |
| 🚧 **Onboarding** | Read the current architecture and the relevant spec, then run `preview` to get started. | The new team member starts by asking the AI to explain the project. |

**SpecRocket gives teams durable artifacts they can read, review, and hand over.** Those files stay with the project in Git, beyond the lifespan of any LLM context window.

Even if every AI tool disappeared tomorrow, your project structure would still be clear, your documentation would still be intact, and your team would still know what to do.

> **SpecRocket puts the information people need to review, manage, and hand over in writing.**

---

## ⚡ Quick Start

### 📟 Manual (no AI tools)

```bash
git clone https://github.com/Toketec/SpecRocket.git
./SpecRocket/init.sh "my-project"
cd "my-project"
```

The project skeleton is ready. You can edit `docs/product-overview.md` to start writing product docs.

The project’s root README is generated from the [shared template](template/README.md), with a consistent header, navigation, five numbered core sections, and the SpecRocket version. Fill in project details within that layout. You can add subsections or real demos as needed.

> Omit the argument to enter a project name at the prompt. Both forms create a new subdirectory with that name in the current directory, which can already contain files or folders. Use `migrate` for an existing project.

---

### 🤖 AI (with AI agent)

Install the SpecRocket skill in your AI tool so it can read `SKILL.md`.

**Pick your tool:**

| AI Tool | How to install the skill |
|:--------|:------------------------|
| **Hermes Agent** | Clone the repository, then run `hermes skills install spec-rocket` |
| **Claude Code** | Clone → run `claude` in the dir → tell AI "install this GitHub skill" |
| **Trae / Cursor** | Clone → open dir in the tool → tell AI "install this GitHub skill" |
| **OpenClaw** | Clone → run `claw` in the dir → tell AI "install this GitHub skill" |
| **Prompt-based (universal)** | Copy the `SKILL.md` content into your AI as system prompt |
| **Any other AI** | Same — feed `SKILL.md` to your AI and say "this is your workflow spec" |

Once installed, the AI knows all slash commands. Now choose your scenario:

**Scenario A: Create a new project under the current directory**

```chat
Current directory: ~/projects
→ You: /spec-rocket init
→ AI: What is the project name?
→ You: my-project
→ AI: Created the project in ~/projects/my-project and entered it
→ You: /spec-rocket brainstorm
→ AI: Guides you through describing the product and generates the documentation
```

You can also run `/spec-rocket init "my-project"` to supply the project and subdirectory name directly.

**Scenario B: Existing project**

```chat
You: Enter ~/projects/legacy-app
→ You: /spec-rocket preview
→ AI: Analyzes the project → generates full overview
→ You: /spec-rocket migrate
→ AI: Reconstructs the project (intervene → understand → preserve original design → rebuild to latest standard → Retrospec)
→ Or: /spec-rocket brainstorm
→ AI: Guides you to describe the product → generates docs
```

> **Slash commands are shortcuts in AI chat.** Just type them like you're chatting — the AI executes them automatically.

---

### Command Overview

| Command | What it does | How long | Execution |
|:--------|:-------------|:---------|:----------|
| `init` | Create a project subdirectory with the project name and initialize Git. If you omit the name, the command asks for it first | Depends on whether a name is supplied | 📟 Manual / 🤖 Slash command |
| `brainstorm` | Guided product doc → sprint creation, then refine the project README | 💬 5 questions | 🤖 AI slash command |
| `migrate` | Automatic routing: SpecRocket projects → upgrade (align with the latest template skeleton, keep spec bodies frozen while allowing anchor references to be updated with heading changes, verify required template chapters, parent-child placement, and heading numbering, zero residue; an existing root README only gets the framework version block); other projects → rebuild (intervene → understand → preserve → rebuild → Retrospec; may modify or create any necessary files) | 🔄 Leaves business code intact | 🤖 AI slash command |
| `preview` | Generate full project overview page | 👁️ Instant | 🤖 AI slash command |
| `update` | Reinstall the complete SpecRocket Skill through the current agent's standard installation process | ⚡ Instant | 🤖 Slash command |

---

## 📋 The 5-Step Development Flow

The PM owns product design. One person fills both the developer and technical lead duties as Dev/TL. Ops maintains operational assets, and QA handles human acceptance.

```
┌─────────┬─────────────────────────────────────────────────────────────────────┐
│ Step 1  │ PM handles product design                                           │
│         │ Outputs: docs/ + sprints/*/docs/ + prototypes/                      │
│         │ AI helps refine documents, draw Mermaid flowcharts, and generate    │
│         │ prototype templates                                                 │
├─────────┼─────────────────────────────────────────────────────────────────────┤
│ Step 2  │ Dev and AI design the architecture and write specs                  │
│         │ Input: feature descriptions in sprints/*/docs/                      │
│         │ Outputs: current architecture in architecture/, any necessary ADRs, │
│         │ and implementation slices in sprints/*/specs/                       │
│         │ Dev sets the direction. AI writes all four files for each spec.     │
├─────────┼─────────────────────────────────────────────────────────────────────┤
│ Step 3  │ PM and Dev/TL review the proposed design                            │
│         │ PM: Does the spec meet the business requirements?                   │
│         │ Dev/TL: Is the architecture sound and are boundaries clear?         │
│         │ Approve the spec or return it to Step 2.                            │
├─────────┼─────────────────────────────────────────────────────────────────────┤
│ Step 4  │ AI implements the approved spec                                     │
│         │ Documentation input: the four approved files for the current spec. │
│         │ AI generates code and updates tasks.md.                             │
│         │ Run applicable self-checks in check.md and record the results.       │
├─────────┼─────────────────────────────────────────────────────────────────────┤
│ Step 5  │ Dev wraps up and confirms acceptance                                │
│         │ Fix minor bugs left by the AI.                                      │
│         │ Run integration tests and regression checks.                        │
│         │ QA runs the checks in check.md and signs off.                       │
└─────────┴─────────────────────────────────────────────────────────────────────┘
```

`SPRINT-features.md` defines sprint goals, features, user flows, and business acceptance criteria. `business-flows.md` describes how the business process runs.

**Spec as code.** Product, architecture, and sprint docs state their conclusions in place and link directly to authoritative details. Step 3 confirms that the four files contain the decisions needed to implement and verify the current spec. Step 4 follows those files.

**The four spec files**

- `requirements.md` defines the architecture baseline, entry and exit states, how much to implement, and the design for that slice.
- `plan.md` defines a reproducible implementation sequence.
- `tasks.md` tracks task status and verification evidence.
- `check.md` records AI self-checks, exit-state verification, and human acceptance results.

**Contracts apply at shared boundaries.** In Step 2, AI uses the current project to identify boundaries across services, languages, independent deployments, or external consumers. Public contracts apply to shared boundaries only. Before parallel development starts, identify the producer, consumers, and authoritative contract in `assets/interfaces/`. The user decides whether to build tools for contracts or data models. Any tools they choose to build go in `tools/` and follow the usual spec review, implementation, and acceptance process.

**The PM and Dev make the decisions in product design and review.** AI handles the remaining work and codes from the approved spec, following the steps in order and sticking to the agreed design.

---

## 📦 Repository Structure

```
SpecRocket/
├── AGENTS.md         ← Repository-wide AI collaboration entry
├── CLAUDE.md         ← Claude Code entry (references AGENTS.md)
├── SKILL.md          ← Standard skill file (AI slash command entry)
├── init.sh           ← Manual init script (no AI)
├── spec-rocket       ← CLI script (init / update / migrate)
├── ssot-convention.zh.md      ← Full SSOT manual (root repository only)
├── SSOT-开发方法论-培训.pptx    ← Training slides (root repository only)
├── template/               ← Project skeleton copied by init and migrate
│   ├── AGENTS.md              ← AI collaboration rules
│   ├── CLAUDE.md              ← Claude Code entry (references AGENTS.md)
│   ├── docs/                  ← Writing guide and four project-level product document templates，with README guides
│   ├── sprints/              ← README.md guides sprint docs and spec files, _template/ provides the sprint skeleton
│   ├── architecture/          ← README guide, three current architecture docs, and ADR history
│   ├── assets/                ← Operations assets (interfaces/standards/manuals/archive)
│   ├── apps/businesses/tools/ ← Implementation domains (code, configuration, or images; specs live in sprints)
│   └── ...
├── README.md         ← 🇨🇳 Chinese version
├── README.en.md      ← 🇬🇧 English version
└── LICENSE           ← MIT License
```

`apps/` holds clients, web frontends, and public gateways that product users access directly. `businesses/` holds business services called by applications or other programs. `tools/` holds utilities for the team itself. Specs live in sprints. Define configuration items and environment variables in `architecture/runtime.md` and keep `.example` files with the module that owns them.

---

## ⚔️ Comparison with Alternatives

| Dimension | **SpecRocket** 🚀 | spec-kit | superpowers | OpenSpec | nx/turborepo |
|:----|:----------------:|:---------:|:-----------:|:--------:|:------------:|
| **Focus** | 🎯 Lightweight SDD framework | Template generator | Prompt collection | Open standard | Build orchestrator |
| **Lock-in** | 🔓 **Pure files + Git** | CLI required | VS Code exclusive | None | nx CLI required |
| **AI-independent delivery** | ✅ Just `_template/` | ❌ CLI required | ❌ Plugin required | ✅ Convention only | ❌ |
| **Team roles** | ✅ 5-step method | ❌ | ❌ | ❌ | ❌ |
| **Iteration support** | ✅ sprints/NNN | ❌ One-shot | ❌ | ❌ | ❌ |
| **Product documentation** | ✅ Complete templates | ❌ Spec only | ❌ | ❌ | ❌ |
| **Current architecture + ADR history** | ✅ Built-in | ❌ | ❌ | ❌ | ❌ |
| **Acceptance strategy** | ✅ check.md | ❌ | ❌ | ❌ | ❌ |
| **Learning curve** | ⭐ **30 minutes** | ⭐⭐ | ⭐ | ⭐ | ⭐⭐⭐⭐⭐ |

**Bottom line:** SpecRocket is the only SDD framework that **defines team role boundaries, has built-in iteration support, and works without AI.**

---

## 🤖 Agent Compatibility

SpecRocket works with **any AI coding agent**. As long as your AI can read files, it can use SpecRocket.

| Agent | How it reads the skill |
|:------|:----------------------|
| **Hermes Agent** | Native `SKILL.md` format |
| Claude Code | `CLAUDE.md` references `AGENTS.md`; slash commands read `SKILL.md` |
| Cursor | `AGENTS.md`; slash commands read `SKILL.md` |
| Windsurf | `AGENTS.md`; slash commands read `SKILL.md` |
| Cline / Roo Code | `AGENTS.md`; slash commands read `SKILL.md` |
| Trae | `AGENTS.md`; slash commands read `SKILL.md` |
| Codex CLI | `AGENTS.md`; slash commands read `SKILL.md` |
| Aider | `AGENTS.md`; slash commands read `SKILL.md` |
| OpenClaw | `AGENTS.md`; slash commands read `SKILL.md` |

> Use the platform and AI tool you prefer. **`AGENTS.md` is the entry point for project collaboration. `SKILL.md` is the entry point for SpecRocket slash commands.**

---

## 🏗️ Use Cases

| Scenario | Recommended path |
|:----|:---------|
| 🆕 **New project** | 📟 Manual `./init.sh` or 🤖 AI `/spec-rocket init` → 🤖 `brainstorm` → 5-step flow |
| 🔄 **Introduce AI collaboration to an existing project** | 🤖 AI `migrate` → auto-detect: legacy SpecRocket projects go through upgrade (skeleton alignment); other projects go through rebuild (evidence matrix → architecture consolidation → ADR-free reading gate → Retrospec) |
| ⬆️ **Upgrade to latest methodology** | 🤖 Current Agent runs `/spec-rocket update` through its standard Skill installer → run `migrate` on the project (automatic upgrade path) |
| 🏁 **Hackathon** | 📟/🤖 `init` → review a minimal product design and spec → Step 4 AI coding |
| 👥 **Team training** | 📟 Manual `init` → read ssot-convention → PPT |
| 🤖 **AI-only project** | 🤖 `/spec-rocket init` → AI does the rest. Dev only reviews |
| 📦 **Enterprise standardization** | Use a shared project structure so new team members and AI agents can get started right away |

---

## 🌟 Who's Using SpecRocket

> *“Onboarding used to take a week. Now I give a new hire a SpecRocket project and they're up to speed in three hours.”*
> — Tech lead at a SaaS team

> *“We used SpecRocket in a hackathon. The PM wrote the requirements, the AI wrote the code, and we focused on the presentation. We took first place.”*
> — Winning team at a major tech company's internal hackathon

> *“We migrated from a messy monorepo. Now the boundaries of every module are remarkably clear.”*
> — Startup CTO

*[Share your story](https://github.com/Toketec/SpecRocket/issues/new).*

---

## 🗺️ Project Status

See the [project status in the Chinese README](README.md#-项目进度) for a high-level view of SpecRocket's capabilities. To contribute, see below.

---

## 🤝 Contributing

SpecRocket is a community-driven project. Contributions welcome:

- ⭐ **Star the repo** — best support
- 🐛 **Open an Issue** — bugs & suggestions
- 🔧 **Submit a PR** — code, docs, translations
- 💬 **Share** — write, record, tweet

```bash
git clone https://github.com/Toketec/SpecRocket.git
cd SpecRocket
# Make changes and PR!
```

When changing the core methodology, check the affected content in the full manual, training slides, Skill, project template, Chinese and English READMEs, and command implementation. Each must work on its own and convey the same rules. Limit validation to the affected scope and keep governance matrices, check scripts, and process reports outside the repository.

---

## 📚 Learning Resources

| Resource | Where to find it | Audience |
|:---------|:-----------------|:---------|
| 📖 **Full SSOT manual** | `ssot-convention.zh.md` at the repository root | First reading for all team members |
| 📊 **Training slides** | `SSOT-开发方法论-培训.pptx` at the repository root | Internal team training |
| 🤖 **AI collaboration rules** | `SKILL.md` | AI agents |
| 📋 **Project demo** | Run `/spec-rocket preview` | PMs and managers |

---

## ❓ FAQ

### Q1: Is SpecRocket a "Harness"?

**No.** We call it an **SDD Framework + Human-AI Collaboration Protocol**.

"Harness" in software engineering typically means "constrain/wrap something to control it" (test harness, evaluation harness), implying top-down control. SpecRocket doesn't constrain AI — it **defines role boundaries so everyone (including AI) can do their best work**:

| Harness trait | SpecRocket approach |
|:-------------|:-------------------|
| Wraps/constrains the lower layer | Gives AI clean context, doesn't constrain it |
| Top controls bottom | Defines PM→Dev→AI roles, not control |
| Depends on a specific runtime | Pure file structure, any terminal + Git works |
| High replacement cost | Zero tool lock-in, AGENTS.md is a universal entry point |

**In short: SpecRocket doesn't "harness" AI. It defines a protocol that humans and AI both follow.** Like HTTP defines how browsers and servers talk, SpecRocket defines the "PM writes docs → Dev gives directions → AI codes → Human reviews" interaction flow.

---

### Q2: Different AI tools scan projects differently — does this affect SpecRocket?

**The framework design has three built-in mitigations, so generally, no.** But your concern is valid — the docs hadn't addressed this explicitly before.

**Layer 1: Depends on file structure, not tool capabilities**

SpecRocket only requires an AI to: (1) read markdown files, (2) perform file operations per instructions, (3) code per spec. Every coding agent does these. No special context management or code understanding is required.

**Layer 2: Every AI touch-point is a "bounded single task"**

```chat
Step 2: Dev drops sprint docs → into a fresh AI conversation (clean context)
       → Dev splits the work into frontend, backend, and service specs
       → AI writes the four files for each spec → PM + Dev/TL review
Step 4: AI implements and verifies the current spec using its four approved files,
        updates tasks.md and records self-checks in check.md
```

The highest-numbered sprint is the current one. When a feature in the current sprint changes, update its docs and spec, then repeat Steps 2 and 3. If the feature is absent from the current sprint, create a new spec. Earlier sprints serve as references. Follow-up changes to their features become new requirements in the current sprint.

The AI never needs to "scan the whole project" on its own. Every step's input and output are pre-defined files. Differences in how tools scan directories have almost no impact on this flow.

**Layer 3: Context Contract (≤15 lines) boundary**

Cross-module dependencies are compressed to ≤15 lines. Even with different context handling, 15 lines isn't enough data to produce meaningful deviation.

**AI execution rule (updated in AGENTS.md):**
> AI MUST NOT explore the project directory structure on its own to "understand" the project — it must follow the prescribed reading order file by file. During Step 4 coding, implement strictly per plan.md's file list; do not auto-search other parts of the project.

**Bottom line: not zero risk, but the framework makes the risk controllable.** What matters isn't how an AI tool scans a project — it's whether the AI has a spec to follow. SpecRocket gives it that spec.

---

**MIT** · Part of the [Toketec](https://github.com/Toketec) organization.

Do whatever you want. Commercial use, modification, redistribution — all allowed.

---

<p align="center">
  <b>SpecRocket · Spec-driven development helps AI get it right the first time.</b><br>
  <a href="https://github.com/Toketec/SpecRocket">GitHub</a> •
  <a href="https://github.com/Toketec/SpecRocket/issues">Issues</a> •
  <a href="https://github.com/Toketec/SpecRocket/discussions">Discussions</a>
</p>

<p align="center">
  <sub>🔥 If this project helps you, <a href="https://github.com/Toketec/SpecRocket">⭐ star it</a> to help others find it.</sub>
</p>

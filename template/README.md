# {Project Name}

**项目骨架已就绪。** 从一个真实的使用场景出发，确定首个版本要为用户解决的问题。

> **SpecRocket 框架版本**：5.2.1
> · [SpecRocket 项目](https://github.com/Toketec/SpecRocket)

<p align="center">
  <a href="#快速开始"><strong>快速开始</strong></a>
  · <a href="#目录结构">目录结构</a>
  · <a href="#技术栈">技术栈</a>
  · <a href="#团队">团队</a>
  · <a href="#项目进度">项目进度</a>
</p>

---

## 快速开始

1. **定义产品**

   打开[产品概览](docs/product-overview.md)，写下谁会用它、当前在哪一步遇到困难，以及他们期待什么结果。
2. **规划首个冲刺**

   在 AI 工具中运行 `/spec-rocket brainstorm`，梳理产品需求、创建首个冲刺，并把明确的目标和使用场景写进这份 README。
3. **开始协作**

   阅读[协作指南](AGENTS.md)，了解从写规格、评审到交付的流程。

<!-- 项目有可用的入口后，将此处更新为实际的最短体验路径。 -->

## 目录结构

| 要找什么 | 从哪里开始 |
|:---------|:-----------|
| 产品定位、目标用户和使用场景 | [产品概览](docs/product-overview.md) |
| 每次迭代的设计和规格 | [冲刺目录](sprints/) |
| 模块职责、数据模型和运行方式 | [架构](architecture/architecture.md) · [数据模型](architecture/data-model.md) · [运行架构](architecture/runtime.md) |
| 接口、规范和运维资料 | [运营资产](assets/README.md) |

<details>
<summary>展开骨架目录树</summary>

```text
├── docs/                         # 产品文档
│   ├── product-overview.md
│   ├── non-functional-reqs.md
│   ├── visual-design.md
│   └── whitepaper.md
├── sprints/                      # 各次冲刺的产品设计与技术规格
│   └── _template/
│       ├── docs/
│       └── specs/
├── architecture/                 # 当前技术架构
│   ├── architecture.md
│   ├── data-model.md
│   ├── runtime.md
│   └── adrs/                     # 架构决策历史
├── apps/                         # 前端 / 客户端 / 对外网关
├── businesses/                   # 程序调用的后端业务服务
├── tools/                        # 团队自用工具与脚本
├── assets/                       # 运营资产（固定四类）
│   ├── README.md
│   ├── interfaces/
│   ├── manuals/
│   ├── standards/
│   └── archive/
├── .gitignore
├── AGENTS.md                     # 项目协作规则
├── CLAUDE.md                     # Claude Code 协作入口
└── README.md
```

</details>

实现模块可使用代码、配置或镜像交付。配置样板随所属模块存放，配置项和环境变量的定义见 [运行架构](architecture/runtime.md)。

项目结构的完整约定见 [SpecRocket SSOT 规范](https://github.com/Toketec/SpecRocket/blob/main/ssot-convention.zh.md)。

## 技术栈

| 层 | 技术 |
|:---|:-----|
| 前端 | 待确定 |
| 后端 | 待确定 |
| 数据库 | 待确定 |
| 部署 | 待确定 |

## 团队

| 角色 | 负责人 |
|:----|:------|
| PM / 产品 | 待确认 |
| Dev/TL / 开发与技术负责人（同一人） | 待确认 |
| Ops / 运维 | 待确认 |
| QA / 测试 | 待确认 |

## 项目进度

<!-- 项目整体的粗粒度功能进度只在本节维护。规格内的任务与验收状态分别在 tasks.md 和 check.md 维护。 -->

| 能力 | 状态 |
|:-----|:----:|
| 首个版本的核心能力 | 待梳理 |

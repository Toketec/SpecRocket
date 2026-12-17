# {Project Name}

<!-- 保留页首排版、徽章、导航、带编号的五个基本章节标题、顺序及表格。按项目事实填写内容，可增补子节或真实演示。 -->
<p align="center">
  <strong>从产品构想到首个可验收版本</strong>
  <br>
  从一个真实的使用场景出发，确定要服务的用户与要解决的问题。
</p>

<p align="center">
  <a href="AGENTS.md"><img alt="开发方式：规格驱动" src="https://img.shields.io/badge/SDD-Spec--Driven%20Development-0F766E?style=flat-square"></a>
</p>

<p align="center">
  <a href="#一快速开始"><strong>快速开始</strong></a>
  · <a href="#二目录结构">目录结构</a>
  · <a href="#三技术栈">技术栈</a>
  · <a href="#四团队">团队</a>
  · <a href="#五项目进度">项目进度</a>
</p>

<!-- 有可用的项目截图、演示或体验入口时，可以放在这里。 -->

> **SpecRocket 框架版本**：5.3.5
> · [SpecRocket 项目](https://github.com/Toketec/SpecRocket)

---

## 一、快速开始

1. 打开[产品概览](docs/product-overview.md)，写下目标用户、他们遇到的问题和期待的结果。
2. 在 AI 工具中运行 `/spec-rocket brainstorm`，梳理需求并规划首个冲刺。
3. 按[协作指南](AGENTS.md)进入规格编写、评审与交付。

<!-- 项目有可用入口后，在本节提供经过验证的最短上手路径。 -->

## 二、目录结构

| 要找什么 | 从哪里开始 |
|:---------|:-----------|
| 产品定位、目标用户和使用场景 | [产品概览](docs/product-overview.md) |
| 每次迭代的设计和规格 | [冲刺目录](sprints/) |
| 模块职责、数据模型和运行方式 | [架构](architecture/architecture.md) · [数据模型](architecture/data-model.md) · [运行架构](architecture/runtime.md) |
| 接口、规范和运维资料 | [运营资产](assets/README.md) |

<details>
<summary>查看完整目录结构</summary>

```text
├── docs/                         # 产品文档
│   ├── product-overview.md
│   ├── non-functional-reqs.md
│   ├── visual-design.md
│   └── whitepaper.md
├── sprints/                      # 各次冲刺的产品设计与技术规格
│   ├── README.md                 # 冲刺文档与规格四文件指引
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

## 三、技术栈

| 层 | 技术 |
|:---|:-----|
| 前端 | 待确定 |
| 后端 | 待确定 |
| 数据库 | 待确定 |
| 部署 | 待确定 |

## 四、团队

| 角色 | 负责人 |
|:----|:------|
| PM / 产品 | 待确认 |
| Dev/TL / 开发与技术负责人（同一人） | 待确认 |
| Ops / 运维 | 待确认 |
| QA / 测试 | 待确认 |

## 五、项目进度

<!-- 项目整体的粗粒度功能进度只在本节维护。规格内的任务与验收状态分别在 tasks.md 和 check.md 维护。 -->

| 能力 | 状态 |
|:-----|:----:|
| 首个版本的核心能力 | 规划中 |

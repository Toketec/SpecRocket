# ADR-{YYYYMMDD}: {决策名称}

> **文件名**: `adr-{YYYYMMDD}-{决策名}.md`
> **生效边界**: `sprints/sp-{NNN}-{name}/specs/spec-{XXX}-{name}/`
> **替代决策**: {无，或引用被替代的 ADR}
> **同步更新**: `architecture/{architecture|data-model|runtime}.md` 的 {章节}

## 背景

{什么长期约束、系统边界或风险要求做出架构决策。}

## 决策

{最终采用的架构决策。}

## 原有方案与调整

- 调整前: {原有决策或方式}
- 调整后: {新决策或方式}
- 不采用的方案: {选项与原因}

## 影响与代价

- 受影响的模块/数据/运行依赖: {范围}
- 兼容、迁移与回退边界: {边界}
- 接受的代价: {复杂度、资源、限制}

## 相关规格

- `sprints/sp-{NNN}-{name}/specs/spec-{XXX}-{name}/`: {本决策从哪个实现切片开始落地}

> ADR 是已通过 Step 3 评审的架构决策历史，创建后不改写原决策；后续变化新增 ADR，并同步更新 `architecture/` 中的当前有效架构。

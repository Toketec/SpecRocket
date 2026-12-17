# spec-{XXX}: {规格名称}

> **编写者**: Dev
> **所属冲刺**: `sprints/sp-{NNN}-{冲刺名}/`
> **规格路径**: `sprints/sp-{NNN}-{冲刺名}/specs/spec-{XXX}-{规格名}/`
> **新建规格**: 在项目根执行 `cp -r sprints/_template/specs/_template sprints/sp-{NNN}-{冲刺名}/specs/spec-{XXX}-{规格名}`（编号在冲刺内递增 001, 002…）
> **覆盖范围**: 前端 `apps/{app-name}/` · 后端 `businesses/{service-name}/` · 工具 `tools/{tool-name}/`（按需填写，可多选）
> **基于冲刺**: `sprints/sp-{NNN}-{冲刺名}/docs/SPRINT-features.md` 中的功能 F-{功能编号}
> **当前架构基线**: {写明约束本次实现的架构结论。需核对精确定义时，直达权威章节或文件}
> **依赖规格**: {无，或 `spec-00X-xxx`}
> **本文档职责**: 定义本次实现切片如何落地已评审架构，不重复定义系统架构。

## 一、问题

{就地写明需要解决的问题及本规格沿用的业务规则。需要追溯时，可用相对链接直达冲刺文档的对应章节。}

## 二、原冲刺功能

| 冲刺来源 | 功能 ID | 功能简述 |
|:--------|:------:|:--------|
| `sp-{NNN}-{冲刺名}` | F-{功能编号} | {来自 sprint 的业务描述} |

## 三、架构落地边界

### 3.1 进入状态

{执行本规格前，代码、数据、契约和上游 spec 已经提供什么。禁止依赖 Agent 自行猜测现有实现。}

### 3.2 本规格实现程度

{本次实现哪一段架构能力，哪些仍由后续规格完成。}

### 3.3 退出状态

{本规格完成后，系统可观察、可验证的功能、业务逻辑、数据行为与产品外观。}

### 3.4 临时实现与收口责任

| 临时边界 | 本规格的实现 | 正式契约 | 收口规格 | 收口后验证 |
|:---------|:---------------|:---------|:---------|:-----------|
| {Mock / Adapter / 空实现 / Feature Flag} | {当前行为} | {共享边界引用 `assets/interfaces/` 中的权威契约。规格内依赖引用对应的 Context Contract} | `spec-00X-xxx` | {如何证明已替换} |

> 无临时边界时明确写“无”。

## 四、局部实现方案

### 4.1 组件/模块结构

```text
{本规格触及的组件树、数据流、路由结构；不重复 `architecture/` 中的系统全局设计}
{例如:}
apps/web (页面层)
 └── LoginPage → POST /api/auth/login
businesses/auth-service (服务层)
 └── AuthController → AuthService → UserRepository
```

### 4.2 接口/API 落地

共享接口在本节写清落地范围、依赖行为和需核对的接口项，并定位到 `assets/interfaces/` 中的权威定义。模块内部接口可按下例描述。

```text
{method} /api/{path}
  请求: {结构}
  响应: {结构}
  错误处理: {loading/error/placeholder}
```

### 4.3 数据落地

```text
{本规格新增或变更的 migration / schema / 缓存键，以及适用的数据语义和不变量}
```

## 五、依赖项（跨 spec）

- `spec-00X-xxx`: {有向依赖与进入条件}

## 六、Context from Dependencies

```text
// 上游 spec-00X 提供的接口
GET /api/{resource} → {type}
POST /api/{resource} → {type}
```

> Context Contract 最多 15 行，只保留下游实现必须知道的契约。Mock 与真实实现必须遵守同一契约。

## 七、验收条件

- {可验证的功能或业务结果}
- {可验证的数据行为或契约结果}
- {可验证的产品外观与交互结果，如适用}
- {本规格明确不证明的后续能力}

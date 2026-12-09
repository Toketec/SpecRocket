# SPRINT-{NNN}: {冲刺名} — 业务流程图
> **负责人**: @{PM_name}

---

## 1. 核心业务流程图（必写）

> 泳道图（Mermaid `flowchart` + `subgraph`）：横向/纵向泳道区分参与方（用户 / 前端 / 后端 / 支付…）。

```mermaid
flowchart TD
    subgraph 用户
        A[进入页面] --> B[选择商品]
        B --> C[点击支付]
    end
    subgraph 系统
        C --> D{库存校验}
        D -- 通过 --> E[创建订单]
        D -- 失败 --> F[提示库存不足]
        E --> G[发起支付]
    end
    subgraph 支付渠道
        G --> H[收银台]
        H -- 成功 --> I[支付回调]
        H -- 取消 --> J[订单取消]
    end
    I --> K[完成闭环]
```

> 分支/异常流也要画出来（校验失败、超时、取消），异常分支是业务闭环的一部分。

---

## 2. 关键交互时序图（按需）

> 场景：跨多方的时序交互（如 用户-前端-后端-第三方），用 Mermaid `sequenceDiagram`。

```mermaid
sequenceDiagram
    participant U as 用户
    participant F as 前端
    participant B as 后端
    participant P as 支付渠道

    U->>F: 提交订单
    F->>B: POST /api/orders
    B->>B: 校验+落库
    B-->>F: 201 订单号
    F->>P: 拉起收银台
    P-->>B: 支付回调
    B-->>F: 支付成功
    F-->>U: 展示完成页
```

---

## 3. 状态转换图（按需）

> 场景：业务对象有明确生命周期（订单 / 任务 / 审批流），用 Mermaid `stateDiagram-v2`。

```mermaid
stateDiagram-v2
    [*] --> 待支付
    待支付 --> 已支付: 支付成功
    待支付 --> 已取消: 超时/用户取消
    已支付 --> 已发货
    已发货 --> 已完成: 确认收货
    已完成 --> [*]
```

# SPRINT-{NNN}: {冲刺名} — UML 图表包（按需选用）
> **负责人**: @{PM_name}

---

## 1. 用例图（Use Case）

> 适用：多角色、多权限、需要说清「谁 → 能做什么」的系统。
> Mermaid 无原生用例图，用 `flowchart` + `subgraph` 模拟（椭圆=用例，方框=参与者）。

```mermaid
flowchart LR
    U1((普通用户)) --> UC1[浏览商品]
    U1 --> UC2[下单支付]
    U2((管理员)) --> UC3[管理商品]
    U2 --> UC4[查看订单]
    subgraph 系统边界
        UC1
        UC2
        UC3
        UC4
    end
```

---

## 2. ER 图（数据模型）

> 适用：有数据库表设计、核心实体关系的系统（Dev 层）。

```mermaid
erDiagram
    USER ||--o{ ORDER : "下单"
    ORDER ||--|{ ORDER_ITEM : "包含"
    PRODUCT ||--o{ ORDER_ITEM : "被购买"
    USER {
        int id PK
        string name
        string email
    }
    ORDER {
        int id PK
        int user_id FK
        string status
        datetime created_at
    }
    ORDER_ITEM {
        int id PK
        int order_id FK
        int product_id FK
        int quantity
    }
```

---

## 3. 类图（Class Diagram）

> 适用：复杂业务代码的模块/类结构说明（Dev 层）。

```mermaid
classDiagram
    class OrderService {
        +createOrder(userId, items) Order
        +pay(orderId) bool
        -validateStock(items) bool
    }
    class OrderRepository {
        +save(order) void
        +findById(id) Order
    }
    OrderService --> OrderRepository
```

---

## 4. C4 架构图（系统上下文）

> 适用：多服务/多组件系统，说明模块边界与依赖（Dev 层）。

```mermaid
flowchart TB
    subgraph 客户端
        Web[Web 前端]
    end
    subgraph 服务端
        API[API Gateway]
        Biz[业务服务]
        DB[(数据库)]
        API --> Biz
        Biz --> DB
    end
    Web --> API
```

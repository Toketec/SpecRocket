# assets/ — 运营资产（Operations Assets）

> 本目录存放对外接口、标准与规范、文档和素材。Ops 维护运营资产。
> This directory holds external interfaces, standards, operational documents, and archived materials. Ops maintains the operational assets.

| 子目录 | 放什么 | 示例 |
|:-------|:-------|:-----|
| `interfaces/` | 对外接口文件 | OpenAPI、API 契约、SDK 接口文档等 |
| `standards/` | 标准与规范 | 编码规范、数据字典、术语表、执行标准等 |
| `manuals/` | 文档存档 | 部署手册、运维手册、运营文档、FAQ、外部参考文档等非框架内的规范文档 |
| `archive/` | 素材存档 | 图文素材、音频视频、录屏、二进制产物、有保留价值的历史资料 |

### 公共契约维护原则

- `interfaces/` 中的契约属于代码实现的一部分，每个接口只保留一份当前有效的权威定义，并与代码同步修改。生产方 Dev 维护契约语义，消费方参与评审，Ops 可负责发布。
- 不按日期、修订号或“current/latest”目录复制多份契约，不单独维护契约 changelog；历史差异由 Git 提供。
- 如果系统同时支持多个协议版本，在同一份当前契约中描述所有实际仍受支持的版本。

**归位规则**

属于 `docs/`、`sprints/`、`architecture/` 或实现模块的文件，放在其所属位置。其余运营资产按上表归位，其中 `archive/` 也接收暂时没有现行引用、需要留存的资料。

> 一个系统不仅能被实现，还要能被长期运营——部署、配置、对接、手册都是产品的一部分。

**使用约定：**
- 初始化和迁移会补齐四类目录供项目按需使用
- `docs/` / `specs/` 引用本目录文件时用**相对链接**，不复制内容（SSOT）
- 机器文件（接口/标准）不必双语；文档类（manuals）遵循中英双语惯例

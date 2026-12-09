# {项目名} — 视觉设计规范
> **负责人**: @{PM/UX_name}

---

## 一、设计策略

| 策略 | 适用场景 | 产出物 |
|:----|:--------|:-------|
| **完整设计系统** | 品牌驱动、高UX要求、面向C端 | 本文档 + sprint prototypes/（prototypes.md + prototype.html） |
| **UI 框架定制** | 中后台、B端工具、对美术要求不高 | 选择框架 + 本文档记录定制项 |
| **纯框架默认** | 内部工具、原型验证、最小可行 | 只记框架名和版本，其余用默认 |

**本项目采用**: {完整设计系统 / UI框架定制 / 纯框架默认}

---

## 二、设计系统（完整设计系统策略填此节）

### 2.1 品牌色

```text
主色:   #XXXXXX  — {用途，如品牌标识、主按钮}
辅色:   #XXXXXX  — {用途，如链接、高亮}
成功:   #XXXXXX  — {确认、完成状态}
警告:   #XXXXXX  — {需注意的状态}
错误:   #XXXXXX  — {错误、失败状态}
信息:   #XXXXXX  — {提示、通知状态}
```

### 2.2 字体

| 层级 | 字号 | 字重 | 行高 | 用途 |
|:----|:----|:----|:----|:-----|
| H1 | {N}px | Bold | {N}px | 页面标题 |
| H2 | {N}px | SemiBold | {N}px | 区块标题 |
| H3 | {N}px | Medium | {N}px | 卡片标题 |
| Body | {N}px | Regular | {N}px | 正文 |
| Small | {N}px | Regular | {N}px | 辅助文字 |
| Caption | {N}px | Regular | {N}px | 标签/提示 |

### 2.3 间距与布局

- 基础栅格: {4px / 8px}
- 内容最大宽度: {N}px
- 页面内边距: {N}px
- 卡片间距: {N}px
- 圆角: {N}px (默认), {N}px (大圆角)

### 2.4 图标

- 图标库: {FontAwesome / Lucide / 自绘 SVG / ...}
- 大小规范: {16px / 20px / 24px / 32px}
- 风格: {线性/面性/双色}

### 2.5 阴影与层级

| 层级 | 阴影值 | 用途 |
|:----|:------|:-----|
| 低 | `{box-shadow 值}` | 卡片默认 |
| 中 | `{box-shadow 值}` | 下拉菜单、弹窗 |
| 高 | `{box-shadow 值}` | 模态框、通知 |

### 2.6 动效（可选）

- 过渡时长: {N}ms (默认), {N}ms (快速), {N}ms (慢速)
- 缓动曲线: {ease / ease-in-out / cubic-bezier(...)}
- 动效风格: {克制的 / 活泼的 / 无动效}

---

## 三、UI 框架定制（UI 框架策略填此节）

### 3.1 选型

| 项 | 选择 |
|:---|:-----|
| 框架 | {Ant Design / Element Plus / Tailwind + Headless UI / ...} |
| 版本 | {x.x.x} |
| 主题定制 | {是否使用主题变量/ConfigProvider 覆盖} |

### 3.2 定制项

只记录**与框架默认不一致**的定制：

| 组件 | 修改内容 | 理由 |
|:----|:--------|:-----|
| {Button} | {改了圆角/颜色/大小} | {品牌统一} |
| {Input} | {改了 border/placeholder 样式} | {与品牌色一致} |
| {Table} | {改了行高/斑马纹} | {阅读体验} |
| ... | | |

### 3.3 未使用的框架能力

- {框架 A 的某项功能不打算用，原因}

---

## 四、组件设计规范（跨版本稳定，不含页面形态）

| 组件 | 状态集 | 视觉属性（圆角/颜色/尺寸 token） |
|:----|:------|:------|
| {Button} | default / hover / active / disabled / loading | {圆角 Npx / 主色 / 高度 40px} |
| {Card} | default / hover / selected | {圆角 Npx / 阴影 low / 内边距 16px} |
| {Modal} | open / close / loading | {圆角 Npx / 阴影 high / 最大宽度 400px} |
| {Form} | default / filled / error / submitting | {标签 14px / 间距 16px / 错误色} |

---

## 五、品牌资产

| 资产 | 格式 | 用途 |
|:----|:----|:-----|
| Logo | {SVG / PNG} | 全尺寸、favicon、暗色模式 |
| 图标集 | {SVG / icon font} | 产品内图标 |
| 插图风格 | {描述或参考链接} | 空状态/错误页/引导页 |

---

## 六、暗色模式

- {是否支持暗色模式}
- {切换方式：自动跟随系统 / 手动切换}
- {色值映射：各 token 的明暗对应值}

---

## 七、参考与灵感

- {竞品/参考产品的截图或链接}
- {Dribbble / Behance 参考}
- {设计规范的外部参考（如 Material Design 3, Human Interface Guidelines）}

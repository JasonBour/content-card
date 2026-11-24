---
name: content-card
description: 把文字内容（步骤清单、提示词合集、方法论、干货列表）做成统一风格的中文知识卡片图（PNG），用于朋友圈/小红书/公众号配图。当用户说「做成图片」「做成卡片」「出一张图/一套图」「配图」「知识卡片」，并提供了具体文字内容时使用。不用于纯插画、照片生成或无文字的海报。
---

# Content Card · 内容卡片图

## Overview

把用户给定的文字内容转成一套可直接发布的知识卡片图。核心链路：**选版式 → 复制模板 → 填 CONFIG/DATA → 渲染 PNG → 校验 → 交付**。所有视觉决策以风格标准为准，不要自由发挥配色和字号。

## 风格选择

当前可用风格（详细标准在 `references/`，模板在 `assets/`）：

| 风格 | 适用内容 | 标准文件 | 模板 |
|---|---|---|---|
| 米金知识卡（mijin） | 步骤/方法/清单/提示词合集 | `references/style-mijin.md` | 见下 |
| 朱砂知识卡（zhusha） | 测评/对比/分级清单（有档位标签、「适合谁」结论） | `references/style-zhusha.md` | `assets/zhusha-series.html` |

内容带「档位 / 适合谁」的优先朱砂；纯方法论和步骤清单用米金。

米金风格两种版式：

- **系列卡**（`assets/mijin-series.html`）：封面 + 内容页，每页 2 条。适合 ≥5 条的长内容、需要轮播发布的合集。
- **单张步骤卡**（`assets/mijin-steps.html`）：一张图搞定，序号步骤 + 右侧小标签。适合 ≤8 条的清单。

朱砂风格系列卡（`assets/zhusha-series.html`）：封面（定义卡 + 速览列表）+ 内容页（每页 2–3 条，bullet + 适合行 + 黑色结论条）。样张见 `assets/showcase/`。

用户没指定风格时用米金；用户给了参考图时，先按参考图新建风格文件（见 `style-mijin.md` 末尾「新增风格」），再产出。

## 工作流

1. **定版式**：数一下内容条数。≤8 条且用户只要一张 → 单张步骤卡；更多或内容偏长 → 系列卡。
2. **写文案**（不是照搬用户原文）：
   - 标题走暴论/数字路线，≤20 字；金句 ≤14 字判断句；正文关键词用 `<b>` 标出（每条 1–2 处）。
   - 品牌名默认「大熊Jason」，栏目按主题起名（赚钱笔记 / AI 工具笔记…）。
   - 文案规则详见 `references/style-mijin.md` 的「文案规则」。
3. **填模板**：把对应模板复制到当前工作区，只改 `<script>` 顶部的 `CONFIG` 和 `DATA`/`STEPS`，CSS 一律不动。系列卡 `perPage` 标准为 2。
4. **渲染**：用 `scripts/render.sh`（自动找 Chrome/Edge）：
   ```bash
   # 系列卡：封面 + 每页内容
   bash render.sh card.html chatgpt-00-cover.png 810 1180 "card=0"
   bash render.sh card.html chatgpt-page-1.png 810 1180 "card=1"
   # 单张步骤卡
   bash render.sh card.html card.png
   ```
5. **校验**：用 ViewImage 查看封面和任一内容页，对照 `style-mijin.md` 的「校验清单」。底部截断是最常见问题——加高 `--window-size` 高度重渲。
6. **交付**：present_files 一次性给全部 PNG，附一句命名规则说明。源 HTML 一并留在工作区，方便用户后续改字重渲。

## 硬性规则

- 色板、字号、密度只用 `references/style-mijin.md` 里的值；要偏离先问用户。
- 每页条数不为 1（太空）；标题不让荧光下划线压到两行文字上。
- 出图后必须 ViewImage 实际看过再交付，不凭代码想象交付。
- 用户只说「改一下」时，改模板后只重渲受影响的图，不整批重出。

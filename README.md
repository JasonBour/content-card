# content-card · 内容卡片图生成

把一段文字（步骤清单、提示词合集、方法论、干货列表）变成一套统一风格的知识卡片图。

核心主张：**风格不是玄学，是参数。** 色值、字号阶梯、每页条数、金句字数，全部定死，改文案不改版式，出图才不飘。

---

## 两种风格

![朱砂知识卡样张](assets/showcase/zhusha-cover.png)

| 风格 | 识别特征 | 适用内容 | 标准 |
|---|---|---|---|
| **米金知识卡**（mijin） | 米色金棕、白卡引言框、金色高亮条 | 步骤 / 方法 / 提示词合集 | [style-mijin.md](references/style-mijin.md) |
| **朱砂知识卡**（zhusha） | 米白纸底 + 左侧红书脊 + 宋体大标题 + 五档标签胶囊 + 黑色结论条 | 测评 / 对比 / 分级清单 | [style-zhusha.md](references/style-zhusha.md) |

选法一句话：内容有「档位 / 适合谁」→ 朱砂；纯清单和方法论 → 米金。

---

## 两种版式

| 版式 | 文件 | 结构 | 适用 |
|---|---|---|---|
| **系列卡** | `assets/mijin-series.html` | 封面 + 内容页，每页 2 条，底部进度点 | ≥5 条的合集、轮播发布 |
| **单张步骤卡** | `assets/mijin-steps.html` | 一张图，序号步骤 + 右侧金色小标签 | ≤8 条的清单 |

画布统一 **810 × 1180**（竖版，朋友圈/小红书/公众号配图通用）。

---

## 米金知识卡 · 风格摘要

米色底 + 白卡片 + 金棕强调，克制、可读、不抢字。

| 用途 | 色值 |
|---|---|
| 页面底色 | `#F7F1E4` |
| 卡片白 | `#FFFFFF` |
| 主文字 | `#2E2318` |
| 正文 | `#33291C` |
| 次要文字 | `#6B5B45` |
| 金色强调 | `#A8700F` |
| 高亮条 | `#E9C46A` |
| 标签底 | `#F4E3BC` |

文案规则：标题走暴论/数字路线（≤20 字）；金句 ≤14 字，只下判断不讲道理；正文每条用 `<b>` 标 1–2 处关键词，其他不加粗。

完整参数（字号阶梯、间距、密度、校验清单）见 [`references/style-mijin.md`](references/style-mijin.md)。

---

## 朱砂知识卡 · 标签语义

朱砂风的灵魂是标签分级，五种胶囊各管一档，别混用：

| 类型 | 样式 | 语义 |
|---|---|---|
| `solid` | 朱砂底白字 | 主推 / 满血 / 最优档 |
| `outline` | 白底红描边 | 次优 / 接近最优 |
| `gray` | 灰米底 | 入门 / 够用 / 免费 |
| `dark` | 黑底 | 特殊计价 / 专项 |
| `dashed` | 虚线描边 | 进阶 / 不推荐新手 |

---

## 快速开始

```bash
# 1. 复制模板到工作区
#    米金系列卡 / 朱砂系列卡 / 米金单张步骤卡
cp assets/mijin-series.html ./card.html
cp assets/zhusha-series.html ./card.html

# 2. 只改 <script> 顶部的 CONFIG / COVER / PAGES（或 DATA / STEPS），CSS 一律不动
#    DATA 里每条：n 编号、t 标题、p 正文（关键词用 <b> 包住）

# 3. 渲染（自动找 Chrome / Edge）
bash scripts/render.sh card.html cover.png  810 1180 "card=0"   # 封面
bash scripts/render.sh card.html page-1.png 810 1180 "card=1"   # 第 1 页

# 单张步骤卡（米金）
bash scripts/render.sh steps.html out.png
```

渲染参数为 `窗口宽 高`，高度按内容实占调整——**底部截断是最常见问题**，看到字被切就加高 30–60px 重渲。

---

## 目录

```
SKILL.md                 工作流与硬性规则
references/style-mijin.md  米金风格标准（色板/字号/密度/校验清单）
references/style-zhusha.md 朱砂风格标准（标签分级/宋体标题/黑色结论条）
assets/mijin-series.html   米金系列卡模板（封面 + 多页）
assets/mijin-steps.html    米金单张步骤卡模板
assets/zhusha-series.html  朱砂系列卡模板（封面定义卡+速览 / 内容页条目）
assets/showcase/           样张
scripts/render.sh          无头浏览器渲染脚本
```

---

## 作为 Skill 使用

本仓库同时是一个 Claude Code / WorkBuddy skill。把整个目录放进 `~/.workbuddy/skills/content-card/`，说「做成图片」「做成卡片」「出一套图」即触发。

---

## 新增风格

照 `references/style-mijin.md` 末尾的约定：新建一份 `references/style-xxx.md` 标准 + 一套 `assets/xxx-*.html` 模板，在 `SKILL.md` 的风格表里加一行。编号只增不改，已有风格参数不允许被新风格覆盖。

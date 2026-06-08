# Learning Skill 实现计划

> **面向 AI 代理的工作者：** 使用 superpowers:subagent-driven-development 或 superpowers:executing-plans 逐任务实现此计划。步骤使用复选框（`- [ ]`）语法来跟踪进度。

**目标：** 在 AI-Director-OS 中实现完整的 Learning Skill 系统——Lesson 归档、规律发现、Belief 冲突检测、周报告。

**架构：** 两个新文件（SKILL.md + LEARNING.md）+ 数据层（index.json + patterns.md + archive）+ 迁移现有 brain/current_beliefs.md 到结构化格式 + 更新 director.md 集成 + Cron 周报。

**技术栈：** Markdown + YAML frontmatter + JSON 索引 + Claude Code Cron

---

## 文件结构

```
AI-Director-OS/
├── skills/
│   ├── learning/              # 新建
│   │   ├── SKILL.md           #   技能定义
│   │   └── LEARNING.md        #   系统元说明
│   └── director.md            # 修改：添加 learning skill 调用
│
├── data/learning/             # 新建
│   ├── index.json             #   关系索引
│   ├── lessons/               #   Lesson 目录（初始为空）
│   ├── patterns.md            #   规律注册表
│   ├── reports/               #   周报告目录（初始为空）
│   └── archive/
│       └── overturned-beliefs.md
│
├── brain/
│   └── current_beliefs.md     # 修改：迁移为结构化格式
│
└── specs/
    └── 2026-06-08-learning-skill-design.md  # 已存在（设计文档）
```

---

### 任务 1：创建目录结构

**文件：**
- 创建：`AI-Director-OS/skills/learning/` 目录
- 创建：`AI-Director-OS/data/learning/` 目录
- 创建：`AI-Director-OS/data/learning/lessons/` 目录
- 创建：`AI-Director-OS/data/learning/reports/` 目录
- 创建：`AI-Director-OS/data/learning/archive/` 目录

- [ ] **步骤 1：创建所有目录**

```bash
mkdir -p "~/.claude/AI-Director-OS/skills/learning"
mkdir -p "~/.claude/AI-Director-OS/data/learning/lessons"
mkdir -p "~/.claude/AI-Director-OS/data/learning/reports"
mkdir -p "~/.claude/AI-Director-OS/data/learning/archive"
```

- [ ] **步骤 2：验证目录结构**

```bash
ls -la "~/.claude/AI-Director-OS/skills/"
ls -la "~/.claude/AI-Director-OS/data/learning/"
```

预期：四个新目录都存在。

---

### 任务 2：创建 data/learning/index.json

**文件：**
- 创建：`AI-Director-OS/data/learning/index.json`

- [ ] **步骤 1：写入初始 index.json**

```json
{
  "updated": "2026-06-08T00:00:00Z",
  "version": "1.0",
  "stats": {
    "total_lessons": 0,
    "total_patterns": 0,
    "active_beliefs": 0,
    "challenged_beliefs": 0,
    "overturned_beliefs": 0
  },
  "lessons": {},
  "patterns": {},
  "beliefs": {},
  "tag_index": {},
  "pending_alerts": [],
  "last_report": null,
  "next_report_due": "2026-W24"
}
```

- [ ] **步骤 2：验证文件**

```bash
cat "~/.claude/AI-Director-OS/data/learning/index.json"
```

---

### 任务 3：创建 data/learning/patterns.md

**文件：**
- 创建：`AI-Director-OS/data/learning/patterns.md`

- [ ] **步骤 1：写入 patterns.md 模板**

```markdown
# 规律注册表

> 最后更新: 2026-06-08
>
> 规则：
> - 每条规律至少需要 3 条 Lesson 支持
> - 置信度 < 0.3 的规律进入观察区，不在此表列出
> - 已被推翻的 Belief 对应的规律标注状态
> - 此文件由 `/learn:review` 自动更新，也可手动编辑

---

<!-- 尚无规律。当 Lesson 累积到 ≥3 条同主题时将自动发现。 -->

## 观察区（置信度 < 0.3，不足 3 条支持）

<!-- 候选规律在此积累，达到阈值后升级 -->
```

- [ ] **步骤 2：验证文件**

```bash
cat "~/.claude/AI-Director-OS/data/learning/patterns.md"
```

---

### 任务 4：创建 data/learning/archive/overturned-beliefs.md

**文件：**
- 创建：`AI-Director-OS/data/learning/archive/overturned-beliefs.md`

- [ ] **步骤 1：写入 archive 模板**

```markdown
# 已推翻的信念

> 信念不会消失。它们被推翻后移入此处，作为知识演化历史的记录。
> 每条记录包含：原信念、推翻原因、推翻日期、替代信念（如有）。

---

<!-- 尚无被推翻的信念。 -->
```

- [ ] **步骤 2：验证文件**

```bash
cat "~/.claude/AI-Director-OS/data/learning/archive/overturned-beliefs.md"
```

---

### 任务 5：迁移 brain/current_beliefs.md 到结构化格式

**文件：**
- 修改：`AI-Director-OS/brain/current_beliefs.md`

**原则：** 保留所有现有内容（24 条信念 + 5 条假设），只增加结构化字段（支持 Lesson、冲突 Lesson、来源、创建日期等），不改变信念陈述本身。

- [ ] **步骤 1：备份原文件**

```bash
cp "~/.claude/AI-Director-OS/brain/current_beliefs.md" "~/.claude/AI-Director-OS/brain/current_beliefs.md.bak"
```

- [ ] **步骤 2：在文件头部增加元信息块**

在现有第 1 行之前插入：

```markdown
<!--
  ✦ Learning Skill 管理 ✦
  结构化字段由 /learn 系统自动维护。
  陈述内容由用户手动编辑。
  状态: active | challenged | overturned
  没有用户确认不得修改任何 Belief 的状态。
-->
```

- [ ] **步骤 3：为每条信念增加结构化字段**

对每条信念（从"叙事优先"到"风格锁定 vs 混合"），在"**状态**：活跃"行之后增加：

```markdown
**支持 Lesson**: 无
**冲突 Lesson**: 无
**来源**: manual
**创建**: 2026-06-05
**更新**: 2026-06-08
```

格式示例——以"叙事优先"为例，迁移后：

```markdown
### 叙事优先

**当前认为**：叙事优先于炫技。每一个镜头、每一束光、每一处细节，都必须服务于故事。技术是工具，情感是目的。

**检验方式**：如果一个画面在视觉上惊艳但推动不了叙事，它就是无效的。

**修正历史**：无（初始信念）
**状态**：活跃
**支持 Lesson**: 无
**冲突 Lesson**: 无
**来源**: manual
**创建**: 2026-06-05
**更新**: 2026-06-08
```

对"待验证的假设"表中的 5 条，保持原有格式不变（它们不是正式 Belief，是观察区的候选）。

- [ ] **步骤 4：在文件末尾增加 Belief 管理规则**

在"修订记录"之前插入：

```markdown

---

## Belief 管理规则（由 Learning Skill 强制执行）

1. **没有用户确认，不得修改任何 Belief 的状态或陈述**
2. **状态含义**：
   - `active` = 当前持有，指导创作决策
   - `challenged` = 受到 ≥1 条 Lesson 挑战，待用户裁决
   - `overturned` = 已被推翻，移入 `data/learning/archive/overturned-beliefs.md`
3. **支持/冲突 Lesson 由系统自动维护**（基于 `/learn:check` 结果）
4. **≥3 条支持 Lesson** 的规律可提议升级为 Belief（需用户确认）
5. **待验证的假设**：积累 ≥3 条支持 Lesson 后，可提议升级为正式 Belief
```

- [ ] **步骤 5：更新修订记录**

将修订记录第一条改为：

```markdown
| 2026-06-08 | v1.1 | Learning Skill 接管：增加结构化字段（支持/冲突 Lesson、来源、创建/更新日期），增加 Belief 管理规则 |
| 2026-06-05 | v1.0 | 初始创建。从 director.md、persona.md、stylebook/、shot_library/ 提取初始信念集合 |
```

- [ ] **步骤 6：验证迁移完整性**

```bash
wc -l "~/.claude/AI-Director-OS/brain/current_beliefs.md"
# 对比原文件行数（原约 271 行，预计增加约 120 行结构化字段 + 20 行管理规则）
```

验证要点：
- 所有 24 条信念的陈述内容未变
- 每条信念都有 5 个新字段（支持 Lesson、冲突 Lesson、来源、创建、更新）
- 5 条待验证假设保持原样
- 管理规则已添加

---

### 任务 6：创建 skills/learning/LEARNING.md

**文件：**
- 创建：`AI-Director-OS/skills/learning/LEARNING.md`

- [ ] **步骤 1：写入元说明文档**

```markdown
# Learning 系统：元说明

> 这是给未来我和 Claude 看的系统运作手册。
> 解释了这套学习系统如何运作、为什么这样设计、以及如何维护它。

---

## 核心理念

**Prompt 不是知识，规律才是知识。**

这句话的意思是：不要保存"这个场景用这个 prompt"这种一次性指令。要保存的是"为什么这类场景需要这种视觉语言"的抽象规律。规律可以迁移到新场景，prompt 不能。

## 系统如何运作

### 知识流

```
创作实践 → memory/success 或 failure（具体案例）
                │
                ▼
         提炼抽象规律 → /learn（Lesson，一句话观察）
                │
                ▼
         积累 ≥3 条同主题 → /learn:review（Pattern，置信度评估）
                │
                ▼
         用户确认 → brain/current_beliefs.md（Belief，长期持有）
                │
                ▼
         每条新 Lesson 自动对照 Belief 检查冲突 → /learn:check
```

### 知识向上需要证据，向下需要验证

- **向上**：Lesson → Pattern 需要 ≥3 条支持。Pattern → Belief 需要用户确认。
- **向下**：每条新 Lesson 自动对照所有 active Belief 检查。冲突 → Belief 标记为 challenged → 等待用户裁决。

### 反刍机制

系统会跟踪每条知识的"新鲜度"并提醒回顾：

| 类型 | 触发时间 | 动作 |
|------|---------|------|
| depth=1 Lesson | 7 天后 | 提醒深耕到 depth=2 |
| depth=2 Lesson | 30 天后 | 提醒回顾是否升级到 depth=3 |
| Pattern | 每 3 月 | Claude 重新评估置信度 |
| Belief | 每 6 月 | 提醒用户审视是否仍然认同 |

### 置信度公式

```
confidence = min(1.0, 0.4 + (supporting_lesson_count - 3) × 0.1 - conflicting_lesson_count × 0.3)
```

- 3 条支持 → confidence = 0.4（刚达标）
- 5 条支持 → confidence = 0.6
- 7 条支持 → confidence = 0.8
- 有 1 条冲突 → -0.3

## 文件职责

| 文件 | 谁写 | 职责 |
|------|------|------|
| `data/learning/lessons/*.md` | 用户 + Claude 提议 | 真理来源——每条 Lesson 的完整内容 |
| `data/learning/index.json` | 系统自动 | 关系索引——tags、引用、统计。可从源文件重建 |
| `data/learning/patterns.md` | 系统提议 + 用户确认 | 规律注册表——≥3 条 Lesson 支持的规律 |
| `brain/current_beliefs.md` | 用户手动 + 系统提议 | 信念注册表——当前持有的信念 |
| `data/learning/reports/*.md` | 系统自动 | 周报告存档 |
| `data/learning/archive/overturned-beliefs.md` | 系统自动 | 被推翻的信念历史 |

## 三条铁律

1. **没有 ≥3 条 Lesson 不产生规律**
2. **没有用户确认不修改 Belief**
3. **Prompt 不是知识，规律才是知识**

## 与 memory/ 的关系

`memory/success/` 和 `memory/failure/` 存储**具体案例**——某次创作做了什么、结果如何。
`data/learning/lessons/` 存储**抽象规律**——从案例中提炼的、可迁移到未来创作的认知。

关系：1 个 Lesson 可能关联多个 memory 案例。1 个 memory 案例可能贡献到多个 Lesson。

使用 `/learn:from-memory <path>` 从 memory 案例提炼 Lesson。

## 维护指南

### 新增 Lesson
- 用户：`/learn <一句话>`
- Claude 在对话中观察到了值得记录的模式时主动提议

### 定期维护
- 每周一自动生成周报（Cron）
- 周报中包含：规律发现 + 冲突检查 + 深耕提醒
- 用户主动 `/learn:review` 随时触发规律发现

### 数据修复
- 如果 index.json 损坏或不同步：`/learn:rebuild-index` 从源文件重建
- 如果手动编辑了 beliefs.md：下次 `/learn:check` 会自动检测并提示修复
```

- [ ] **步骤 2：验证文件**

```bash
cat "~/.claude/AI-Director-OS/skills/learning/LEARNING.md" | head -20
```

---

### 任务 7：创建 skills/learning/SKILL.md

**文件：**
- 创建：`AI-Director-OS/skills/learning/SKILL.md`

这是技能的定义文件，Claude Code 通过它加载和识别此技能。遵循 writing-skills 规范。

- [ ] **步骤 1：写入 SKILL.md**

```markdown
---
name: learning
description: Use when the user wants to record a lesson learned, review accumulated lessons for patterns, check belief conflicts, generate a weekly learning report, or manage the AI-Director-OS knowledge growth system. Also use when the user says "记录一下", "学到了", "/learn", "复盘", or expresses an observation worth archiving.
---

# Learning · 学习与成长管理

## 概述

Learning Skill 是 AI-Director-OS 的**成长引擎**。它不负责创作，只负责一件事：**从实践中提炼知识，让系统随着使用变得越来越聪明。**

核心原则：**Prompt 不是知识，规律才是知识。**

## 知识模型

```
memory/案例 ──(提炼)──→ Lesson ──(≥3条聚类)──→ Pattern ──(用户确认)──→ Belief
```

- **Lesson**：一句话观察。最轻量，鼓励高频记录。存储在 `data/learning/lessons/`
- **Pattern**：≥3 条 Lesson 支持的规律。置信度 0.3-1.0。存储在 `data/learning/patterns.md`
- **Belief**：用户确认的长期信念。指导创作决策。存储在 `brain/current_beliefs.md`

## 三条铁律

1. **没有 ≥3 条 Lesson 不产生规律**
2. **没有用户确认不修改 Belief**
3. **Prompt 不是知识，规律才是知识**

## 命令

### `/learn <一句话>`
归档一条新 Lesson（depth=1）。

**流程：**
1. 创建 `data/learning/lessons/YYYY-MM-DD-slug.md`
2. 自动生成 slug（从一句话中提取关键词）
3. 自动检测 tag（分析内容，匹配已有 tag 体系）
4. 扫描已有 Lesson，按语义相似度填写 `related` 字段
5. 更新 `data/learning/index.json`
6. 如果某个 tag 累积到 ≥3 条 → 提示"规律发现条件满足，要运行 /learn:review 吗？"
7. 如果与任何 active Belief 冲突 → 立即提醒

**输出格式：**
```
📝 Lesson 已归档：[#ID] 一句话摘要
标签：tag1, tag2
关联：[#X], [#Y]
[如有冲突 → ⚠️ Belief 冲突警报]
```

### `/learn:deepen <lesson-id>`
将指定 Lesson 从 depth=1 升级到 2 或 3。

**流程：**
1. 读取当前 Lesson 文件
2. 引导用户补充分析（depth=2）或反思（depth=3）
3. 如果用户提供内容 → 写入文件，更新 index.json
4. 如果用户说"你来" → Claude 基于 Lesson 摘要和相关上下文生成分析/反思，用户确认后写入

### `/learn:review`
扫描所有 Lesson，发现 ≥3 条支持的新规律。

**流程：**
1. 加载 index.json，获取所有 Lesson 的 tags + 摘要
2. **按 tag 聚类**：同标签 ≥3 条 → 候选规律组
3. **按语义聚类**：Claude 逐条阅读摘要，发现跨 tag 的隐藏规律
4. 对每个候选：
   - 已匹配到已有 Pattern → 更新 supporting_lessons，重算 confidence
   - 新聚类 ≥3 条 → 生成候选 Pattern（statement + category + confidence）
5. 展示所有发现，逐条等待用户确认
6. 确认 → 写入 `data/learning/patterns.md` + 更新 index.json
7. 检查新 Pattern 是否与 Belief 冲突

**输出格式：**
```
🔍 规律发现报告

## 新发现的规律
- **pattern-xxx**: [规律陈述]（置信度 0.X，支持：[#A], [#B], [#C]）
  确认写入？[Y/n]

## 已有规律更新
- **pattern-yyy**: 新增 2 条支持 → 置信度 0.X → 0.Y（支持：[#D], [#E]）

## 候选不足（<3 条）
- tag "xxx": 2 条，还差 1 条形成规律
```

### `/learn:check`
检查 Belief 与 Lesson 的冲突。

**流程：**
1. 读取 `brain/current_beliefs.md` 中所有 active 状态的 Belief
2. 加载自上次检查以来的新 Lesson
3. Claude 逐条判断每条新 Lesson 对每个 Belief 的倾向：
   - **支持** (support) → 加入 supporting_lessons
   - **冲突** (conflict) → 加入 conflicting_lessons，Belief 状态 → `challenged`
   - **中性** → 忽略
4. 展示冲突警报

**输出格式：**
```
🔍 Belief 冲突检查

## 无冲突
- 叙事优先、情绪驱动、镜头 > 提示词 ...（N 条 Belief 无冲突）

## ⚠️ 受到挑战
- **风格锁定 vs 混合**: 新 Lesson [#X] "[摘要]" 暗示混合风格在某些条件下有效
  建议：保留 Belief（标记边界）/ 推翻 Belief / 搁置
  请选择 >
```

### `/learn:beliefs`
查看所有 Belief 及健康度。

**流程：**
1. 读取 `brain/current_beliefs.md`
2. 按类别分组展示（核心信念 / 光影 / 镜头 / 审美红线 / 风格 / 流程 / 待验证）
3. 标注每条的状态（active / challenged）和支持 Lesson 数量
4. 标注待处理事项（challenged 的、支持 < 3 的）

**输出格式：**
```
🧠 信念系统健康报告

活跃: 22 | 受挑战: 2 | 待验证: 5 | 已推翻: 0

## ⚠️ 需要关注
- **风格锁定 vs 混合**: challenged — 1 条冲突，待处理
- **XXX**: active — 只有 2 条支持 Lesson，建议积累更多案例

## 健康
- 叙事优先: active（3 条支持）
- 情绪驱动: active（5 条支持）
...
```

### `/learn:patterns`
查看所有已发现规律。

**流程：**
1. 读取 `data/learning/patterns.md`
2. 按置信度降序排列
3. 标注与 Belief 的关联

### `/learn:report`
生成周学习报告。

**流程：**
1. 收集本周数据（新 Lesson 数量、标签分布、深耕记录）
2. 执行规律发现（同 /learn:review）
3. 执行冲突检查（同 /learn:check）
4. 检查反刍提醒（depth=1 超过 7 天、depth=2 超过 30 天）
5. 写入 `data/learning/reports/YYYY-WXX.md`
6. 更新 index.json 的 `last_report` 和 `next_report_due`

**报告结构：**
```
# 学习周报 2026-WXX

## 本周概览
## 新规律发现
## 受到挑战的 Belief
## 待深耕的 Lesson
## 标签分布
## 成长轨迹
```

### `/learn:from-memory <path>`
从 memory/success 或 failure 案例中提炼为 Lesson。

**流程：**
1. 读取指定 memory 文件
2. Claude 分析："这个案例的什么规律可以迁移到未来？"
3. 提炼出抽象的 Lesson 候选（而非案例本身的叙事）
4. 展示提炼结果，用户确认后创建 Lesson

### `/learn:rebuild-index`
强制从源文件重建 index.json。

**流程：**
1. 扫描 `data/learning/lessons/` 下所有 .md 文件
2. 提取 frontmatter（id, tags, depth, related）
3. 扫描 `brain/current_beliefs.md` 提取所有 Belief 及引用
4. 扫描 `data/learning/patterns.md` 提取所有 Pattern 及引用
5. 重建 tag_index
6. 写入新的 index.json

## 被动提议规则

Claude 在对话中观察到以下情况时，**必须主动提议**记录 Lesson：

**必须提议的场景：**
- 用户说"我发现..."、"教训是..."、"以后应该..."、"原来..."
- 某个模式在对话中出现了 ≥2 次但尚未记录为 Lesson
- 一次创作后复盘时，识别到可提炼的抽象规律
- 某个错误被修复后，根因足够反直觉值得记录

**不要提议的场景：**
- 纯粹的技术事实（可在 stylebook/worldbook/shot_library 中查到的）
- 已在现有 Lesson 中充分覆盖的（先检查 related 字段）
- 过于琐碎的一次性操作
- 正在讨论的 stylebook/worldbook 参考内容

**提议格式：**
```
💡 观察到一个可能的 Lesson：

"[一句话摘要]"

这与 [#X] 和 [#Y] 似乎有相似之处。要归档吗？[Y/n]
```

## 初始化检查

首次加载时（index.json 中的 `stats.total_lessons` = 0 且 patterns.md 为空）：

1. 检查 `data/learning/` 目录结构是否完整
2. 检查 `brain/current_beliefs.md` 是否有结构化字段（支持 Lesson、冲突 Lesson 等）
3. 如果缺少结构化字段 → 提示"现有 Belief 需要迁移到结构化格式，是否现在执行？"
4. 迁移完成后 → "Learning 系统已就绪。随时用 `/learn <一句话>` 记录第一条 Lesson。"

## 反刍提醒

每次新会话开始或 `/learn:report` 时检查：

- depth=1 且创建 > 7 天的 Lesson → 提醒深耕
- depth=2 且创建 > 30 天的 Lesson → 提醒回顾
- Pattern 上次评估 > 90 天 → 提醒重新评估
- Belief 上次审视 > 180 天 → 提醒用户审视

## 文件操作规范

- **Lesson 文件命名**：`YYYY-MM-DD-<slug>.md`，slug 从用户的一句话中提取（最多 5 个英文词，用连字符连接）
- **index.json 更新**：每次操作后立即更新 `updated` 时间戳
- **Belief 修改**：**绝不**在用户未确认时修改 `brain/current_beliefs.md` 中 Belief 的陈述或状态（active→challenged 是唯一的自动操作）
```

- [ ] **步骤 2：验证 SKILL.md 符合规范**

确认：
- [ ] frontmatter 包含 `name` 和 `description`
- [ ] description 以 "Use when..." 开头
- [ ] 第三人称
- [ ] 包含触发关键词（/learn、记录、复盘、规律、冲突、周报）
- [ ] 三条铁律显式列出
- [ ] 所有 9 个命令都有明确的流程和输出格式

---

### 任务 8：更新 skills/director.md 集成 Learning Skill

**文件：**
- 修改：`AI-Director-OS/skills/director.md`

- [ ] **步骤 1：在"学习系统"章节增加 Learning Skill 引用**

将 director.md 中"学习系统"章节（约第 175-232 行）替换为：

```markdown
## 学习系统

AI-Director-OS 通过 Learning Skill 持续成长。

**核心 Skill：** [learning/](learning/SKILL.md) — 每次新会话自动加载。

### 认知闭环

```
创作 → 复盘 → 提炼规律 → 更新 current_beliefs → 影响下次创作
       │                                              │
       └── /learn 记录 Lesson ←────────────────────────┘
                    │
              ≥3 条聚类 → Pattern → 用户确认 → Belief
```

### 学习相关命令

| 命令 | 功能 |
|------|------|
| `/learn <一句话>` | 快速记录一条观察 |
| `/learn:review` | 发现 ≥3 条支持的新规律 |
| `/learn:check` | 检查 Belief 与 Lesson 冲突 |
| `/learn:report` | 生成周学习报告 |
| `/learn:beliefs` | 查看信念系统健康度 |

### 每次创作后

1. **记录结果到 memory/**（满意→success/，不满意→failure/）
2. **Claude（观察者角色）主动提议**：是否从这次创作中提炼 Lesson？
   - 格式：`💡 观察到一个可能的 Lesson：... 要归档吗？`
3. **用户确认后** → Claude 执行 `/learn` 流程

### 创作时使用 Belief

每次进入 Phase 2（叙事开发/视觉转化）时：
1. 加载 `brain/current_beliefs.md` 中相关类别的 active Belief
2. 将 Belief 作为创作决策的**默认立场**（不是绝对规则）
3. 如果创作意图与某条 Belief 冲突 → 优先服务于叙事 → 事后记录为什么打破这条 Belief → 提议为 `/learn` Lesson

### 三条铁律

1. **没有 ≥3 条 Lesson 不产生规律**
2. **没有用户确认不修改 Belief**
3. **Prompt 不是知识，规律才是知识**
```

- [ ] **步骤 2：在 director.md 开头的"触发条件"中增加**

在第 10 行后增加一条：
```markdown
- 用户使用 /learn 系列命令 → 加载 skills/learning/SKILL.md
```

- [ ] **步骤 3：验证 director.md 完整性**

确认：
- [ ] 学习系统章节已更新
- [ ] 命令表已添加
- [ ] 三条铁律已列出
- [ ] "触发条件"章节包含 /learn 命令

---

### 任务 9：设置每周 Cron 周报

**操作：**
- 使用 CronCreate 设置每周一生成报告

- [ ] **步骤 1：创建 Cron 任务**

使用 CronCreate 工具：
```
cron: "3 9 * * 1"  # 每周一 9:03（避开整点）
prompt: "加载 skills/learning/SKILL.md，执行 /learn:report 命令生成上周学习报告。报告写入 data/learning/reports/YYYY-WXX.md。如果当前会话在报告中生成期间被用户中断，将报告标记为部分完成并在下次会话中提醒。"
recurring: true
durable: true
```

- [ ] **步骤 2：确认 Cron 已创建**

使用 CronList 验证任务存在。

---

### 任务 10：端到端验证

- [ ] **步骤 1：验证目录完整性**

```bash
echo "=== Skills ===" && ls "~/.claude/AI-Director-OS/skills/"
echo "=== Data ===" && ls -R "~/.claude/AI-Director-OS/data/learning/"
```

预期输出包含：
- skills/learning/SKILL.md
- skills/learning/LEARNING.md
- data/learning/index.json
- data/learning/patterns.md
- data/learning/archive/overturned-beliefs.md
- data/learning/lessons/（空目录）
- data/learning/reports/（空目录）

- [ ] **步骤 2：验证 Belief 迁移**

```bash
grep "支持 Lesson" "~/.claude/AI-Director-OS/brain/current_beliefs.md" | wc -l
```

预期：≥ 24（每条信念一条）

- [ ] **步骤 3：验证 SKILL.md 可被识别**

```bash
grep "name:" "~/.claude/AI-Director-OS/skills/learning/SKILL.md"
grep "Use when" "~/.claude/AI-Director-OS/skills/learning/SKILL.md"
```

- [ ] **步骤 4：测试一条 Lesson 归档**

手动执行：
```
/learn 测试：低机位在喜剧场景中反而削弱了轻松感
```

验证：
- [ ] `data/learning/lessons/` 下生成了新文件
- [ ] index.json 的 `stats.total_lessons` 变成 1
- [ ] 文件内容包含正确的 frontmatter（id, date, tags, depth=1, source="user"）

- [ ] **步骤 5：清理测试数据**

```bash
rm "~/.claude/AI-Director-OS/data/learning/lessons/2026-06-08-"*
```

手动重置 index.json 的 stats.total_lessons 为 0。

- [ ] **步骤 6：验证最终状态**

```bash
echo "=== Final check ==="
echo "Skills:" && ls "~/.claude/AI-Director-OS/skills/learning/"
echo "Data:" && ls "~/.claude/AI-Director-OS/data/learning/"
echo "Beliefs updated:" && grep "支持 Lesson" "~/.claude/AI-Director-OS/brain/current_beliefs.md" | wc -l
echo "Director updated:" && grep "learning" "~/.claude/AI-Director-OS/skills/director.md" | wc -l
```

---

## 实现顺序

```
任务 1（目录）→ 任务 2、3、4（数据文件，可并行）
                  ↓
              任务 5（Belief 迁移）
                  ↓
              任务 6（LEARNING.md）
                  ↓
              任务 7（SKILL.md）
                  ↓
              任务 8（director.md 集成）
                  ↓
              任务 9（Cron 周报）
                  ↓
              任务 10（验证 + 清理）
```

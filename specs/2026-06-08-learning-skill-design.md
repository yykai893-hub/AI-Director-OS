# Learning Skill 系统设计

> 设计日期: 2026-06-08
> 状态: 已批准
> 定位: 导演类知识管理系统——关于如何指挥、编排、管理、决策的元层面知识
> 宿主系统: AI-Director-OS（与现有 brain/、memory/ 整合）

## 核心目标

Learning Skill 不是负责**创作**，而是负责**成长**。它是一个长期可成长的知识管理系统，帮助 AI-Director-OS 从日常创作实践中提取规律，形成信念，并持续验证和完善。

## 与现有系统的关系

AI-Director-OS 已有雏形学习机制。Learning Skill 不是替代，是**升级和补全**：

| 现有组件 | Learning Skill 如何处理 |
|----------|------------------------|
| `brain/current_beliefs.md` | 接管为 Belief 注册表（保留现有内容，增加结构化字段） |
| `memory/success/` | 保留——success/failure 是**具体案例**，Lesson 是**抽象规律**。两者互补 |
| `memory/failure/` | 同上。memory/ 中的案例可以提炼为 Lesson |
| 认知闭环（复盘→提炼→更新→影响） | Learning Skill 将其**系统化、可追溯、可验证** |

新增能力（现有系统缺失的）：
- Lesson 的结构化归档和索引
- ≥3 条支持的规律自动发现
- Belief-Lesson 冲突检测
- 周学习报告
- 反刍提醒（spaced repetition）
- 认知偏误检测（成熟阶段）

## 设计原则

1. **Prompt 不是知识，规律才是知识** — 不保存具体的技术指令，保存跨场景的抽象规律
2. **没有 ≥3 条 Lesson 不产生规律** — 单一观察不是知识，重复出现的模式才是
3. **没有用户确认不修改 Belief** — 系统可提议，用户做最终裁决
4. **Belief 可以被推翻** — 信念不是教条，允许被新的充分证据挑战
5. **轻量记录，渐进深化** — 记录时只需一句话，系统定期提醒深耕

## 目录结构

在现有 AI-Director-OS 目录树中扩展：

```
AI-Director-OS/
│
├── skills/
│   └── learning/
│       ├── SKILL.md              # 技能定义（Claude Code 加载入口）
│       └── LEARNING.md           # 系统元说明：如何运作
│
├── brain/                         # 认知系统（已有，扩展）
│   └── current_beliefs.md        #   Belief 注册表（升级为结构化格式）
│
├── data/learning/                 # 新增：Learning Skill 数据层
│   ├── index.json                #   关系索引（JSON，可从源文件重建）
│   ├── lessons/                  #   Lesson 源文件
│   │   └── YYYY-MM-DD-slug.md
│   ├── patterns.md               #   规律注册表
│   ├── reports/                  #   周报告存档
│   │   └── YYYY-WXX.md
│   └── archive/                  #   已推翻的 Belief 历史
│       └── overturned-beliefs.md
│
├── memory/                        # 保留：案例记忆（与 Lesson 互补）
│   ├── success/
│   └── failure/
│
└── ...（其余现有目录不变）
```

---

## 技术决策

**推理引擎：Claude。** 语义相似度判断、Lesson-Belief 冲突检测、规律提炼——这些需要理解和判断的任务，均由 Claude 在每次操作时执行，而非依赖外部库或向量数据库。这保证了：
- 零外部依赖
- 判断理由透明可追溯
- 随模型能力升级自然进化

**机械操作：文件系统。** 文件读写、index.json 重建、日期计算、置信度公式——这些确定性操作由脚本/Bash 完成。

## 数据模型

四个核心实体，形成知识演化链：

```
memory/案例 ──(用户提炼)──→ Lesson ──(≥3条支持)──→ Pattern ──(用户确认)──→ Belief
                    │                            │                    │
                    └────────────────────────────┴──(冲突时警报)──────┘
```

### Lesson（最小知识单元）

```yaml
id: "2026-06-08-rm-silent-fail"   # 日期+slug，同时是文件名
date: "2026-06-08"
tags: [windows, shell, 踩坑]
depth: 1                           # 1=一句话, 2=有分析, 3=深度反思
related: []                        # 关联的 lesson id 列表
source: "user"                     # user | claude-proposal | conversation
---
# 一句话摘要
```

### Pattern（规律）

```yaml
id: "pattern-shell-behavior-diff"
discovered: "2026-06-15"
confidence: 0.8                    # 0.3-1.0，由支持数量和一致性决定
supporting_lessons: [≥3个lesson id]
conflicting_lessons: []
category: "跨平台差异"
statement: "规律陈述..."
```

置信度公式：`min(1.0, 0.4 + (supporting_count - 3) × 0.1 - conflicting_count × 0.3)`

### Belief（信念）

存储在 `brain/current_beliefs.md`（兼容现有格式，增加结构化字段）：

```yaml
id: "跨平台命令不可信"
status: active | challenged | overturned
supporting_lessons: [lesson ids]
conflicting_lessons: [lesson ids]
source: manual | pattern
statement: "信念陈述..."
```

状态机：
```
manual声明 → active ──(新Lesson冲突)──→ challenged
                 ↑                          │
                 └──(用户确认保留)────────────┘
                                            │ (用户确认推翻)
                                            ↓
                                       overturned
```

### Index（关系索引）

`data/learning/index.json`：只存储关系信息（tags、引用、统计），不存储内容。随时可从源文件重建。

```json
{
  "updated": "2026-06-08T16:00:00Z",
  "lessons": { "id": {"tags": [...], "depth": 1, "related": [...]} },
  "patterns": { "id": {"supporting": [...], "confidence": 0.8, "category": "..."} },
  "beliefs": { "id": {"status": "active", "supporting": [...], "conflicting": [...]} },
  "tag_index": { "tag": ["id1", "id2"] },
  "pending_alerts": [],
  "last_report": "2026-W23",
  "next_report_due": "2026-W24"
}
```

---

## 命令设计

| 命令 | 触发方 | 功能 |
|------|--------|------|
| `/learn <一句话>` | 用户 | 归档 depth=1 Lesson |
| `/learn:deepen <id>` | 用户 | 升级 Lesson 到 depth=2/3 |
| `/learn:review` | 用户 | 扫描 Lesson，发现 ≥3 条支持的新规律 |
| `/learn:check` | 用户/自动 | 检查 Belief-Lesson 冲突 |
| `/learn:beliefs` | 用户 | 查看所有 Belief 及健康度 |
| `/learn:patterns` | 用户 | 查看所有已发现规律 |
| `/learn:report` | 用户/Cron | 生成/查看周学习报告 |
| `/learn:from-memory <path>` | 用户 | 从 memory/success 或 failure 中提炼为 Lesson |
| `/learn:rebuild-index` | 用户 | 强制从源文件重建 index.json |

---

## 核心工作流

### 1. Lesson 归档

```
用户 /learn 或 Claude 提议 →
  → 创建 data/learning/lessons/YYYY-MM-DD-slug.md (depth=1)
  → 更新 index.json（tags, related）
  → Claude 扫描已有 Lesson，按语义相似度自动填写 related 字段
  → 自动触发：tag 聚类 ≥3 → 规律发现
  → 自动触发：与 brain/current_beliefs.md 中 active Belief 冲突 → 立即提醒
```

### 2. 规律发现（Claude 驱动）

```
触发: 每条新 Lesson 后 / /learn:review / 周报时
  → Claude 加载所有 Lesson 的 tags + 摘要
  → 按 tag 聚类（同标签 ≥3 → 候选）
  → 按语义聚类（跨标签的隐藏规律，Claude 判断）
  → 候选 ≥3 → 生成 Pattern，计算 confidence
  → 已有 Pattern → 更新 supporting_lessons，重算 confidence
  → 新/更新 Pattern 与 Belief 交叉检查
  → 展示所有发现，等待用户确认后写入 patterns.md
```

### 3. Belief 冲突检查（Claude 驱动）

```
触发: 新 Lesson 后 / /learn:check / 周报时
  → Claude 读取 brain/current_beliefs.md 中所有 active Belief
  → 对每个 Belief，Claude 逐条判断新 Lesson 的倾向：
    - 支持 → 加入 supporting
    - 冲突 → 加入 conflicting，Belief → challenged
    - 中性 → 忽略
  → 冲突时生成结构化警报，等待用户处理（保留/推翻/搁置）
  → 绝不自动修改 Belief 状态（除 active→challenged 外）
```

### 4. 周学习报告

```
触发: Cron 每周一 9:00 / /learn:report
  → Claude 收集本周数据 + 执行规律发现 + 冲突检查
  → 生成报告写入 data/learning/reports/YYYY-WXX.md
  → 下次会话开始时提醒（如果报告未被查看）
  → 报告结构：概览 → 新规律 → 挑战的Belief → 待深耕Lesson → 标签分布 → 成长轨迹
```

### 5. 从 memory 提炼 Lesson

```
/learn:from-memory memory/success/某案例.md
  → Claude 读取指定 memory 文件
  → 提炼出可跨案例复用的抽象规律（而非案例本身的叙事）
  → 展示提炼结果，用户确认后创建 Lesson
  → 回答："这个案例的什么规律可以迁移到未来的创作中？"
```

---

## 被动提议机制

Claude 在对话中观察到以下情况时主动提议归档：
- 用户明确表达了观察/反思（"我发现..."、"教训是..."、"以后应该..."）
- 某个模式在对话中出现了 ≥2 次但尚未记录为 Lesson
- 一个创作决策被验证后，根因足够反直觉值得记录
- 一次复盘（memory/ 记录）后，Claude 识别到可提炼的抽象规律

不提议的情况：
- 纯粹的技术事实（可查文档的）
- 已在现有 Lesson 中充分覆盖的
- 过于琐碎的一次性操作
- 属于 stylebook/worldbook/shot_library 参考范畴的内容

---

## 边界情况

### 冲突于已有规律
新 Lesson 与已有 Pattern 矛盾 → Claude 判断后标记为 conflicting_lesson，confidence 按公式下降；< 0.3 时 Pattern 进入 challenged 状态；不自动删除

### 重复 Lesson
归档时 Claude 检测语义相似度 > 0.8 → 提示"这条与已存在的 [#X] 高度相似，要合并还是作为新角度保留？"

### 空状态启动
首次初始化 → 各项功能返回友好提示；前 3 条 Lesson 后激活规律发现；`brain/current_beliefs.md` 中现有 Belief 自动纳入管理

### 大规模数据（Lesson > 200）
index.json 承担查询负载；/learn:review 只扫描增量；全量重建仅手动 `/learn:rebuild-index`

### 静默推翻检测
连续 3 条 Lesson 被 Claude 判断为与某个 active Belief 冲突，且用户从未确认 → 在周报中升级为"建议处理"，标注警报级别

### 现有 Belief 迁移
Learning Skill 首次加载时，Claude 读取 `brain/current_beliefs.md` 现有内容，逐条确认是否纳入 Belief 注册表，补充结构化字段（status, supporting_lessons 等）

---

## 长期成长机制

### 知识演化路径
```
memory/案例 ──提炼──→ depth=1 ──7天提醒──→ depth=2 ──聚类──→ depth=3
                                                                  │
                              Belief ←──用户确认── Pattern ←──────┘
                                 │
                         6月+无挑战 → mature
```

### 反刍机制（Spaced Repetition）
- depth=1: 7 天后提醒深耕
- depth=2: 30 天后提醒回顾
- Pattern: 每 3 个月 Claude 重新评估
- Belief: 每 6 个月提醒用户审视

### 认知偏误检测（成熟阶段，Lesson > 100）
- 确认偏误：某个 Belief 的 supporting 远多于 conflicting，但 Claude 注意到相关领域可能存在回避
- 近因效应：最近 10 条 Lesson 全聚焦同一标签，其他领域被忽略
- 标签孤岛：某些标签的 Lesson 从未形成规律

---

## 三条铁律

1. **没有 ≥3 条 Lesson 不产生规律**
2. **没有用户确认不修改 Belief**
3. **Prompt 不是知识，规律才是知识**

---

## 文件模板

### Lesson 文件 (`data/learning/lessons/YYYY-MM-DD-slug.md`)
```markdown
---
id: "2026-06-08-rm-silent-fail"
date: "2026-06-08"
tags: [windows, shell, 踩坑]
depth: 1
related: []
source: "user"
---

# 一句话摘要

## 分析
<!-- depth ≥ 2 时填充 -->

## 反思
<!-- depth = 3 时填充 -->
```

### Belief 条目 (`brain/current_beliefs.md` 内)
```markdown
## 跨平台命令不可信

- **状态**: `active`
- **陈述**: 任何 Shell 命令在跨平台使用前必须在目标平台验证，不可假设行为一致
- **支持 Lesson**: [#8], [#17], [#42]
- **冲突 Lesson**: 无
- **来源**: manual
- **创建**: 2026-01-20
- **更新**: 2026-06-08
```

### Pattern 条目 (`data/learning/patterns.md` 内)
```markdown
## pattern-shell-behavior-diff

- **发现**: 2026-06-15
- **置信度**: 0.8
- **类别**: 跨平台差异
- **规律陈述**: 在 Windows/Linux 之间使用 Shell 命令时，底层系统调用行为存在不可忽视的差异
- **支持 Lesson**: [#8], [#17], [#42], [#44]
- **冲突 Lesson**: 无
- **关联 Belief**: [跨平台命令不可信]
- **状态**: active
```

### 周报告 (`data/learning/reports/YYYY-WXX.md`)
```markdown
# 学习周报 2026-W23 (06/02 - 06/08)

## 本周概览
- 新 Lesson: N 条（tag×M, tag×M ...）
- 深耕: N 条
- 新规律: N 条
- 信念挑战: N 条

## 新规律发现
## 受到挑战的 Belief
## 待深耕的 Lesson
## 标签分布
## 成长轨迹
```

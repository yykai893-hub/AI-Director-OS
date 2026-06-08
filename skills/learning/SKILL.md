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

---

## 命令

### `/learn <一句话>`

归档一条新 Lesson（depth=1）。

**流程：**
1. 创建 `data/learning/lessons/YYYY-MM-DD-slug.md`
2. 自动生成 slug（从一句话中提取关键词，最多 5 个英文词，用连字符连接）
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
- **pattern-yyy**: 新增 N 条支持 → 置信度 0.X → 0.Y（支持：[#D], [#E]）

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
4. 展示冲突警报，等待用户处理

**输出格式：**
```
🔍 Belief 冲突检查

## 无冲突
- 叙事优先、情绪驱动 ...（N 条 Belief 无冲突）

## ⚠️ 受到挑战
- **风格锁定 vs 混合**: 新 Lesson [#X] "[摘要]" 暗示混合风格在某些条件下有效
  建议：保留 Belief / 推翻 Belief / 搁置
  请选择 >
```

### `/learn:beliefs`

查看所有 Belief 及健康度。

**流程：**
1. 读取 `brain/current_beliefs.md`
2. 按类别分组展示（核心信念 / 光影 / 镜头 / 审美红线 / 风格 / 流程 / 待验证）
3. 标注每条的状态（active / challenged）和支持 Lesson 数量
4. 标注待处理事项（challenged 的、支持 < 3 的）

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
新 Lesson: N 条（tag×M ...）| 深耕: N 条 | 新规律: N 条 | 信念挑战: N 条

## 新规律发现
## 受到挑战的 Belief
## 待深耕的 Lesson（depth=1，超过 7 天）
## 标签分布
## 成长轨迹
总 Lesson: N | 总 Pattern: N | 活跃 Belief: N | 已推翻: N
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
1. 扫描 `data/learning/lessons/` 下所有 .md 文件，提取 frontmatter
2. 扫描 `brain/current_beliefs.md` 提取所有 Belief 及引用
3. 扫描 `data/learning/patterns.md` 提取所有 Pattern 及引用
4. 重建 tag_index
5. 写入新的 index.json

---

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

---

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

---

## 文件操作规范

- **Lesson 文件命名**：`YYYY-MM-DD-<slug>.md`，slug 从用户的一句话中提取（最多 5 个英文词，用连字符连接）
- **index.json 更新**：每次操作后立即更新 `updated` 时间戳
- **Belief 修改**：**绝不**在用户未确认时修改 `brain/current_beliefs.md` 中 Belief 的陈述或状态（active → challenged 是唯一的自动操作）

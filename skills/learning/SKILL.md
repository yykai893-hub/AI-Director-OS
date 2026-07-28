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
项目案例 → 项目 Lesson → 项目 Pattern → 只影响当前项目
                         │
                         └─ 多项目独立验证（≥3条 Lesson、≥2个项目）
                            → 去项目化候选规律 → 用户确认 → 全局 Belief
```

- **项目 Lesson**：存储在 `projects/<project-id>/learning/lessons/`，默认只属于产生它的项目
- **项目 Pattern**：存储在 `projects/<project-id>/learning/patterns.md`，不得影响兄弟项目
- **全局 Pattern**：至少三条 Lesson、覆盖至少两个不同项目，且陈述中不含项目专名或项目风格偏好
- **Belief**：用户确认的跨项目方法论，存储在 `brain/current_beliefs.md`；不得保存项目专属风格

## 三条铁律

1. **没有 ≥3 条 Lesson 不产生规律**
2. **没有用户确认不修改 Belief**
3. **Prompt 不是知识，规律才是知识**
4. **单个项目不能修改、挑战或推翻全局 Belief**
5. **项目专属风格永远留在项目内，不升级为全局 Belief**

---

## 命令

### Scope 解析（所有命令前置）

1. 读取 `rules/project-isolation.json`。
2. 有 active project → 默认只操作 `projects/<project-id>/learning/`。
3. 无 active project → 不读取任何项目 Lesson；只有用户明确要求"跨项目复盘"时才操作全局 Learning。
4. `/learn:review --global` 才执行跨项目聚类，并且只读取 manifest 允许参与全局学习的项目。
5. 切换项目后，不得继续使用上一项目的 related、tag 或 Pattern 缓存。

### `/learn <一句话>`

归档一条新 Lesson（depth=1）。

**流程：**
1. 在 active project 下创建 `projects/<project-id>/learning/lessons/YYYY-MM-DD-slug.md`
2. 自动生成 slug（从一句话中提取关键词，最多 5 个英文词，用连字符连接）
3. 写入 `project_id` 和 `scope: project` 字段
4. 自动检测 tag（只匹配当前项目的 tag 体系）
5. 只扫描当前项目 Lesson，按语义相似度填写 `related` 字段
6. 更新当前项目的 `learning/index.json`
7. 如果某个 tag 累积到 ≥3 条 → 提示运行项目级 `/learn:review`
8. 如果与全局 Belief 冲突 → 记录为当前项目例外，不自动改变全局 Belief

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

默认扫描当前项目 Lesson，发现只对当前项目生效的规律。

**流程：**
1. 加载当前项目 `learning/index.json`，获取该项目 Lesson 的 tags + 摘要
2. **按 tag 聚类**：同标签 ≥3 条 → 候选规律组
3. **按语义聚类**：Claude 逐条阅读摘要，发现跨 tag 的隐藏规律
4. 对每个候选：
   - 已匹配到已有 Pattern → 更新 supporting_lessons，重算 confidence
   - 新聚类 ≥3 条 → 生成候选 Pattern（statement + category + confidence）
5. 展示所有发现，逐条等待用户确认
6. 确认 → 写入当前项目 `learning/patterns.md` + 更新项目 index
7. 检查新 Pattern 是否构成当前项目对全局 Belief 的例外，但不自动修改全局状态

### `/learn:review --global`

只有用户明确要求跨项目复盘时使用：

1. 每个候选至少需要三条 Lesson，且覆盖至少两个不同 `project_id`。
2. 先删除项目标题、角色专名、独有配色、材质、镜头默认值和工具偶然参数。
3. 如果规律只描述某一种项目风格，降级为项目 Pattern，不进入全局候选。
4. 用户逐条确认后，才可写入全局 `data/learning/patterns.md`。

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
   - **冲突** (conflict) → 单项目时记录为 project exception；只有至少两个项目独立冲突时才可提议将 Belief 标为 `challenged`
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

从当前项目 `projects/<project-id>/memory/success/` 或 `failure/` 案例中提炼为项目级 Lesson。禁止读取其他项目的 memory。

**流程：**
1. 校验路径属于当前激活项目的 memory 目录，再读取指定文件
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
5. `total_lessons = 0` 时将全局周报计划标记为 `paused_no_lessons`；第一条合格 Lesson 写入后再恢复周报，不生成空报告

## 反刍提醒

每次新会话开始或 `/learn:report` 时检查：

- depth=1 且创建 > 7 天的 Lesson → 提醒深耕
- depth=2 且创建 > 30 天的 Lesson → 提醒回顾
- Pattern 上次评估 > 90 天 → 提醒重新评估
- Belief 上次审视 > 180 天 → 提醒用户审视

---

## 文件操作规范

- **Lesson 文件命名**：`YYYY-MM-DD-<slug>.md`，slug 从用户的一句话中提取（最多 5 个英文词，用连字符连接）
- **项目字段**：每条 Lesson 必须包含 `project_id` 和 `scope: project`
- **项目 index 更新**：每次项目学习操作后立即更新 `projects/<project-id>/learning/index.json`
- **全局 index 更新**：只有执行获确认的跨项目提升时才更新 `data/learning/index.json`
- **Belief 修改**：**绝不**在用户未确认时修改 `brain/current_beliefs.md` 中 Belief 的陈述或状态；不存在自动状态变更。单项目冲突只写入该项目的例外记录。

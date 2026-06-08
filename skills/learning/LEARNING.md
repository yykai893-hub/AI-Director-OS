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

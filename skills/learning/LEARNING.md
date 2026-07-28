# Learning 系统 · 项目隔离元说明

> 解释学习系统如何在持续成长的同时，避免一个项目改变其他项目的风格。

## 核心理念

**Prompt 不是知识，单项目偏好也不是全局知识。**

项目内学到的角色、配色、材质、风格、镜头偏好和负面词，首先只属于该项目。系统只有在多个独立项目中观察到同一种、可去项目化的方法规律后，才可以提议形成全局 Belief。

## 两级知识流

```text
projects/<id>/memory/
→ projects/<id>/learning/lessons/
→ projects/<id>/learning/patterns.md
→ 只影响项目 <id>

至少 3 条 Lesson + 至少 2 个不同项目
→ 删除项目专名和专属风格
→ 全局候选 Pattern
→ 用户确认
→ brain/current_beliefs.md
```

## 项目级知识

| 文件 | 职责 |
|------|------|
| `projects/<id>/memory/` | 当前项目的成功、失败和复盘案例 |
| `projects/<id>/learning/lessons/*.md` | 当前项目观察，每条必须含 `project_id` |
| `projects/<id>/learning/index.json` | 当前项目索引 |
| `projects/<id>/learning/patterns.md` | 当前项目规律 |

项目级 Pattern 可以非常具体，包括项目配色、角色一致性、世界观例外和工具参数，但不得被其他项目加载。

## 全局知识

| 文件 | 职责 |
|------|------|
| `data/learning/index.json` | 获准进入跨项目审查的全局索引 |
| `data/learning/patterns.md` | 多项目共同支持的候选方法规律 |
| `brain/current_beliefs.md` | 用户确认后的跨项目方法论 |
| `data/learning/reports/*.md` | 全局学习健康报告 |

全局 Belief 只能描述可迁移的方法，例如状态管理、叙事检查或资产一致性流程；不得描述某个项目喜欢什么颜色、镜头、材质或风格。

## 五条铁律

1. 没有至少三条 Lesson 不产生 Pattern。
2. 全局 Pattern 必须覆盖至少两个不同项目。
3. 没有用户确认不修改全局 Belief。
4. 单个项目不能挑战、推翻或重写全局 Belief，只能记录项目例外。
5. 项目专属风格永远留在项目目录。

## 冲突处理

- 项目 Lesson 与全局 Belief 冲突 → 写入该项目 exception，不改变全局状态。
- 至少两个项目独立出现同类冲突 → 提议全局 review。
- 用户确认后才把 Belief 标记为 challenged 或修改陈述。
- 切换项目时清除上一项目 Lesson、Pattern、related 和 tag 缓存。

## 维护

- 项目复盘在项目内进行。
- `/learn:review` 默认只审查 active project。
- `/learn:review --global` 才执行跨项目聚类。
- `index.json` 损坏时只重建对应 scope，不得用一个项目的数据覆盖全局或其他项目。
- 周报必须分别标注项目学习和全局候选，不能混为同一组统计。

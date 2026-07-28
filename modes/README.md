# Modes · 模式映射

本目录负责模式路由和阶段推进；具体创作能力由 `skills/` 实现。

| Mode | 实现位置 |
|------|----------|
| Task Router | `modes/00_task_router.md` |
| Project Pipeline | `modes/09_project_pipeline.md` |
| Worldbuilding / Screenwriting | `skills/director.md` |
| Storyboard | `skills/shot-breakdown.md` + `skills/aigc-director-agent.md` |
| Prompt | `skills/prompt-craft.md` |
| Asset Bible | `skills/asset-reference-sheet.md` |
| Generation Supervisor | `skills/aigc-director-agent.md` |
| QA / Review | `skills/director.md` 的审片模式 |
| Learning | `skills/learning/SKILL.md` |

阶段和跳转的规范定义不在本目录重复维护，统一读取 `rules/pipeline.json`。

项目激活与上下文隔离统一读取 `rules/project-isolation.json`。任何 Mode 都不能绕过隔离规则读取兄弟项目。

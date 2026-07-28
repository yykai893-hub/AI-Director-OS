# AI-Director-OS

面向 AI 微电影、动画短片、概念设计与世界观创作的导演工作流知识库。

它首先是一套可审计的创作规则和项目流程，不是独立应用程序。核心目标是让故事、角色、镜头、资产和提示词在跨阶段生产中保持一致。

## 核心流程

```text
世界观 / 大纲
→ 每批两幕剧本 + 关键资产参考设定板
→ 用户确认
→ 当前批次分镜
→ 用户确认
→ 提示词计划 + Generation Supervisor 风险检查
→ 用户确认
→ 下一批，或在全片完成后进入 Asset Bible 整合 / QA
→ 最终生产清单
```

阶段结束后只询问一次。用户回复"继续"、"可以"或"没问题"即视为确认，并按当前项目状态直接进入下一阶段。

机器可读的流程规范是 [rules/pipeline.json](rules/pipeline.json)，项目隔离规范是 [rules/project-isolation.json](rules/project-isolation.json)。

## 项目隔离

每个项目都位于 `projects/<project-id>/`，独立保存 manifest、状态、风格、世界观、角色、资产、记忆和学习数据。

- 没有明确激活项目时，系统保持审美中立。
- 激活项目时只读取该目录，不扫描其他项目。
- 切换项目时清除上一项目上下文。
- Stylebook 和示例不会自动加载。
- 单个项目的经验不能改变全局 Belief 或其他项目风格。
- 项目专名和独有视觉词由自动校验阻止进入通用规则。

详细约定见 [projects/README.md](projects/README.md)。

可用脚手架创建新项目：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\new-project.ps1 -ProjectId my-project -Title "我的项目"
```

创建后必须把角色专名和独有视觉词补充到 `project.json` 的 `protected_terms`。

## 项目中立的画面构建方法

叙事画面按“固定事实 → 具体瞬间 → 人物行为 → 因果环境 → 摄影机物理位置 → 光源地图 → 媒介质感”的顺序构建。摄影品牌、胶片标签和空泛质量词不能代替画面本身。

这是一套可执行性检查，不是写实风格默认值：

- 动画、CG、广告、时尚、HDR、Bloom、超现实和非物理光照可以由当前项目主动选择。
- 焦段、遮挡、颗粒、光晕、浅景深和负面词只在确有作用时填写。
- 写实材质清理和 Anti-AI 类检查仅在当前项目明确启用时运行。
- 资产设定板、图解和抽象画面不强加叙事瞬间或电影摄影机逻辑。

执行规则见 [AIGC 导演 Agent](skills/aigc-director-agent.md)、[Prompt Craft](skills/prompt-craft.md) 和 [Mood Light](skills/mood-light.md)。

## 快速使用

1. 在项目根目录启动支持 `CLAUDE.md` 的 Agent。
2. 提供创意、故事大纲或已有剧本。
3. 首次建立项目时，在 `projects/<project-id>/` 创建目录，并复制 [project-manifest.json](templates/project-manifest.json) 与 [project-state.json](templates/project-state.json)。
4. 将风格、世界观、角色、资产、记忆和 Learning 数据全部保存在该项目目录。
5. 每个阶段完成后更新 `stage`、`stage_status`、`completed`、`skipped`、`loaded_project_files` 和 `updated_at`。
6. 使用自然语言确认或修改当前阶段；含糊的"继续"由该项目自己的持久化状态解释。

示例请求：

```text
我要做一部 8 分钟的 AI 科幻短片。先帮我完成世界观、四幕大纲和主要角色，不要直接生成提示词。
```

## 规则优先级

1. 用户当前明确指令
2. `rules/pipeline.json` + `rules/project-isolation.json`
3. `CLAUDE.md`
4. `skills/` 的能力规范
5. `brain/current_beliefs.md`
6. 当前激活项目文件
7. 当前项目明确选择的共享参考

具体项目的角色与世界观不得写入通用 skill。项目示例统一放入 `references/examples/`，只有明确加载对应项目时才使用。

## 目录结构

```text
AI-Director-OS/
├── CLAUDE.md            # 系统根指令与人类可读总览
├── rules/               # 唯一流程配置与规则治理
├── projects/            # 相互隔离的项目目录
├── modes/               # 路由、阶段说明和能力映射
├── skills/              # 导演、分镜、提示词、资产与学习能力
├── brain/               # 当前工作信念
├── data/learning/       # Lesson / Pattern / Belief 索引与报告
├── templates/           # 项目状态等可复用模板
├── stylebook/           # 视觉风格参考
├── worldbook/           # 世界观模板
├── shot_library/        # 镜头与光影知识
├── character_library/   # 项目角色资料
├── prompts/             # 按生成工具区分的提示词模式
├── references/          # 示例与外部参考
├── memory/              # 成功/失败案例
├── outputs/             # 项目产物
├── specs/               # 设计与变更规格
└── tests/               # 验收场景与静态校验
```

## 校验

在 PowerShell 中运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\tests\validate.ps1
```

校验覆盖：

- 流程配置和状态模板是否可解析
- 三个核心阶段的 `continue` 跳转
- 项目 manifest、单项目激活和跨会话状态字段
- 项目 `protected_terms` 是否泄漏进通用规则
- 单项目 Learning 是否被禁止提升为全局风格
- 学习索引统计是否与实际数据一致
- Markdown 相对链接
- 通用 skill 是否混入具体项目角色
- 提示词模板是否重新引入已禁止的质量词堆砌
- 叙事瞬间、摄影机物理位置、因果环境、光源地图和基础成立测试是否有回归场景
- 非写实与非叙事项目是否保留豁免，不被通用方法强制改成写实电影画面

## 当前边界

- 这是文件驱动的 Agent 工作流，不包含独立 GUI、服务端或数据库。
- 模型版本、采样参数和 seed 策略必须按目标工具实测，不应被描述为永久有效。
- 系统不会自动判断或继承项目；必须提供 project_id 或有效的项目状态文件。

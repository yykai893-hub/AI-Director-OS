# Changelog

## 2.2.0 — 2026-07-28

- 新增项目中立的叙事画面构建顺序：固定事实、具体瞬间、人物微动作、因果环境、摄影机物理位置、光源地图和媒介质感。
- 将提示词“13 要素强制齐全”改为“13 个适用性检查维度”，不再为凑数量强加焦段、风格、画幅或负面词。
- 新增基础成立测试，避免空泛质量词、摄影品牌和胶片标签替代画面逻辑。
- 负面词改为按当前场景高概率风险选择，不设固定数量并检查正负冲突。
- 新增写实项目按需启用的因果材质清理，同时明确动画、CG、广告、HDR、Bloom、超现实和非叙事交付物豁免。
- 新增 `tests/test_cinematic_grounding.md` 与自动完整性校验。

## 2.1.0 — 2026-07-28

- 新增 `rules/project-isolation.json`，定义单 active project、显式激活、切换清理和安全恢复规则。
- 新增 `projects/<project-id>/` 独立空间与项目 manifest、Learning、Memory 约定。
- 将首个历史项目的角色和风格资料完整迁入其独立项目目录，默认不加载。
- 移除通用 Agent 中的火星风格、角色名单、具体场景错误和项目 Prompt 示例。
- 将 Persona、光影、镜头、Stylebook、Prompt 和审美红线改为项目选择或条件式参考，取消跨项目默认风格。
- 项目 Lesson 默认留在项目内；全局 Pattern 至少需要三条 Lesson、两个项目和用户确认，项目风格永不提升为全局 Belief。
- 新增项目脚手架 `scripts/new-project.ps1`、隔离验收场景和 protected-term 自动泄漏扫描。
- 补齐 `production_ready`、`project_manifest`、`unit_kind` 与 `loaded_project_files` 状态字段。

## 2.0.0 — 2026-07-27

- 新增 `rules/pipeline.json`，作为阶段、批次、确认和跳过语义的唯一事实来源。
- 明确"继续/可以/没问题"是对上一轮阶段询问的确认，直接执行下一跳转。
- 将 Generation Supervisor 合并到提示词阶段；Asset Bible 改为每幕嵌入、全片可选整合。
- 新增持久化项目状态模板 `templates/project-state.json`。
- 将历史项目角色快照从通用执行层迁出，避免自动进入共享上下文。
- 按最终交付物路由模式，避免"提示词"等宽泛词错误触发九列分镜。
- 移除 Stable Diffusion 通用质量词堆砌，取消将固定 Midjourney 版本描述为"最新"。
- 修复 Learning 索引的 Belief 统计和缺失条目。
- 新增 `tests/validate.ps1` 静态校验入口，并同步 Project Pipeline 验收场景。

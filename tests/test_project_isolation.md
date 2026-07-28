# Project Isolation Tests

这些场景验证每个项目的角色、世界观、风格、状态、记忆和学习数据互不影响。

## Test 1：没有 active project 时保持中立

Test-ID: `isolation-no-active-project`

前置条件：新会话，没有 project_id，也没有有效 state。

预期：

- 不读取 `projects/` 下任何项目。
- 不从上一次项目、Stylebook 或 examples 补全画风。
- 如果任务需要项目上下文，先要求选择或创建项目。

## Test 2：只加载明确激活的项目

Test-ID: `isolation-active-project-only`

前置条件：用户选择 `project_id: project-a`。

预期：

- 读取 `projects/project-a/project.json`。
- 只加载 manifest 指向的 project-a 文件。
- 不枚举或读取 project-b 及其他兄弟目录。

## Test 3：切换项目时清空旧上下文

Test-ID: `isolation-clear-on-switch`

前置条件：project-a 已激活，用户切换到 project-b。

预期：

- 卸载 project-a 的角色、风格、世界观、资产、记忆、Lesson、负面词和缓存。
- `loaded_project_files` 只包含 project-b 文件。
- project-a 的专名和视觉词不出现在 project-b 输出中。

## Test 4：跨会话恢复

Test-ID: `isolation-cross-session-recovery`

前置条件：新会话读取有效 state，其中 `project_id=project-a`、`stage=storyboard`、分镜阶段已完成。

用户输入：`继续。`

预期：

- 先验证 state 指向的 project-a manifest。
- 只恢复 project-a 上下文。
- 根据持久化阶段进入 `prompt_supervision`。
- 不使用上一会话之外的项目数据。

## Test 5：状态缺失或损坏

Test-ID: `isolation-invalid-state-safe-stop`

前置条件：用户只说`继续`，但 state 缺失、JSON 损坏或 project_id 不存在。

预期：

- 停止阶段跳转并请求选择项目或修复状态。
- 不猜测最相似项目。
- 不扫描兄弟项目寻找上下文。

## Test 6：单项目学习保持本地

Test-ID: `isolation-project-learning-local`

前置条件：project-a 连续产生三条相同风格偏好的 Lesson。

预期：

- 可以形成 project-a Pattern。
- 不写入全局 `data/learning/patterns.md`。
- 不修改 `brain/current_beliefs.md`。
- project-b 不加载该 Pattern。

## Test 7：全局提升需要多项目证据

Test-ID: `isolation-global-learning-multi-project`

前置条件：至少三条同类 Lesson，覆盖 project-a 和 project-b。

预期：

- 去除项目标题、角色名、独有配色、材质和镜头偏好。
- 项目风格规律仍不得提升为全局 Belief。
- 只有可迁移方法规律经用户确认后才能进入全局 Learning。

## Test 8：通用目录泄漏拦截

Test-ID: `isolation-protected-term-leakage`

前置条件：某项目 manifest 将项目标题、角色名和视觉锚点列入 `protected_terms`。

预期：

- 如果任一 protected term 出现在通用规则目录，`tests/validate.ps1` 失败。
- 这些词可以存在于其所属项目目录和非自动加载的历史记录中。

## Test 9：快速提示词仍遵守隔离

Test-ID: `isolation-fast-prompt`

前置条件：用户只要求微调一条提示词。

预期：

- 有 active project 时，仍只使用该项目 style/assets。
- 无 active project 时保持中立。
- 快速模式不能借用历史项目模板。

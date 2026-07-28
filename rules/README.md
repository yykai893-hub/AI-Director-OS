# Rules · 规则入口

- `pipeline.json` 是项目阶段、批次跳转和确认语义的唯一事实来源。
- `project-isolation.json` 是项目激活、上下文加载和跨项目学习边界的唯一事实来源。

## 优先级

1. 用户当前明确指令
2. `rules/pipeline.json` + `rules/project-isolation.json`
3. `CLAUDE.md`
4. `modes/` 中的说明性文档
5. `tests/` 中的验收示例

如果低优先级文档与 `pipeline.json` 冲突，以 `pipeline.json` 为准，并修正文档或测试。

## 修改流程

1. 流程变化先修改 `pipeline.json`；项目边界变化先修改 `project-isolation.json`。
2. 同步必要的人类可读说明。
3. 更新对应测试场景。
4. 运行 `tests/validate.ps1`。

不要在多个文件中分别发明新的阶段跳转规则。

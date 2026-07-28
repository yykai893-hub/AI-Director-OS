# Projects · 独立项目空间

每个小项目必须拥有独立目录：

```text
projects/<project-id>/
├── project.json
├── state.json
├── style-profile.md
├── worldbook.md
├── characters.md
├── assets.md
├── memory/
└── learning/
```

## 隔离原则

1. 项目必须由明确的 `project_id` 或该项目自己的 `state.json` 激活。
2. 没有激活项目时，系统保持审美中立，不继承上一次项目。
3. 激活一个项目时，只加载该项目目录，不扫描 `projects/` 下的其他项目。
4. 切换项目时，先卸载旧项目的风格、角色、世界观、资产和记忆。
5. 项目专名及独有视觉词必须写入 manifest 的 `protected_terms`，校验脚本会阻止它们进入通用规则。
6. 项目 Lesson 默认保存在项目自己的 `learning/` 中；单项目经验不能改变全局 Belief。
7. `stylebook/` 只是候选参考库，只有项目的 `style-profile.md` 明确引用时才加载。

## 新建项目

复制 `templates/project-manifest.json` 和 `templates/project-state.json`，填写 `project_id`、项目标题、路径和隔离关键词。所有项目文件必须留在自己的目录内。

不要把具名角色、世界观专名、项目配色、项目镜头偏好或项目 Prompt 写回 `CLAUDE.md`、`persona.md`、`skills/`、`brain/`、`stylebook/` 或 `prompts/`。

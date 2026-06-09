# Adapters · 多平台适配指南

AI-Director-OS 的核心是 `SYSTEM_PROMPT.md`。将它加载到任意 LLM 的系统提示词中即可工作。

---

## 通用方法（所有平台适用）

1. 打开 [SYSTEM_PROMPT.md](../SYSTEM_PROMPT.md)
2. 复制全文
3. 粘贴到目标 LLM 的系统提示词/自定义指令区域
4. 按需加载参考文件（`stylebook/`、`shot_library/` 等），将内容追加到对话中

---

## ChatGPT

**方式一：Custom GPT**
1. 打开 ChatGPT → 探索 GPT → 创建
2. 在 "Instructions" 框粘贴 `SYSTEM_PROMPT.md` 全文
3. 在 "Knowledge" 中上传需要的参考文件（`stylebook/` 下的 `.md` 文件）
4. 保存，即可在任何对话中调用

**方式二：Project Instructions**
1. 创建新 Project
2. 在 "Project instructions" 中粘贴 `SYSTEM_PROMPT.md`
3. 将参考文件上传到 Project files

---

## Google Gemini

**Gemini Advanced / AI Studio：**
1. 打开 [Google AI Studio](https://aistudio.google.com/)
2. 创建新对话或 Prompt
3. 在 "System instructions" 区域粘贴 `SYSTEM_PROMPT.md` 全文
4. 保存並开始对话

---

## DeepSeek

**DeepSeek Chat / API：**
1. 打开 DeepSeek 网页版或 API 控制台
2. 在对话开始时发送：
   ```
   [System Prompt]
   <粘贴 SYSTEM_PROMPT.md 全文>
   
   以上是你的系统设定。请确认你理解了自己的角色，然后我们开始。
   ```
3. 后续对话中 LLM 会保持角色设定

---

## Claude Code（原生命支持）

Claude Code 可以直接读取文件系统，无需使用 SYSTEM_PROMPT.md：

1. 将本仓库 clone 到 `~/.claude/AI-Director-OS/`
2. 在你的项目 `CLAUDE.md` 中添加：
   ```markdown
   @.claude/AI-Director-OS/CLAUDE.md
   ```
3. Claude Code 会自动加载所有 skills、stylebook 和参考文件

---

## 其他 LLM / API

对于 API 调用（OpenAI API、Anthropic API、Google Gemini API 等），将 `SYSTEM_PROMPT.md` 的内容作为 `system` 消息传入：

```python
# OpenAI / DeepSeek API 示例
messages = [
    {"role": "system", "content": open("SYSTEM_PROMPT.md").read()},
    {"role": "user", "content": "我想创作一个关于..."}
]
```

```python
# Anthropic API 示例
response = client.messages.create(
    system=open("SYSTEM_PROMPT.md").read(),
    messages=[{"role": "user", "content": "我想创作一个关于..."}]
)
```

---

## 按需加载参考文件

`SYSTEM_PROMPT.md` 包含了核心框架。以下文件在需要时手动加载：

| 场景 | 加载文件 |
|------|---------|
| 需要 Pixar 风格参考 | 复制 `stylebook/pixar.md` 到对话 |
| 需要 Arcane 风格参考 | 复制 `stylebook/arcane.md` |
| 需要 BR2049 风格参考 | 复制 `stylebook/blade-runner-2049.md` |
| 需要维伦纽瓦风格参考 | 复制 `stylebook/denis-villeneuve.md` |
| 创建新世界观 | 复制 `worldbook/_template.md` 并填写 |
| 需要 Midjourney 提示词模板 | 参考 `prompts/midjourney.md` |
| 需要 SD/ComfyUI 提示词模板 | 参考 `prompts/stable-diffusion.md` |

> 💡 提示：不同 LLM 的上下文窗口大小不同。如果一次性加载全部参考文件超出限制，按需分批加载即可。

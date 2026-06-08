# Arcane 风格拆解

> "每一帧都是可以挂在画廊里的油画。"

---

## 视觉 DNA

### 手绘质感
- **非真实渲染（NPR）** + **手绘贴图叠加**：3D 模型上叠加 2D 手绘笔触
- 轮廓线（Outline）随光影变化粗细，而非固定线宽
- 烟雾、火焰、魔法效果采用 2D 逐帧手绘，拒绝粒子系统

### 油画笔触
- 大色块铺陈 + 可见笔触方向（Brush Stroke Direction）
- 阴影区域使用交叉排线（Cross-hatching），而非平滑渐变
- 高光区域保留"笔触留白"，不抹平

### 戏剧光影
- 强烈的明暗对比（Chiaroscuro）：亮部极亮、暗部极暗
- 面部打光精确到角色情绪——愤怒时底光，悲伤时逆光
- 霓虹 / 彩色光斑融入手绘表面，而非简单的叠加层

---

## 色彩体系

### 双城色彩对立

| 维度 | 皮尔特沃夫（上城） | 祖安（下城） |
|------|-------------------|-------------|
| 主色调 | 金 + 白 + 淡蓝 | 绿 + 紫 + 锈红 |
| 光照 | 日光、暖白灯 | 霓虹、化学荧光 |
| 材质 | 大理石、黄铜、丝绸 | 锈铁、管道、破布 |
| 饱和度 | 中等 | 高饱和 + 有毒绿 |

### 通用规则
- 场景 70% 暗部 + 30% 戏剧性亮部（"黑暗不是没有光，而是光选择了方向"）
- 色彩随角色命运弧线变化——稳定期色彩纯净，冲突期色彩混乱

---

## 镜头语言

- 大量低机位 + 广角，强调角色与环境的力量关系
- 微表情极致特写：眉毛、嘴角、瞳孔——表情变化逐帧手绘修正
- 快节奏动作段落的"抽帧"手法——降低帧率以增强手绘感
- 荷兰角（Dutch Angle）大量使用于不安定场景

---

## AI 提示词关键词

```
Arcane style, hand-painted textures, oil painting brushstrokes,
dramatic chiaroscuro lighting, visible brush marks, 2D-3D hybrid,
cross-hatching shadows, painterly rendering, outlined characters,
textured surfaces, emotional rim lighting, League of Legends aesthetic
```

## 负向加固

```
smooth gradients, photorealistic, perfect skin, particle effects,
pure 3D render, glossy reflections, uniform outlines, clean lines,
airbrushed, digital sheen, game cinematic
```

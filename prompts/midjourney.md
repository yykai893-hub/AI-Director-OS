# Midjourney 提示词模式库

> 基于导演思维与风格参考，预构建的 Midjourney 提示词模式。以下风格模式作为参考示例，你可以替换为任意你喜欢的风格。

---

## 基础参数惯例

```
--ar 21:9        # 宽银幕比例（电影感的基础）
--style raw      # 减少 MJ 默认美化（降低塑料感）
--stylize 250    # 中低风格化（保留更多对 prompt 的忠诚度）
--v 6.1          # 使用最新模型
```

---

## 风格模式

### Pixar 模式

**提示词骨架**：
```
[主体描述], [动作], in [环境], Pixar animation style, soft rounded shapes,
rich material textures, subsurface scattering, warm cinematic lighting,
arc-based composition, emotional depth, shallow depth of field,
non-photorealistic rendering, gentle shadows, felt-like surfaces
--ar 21:9 --style raw --stylize 250
```

**负向骨架**：
```
--no hyper-realistic, harsh shadows, sharp angles, glossy surfaces,
cold lighting, perfect skin, photorealistic, aggressive sharpening,
video game, unreal engine
```

**适用场景**：家庭/友情/成长主题、温暖叙事、角色驱动故事

---

### Arcane 模式

**提示词骨架**：
```
[主体描述], [动作], in [环境], Arcane League of Legends style,
hand-painted textures, oil painting brushstrokes, dramatic chiaroscuro,
visible cross-hatching, 2D-3D hybrid rendering, painterly aesthetic,
emotional rim lighting, textured surfaces, outlined characters,
deep shadows with colored light accents
--ar 21:9 --style raw --stylize 250
```

**负向骨架**：
```
--no smooth gradients, photorealistic, perfect skin, particle effects,
pure 3D render, glossy reflections, uniform outlines, airbrushed,
digital sheen, game cinematic
```

**适用场景**：双城对立、角色内心挣扎、戏剧性冲突

---

### Blade Runner 2049 模式

**提示词骨架**：
```
[主体描述], [动作], in [环境], Blade Runner 2049 aesthetic,
Roger Deakins cinematography, amber and teal color grade,
atmospheric haze, volumetric lighting through fog,
brutalist megastructure, wet pavement with neon reflections,
silhouette against bright light, dystopian atmosphere,
slow cinema composition, wide angle lens, 2.39:1 anamorphic
--ar 21:9 --style raw --stylize 250
```

**负向骨架**：
```
--no daylight, pure white, blue sky, cheerful, crowded,
clean surfaces, sharp digital, oversaturated, flat lighting,
minimalist, empty frame, glossy modern, bright interior
```

**适用场景**：赛博朋克、反乌托邦、孤独探索、人与技术的关系

---

### Denis Villeneuve 模式

**提示词骨架**：
```
[主体描述], [动作], in [环境], Denis Villeneuve aesthetic,
wide composition with negative space, small figure in vast landscape,
naturalistic lighting, desaturated color palette,
atmospheric perspective, meditative stillness,
organic textures, dust suspended in light,
existential atmosphere, restrained cinematography
--ar 21:9 --style raw --stylize 250
```

**负向骨架**：
```
--no fast-paced, over-saturated, heavy detail, close-up dominant,
heroic angle, warm sunset, fairy tale aesthetic, clean and tidy,
perfect symmetry, Hollywood action, vibrant colors
```

**适用场景**：史诗叙事、存在主义主题、环境压倒人物的场景

---

## 通用质量强化词

在所有模式下按需叠加：

```
// 电影感强化
cinematic lighting, anamorphic lens, film grain, 2.39:1 aspect ratio,
A24 aesthetic, art house cinema

// 光影强化
volumetric lighting, chiaroscuro, rim light, god rays,
practical lighting, motivated light source

// 材质强化（反塑料感）
weathered texture, organic imperfections, subsurface scattering,
rough surfaces, natural wear and tear

// 皮肤强化（反完美皮肤）
skin texture, visible pores, natural complexion, subtle blemishes,
realistic skin, natural skin details
```

---

## 多镜头序列（Multi-Shot Sequence）

当需要连续多个画面保持风格一致时：

```
// Shot 1 - 定场
[环境描述], establishing shot, wide angle, [风格关键词] --seed [固定seed]

// Shot 2 - 中景
[角色+动作描述], medium shot, [同一风格关键词] --seed [同一seed]

// Shot 3 - 特写
[情绪细节描述], close-up, [同一风格关键词] --seed [同一seed]
```

> 使用固定 `--seed` 值确保同一场景内的视觉一致性。

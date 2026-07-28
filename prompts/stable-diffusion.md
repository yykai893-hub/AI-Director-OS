# Stable Diffusion / ComfyUI 可选模式库

> 本文件不会自动加载。只有当前项目明确选择 Stable Diffusion / ComfyUI 和相应风格模块时才使用；所有参数与负面词都属于项目配置。

---

## 通用框架

### 正向提示词结构

```
[画质词] + [主体描述] + [动作/状态] + [环境] + [光影] + [色彩] + [风格] + [技术词]
```

### 负向提示词结构

```
[当前项目禁项] + [解剖/技术负向]
```

---

## 通用正向前缀（按需选用）

```
motivated practical lighting, coherent spatial composition,
physically plausible materials, controlled depth of field,
anamorphic widescreen composition, subtle film grain
```

不要把 `masterpiece`、`best quality`、`8k`、`highly detailed` 当作固定前缀。优先写清主体关系、材质、光源方向和构图；仅在目标模型的实测结果证明有效时，才作为模型专属配置启用。

---

## 条件式负向提示词

技术缺陷项可以按风险使用；审美项只有当前项目明确排除时才启用。

### 可选审美排除项
```
game CG, 3D render, Unreal Engine, Unity, plastic skin, over-sharpened,
perfect skin, airbrushed, wax figure, glossy, synthetic appearance,
halo artifacts, excessive sharpening, beauty filter, porcelain skin,
uncanny valley, digital sheen, unrealistically smooth, hyper-polished,
no skin texture
```

### 技术质量负向
```
low quality, worst quality, bad anatomy, deformed, disfigured,
blurry, out of focus, jpeg artifacts, compression artifacts,
watermark, text, signature, username, cropped, out of frame
```

---

## 风格模式

### Pixar（SD 版本）

**正向**：
```
Pixar style 3D animation, soft lighting, rounded shapes, rich textures,
subsurface scattering, warm color palette, cinematic depth of field,
arc-based composition, emotional lighting, non-photorealistic rendering,
felt-like material, gentle shadow falloff
```

**负向**：
```
hyper-realistic, harsh shadows, sharp angles, glossy reflections,
cold lighting, perfect skin, photorealistic, aggressive sharpening,
video game engine, ray tracing reflections
```

---

### Arcane（SD 版本）

**正向**：
```
Arcane League of Legends style, hand-painted textures, oil painting
brushstrokes, dramatic chiaroscuro, visible brush marks, 2D-3D hybrid,
cross-hatching shadows, painterly rendering, outlined characters,
textured surfaces, emotional rim lighting, deep shadows,
colored light accents
```

**负向**：
```
smooth gradients, photorealistic, perfect skin, particle simulation,
pure 3D render, glossy reflections, clean vector lines, airbrushed,
digital sheen, game cinematic, uniform line art
```

---

### Blade Runner 2049（SD 版本）

**正向**：
```
Blade Runner 2049 aesthetic, Roger Deakins cinematography,
amber and teal color grade, atmospheric haze, volumetric lighting,
brutalist megastructure, neon reflections on wet pavement,
silhouette against light, dystopian atmosphere, slow push-in,
2.39:1 anamorphic format, wide angle lens, film grain
```

**负向**：
```
daylight, pure white, blue sky, cheerful atmosphere, crowded space,
clean minimalist, sharp digital rendering, oversaturated colors,
flat lighting, empty minimalist frame, glossy modern architecture,
bright interior, daytime exterior
```

---

### Denis Villeneuve（SD 版本）

**正向**：
```
Denis Villeneuve film aesthetic, slow cinema, wide composition,
negative space mastery, naturalistic lighting, desaturated palette,
small figure in vast landscape, existential atmosphere,
atmospheric perspective, restrained color, meditative stillness,
organic textures, dust motes floating in light
```

**负向**：
```
fast-paced, over-saturated colors, heavy detail, close-up dominant,
heroic low angle, warm sunset lighting, fairy tale aesthetic,
clean and tidy, perfect symmetry, Hollywood action, vibrant colors,
busy composition, cluttered frame
```

---

## ComfyUI 工作流建议

### 节点组合

| 需求 | 推荐节点 |
|------|---------|
| 宽银幕构图 | Empty Latent Image: 896 × 384 (2.39:1) |
| 风格锁定 | IP-Adapter + Style Reference Image |
| 构图控制 | ControlNet: Depth / Canny / OpenPose |
| 细节保留 | Detailer / FaceDetailer |
| 降塑料感 | 降低 CFG Scale 至 5-7 |

### 待项目验证的 Sampling 参数起点

```
Sampler: DPM++ 2M Karras / Euler Ancestral
Steps: 30-40
CFG Scale: 5-7（过高会增加塑料感）
Denoise: 0.5-0.7（img2img 时）
```

---

## ControlNet 组合参考

| 场景 | ControlNet 组合 |
|------|----------------|
| 角色特写 | OpenPose + Canny (low weight) |
| 环境全景 | Depth + MLSD |
| 低机位仰角 | Depth (invert) — 让 AI 理解低机位透视 |
| 光影控制 | Depth + Normal |
| 广角变形 | Depth (high weight) |

---

## 胶片模拟叠加（后处理）

在 ComfyUI 中叠加胶片 LUT 或使用 Film Grain 节点：

```
// 胶片质感节点链
Image → Film Grain (subtle) → LUT (Kodak 2383 / Fuji 3513) → Vignette (10-15%) → Output

// 或者用 SD 原生描述
film grain, subtle noise, anamorphic lens characteristics,
Kodak Portra 400 film stock, cinematic color grading
```

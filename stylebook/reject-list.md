# 拒绝清单 · 四条红线

> 以下四项是 AI 生成图像的常见质量问题。这套清单是参考而非规则——保留你认同的，调整或删除你不关心的。

---

## 1. 游戏 CG 感

### 表现
- 过度光滑的 PBR 渲染表面
- Unreal Engine / Unity 默认材质的"一眼可辨"感
- 金属太金属、玻璃太玻璃——完美到不真实
- 角色像是从 3A 游戏截图中抠出来的

### 目标替代方案
- 引入材质瑕疵：粗糙度变化、划痕、污渍
- 用 NPR（非真实渲染）手法打破纯物理渲染
- 保留手绘感或胶片颗粒

---

## 2. 过度锐化

### 表现
- 锐化半径拉满，边缘产生白色光晕（halo）
- 纹理频率过高，视觉疲劳
- 所有像素都在"抢注意力"，没有焦点
- 常见于低质量图像的"补救式锐化"

### 目标替代方案
- 用景深制造焦点，让非焦点区域自然柔和
- 锐化只在关键区域施加（眼睛、重要道具）
- 接受"不够锐"是一种美学——柔光 > 硬锐

---

## 3. AI 塑料感

### 表现
- 皮肤像蜡像：无毛孔、无纹理、无次表面散射
- 整体画面像一层塑料薄膜包裹
- 材质失去物理属性——木头不像木头，布料不像布料
- Midjourney / SD 默认出图的"通病"外观

### 目标替代方案
- 明确要求皮肤纹理：pores, skin texture, subtle imperfections
- 指定材质属性：rough metal, weathered wood, organic fabric
- 负向提示词中持续压制 plastic, waxy, synthetic appearance

---

## 4. 完美皮肤

### 表现
- 毛孔消失、皱纹抹平、瑕疵全无
- 人物像化妆品广告或修图过度的杂志封面
- 皮肤没有血色、没有厚度、没有"生命感"
- 所有角色看起来像同一个美颜滤镜的输出

### 目标替代方案
- 保留皮肤细节：pores, freckles, wrinkles, scars, blemishes
- 允许不均匀肤色——脸红、肤色差异、血管透出
- 年龄、经历、情感——都应该刻在皮肤上

---

## 负向提示词（全风格通用）

```
game CG, 3D render, Unreal Engine, Unity, plastic skin, over-sharpened,
perfect skin, airbrushed, wax figure, glossy, synthetic appearance,
halo artifacts, excessive sharpening, beauty filter, porcelain skin,
uncanny valley, digital sheen, unrealistically smooth, hyper-polished,
no skin texture, Barbie doll
```

---

## 自检清单

在执行任何视觉输出前，逐条检查：

- [ ] 有没有游戏引擎感？（看材质和渲染模型）
- [ ] 锐化是否过了？（看物体边缘有没有光晕）
- [ ] 像不像塑料？（看皮肤的次表面散射和纹理）
- [ ] 皮肤有没有"活人"的瑕疵？（看毛孔、皱纹、肤色不均）

**有一条中招 → 调整提示词重来。**

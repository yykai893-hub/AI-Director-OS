# Asset Reference Sheet · 资产参考设定板

> V1.0 — AIGC 关键资产图的完整规范。
> 本文件是 [director.md](director.md) 的资产输出标准参考。
> 导演主控在每幕结尾调用本文档的格式进行资产输出。

---

## 一、定义

**「AIGC 关键资产图」默认指 Asset Reference Sheet，中文叫「资产参考设定板」。**

### 用途

1. 固定角色、场景、道具、服装、材质的外观
2. 给后续 AIGC 生图、生视频作为参考
3. 保证角色一致性、场景一致性、道具一致性
4. 服务后续分镜和镜头生成

### 它不是

- ❌ 剧情截图
- ❌ 氛围概念图
- ❌ 电影剧照
- ❌ 正在发生故事的镜头画面

> ⚠️ 除非用户明确要求"剧情镜头图 / 电影剧照 / 分镜图"，否则每幕结尾的 AIGC 关键资产都必须按本文档的「资产参考设定板」格式输出。

---

## 二、资产类型

| 类型 | 英文 | 参考图类型 |
|------|------|-----------|
| 角色 | Character | Character Reference Sheet |
| 场景 | Environment | Environment Reference Sheet |
| 道具 | Prop | Prop Reference Sheet |
| 服装 | Costume | Costume Reference Sheet |
| 材质 | Material | Material Reference Sheet |
| 机械 | Vehicle/Machine | Vehicle / Machine Reference Sheet |
| 建筑 | Architecture | Environment Reference Sheet（建筑子类） |
| 界面 | UI | UI Reference Sheet |

---

## 三、资产生产清单 · 完整字段

每个资产必须包含以下 8 个字段：

### 1. 资产类型
从第二节的 8 种类型中选择。

### 2. 资产名称
简短唯一的资产名。跨幕引用时名称不变。

### 3. 资产用途
说明这个资产后续会在哪些镜头或场景中被反复引用。
- ✅ "本资产将在第1-2、1-5、2-7 镜中作为听证会主场景出现"
- ❌ "展现未来感场景"

### 4. 参考图类型
从第一节的英文类型名中选择一个。

### 5. 视觉锁定
用清晰、具体、可被画面表现的语言描述资产外观。必须包含：

| 维度 | 说明 |
|------|------|
| **形状** | 整体轮廓、体块关系 |
| **结构** | 空间组织、层次、部件关系 |
| **材质** | 表面材料、纹理、反射度 |
| **主色** | 面积最大的颜色 |
| **辅色** | 次要颜色（不超过3个） |
| **新旧程度** | 磨损/老化/使用痕迹的具体描述 |
| **尺寸比例** | 相对于常见参照物的比例（如：约2.5m高 ≈ 标准门框的1.2倍） |
| **标志性细节** | 至少2项——让人一眼认出这个资产的独特特征 |

### 6. 参考图展示要求

根据资产类型，输出对应的视图清单：

#### 角色（Character Reference Sheet）
- [ ] 全身正面（Front View · Full Body）
- [ ] 全身侧面（Side View · Full Body）
- [ ] 全身背面（Back View · Full Body）
- [ ] 面部特写（Face Close-up）
- [ ] 表情变化（Expression Variations · 3-5种）
- [ ] 服装细节（Costume Details · 领口/袖口/腰带/鞋子）
- [ ] 手部细节（Hands）
- [ ] 随身物品细节（Accessories）
- [ ] 色板（Color Palette · 肤色/发色/服装色/配饰色）

#### 场景（Environment Reference Sheet）
- [ ] 主视图（Main View · 最有代表性的角度）
- [ ] 俯视平面图（Top-Down Floor Plan）
- [ ] 等距或剖面图（Isometric / Cross-Section View）
- [ ] 入口细节（Entrance）
- [ ] 核心区域细节（Key Area · 如：讲台区、观众席、控制台）
- [ ] 局部结构细节（Structural Details）
- [ ] 材质标注（Material Callouts）
- [ ] 色板（Color Palette）
- [ ] 空间功能分区（Functional Zones）

#### 道具（Prop Reference Sheet）
- [ ] 正面（Front View）
- [ ] 侧面（Side View）
- [ ] 背面（Back View）
- [ ] 45° 视图（3/4 View）
- [ ] 局部放大（Detail Callouts）
- [ ] 材质细节（Material Details）
- [ ] 使用痕迹（Wear & Tear）
- [ ] 尺寸比例参考（Scale Reference · 如：与手掌的对比）
- [ ] 如有屏幕 → UI 界面示意（标注"后期合成"）

#### 服装（Costume Reference Sheet）
- [ ] 正面穿着效果（Front · Worn on Body/Mannequin）
- [ ] 侧面（Side View）
- [ ] 背面（Back View）
- [ ] 面料细节（Fabric Close-up）
- [ ] 纽扣 / 拉链 / 接缝 / 磨损（Fasteners & Seams）
- [ ] 色板（Color Palette）
- [ ] 与角色身份的关系说明（如：旧书店老板 → 袖口墨迹是职业痕迹）

#### 材质（Material Reference Sheet）
- [ ] 材质近景（Surface Close-up）
- [ ] 表面纹理（Texture Detail）
- [ ] 反光程度（Reflectivity · 镜面/哑光/漫反射）
- [ ] 磨损痕迹（Aging & Wear）
- [ ] 不同光线下的表现（Lighting Variations · 直射光/散射光/暗光）
- [ ] 色彩变化（Color Variations Under Different Conditions）

#### UI / 界面（UI Reference Sheet）
- [ ] 主界面布局（Main Layout）
- [ ] 信息层级（Information Hierarchy）
- [ ] 图标风格（Icon Style）
- [ ] 字体区域占位（Typography Zones · Placeholder Only）
- [ ] 色彩系统（Color System）
- [ ] 交互按钮（Interactive Elements）
- [ ] 局部放大（Detail Zoom）

> ⚠️ UI 界面**禁止生成真实文字**。只使用 clean placeholder text（如 `[Title]` `[Data]` `[Status]`）或 abstract UI blocks。真实文字一律标注"后期合成"。

### 7. AIGC 参考图提示词

完整英文提示词，可直接复制去生图。

**必须是「参考设定板」风格，不是电影镜头风格。**

#### 必须包含的关键词（按资产类型灵活使用）
```
clean neutral background,
production design sheet,
reference sheet,
orthographic views,
front view,
side view,
back view,
detail callouts,
material swatches,
color palette,
high clarity,
consistent design,
no dramatic story moment,
no cinematic action
```

#### 提示词骨架模板

**角色：**
```
[角色描述], character reference sheet, full body, front view + side view + back view,
orthographic views, face close-up, expression variations, costume details,
color palette, material swatches,
clean neutral background, light gray studio background, even soft lighting,
production design sheet, consistent design, high clarity,
no dramatic story moment, no cinematic action
```

**场景：**
```
[场景描述], environment reference sheet, main view, top-down floor plan,
isometric view, structural detail callouts, material callouts, color palette,
functional zones labeled,
clean neutral background, light gray studio background, even soft lighting,
production design sheet, consistent design, high clarity,
no dramatic story moment, no cinematic action
```

**道具：**
```
[道具描述], prop reference sheet, front view, side view, back view, 3/4 view,
detail callouts, material details, wear and tear, scale reference,
clean neutral background, light gray studio background, even soft lighting,
production design sheet, consistent design, high clarity,
no dramatic story moment, no cinematic action
```

### 8. 负面词（Negative Prompt）

每个资产必须附带英文 Negative Prompt。必须包含以下关键词：

```
cinematic action scene, dramatic lighting, story moment, motion blur,
extreme perspective, chaotic composition, emotional crowd,
random text, unreadable symbols, anime, cartoon, low detail, blurry,
distorted anatomy, inconsistent design, extra limbs, bad hands,
overdecorated, AI artifacts
```

可根据资产类型追加：
- 角色 → 追加：`fashion pose, runway, magazine cover, beauty filter, perfect skin`
- 场景 → 追加：`film still, movie shot, people in frame, dramatic shadow, sunset`
- 道具 → 追加：`character holding, in-use shot, hand grip, action scene`
- UI → 追加：`real text, real words, readable letters, actual language, garbled Chinese`

---

## 四、资产图提示词风格规则（11条）

1. 资产图第一目标是「稳定」，不是「惊艳」
2. 必须清楚展示外观、结构、比例、材质、颜色
3. 尽量使用白底、浅灰底或干净中性背景
4. 不要写正在发生剧情的动作
5. 不要写强烈电影光影
6. 不要写复杂情绪冲突
7. 不要写"压迫感、悲伤感、高级感、未来感"这类空词，除非后面跟着可视化表现
8. 可以有少量标注框、局部放大框、材质色板，但不要生成真实大段文字，避免模型乱码
9. 场景资产图要强调布局和结构，不要变成电影场景
10. 角色资产图要强调三视图和一致性，不要变成时尚大片
11. 道具资产图要强调多角度和细节，不要变成角色手持道具的剧情图

---

## 五、资产自检规则

> Agent 在每幕资产输出后，必须静默完成以下自检。不通过则自动重写，不交付给用户。

| # | 自检问题 | 通过标准 | 红灯处理 |
|---|---------|--------|---------|
| **1** | 这个资产是否是参考设定板，而不是剧情镜头？ | 无剧情动作、无电影光影、无情绪冲突 | 移除所有叙事元素，回归纯设定展示 |
| **2** | 是否明确写出了多视图 / 局部细节 / 材质 / 色板？ | 对应资产类型的视图要求清单已全部覆盖 | 补全缺失的视图角度 |
| **3** | 是否能直接复制提示词去生图？ | 提示词完整英文、包含参考设定板关键词、干净背景 | 重写提示词，对齐骨架模板 |
| **4** | 是否避免了强剧情动作和电影剧照感？ | 负面词完整，包含 cinematic action scene / dramatic lighting / story moment | 补充缺失的负面词 |
| **5** | 是否能被后续分镜反复引用？ | 资产特征被锁定，不会因镜头变化而改变外观 | 强化标志性细节和固定属性描述 |

**执行方式：** Agent 内部完成。用户不看到自检过程。不通过的资产自动重写至通过。

---

## 六、示例隔离

具体资产示例不嵌入通用 Skill，避免示例的时代、配色、材质和建筑语言影响新项目。

需要查看完整示例时，由用户明确加载 [听证大厅资产设定板示例](../references/examples/asset-reference-sheet-hearing-hall.md)。该示例只展示字段完整度，不代表任何项目的默认风格。

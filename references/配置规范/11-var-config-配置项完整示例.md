# MAML 背屏主题 · var_config.xml 配置项完整示例

> 作者：唯梦倾城 | 涵盖所有 var_config 可配置控件类型
> 注意：var_config 仅承载可配置变量，主题元数据（name/author/version）已迁入 description.xml

---

## 一、完整模板

```xml
<?xml version="1.0" encoding="utf-8"?>
<WidgetConfig version="1" description="可调配置变量">
    <OnOff name="aodPlay" displayTitle="AOD息屏播放" default="0">
        <Language displayTitle="AOD Play" locale="en_US"/>
        <Language displayTitle="AOD息屏播放" locale="zh_CN"/>
    </OnOff>
    <Text name="customTitle" displayTitle="标题文字" editable="true" maxLength="20" minLength="0">
        <Language displayTitle="Title" locale="en_US"/>
        <Language displayTitle="标题文字" locale="zh_CN"/>
        <item>默认文字</item>
    </Text>
    <Color name="textColor" displayTitle="字体颜色">
        <Language displayTitle="Text Color" locale="en_US"/>
        <Language displayTitle="字体颜色" locale="zh_CN"/>
        <item>#FFFFFF</item>
        <item>#FF0000</item>
        <item>#00FF00</item>
        <item>#0000FF</item>
    </Color>
    <FontSize name="textSize" default="120" from="80" to="160" displayTitle="字体大小">
        <Language displayTitle="Font Size" locale="en_US"/>
        <Language displayTitle="字体大小" locale="zh_CN"/>
    </FontSize>
    <ImageSelect name="image1" displayTitle="选择图片" height="152" width="286" uiType="0">
        <Language displayTitle="Select Image" locale="en_US"/>
        <Language displayTitle="选择图片" locale="zh_CN"/>
        <item displayTitle="图片A">image/a1.png</item>
        <item displayTitle="图片B">image/a2.png</item>
        <item displayTitle="图片C">image/a3.png</item>
    </ImageSelect>
    <Spinner name="animationStyle" displayTitle="动画风格" default="0">
        <Language displayTitle="Animation Style" locale="en_US"/>
        <Language displayTitle="动画风格" locale="zh_CN"/>
        <item displayTitle="无动画" value="0"/>
        <item displayTitle="淡入淡出" value="1"/>
        <item displayTitle="滑动" value="2"/>
        <item displayTitle="弹性" value="3"/>
    </Spinner>
    <Slider name="opacity" displayTitle="透明度" default="255" from="0" to="255" step="1">
        <Language displayTitle="Opacity" locale="en_US"/>
        <Language displayTitle="透明度" locale="zh_CN"/>
    </Slider>
</WidgetConfig>
```

---

## 二、控件类型详解

### 2.1 OnOff（开关）★ 最常用

```xml
<OnOff name="开关名" displayTitle="显示标题" default="默认值">
    <Language displayTitle="多语言标题" locale="区域"/>
</OnOff>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 中用 `#name` 引用 |
| `displayTitle` | string | ✅ | 默认显示标题 |
| `default` | 0/1 | ✅ | 默认值：`0`=关，`1`=开 |

**manifest 引用方式**：
```xml
<!-- 判断是否开启 -->
<Var name="isOn" expression="#aodPlay"/>
<Group visibility="ifelse(#aodPlay==1,1,0)">
```

---

### 2.2 Text（可编辑文字）

```xml
<Text name="变量名" displayTitle="显示标题" editable="true" maxLength="最大长度" minLength="最小长度">
    <Language displayTitle="多语言标题" locale="区域"/>
    <item>默认文字</item>
</Text>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 中用 `@name` 引用 |
| `displayTitle` | string | ✅ | 默认显示标题 |
| `editable` | true/false | ❌ | 是否可编辑，默认 false |
| `maxLength` | int | ❌ | 最大字符数 |
| `minLength` | int | ❌ | 最小字符数 |
| `<item>` | string | ✅ | 默认值 |

**manifest 引用方式**：
```xml
<Text textExp="@customTitle" .../>
<Var name="titleLen" expression="len(@customTitle)"/>
```

---

### 2.3 Color（颜色选择器）

```xml
<Color name="变量名" displayTitle="显示标题">
    <Language displayTitle="多语言标题" locale="区域"/>
    <item>#FFFFFF</item>  <!-- 默认值（第一个） -->
    <item>#FF0000</item>
    <item>#00FF00</item>
</Color>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 中用 `@name` 引用 |
| `displayTitle` | string | ✅ | 默认显示标题 |
| `<item>` | #RRGGBB | ✅ | 至少一个，第一个为默认值 |

**manifest 引用方式**：
```xml
<Text color="@textColor" .../>
<Rectangle fillColor="@textColor" .../>
```

---

### 2.4 FontSize（字体大小滑块）

```xml
<FontSize name="变量名" default="默认值" from="最小值" to="最大值" displayTitle="显示标题">
    <Language displayTitle="多语言标题" locale="区域"/>
</FontSize>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 中用 `#name` 引用 |
| `default` | int | ✅ | 默认值 |
| `from` | int | ✅ | 最小值 |
| `to` | int | ✅ | 最大值 |
| `displayTitle` | string | ✅ | 默认显示标题 |

**manifest 引用方式**：
```xml
<Text size="#textSize" .../>
```

---

### 2.5 ImageSelect（图片选择器）

```xml
<ImageSelect name="变量名" displayTitle="显示标题" height="预览高" width="预览宽" uiType="0">
    <Language displayTitle="多语言标题" locale="区域"/>
    <item displayTitle="选项名">图片路径</item>
</ImageSelect>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 中用 `@name` 引用 |
| `displayTitle` | string | ✅ | 默认显示标题 |
| `height` | int | ❌ | 预览图高度 |
| `width` | int | ❌ | 预览图宽度 |
| `uiType` | 0/1 | ❌ | UI 类型 |
| `<item>` | 路径 | ✅ | 至少一个，第一个为默认值 |

**manifest 引用方式**：
```xml
<Image srcExp="@image1" .../>
```

---

### 2.6 Spinner（下拉选择器）

```xml
<Spinner name="变量名" displayTitle="显示标题" default="默认索引">
    <Language displayTitle="多语言标题" locale="区域"/>
    <item displayTitle="选项名" value="值"/>
</Spinner>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 中用 `@name` 或 `#name` 引用 |
| `displayTitle` | string | ✅ | 默认显示标题 |
| `default` | int | ✅ | 默认选项索引（从0开始） |
| `<item displayTitle>` | string | ✅ | 显示名称 |
| `<item value>` | string | ✅ | 选项值 |

**manifest 引用方式**：
```xml
<!-- 数字值 -->
<Var name="animStyle" expression="num(@animationStyle)" type="number"/>
<!-- 字符串值 -->
<Var name="animStyleStr" expression="@animationStyle" type="string"/>
```

---

### 2.7 ~~Slider（滑动条）~~ ❌ 背屏不可用

> 🔴 **2026-10-09 实测纠正：背屏系统设置不认 `<Slider>`（写了不渲染、界面看不到控件）。**
> **请改用 `<SeekBar>`，见 §8.7。** 本节内容保留仅作对照。

---

## 三、Language 多语言

所有控件都支持 `<Language>` 子节点：

```xml
<Language displayTitle="多语言标题" locale="区域"/>
```

| locale | 区域 |
|--------|------|
| `zh_CN` | 简体中文 |
| `zh_TW` | 繁体中文 |
| `en_US` | 英文 |
| `ja_JP` | 日文 |

---

## 四、manifest 引用速查

| 控件类型 | 引用前缀 | 返回类型 | 示例 |
|----------|:--:|------|------|
| `OnOff` | `#name` | number (0/1) | `#aodPlay` |
| `Text` | `@name` | string | `@customTitle` |
| `Color` | `@name` | string (#RRGGBB) | `@textColor` |
| `FontSize` | `#name` | number | `#textSize` |
| `ImageSelect` | `@name` | string (路径) | `@image1` |
| `Spinner` | `@name` | string (value) | `@animationStyle` |
| `Slider` | `#name` | number | `#opacity` |

---

## 五、最佳实践

1. **所有控件只写 `zh_CN` 的 Language**，不写多语言（除非要国际化）
2. **OnOff 是最常用的**，适合做功能开关
3. **Text 的 `editable`** 默认 false，需要用户输入时才设为 true
4. **Color 的 `<item>`** 第一个为默认值
5. **WidgetConfig 不再写 `author`/`name`**，只保留 `description="可调配置变量"`
6. **配置项命名**用驼峰或下划线，避免中文

---

## 六、作者信息条（推荐 Text 只读，备用 OnOff）

var_config 无专用纯文本控件，作者+Q群展示两方案（v1.8 跑通）：

**A. Text 只读（推荐，无开关）**：
```xml
<!-- 2026-09-18 约定：作者名后带版本号，方便主题设置里定位当前版本 -->
<Text name="author_info" displayTitle="✦ 唯梦倾城 · 3.4 ✦" editable="false" maxLength="30" minLength="0">
  <Language displayTitle="✦ 唯夢傾城 · 3.4 ✦" locale="zh_TW"/>
  <Language displayTitle="✦ Mengqingcheng · v3.4 ✦" locale="en_US"/>
  <item>Q群 2159063054</item>
</Text>
```

**B. OnOff 信息行（备用）**：
```xml
<OnOff name="author_info" displayTitle="✦ 唯梦倾城 · 3.4 · Q群 2159063054 ✦" default="1">
  <Language displayTitle="✦ 唯夢傾城 · 3.4 · Q群 2159063054 ✦" locale="zh_TW"/>
  <Language displayTitle="✦ Mengqingcheng · v3.4 · QQ Group 2159063054 ✦" locale="en_US"/>
</OnOff>
```

常量：作者 `唯梦倾城`、Q群 `2159063054`。**版本号必须与 description.xml 的 `<version>` 一致，每次更新同步改**。详见 14 号规范与 06 号第五节。

---

## 七、官方新控件（2026-09-12 系统主题实测）

**CustomColor（主题色选择器）**：
```xml
<CustomColor name="colorPicker" displayTitle="选择主题色" default="#8ED2CD" index="0">
  <item>auto</item>        <!-- 第一项可为 auto（自动色） -->
  <item>#8ED2CD</item>
  <item>#AAD1FF</item>
</CustomColor>
```
引用：`@colorPicker`（字符串）；可用 strToLowerCase + eqs 映射索引。

**AnimatVar（官方模型动画变量）**：`<AnimatVar name="aniVar" x="0" y="0" scaleX="0" scaleY="0" displayScale="1"/>`

**增强属性**：Text 加 `hint="占位提示"` + `<HintLanguage/>`；OnOff/Text 加 `group="N"` 分组；MultiImageSelect item 加 `contentDescription` 与 `valueDark`（深色预览图）。

详见 16 号第四节。

---

## 八、★ var_config 开关的真实可用性（2026-10-09 用户确认 · 最高优先级）

> 🔴 **核心结论：var_config 的设置项在「首次加载 / Hook 直装」时读不到值，
> 必须用户手动重新应用一次主题才生效。因此它不能作为默认状态的依赖，只能做隐藏开关。**

### 8.1 现象（实测）

| 场景 | 设置项能否被读到 |
|------|:--:|
| Hook 直装（`directApply=true`）后立即生效 | ❌ **读不到**（返回 null/undefined） |
| 替换流程安装后，用户在系统主题列表**重新选择应用** | ✅ 能读到 |
| 设置页改了开关，等下一次重新应用主题 | ✅ 能读到 |

**根因**：`var_config` 的值由主题管理器在「应用主题」动作时写入；
Hook 直装属于「绕过主题管理器的快速通道」，写入时机晚于 WebView 首次加载 →
HTML 第一次运行时 `getDoubleByName('开关名')` 拿到空值。

### 8.2 由此推导的硬性规则

```
❌ 禁止：把 var_config 开关当作「默认状态」的判断依据
   var showX = gn(['show_x'], 0);   // 首次加载拿到 0 → 功能被误关！

✅ 正确：默认值写死在 HTML 里，开关只做「反向覆盖」
   var showX = 1;                                  // 默认开（HTML 硬编码）
   var v = gn(['show_x'], -1);                     // -1 = 读不到
   if (v >= 0) showX = (v === 1) ? 1 : 0;          // 只有真读到才覆盖
```

**JS 读取的标准写法**：

```js
/* 关键：默认值写在 JS 里，读不到就保持默认，绝不让"读不到"变成"关闭" */
var CFG = { show_music:1, show_lunar:1, show_alerts:1, show_sys:1,
            fx_rain:1, aod_min:1 };                 /* ← 默认全开，硬编码 */
var CFG_KEYS = ['show_music', /* ... */];

function loadCfg(){
  for (var i=0;i<CFG_KEYS.length;i++){
    var v = gn([CFG_KEYS[i]], -1);                  /* -1 表示"读不到" */
    if (v >= 0) CFG[CFG_KEYS[i]] = (v === 1) ? 1 : 0;  /* 仅真值才覆盖 */
  }
}
```

### 8.3 适合 / 不适合做 var_config 项的用途

| 用途类型 | 适合？ | 说明 |
|----------|:--:|------|
| **隐藏开关**（开启后隐藏某元素） | ✅ **推荐** | 默认关=全部显示；用户开了才隐藏。首次读不到=不隐藏，符合预期 |
| **省电开关**（关闭动效） | ✅ 可用 | 默认开=动效正常；用户关了才省电。首次读不到=不省电但不错 |
| **默认状态判断**（默认要开启的功能） | ❌ **禁止** | 首次读不到 → 默认关 → **功能消失**（曾踩坑） |
| **数值调节**（模糊度/字号） | ⚠️ 可接受 | 需在 JS 里写好默认值，且建议首次用默认值渲染 |
| **决定主题主视觉**（配色/布局） | ❌ **禁止** | 读不到会导致主题看起来"坏了" |

### 8.4 反例（真实踩坑）

赛博矩阵全息时钟 v2.0~v3.4：`fx_rain`（矩阵雨动效）开关默认值写在 var_config 里，
Hook 直装后 HTML 读到 0 → **整个矩阵雨背景消失**，用户以为主题坏了。
（当时误判为"渲染 bug"，实际是开关默认值读不到。）

**修法**：默认值改为写死在 HTML（`fx_rain:1`），开关只做覆盖。

### 8.5 一句话总结

> **var_config 是"事后覆盖"，不是"初始状态"。默认值一律写死在 HTML/XML 里，
> 读不到就保持默认 —— 永远不要让"读不到"等价于"关闭"。**


### 8.6 ★ 首选解法：反向开关（2026-10-09 用户确认 · 优于 8.2 的兜底写法）

> **把开关设计成「开启 = 隐藏」，默认全部关闭。** 这样「读不到」天然落在安全侧。

| 设计方式 | 开关名 | 默认 | 首次读不到时 | 结果 |
|----------|--------|:--:|------|:--:|
| ❌ 正向（开启=显示） | `show_x` | `1` | 读到 0 | **功能消失** |
| ✅ **反向（开启=隐藏）** | `hide_x` | `0` | 读到 0 | **正常显示** |

**为什么反向更优（比代码兜底更稳）**：

```
读不到 → 返回 0
  · 反向语义：0 = 不隐藏 = 全部显示  ✅ 自动安全
  · 正向语义：0 = 关闭   = 功能消失  ❌ 事故
```

反向设计是**结构性安全**：即使兜底代码本身失效（比如变量名写错、逻辑bug），
异常值 0 仍然落在正确结果上。**代码兜底只是第二层保险，反向语义才是第一层。**

**写法**：

```xml
<!-- var_config：默认全部 0 = 不隐藏 -->
<OnOff name="hide_music" displayTitle="隐藏音乐状态区" default="0"/>
<OnOff name="hide_rain"  displayTitle="隐藏矩阵雨背景(省电)" default="0"/>
```

```js
/* HTML：CFG 默认全 0，判定用 !== 1（未开启隐藏 → 显示） */
var CFG = { hide_music:0, hide_rain:0 };
var CFG_KEYS = ['hide_music','hide_rain'];

function loadCfg(){
  for (var i=0;i<CFG_KEYS.length;i++){
    var v = gn([CFG_KEYS[i]], -1);
    if (v >= 0) CFG[CFG_KEYS[i]] = (v === 1) ? 1 : 0;
  }
}

/* 判定：未开启隐藏 → 显示（注意是 !== 1，不是 === 1） */
if (CFG.hide_music !== 1) showMusicLine();
if (CFG.hide_rain  !== 1) drawRain();
```

**命名规范**：一律 `hide_xxx`，displayTitle 写「隐藏 XXX」，语义自解释。

**适用范围**：所有「显隐类」开关都用反向。
纯数值型（Slider/Color）不适用反向，仍走 6.2 的「默认值写死」写法。


---

### 8.7 ⚠️ 重要纠正：背屏设置里没有 <Slider>，只有 <SeekBar>（2026-10-09 实测）

> **技能库早前记录的 `<Slider>` 是错的** —— 背屏系统设置不认它（写了也不渲染，界面看不到任何控件）。
> **正确控件是 `<SeekBar>`**，且必须带 `uiType` 属性。

#### 实测统计（全库 60+ 个成品主题）

| 控件 | 使用主题数 | 结论 |
|------|:--:|------|
| `<SeekBar>` | **34 个** | ✅ 真实可用 |
| `<Slider>` | 2 个（且都是本主题的误写） | ❌ 不渲染 |

#### 正确写法

```xml
<!-- uiType="1"：拖动滑条（连续数值，如字号、透明度、模糊度） -->
<SeekBar name="rain_blur_pct" displayTitle="背景模糊度"
         default="40" from="0" to="100" uiType="1">
  <Language displayTitle="Background Blur" locale="en_US"/>
  <Language displayTitle="背景模糊度" locale="zh_CN"/>
</SeekBar>

<!-- uiType="2"：步进选择器（离散档位，如粗细 150~700、背景图 1~10） -->
<SeekBar name="signatureBold" displayTitle="粗细"
         default="450" from="150" to="700" uiType="2">
  <Language displayTitle="Thickness" locale="en_US"/>
  <Language displayTitle="粗细" locale="zh_CN"/>
</SeekBar>
```

| 属性 | 类型 | 必填 | 说明 |
|------|------|:--:|------|
| `name` | string | ✅ | 变量名，manifest 用 `#name` / HTML 用 `getDoubleByName` 读 |
| `displayTitle` | string | ✅ | 显示标题 |
| `default` | int | ✅ | 默认值 |
| `from` / `to` | int | ✅ | 取值范围 |
| **`uiType`** | 1/2 | ✅ | **1=拖动滑条，2=步进选择器**（漏写可能不渲染） |

#### 防呆

写 var_config 控件时**先查一份跑通的主题**：
```bash
for f in /sdcard/MiRoot/themes/*.zip; do
  unzip -p "$f" var_config.xml 2>/dev/null | grep -o '<[A-Z][A-Za-z]*'
done | sort | uniq -c | sort -rn
```
出现次数为 0 的控件名 → **不要用**。


---

## 九、★ manifest 变量声明规则（2026-10-10 实证 · 黑屏根因）

> 🔴 **MAML 是「声明式变量系统」：引用任何变量前，它必须已在 manifest 或 var_config 中声明。**
> 未声明就引用 → 表达式求值失败 → **中断整个 manifest 加载 → 背屏黑屏**。

### 9.1 三类变量与声明要求

| 变量类型 | 示例 | 是否需声明 |
|----------|------|:--:|
| **系统变量** | `#battery_level`、`#view_width`、`#minute`、`#second` | 否（引擎内置） |
| **系统全局（对象）** | `@aod_desk_state`、`@musicName.artist` | 否（引擎内置） |
| **var_config 变量** | `#disable_music_wake`（来自 OnOff/SeekBar） | **是 → 必须转发声明** |
| **元素属性变量** | `#mctl.music_state`、`#wv.progress` | 否（元素已声明即注册） |
| **自定义变量** | 自己 `<Var>` 定义的 | 是（定义即声明） |

### 9.2 var_config 变量必须先「转发声明」

var_config 里的 `OnOff`/`SeekBar`/`Spinner` 变量**不在 manifest 作用域内**，
manifest 里引用前需先声明同值转发变量：

```xml
<!-- ❌ 黑屏：直接引用 var_config 变量 -->
<Var name="wakeWant" expression="ifelse((eq(#mctl.music_state,1) ** (! #disable_music_wake)), 1, 0)"/>

<!-- ✅ 跑通：先转发声明，再引用别名 -->
<Var name="wake_dis" type="number" expression="#disable_music_wake"/>
<Var name="wakeWant" expression="ifelse((eq(#mctl.music_state,1) ** (! #wake_dis)), 1, 0)"/>
```

**跑通主题实证**（「播放器」主题）：
```xml
<Var name="miroot_gesture_disable" type="number" expression="#miroot_gesture_disable"/>
<Var name="is_pause" type="number" expression="0" const="true"/>
```

### 9.3 变量不可重复定义

```xml
<!-- ❌ 黑屏：同名定义两次 -->
<Var name="wakeWant" expression="...A..."/>
<Var name="wakeWant" expression="...B..."/>

<!-- ✅ 只保留一处 -->
<Var name="wakeWant" expression="..."/>
```

**高发场景**：撤回/升级版本时，**只加了新定义却没删旧定义** → 重复。
（2026-10-10 实测：v5.0 残留 + v6.0 新增 = 重复 → 黑屏）

### 9.4 必备自检脚本（每次改 manifest 后跑）

```bash
cd 主题目录

# ① 重复变量检查（输出非空 = 有重复，必须修）
grep -o '<Var name="[a-zA-Z_]*"' manifest.xml | sed 's/<Var name="//; s/"//' \
  | sort | uniq -c | awk '$1>1' && echo "↑ 有重复！" || echo "✓ 无重复"

# ② 未声明引用检查
grep -o '#[a-zA-Z_][a-zA-Z0-9_.]*' manifest.xml | sort -u > /tmp/used.txt
grep -oh 'name="[a-zA-Z_][a-zA-Z0-9_.]*"' manifest.xml var_config.xml \
  | sed 's/.*name="//; s/"//' | sed 's/^/#/' | sort -u > /tmp/decl.txt
echo "--- 仅被引用未声明（系统变量可忽略）---"
comm -23 /tmp/used.txt /tmp/decl.txt
```

### 9.5 黑屏排查速查

| 现象 | 判据 | 结论 |
|------|------|------|
| 亮屏也全黑 | 截图 <10KB | 真黑屏（非息屏） |
| —— | `maml_web_temp` 无**新** HTML（时间戳早于安装） | **MAML 解析失败** |
| —— | XML 良构、打包、安装都成功 | 语法（变量）问题，非流程问题 |

**二分定位**：把新增 MAML 段整段删掉 → 重装 → 恢复则问题在该段 → 再逐块加回。

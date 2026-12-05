# 背屏 Web 主题 · AI 创作规范（总纲 · 必须遵守）

> 作者：唯梦倾城 | 创建：2026-09-11 | 地位：**最高优先级**。AI 每次创建/修改背屏 Web 主题前先读本文件。
> 用途：让 AI 用"几句指令"就能按统一标准创建 → 避让 → 体检 → 打包 → 安装一条龙。
> 关联：13 号=完整示例代码；12 号=WebView 能力清单；06 号=description/var_config 规范。

---

## 一、目标文件格式（与「星舰矩阵时钟」完全一致）

> 🔴 **2026-09-16 更新：打包统一 `.zip` 后缀**（用户确认，后续所有打包都用 .zip）

背屏 Web 主题 = **HTML 加载型**，固定 4 文件、根级 zip：

```
主题名_vX.Y.zip
├── manifest.xml      ← MAML 布局 + WebView(uri=web/index.html) + AOD 暂停（无手势）
├── var_config.xml    ← 仅控制项 + 作者信息行；根标签只写 <WidgetConfig version="1">
├── description.xml   ← 主题信息唯一载体：title/author/designer/description（<theme> 根）
└── web/index.html    ← 全部 HTML/CSS/JS 内联单文件（Canvas 全自绘，零外部资源）
```

**成品命名规范（硬性）**：`主题名_vX.Y.zip`——**所有背屏主题成品统一 .zip 后缀**（含纯 MAML 型、WebView 型、AOD 型），如 `美好将至_艺术光语_v3.4.zip`
- ✅ `主题名_vX.Y.zip`
- ❌ `主题名_vX.Y.zip.zip`（重复后缀）
- ❌ `主题名_vX.Y.mrc.mrc`（旧 .mrc 时代的重复后缀）
- 打包时 outputName 直接写完整 `xxx.zip`，不要再让工具自动补 `.mrc`/`.zip`

任何"加载 HTML 的背屏主题"都按这个模板起步，在此之上加内容。

## 二、机型与布局避让（两款机型通用 ★ 每主题必做）

| 项目 | 数值/规则 |
|------|-----------|
| Pro Max 背屏 | 物理 976×596 横向；WebView CSS 视口 **348×212**；dpr 2.8125 |
| Pro 背屏 | 分辨率未实测，**用 W/H 比例 + 运行时 resize 自适应**（不写死 px） |
| 背景 | **地图铺满全屏**（canvas 全屏绘制） |
| 摄像头 | 左侧 277px 物理≈29vw：**所有可读内容 SAFE=0.30W 之后** |
| 圆角 | 四角 **35dp**（≈35CSSpx）：贴顶/贴边元素右左内收 ≥38px、右下装饰 ≥41px |
| **嵌套圆角（2026-09-21 iPod 实测）** | 机身圆角≈**85px**（实测视觉最佳）→ LCD屏圆角≈**72px**（机身内嵌屏：比机身小10-15px）；glass高光同步72px；屏距机身四周留白**4%**（上下左右一致）；LCD 边加 `0 0 0 1.5px rgba(60,65,80,.35)` 深色描边过渡，避免黑屏直角+白机身生硬感 |
| 不出屏 | 大元素宽度按可用宽反推字号 + 绘制时双端夹紧（x≥SAFE+2、右端≤W-8） |
| 不重叠 | 元素按 W/H 比例布局并互留间距；**控件/按钮不得重叠显示** |
| 不明之处 | **弹出选择题问用户**（机型/配色/功能取舍），确认后再写 |

## 三、默认约定（创建时自动应用）

1. **作者**：`description.xml` 的 `author/designer/authors/designers` 一律填 **唯梦倾城**
2. **作者展示**：`var_config.xml` 第一行放作者信息条。**主方案：Text 只读**（displayTitle=作者名+版本号 / item=Q群，无开关最干净，v1.8 跑通）：
   ```xml
   <Text name="author_info" displayTitle="✦ 唯梦倾城 · 3.4 ✦" editable="false" maxLength="30" minLength="0">
     <Language displayTitle="✦ 唯夢傾城 · 3.4 ✦" locale="zh_TW"/>
     <Language displayTitle="✦ 唯夢傾城 · 3.4 ✦" locale="zh_HK"/>
     <Language displayTitle="✦ Mengqingcheng · v3.4 ✦" locale="en_US"/>
     <item>Q群 2159063054</item>
   </Text>
   ```
   → 用户打开主题设置第一行即见作者+**版本号**+Q群。**版本号必须 = `description.xml` 的 `<version>`**，每次更新主题时同步改（主题设置里可直接看出当前装的版本，方便用户反馈定位）；备用：OnOff 信息行（`displayTitle="✦ 唯梦倾城 · 3.4 · Q群 2159063054 ✦" default="1"`）；常量：作者 `唯梦倾城`、Q群 `2159063054`
3. **手势默认不加**：manifest **不含**手势注入层（仅用户明确要求时才加；MiRoot 有导入自动注入手势功能，勿重复内置）
4. **主题信息**只在 description.xml；var_config 不写 name/author/des
5. **HTML 减少资源占用**（防手机卡顿）：
   - 双层画布：bg 半 dpr（柔光+省电）、fg 全 dpr（文字锐利）
   - 预渲染：数字/图形精灵位图离线绘制（物理分辨率 ×DPR），每帧 drawImage 而非 re-draw
   - drawImage 必须 **9 参数**（否则位图被 DPR 二次放大，尺寸爆炸）
   - 动画套数少而精；重效果（数字雨/网格/雷达）用 EMA 帧耗时自动降级（>46ms → eco 关）
   - AOD 停 rAF 只跑定时器；禁在线资源（字体/图片/fetch 全部不行）

## 四、AOD 息屏方案（2026-09-11 跑通）

- manifest `enterAod/exitAod/pause/resume → RUNJS __setAod(1/0)`；`init → __setAod(0)` delay≥2000
- HTML 端：
  ```js
  function wvDrawStatic(){ var t=(performance.now()/1000)%1000; drawBG(t); drawFG(t); }
  function scheduleAodTick(){ if(!aod)return; var d=new Date();
    var ms=(60-d.getSeconds())*1000-d.getMilliseconds()+50;
    aodTimer=setTimeout(function(){ if(aod){ wvDrawStatic(); scheduleAodTick(); } }, ms); }
  function setAod(m){ var v=(Number(m)===1||m===true||m==='1'); if(v===aod)return; aod=v;
    if(aod){ clearTimeout(aodTimer); wvDrawStatic(); scheduleAodTick(); stopLoop(); }
    else { clearTimeout(aodTimer); startLoop(); } }
  window.__setAod=setAod;   /* 接口名固定 */
  ```
- **AOD 隐藏秒**（gap/ws 归零 + 秒绘制包 `if(!aod)`），只留 HH:MM 居中
- 时间每分钟刷新一帧，不冻结；退出清定时器恢复 rAF；resize 时 aod 态补静态帧
- visibilitychange 兜底：hidden 停 rAF、visible 恢复（aod 时跳过）

## 四.5、成品发布规范（2026-09-21 新增 ★ 必读）

### 成品区目录
- **成品统一放** `/sdcard/MiRoot/themes/`（成品仓 / 发布区），**所有成品统一 .zip 后缀**
- 源码在 `主题实验区/`，成品打包后 copy/move 到 themes/
- 命名：`主题名_vX.Y.zip`（如 `iPodClassic_v1.2.zip`）

### 版本号三处一致性（★ 发布前必查）

| 位置 | 说明 |
|------|------|
| `description.xml` → `<version>` | 主题设置里显示的主版本号 |
| `var_config.xml` → author_info 标题 | `✦ 唯梦倾城 · X.Y ✦`（zh_CN/zh_TW/zh_HK/en_US 四语言同步） |
| 成品文件名 | `主题名_vX.Y.zip` |

> ⚠️ 老主题 description 常写 1.0 未更新（如工具盒/星舰），发布前改为实际版本号；var_config 作者行旧版无版本号也需补上。
> ⚠️ 版本号不一致 → 用户主题设置无法定位实际版本，反馈难排查。

## 五、一条龙流程（每次创建/修改都走这套）

> 🔴 **2026-09-16 更新：打包统一 `.zip` 后缀 + Hook 优先安装**（用户确认）

```
① 听需求 → 缺信息弹 ask_user（机型/效果/配色/功能取舍）→ 确认
② 在 主题实验区/主题名/ 写 4 文件（套用 13 号模板 + 本规范默认约定）
③ HTML 语法体检：抽 <script> → QuickJS `new Function` 检查（防黑屏）
④ 打包统一 **.zip** 后缀（**所有背屏主题成品都用 .zip**；miroot_theme_pack format=zip），**严禁 .zip.zip / .mrc.mrc 重复后缀**：
   - outputName 只写 `主题名_vX.Y.zip`（不要写 `xxx.zip.zip`、`xxx.mrc.mrc`）
   - 打包前检查源码目录无 *.bak / *.tmp 等杂项；打完 look 一下产物名确认单后缀
⑤ miroot_theme_probe 确认 rear_widget；miroot_maml_validate 校验（WebViewCommand 报未知标签=正常扩展，忽略）
⑥ miroot_theme_test_install **优先 Hook 直接安装**：directApply=true（仅 root+模块生效，失败自动回退替换流程）；
   替换流程参数：directory=AI壁纸目录, filePath=zip, keepBackup=true, jumpToSettings=true
⑦ 用户在系统背屏列表手动应用（Hook 失败时）→ 翻转验证 → 按反馈迭代（改完回到 ③）
⚠️ 改了 HTML 文件一律 ③④⑤⑥ 全走；不要 shell 拼接改代码（曾坏档丢函数）
```

## 六、踩坑速查（10 秒扫一眼）

| 坑 | 对策 |
|----|------|
| drawImage 5 参 | 精灵在 ×DPR 画布上会二次放大 → 一律 9 参并给 CSS 目标宽 cv.w/DPR |
| CSS 渐变文字 | background-clip:text 在背屏 WebView 全透明 → 文字用 canvas 绘制 |
| flex 撑高 | 背屏 WebView 高度塌陷 → 流式 block 布局 |
| 在线资源 | WebView 禁外网 → 全部内联/本地 |
| toybox grep | 不支持 `\|` 交替 → 用固定串分次 grep |
| zip 压缩 | 打包器可能注入元数据 → 纯 zip |
| **后缀统一** | **所有背屏主题成品统一 .zip**；严禁 .zip.zip / .mrc.mrc → outputName 写完整 `xxx.zip` |
| **安装方式** | **优先 Hook（directApply=true）**，失败才走替换（jumpToSettings=true 手动应用） |
| 手势 | 默认不加；MiRoot 有自动注入，重复内置反而乱 |

---

## 七、居中式微调与"右侧居中"术语（2026-09-18 用户确认 ★ 必读）

> 用户说 **"右侧居中" = "避开左侧摄像头（SAFE 避让区）后，右侧剩余区域内居中"**，不是屏幕右半区居中。
> **水平居中 / 垂直居中 / 整体居中，都是指右侧剩余区域内的居中**，不是全屏居中。

```js
/* 右侧剩余区域水平居中：左界=避让区，右界=右缘 */
var availL=SAFE+2, availR=W-8, availW2=availR-availL;
var tx=availL+availW2/2;

/* 整体块垂直居中：固定线高模型（禁止用 measureText 纵向度量，见 07 坑10） */
var OFFSET=0;
var timeLH=tf*1.0, dateLH=df*1.0;
var gap=Math.max(2,Math.round(FS*0.12));  /* 行距≈3px */
var blockH=timeLH+gap+dateLH;
var blockTop=(H-blockH)/2+OFFSET;         /* 整体块垂直居中 */
var ty=timeTop+tf*0.78, dy=dateTop+df*0.80;
```

- ✋ **禁止画蛇添足**加 `Math.max(SAFE+2, W*0.5)` 这种"右半区"限制——加了内容会偏右，曾返工
- 微调用 `OFFSET` 常量一处即可；改完问用户实际效果
- 案例：`美好将至_艺术光语_v3.3_字体26_AOD右居中.zip`（AOD 整体块右侧居中的成品参考）

---

## 八、★ var_config 开关禁忌（2026-10-09 用户确认 · 最高优先级）

> 🔴 **控制项不能当默认状态用**：首次加载（Hook 直装）读不到设置值，
> 必须用户手动重新应用一次主题才生效。所以：
>
> - **默认值一律写死在 HTML/XML 里**
> - **开关只做「隐藏/覆盖」，不做「初始状态」**
> - **读不到 ≠ 关闭**（关键！读不到必须保持默认）

### 正确写法

```js
/* ✅ 默认全开（硬编码），开关只在真读到值时覆盖 */
var CFG = { show_music:1, show_lunar:1, fx_rain:1, aod_min:1 };
function loadCfg(){
  for (var k in CFG){
    var v = gn([k], -1);                    /* -1 = 读不到 */
    if (v >= 0) CFG[k] = (v === 1) ? 1 : 0; /* 仅真值覆盖 */
  }
}
```

### 错误写法（曾致矩阵雨整个消失）

```js
/* ❌ 用设置项当默认状态 → 首次加载读到 0 → 功能被误关 */
var showX = gn(['show_x'], 0);
```

### 用途取舍表

| 用途 | 可否 | 原因 |
|------|:--:|------|
| 隐藏开关（开了才隐藏） | ✅ | 读不到=不隐藏，符合预期 |
| 省电开关（关了才省电） | ✅ | 读不到=不省电，但功能正常 |
| **默认开启的功能** | ❌ | 读不到=关闭 → 功能消失 |
| **决定主视觉/配色** | ❌ | 读不到=主题看起来坏了 |

### 这条规则为什么重要（血的教训）

赛博矩阵全息时钟 v2.0~v3.4：`fx_rain` 默认值写在 var_config，
Hook 直装后 HTML 读到 0 → **矩阵雨背景整个消失**。
后续多轮排查误判为"渲染 bug"，实际就是"读不到被当成关闭"。


### 八.2 ★ 首选解法：反向开关（2026-10-09 用户确认）

**显隐类开关一律「开启 = 隐藏」，`default="0"`** —— 结构性安全，优于代码兜底。

```xml
<OnOff name="hide_music" displayTitle="隐藏音乐状态区" default="0"/>
```
```js
var CFG = { hide_music:0 };
if (CFG.hide_music !== 1) showMusic();   /* 未开启隐藏 → 显示 */
```

| 设计 | 默认 | 读不到时 | 结果 |
|------|:--:|------|:--:|
| ❌ `show_x`（正向） | 1 | 读到 0 | **功能消失** |
| ✅ `hide_x`（反向） | 0 | 读到 0 | **正常显示** |

命名 `hide_xxx`、标题「隐藏 XXX」、判定 `!== 1`。数值型不适用，仍「默认值写死」。

---

## 九、★ 变量声明铁律（2026-10-10 · 黑屏根因 · 最高优先级）

> 🔴 **manifest 里的变量必须「先声明后引用」，且不可重复定义。**
> 违反任一条 → **MAML 解析中断 → 背屏黑屏**（且打包/安装全部正常，极难发现）。

### 9.1 引用 var_config 变量前必须先转发声明

```xml
<!-- ❌ 黑屏 -->
<Var name="wakeWant" expression="ifelse((eq(#mctl.music_state,1) ** (! #disable_music_wake)), 1, 0)"/>

<!-- ✅ 跑通：先声明别名，再引用 -->
<Var name="wake_dis"  type="number" expression="#disable_music_wake"/>
<Var name="wake_play" type="number" expression="#mctl.music_state"/>
<Var name="wakeWant" expression="ifelse((eq(#wake_play,1) ** (! #wake_dis)), 1, 0)"/>
```

### 9.2 同名变量不可重复定义

```xml
<!-- ❌ 黑屏：撤回/升级时旧定义没删 -->
<Var name="wakeWant" expression="...新..."/>
<Var name="wakeWant" expression="...旧..."/>
```

### 9.3 每次改完 manifest 必跑（硬性）

```bash
# ① 重复变量（输出非空 = 必须修）
grep -o '<Var name="[a-zA-Z_]*"' manifest.xml | sed 's/<Var name="//; s/"//' | sort | uniq -c | awk '$1>1'

# ② 未声明引用
grep -o '#[a-zA-Z_][a-zA-Z0-9_.]*' manifest.xml | sort -u > /tmp/u.txt
grep -oh 'name="[a-zA-Z_][a-zA-Z0-9_.]*"' manifest.xml var_config.xml | sed 's/.*name="//; s/"//' | sed 's/^/#/' | sort -u > /tmp/d.txt
comm -23 /tmp/u.txt /tmp/d.txt   # 系统变量可忽略
```

### 9.4 黑屏快速判断（一句话）

```bash
# 安装后是否生成【新的】HTML —— 这是唯一可靠判据
ls -la --time-style=+%H:%M:%S /data/system/theme_magic/maml_web_temp/*.html
#   时间戳晚于安装时间 → 正常
#   无新文件 → MAML 解析失败（语法问题）
```

详见 [07 号坑 14](references/实战技巧/07-踩坑记录.md) / [11 号 §九](references/配置规范/11-var-config-配置项完整示例.md)。

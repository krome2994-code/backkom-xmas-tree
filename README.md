# 贝肯熊 3D 螺旋圣诞树

一个单页 Three.js 场景：中心发光灯柱 + 螺旋灯带 + 树顶星星，42 只贝肯熊沿螺旋线排布，可切换三档数量、开关自动旋转。直接用 GitHub Pages 托管即可。

![预览](preview.png)

## 在线演示

已发布版本：<https://4mnztvf8a4n7x.doubao.link/app/app_17kekmh4naz>

## 目录结构

```
.
├── index.html            # 页面入口
├── Player_1.fbx          # 贝肯熊模型（含骨骼与动画）
├── Backom_BODY_d_j.png   # 模型贴图
├── preview.png           # 预览图
├── 启动预览.command       # macOS 本地起服务
├── 启动预览.bat           # Windows 本地起服务
└── .nojekyll             # 让 Pages 跳过 Jekyll 处理
```

## 本地运行

页面用 `fetch` 读取本地 FBX，**不能双击 `index.html`**（`file://` 协议会被浏览器跨域策略拦掉，模型加载失败只剩灯柱）。必须通过 HTTP 访问：

```bash
python3 -m http.server 8000
# 浏览器打开 http://localhost:8000
```

Windows 双击 `启动预览.bat`，macOS 双击 `启动预览.command`（首次可能需要在「右键 → 打开」放行）。

## 部署到 GitHub Pages

1. 新建仓库（例如 `backkom-xmas-tree`），把本目录所有文件推到 `main` 分支。
2. 仓库 **Settings → Pages → Source** 选 `Deploy from a branch`，分支 `main`，目录 `/ (root)`，保存。
3. 等 1～2 分钟，访问 `https://<你的用户名>.github.io/<仓库名>/`。

Pages 本身就是 HTTP 服务，`index.html` 会正常加载同目录的 fbx 与贴图，不需要额外配置。

## 说明

- 依赖 `three@0.169.0`（经 jsDelivr 加载：`OrbitControls` / `FBXLoader` / `SkeletonUtils`），**运行需要联网**。
- 交互：单指滑动旋转、双指捏合缩放；右上角可开关自动旋转、切换小熊数量（24 / 42 / 64）、开关圣诞音乐。
- 场景带持续飘雪（1100 个粒子）；音乐为 Web Audio 合成的《Jingle Bells》，点击 🔔 后开始循环，浏览器禁止无手势自动播放，所以默认静音。
- 模型加载后统一缩放到 1 单位高、底部贴地；若 FBX 自带动作片段会自动播放第一段。
- 模型与角色形象来自 *Backkom Gold Run*，贝肯熊（Backkom / Bernard Bear）为第三方版权角色，公开仓库仅供个人练习演示，商用或二次分发请自行确认授权。

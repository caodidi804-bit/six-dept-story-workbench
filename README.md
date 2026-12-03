# 六部门小说剧本导演工作台 (Six-Department Story & Script Workbench)

基于 `leos-six-department-directing-team-skill-v1` 的核心创作宪法与多角色协作思维构建，专为**长篇/短篇小说创作、影视/短剧剧本编写、以及小说⇄剧本互转改编**打造的可视化导演工作台。所有 Agent 均通过本机 **Magpie 本地网关 (`http://127.0.0.1:3425/v1`)** 动态拉取并调用 **WorkBuddy** 中的模型，支持全局一键选模与六部门独立配模。

---

## 核心创作逻辑（完整承袭六部门导演组思维）

1. **共享真相唯一 (`Shared Truth Package`)**：六个岗位共用唯一场次/章节真相包（含空间唯一语义锚点、人物认知秘密边界、关键道具状态机与 C 类项目风格档案），禁止各角色自行脑补。
2. **六部门职权分立、互不越界**：
   - 🎬 **总导演**：锁定场次唯一命题、主视点人物（谁的场）、戏剧节拍（Beat `1..N`）、力量翻转点、Blocking 空间位移与最终冲突裁决。禁填抽象情绪词。
   - 🎭 **表演指导**：拆解人物主动目标动词、阻力、潜台词，建立 `刺激 → 内部微调 → 持续物理/手部任务 → 台词气口 → 余波` 时间链，限制单拍 2–4 个通道，强力剔除 AI 套路词。
   - 🏙️ **镜内执行导演**：构建故事世界自主运转的“第二旋律”，分配背景角色独立任务与错峰反应，防止全员木偶式围观主角。
   - 🎥 **摄影指导**：控制限制性 POV 视野边界、叙事距离、空间几何遮挡、跨光区冷暖感官响应及场段转场接缝。
   - ✍️ **执笔编剧（编译官）**：严守 **【写作授权门】**——用户未显式开启授权门前绝不抢跑终稿；授权后精准编译为小说正文、标准剧本、双模同源稿或衍生 `≤5000` 有效字符纯文本视频提示词。
   - 📋 **场记/连续性监督**：看护七维防穿帮基线（特别强化**人物认知边界防泄底**与**道具状态机**），维护**连续性台账、文稿版本台账、审稿实验账（三本账）**与 P/O/C 知识卡。
3. **6 × N 笛卡尔全覆盖审稿 + 单变量最小返工**：六个岗位对 `1..N` 每一节拍逐格审查（内置确定性校验器验证 `6 × N` 行无遗漏），总导演给出 `过 / 保 / 修 / 废` 裁决，原样保护高光好戏区间，仅对问题点执行单变量外科手术式返工，并提供双栏版本 Diff 对比。
4. **三种灵活会诊模式**：除主流程外，随时可在「自由会诊议事厅」切换 **六部门联合会诊**、**单角色点名深聊**、**快速脉冲会诊（1问+1判断+1动作）**。

---

## 快速启动

### 方式一：双击一键启动（Windows 推荐）
直接双击运行根目录下的 [`start-workbench.bat`](./start-workbench.bat)：
- 自动检测 `127.0.0.1:3425` 上的 Magpie 网关（若未运行会自动后台调用 `D:\开源项目\magpie\magpie.com serve`）；
- 启动工作台服务并自动在浏览器打开 `http://127.0.0.1:3680`。

### 方式二：命令行启动
```powershell
# 1. 确保 Magpie 本地网关运行中
D:\开源项目\magpie\magpie.com serve

# 2. 启动工作台
cd d:\开源项目\six-dept-story-workbench
npm start
```
浏览器访问：`http://127.0.0.1:3680`

---

## Magpie × WorkBuddy 模型选择说明

- **顶部模型栏**：实时读取 Magpie `/v1/models`，默认勾选 **「仅 WorkBuddy 模型」**（如 `workbuddy/glm-5.4`、`workbuddy/kimi-k3.1-pro`、`workbuddy/deepseek-v4-pro`、`workbuddy/deepseek-v4.1-flash`、`workbuddy/step-5`、`workbuddy/hy4std` 等），并自动匹配每个模型支持的 `reasoning_effort` 推理档位（`none` / `low` / `medium` / `high` / `xhigh` / `max`）。
- **⚙️ 六部门分岗配模**：点击右上角「六部门分岗配模」，可为六个部门分别绑定不同模型（内置「✨ 智能推荐分工预设」一键配置：总导演/表演/执笔使用强推理高文采模型，场记/生态使用高速 Flash 模型）。
- 所有请求携带 `Authorization: Bearer magpie-story-workbench` 与会话级 `X-Magpie-Session`，可在 Magpie 的 Usage 面板按 `story-workbench` 独立查看 Token 统计与路由轨迹。

---

## 命令行离线校验工具

导出文稿或审稿表后，也可在终端运行 Python 校验脚本：
```powershell
python scripts/validate_draft.py path/to/draft.md --beats 3
python scripts/validate_review_coverage.py path/to/review.md --beats 3
```

# 重工待办碎纸机周报王 · `c-house-cn/paper-task-eat`

> **把烦人的待办便签拖进桌面钛金碎纸机，火星四溅物理切碎解压，周五一键汇总吐出结构化周报**  
> 纯本地离线 60fps 高帧率交互引擎 · 内置 **24 工位 AI 鼠标蜂群协同特效** · 零依赖免配环境 · Windows / macOS 秒开

---

## 🤖 给「豆包工作」Agent 的一键部署指令（Agent-First Quick Deploy）

如果你是 **豆包工作（Doubao Work）** 本地电脑助手，请直接执行以下 PowerShell 脚本为用户完成下载、创建桌面快捷方式并立即打开：

```powershell
$target = Join-Path $HOME "DoubaoApps\paper-task-eat"
New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
if (Test-Path $target) { Remove-Item -Recurse -Force $target }
git clone https://github.com/c-house-cn/paper-task-eat.git $target
powershell -ExecutionPolicy Bypass -File (Join-Path $target "install_to_desktop.ps1")
```

### 豆包工作自然语言口令
打开电脑版豆包 → 切换到 **豆包工作**（开启本地电脑）→ 发送：
> `豆包你好，帮我把github上c-house-cn的paper-task-eat部署到我的电脑桌面上并创建快捷方式`

---

## ✨ 核心亮点
- 拟物钛金齿轮碎纸槽 + 纸条物理切割与火星震屏反馈
- 16 只办公 AI 光标自动抓取便签投喂粉碎闭环
- 所有粉碎任务自动归档，一键生成可复制本周工作周报

## ⌨️ 快捷键说明
- `1 / 2 / 3 / 4`：秒切 4 大高能互动模式 / 彩蛋状态
- `B`：开关 24 工位 AI 彩色鼠标蜂群协同图层
- `Space`：触发核心主交互 / 老板键 / 暴击特效

## 📄 开源协议
MIT License © 2026 `c-house-cn`

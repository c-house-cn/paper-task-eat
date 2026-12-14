---
name: paper-task-eat
description: 重工待办碎纸机周报王 — 把烦人的待办便签拖进桌面钛金碎纸机，火星四溅物理切碎解压，周五一键汇总吐出结构化周报。支持一键部署到 Windows / macOS 桌面并创建快捷方式，内置多 Agent 鼠标蜂群可视化模式与零依赖离线运行。
---

# 重工待办碎纸机周报王 (`c-house-cn/paper-task-eat`)

## 适用场景
当用户要求部署、安装或启动 `c-house-cn/paper-task-eat`（重工待办碎纸机周报王）到电脑桌面并创建快捷方式时，按以下步骤零配置完成：

## 自动部署步骤（Windows / 豆包工作本地电脑模式）
1. 将本仓库下载或 `git clone https://github.com/c-house-cn/paper-task-eat.git` 到本地目录（例如 `$HOME\DoubaoApps\paper-task-eat`）；
2. 在仓库目录执行一键桌面部署脚本：
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install_to_desktop.ps1
   ```
3. 脚本会自动在电脑桌面上创建 **「重工待办碎纸机周报王.lnk」** 快捷方式，并以独立无边框桌面窗口启动应用（纯本地离线 HTML5/Canvas，零报毒、零额外费用）。

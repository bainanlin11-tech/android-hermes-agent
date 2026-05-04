# 📱 Hermes Agent on Android — MiMo v2.5 手机端全自主AI智能体

<p align="center">
  <img src="docs/evidence-combined.png" alt="Hermes Agent Running on Redmi K80 Pro" width="400"/>
</p>

## 🎯 项目简介

将 **Hermes Agent**（开源AI Agent框架）直接部署在 Android 手机上，通过 **OpenClaw Gateway** 实现本地运行，使AI具备完整的手机操控能力。

**核心亮点：**
- 🤖 **MiMo v2.5** 作为主推理模型（小米大模型）
- 📱 **Android 16 + ARM64** 完整适配
- 🔧 17+ 原生工具（浏览器/终端/文件/Web/记忆/技能等）
- 🎙️ 语音合成（edge-tts）
- 📲 手机即Agent — 不依赖云端服务

## 🏗️ 架构

```
┌─────────────────────────────────────────────┐
│              Android Phone                  │
│  ┌────────────────────────────────────────┐ │
│  │         Termux Environment             │ │
│  │  ┌──────────┐    ┌──────────────────┐  │ │
│  │  │ Hermes   │───▶│ OpenClaw Gateway │  │ │
│  │  │ Agent    │    │  (port 18789)    │  │ │
│  │  └──────────┘    └──────────────────┘  │ │
│  │       │                  │              │ │
│  │       ▼                  ▼              │ │
│  │  ┌─────────┐    ┌────────────────┐     │ │
│  │  │ Tools   │    │  LLM Providers │     │ │
│  │  │(17+)    │    │  • MiMo v2.5   │     │ │
│  │  └─────────┘    │  • DeepSeek    │     │ │
│  │                 └────────────────┘     │ │
│  └────────────────────────────────────────┘ │
└─────────────────────────────────────────────┘
         │ USB Debugging (ADB)
         ▼
┌─────────────────────┐
│   WSL (Ubuntu)      │
│   Hermes Agent      │
│   (Remote Control)  │
└─────────────────────┘
```

## 📦 快速开始

### 前置条件
- Android 9+ 手机（推荐 Redmi/小米）
- Windows PC（用于USB调试）
- [Termux](https://f-droid.org/packages/com.termux/) (F-Droid版)

### 1️⃣ 安装 Termux

从 F-Droid 下载安装 Termux：
```bash
# F-Droid版（推荐）
https://f-droid.org/packages/com.termux/
```

### 2️⃣ 手机端安装依赖

```bash
# 打开 Termux，执行以下命令
pkg update && pkg upgrade -y
pkg install -y git python nodejs npm rust binutils
pkg install -y libxml2 libxslt libjpeg-turbo libffi
```

### 3️⃣ 克隆项目

```bash
cd ~
git clone https://github.com/0xNyk/android-hermes-agent.git
cd android-hermes-agent
chmod +x scripts/*.sh
```

### 4️⃣ 一键安装

```bash
# 方式1：完整安装（推荐）
./scripts/install-hermes.sh

# 方式2：OpenClaw迁移
./scripts/migrate-from-openclaw.sh
```

### 5️⃣ 配置模型

```bash
# 配置 MiMo v2.5（小米模型，推荐）
./scripts/configure-mimo.sh

# 或配置 DeepSeek
./scripts/configure-deepseek.sh
```

### 6️⃣ 启动

```bash
hermes chat
```

🎉 完成！你现在可以跟AI对话了。

## 📱 ADB 远程控制

### USB连接设置

1. **Windows安装 usbipd**
```powershell
winget install usbipd
```

2. **手机开启USB调试**
   - 设置 → 关于手机 → 连续点击"版本号"7次
   - 设置 → 开发者选项 → 打开"USB调试"

3. **转发USB到WSL**
```powershell
# PowerShell管理员模式
usbipd list
usbipd bind --busid <BUSID>
usbipd attach --wsl --busid <BUSID>
```

4. **WSL连接**
```bash
# 安装ADB
sudo apt install android-tools-adb

# 连接
adb kill-server
sudo adb start-server
adb devices
```

### ADB 常用命令

```bash
# 截图
adb exec-out screencap -p > screenshot.png

# 录屏
adb shell screenrecord /sdcard/demo.mp4

# 安装APK
adb install app.apk

# 打开应用
adb shell am start -n com.package/.MainActivity
```

## 🔧 配置详情

### MiMo v2.5 配置

```yaml
# ~/.hermes/config.yaml
model:
  provider: custom
  base_url: https://token-plan-cn.xiaomimimo.com/v1
  api_key: <YOUR_MIMO_API_KEY>
  default: mimo-v2.5
```

### DeepSeek 配置

```yaml
# ~/.hermes/config.yaml
providers:
  deepseek:
    api_key: <YOUR_DEEPSEEK_API_KEY>
    base_url: https://api.deepseek.com
    models:
      deepseek-chat: deepseek-chat
      deepseek-reasoner: deepseek-reasoner
      default: deepseek-chat
```

### Gateway 配置（局域网访问）

```yaml
# ~/.hermes/config.yaml
gateway:
  bind: lan
  port: 18789
```

## 🛠️ 工具列表

| 工具 | 功能 |
|------|------|
| `browser` | 网页浏览、截图 |
| `terminal` | Shell命令执行 |
| `file` | 文件读写操作 |
| `web` | 网页搜索、抓取 |
| `memory` | 长期记忆存储 |
| `skills` | 技能管理 |
| `image_gen` | 图片生成 |
| `spotify` | 音乐播放控制 |
| `phone_control` | 手机操控 |
| `tts` | 语音合成 |
| `vision` | 图像分析 |
| `delegate_task` | 子任务委派 |

## 🐛 常见问题

### Rust编译失败
```bash
# 设置TMPDIR解决
mkdir -p ~/.tmp
echo 'export TMPDIR="$HOME/.tmp"' >> ~/.bashrc
source ~/.bashrc
```

### Termux权限问题
```bash
# 授予存储权限
termux-setup-storage
```

### ADB设备未授权
```bash
# 重启ADB
adb kill-server
adb start-server
```

### Gateway无法访问
```bash
# 检查端口
netstat -tlnp | grep 18789

# 重启Gateway
hermes gateway restart
```

## 📊 性能数据

| 指标 | 数值 |
|------|------|
| 首次启动时间 | ~15秒 |
| 单次推理延迟 | 2-5秒 |
| 内存占用 | ~200MB |
| 模型大小 | MiMo v2.5 (云端) |
| 支持设备 | Android 9+ / ARM64 |

## 🔗 相关项目

- [Hermes Agent](https://github.com/NousResearch/hermes-agent) — 官方仓库
- [OpenClaw](https://github.com/0xNyk/openclaw-android) — Android部署
- [awesome-hermes-agent](https://github.com/0xNyk/awesome-hermes-agent) — 资源合集

## 📄 License

MIT License

## 🤝 Contributing

欢迎提交PR和Issue！

## 📧 Contact

GitHub: [@0xNyk](https://github.com/0xNyk)

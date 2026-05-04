# 📱 Hermes Agent on Android — MiMo v2.5 手机端全自主AI智能体

将 Hermes Agent 直接部署在 Android 手机上，通过 OpenClaw Gateway 实现本地运行，使AI具备完整的手机操控能力。

## ✨ 特性

- 🤖 **MiMo v2.5** 作为主推理模型（小米大模型）
- 📱 **Android 16 + ARM64** 完整适配
- 🔧 17+ 原生工具（浏览器/终端/文件/Web/记忆/技能等）
- 🎙️ 语音合成（edge-tts）
- 📲 手机即Agent — 不依赖云端服务

## 📦 快速开始

### 安装 Termux
从 F-Droid 下载：https://f-droid.org/packages/com.termux/

### 一键安装
```bash
git clone https://github.com/0xNyk/android-hermes-agent.git
cd android-hermes-agent
chmod +x scripts/*.sh
./scripts/install-hermes.sh
```

### 配置模型
```bash
# MiMo v2.5
./scripts/configure-mimo.sh

# 或 DeepSeek
./scripts/configure-deepseek.sh
```

### 启动
```bash
hermes chat
```

## 📱 截图

<p align="center">
  <img src="docs/evidence-combined.png" alt="Hermes Agent on Android" width="400"/>
</p>

## 🔧 配置

### MiMo v2.5
```yaml
model:
  provider: custom
  base_url: https://token-plan-cn.xiaomimimo.com/v1
  api_key: <YOUR_MIMO_API_KEY>
  default: mimo-v2.5
```

### DeepSeek
```yaml
providers:
  deepseek:
    api_key: <YOUR_DEEPSEEK_API_KEY>
    base_url: https://api.deepseek.com
```

## 🛠️ 工具

| 工具 | 功能 |
|------|------|
| `browser` | 网页浏览、截图 |
| `terminal` | Shell命令执行 |
| `file` | 文件读写操作 |
| `web` | 网页搜索、抓取 |
| `memory` | 长期记忆存储 |
| `skills` | 技能管理 |
| `image_gen` | 图片生成 |
| `phone_control` | 手机操控 |

## 📊 性能

| 指标 | 数值 |
|------|------|
| 首次启动时间 | ~15秒 |
| 单次推理延迟 | 2-5秒 |
| 内存占用 | ~200MB |
| 支持设备 | Android 9+ / ARM64 |

## 🔗 相关项目

- [Hermes Agent](https://github.com/NousResearch/hermes-agent) — 官方仓库
- [awesome-hermes-agent](https://github.com/0xNyk/awesome-hermes-agent) — 资源合集

## 📄 License

MIT License

## 🤝 Contributing

欢迎提交PR和Issue！详见 [CONTRIBUTING.md](CONTRIBUTING.md)

## 📧 Contact

GitHub: [@0xNyk](https://github.com/0xNyk)

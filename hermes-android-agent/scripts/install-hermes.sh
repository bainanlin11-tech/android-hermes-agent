#!/data/data/com.termux/files/usr/bin/bash
# Hermes Agent Android Installer
# 一键安装脚本 - 在Termux中执行

set -e

echo "🚀 Hermes Agent Android Installer"
echo "=================================="

# 检测架构
ARCH=$(uname -m)
echo "📱 架构: $ARCH"

# 检测Android版本
ANDROID_VERSION=$(getprop ro.build.version.sdk 2>/dev/null || echo "unknown")
echo "🤖 Android SDK: $ANDROID_VERSION"

# 安装依赖
echo ""
echo "📦 安装系统依赖..."
pkg update -y
pkg install -y git python nodejs npm rust binutils
pkg install -y libxml2 libxslt libjpeg-turbo libffi

# 设置TMPDIR
echo ""
echo "📁 配置环境变量..."
mkdir -p ~/.tmp
echo 'export TMPDIR="$HOME/.tmp"' >> ~/.bashrc
export TMPDIR="$HOME/.tmp"

# 安装Python依赖
echo ""
echo "🐍 安装Python依赖..."
pip install --upgrade pip
pip install pyyaml openai anthropic rich fire
pip install "pydantic<2"

# 安装Hermes Agent
echo ""
echo "🔧 安装Hermes Agent..."
if command -v hermes-agent &> /dev/null; then
    echo "✅ Hermes Agent 已安装"
else
    echo "⬇️  从npm安装..."
    npm install -g hermes-agent@latest || {
        echo "⚠️  npm安装失败，尝试从源码安装..."
        cd ~
        git clone https://github.com/NousResearch/hermes-agent.git
        cd hermes-agent
        npm install
        npm link
    }
fi

# 验证安装
echo ""
echo "✅ 验证安装..."
hermes-agent --version || echo "⚠️  版本检查失败"

echo ""
echo "🎉 安装完成！"
echo ""
echo "下一步："
echo "1. 配置模型: ./scripts/configure-mimo.sh"
echo "2. 启动聊天: hermes chat"

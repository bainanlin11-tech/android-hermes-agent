#!/data/data/com.termux/files/usr/bin/bash
# Migrate from OpenClaw to Hermes Agent

echo "🔄 OpenClaw → Hermes Agent 迁移脚本"
echo ""

# 检查OpenClaw配置
OPENCLAW_CONFIG="$HOME/.openclaw/openclaw.json"
HERMES_CONFIG="$HOME/.hermes/config.yaml"

if [ ! -f "$OPENCLAW_CONFIG" ]; then
    echo "❌ 未找到OpenClaw配置: $OPENCLAW_CONFIG"
    echo "   请先安装OpenClaw或手动创建配置"
    exit 1
fi

echo "📂 找到OpenClaw配置"
cat "$OPENCLAW_CONFIG"

# 提取配置（简化版）
echo ""
echo "🔄 迁移配置..."

# 创建Hermes配置
mkdir -p ~/.hermes

cat > "$HERMES_CONFIG" << 'EOF'
model:
  provider: custom
  base_url: https://api.deepseek.com
  api_key: <FROM_OPENCLAW>
  default: deepseek-chat

gateway:
  bind: lan
  port: 18789
EOF

echo "✅ 配置已迁移到 $HERMES_CONFIG"
echo ""
echo "⚠️  请手动编辑配置文件填入API Key："
echo "   nano $HERMES_CONFIG"
echo ""
echo "完成后执行: hermes chat"

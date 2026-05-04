#!/data/data/com.termux/files/usr/bin/bash
# Configure MiMo v2.5 as primary model

echo "🔧 配置 MiMo v2.5..."
echo ""

# 创建配置目录
mkdir -p ~/.hermes

# 写入配置
cat > ~/.hermes/config.yaml << 'EOF'
model:
  provider: custom
  base_url: https://token-plan-cn.xiaomimimo.com/v1
  api_key: <YOUR_MIMO_API_KEY>
  default: mimo-v2.5

gateway:
  bind: lan
  port: 18789
EOF

echo "✅ 配置已写入 ~/.hermes/config.yaml"
echo ""
echo "⚠️  请编辑配置文件填入你的API Key："
echo "   nano ~/.hermes/config.yaml"
echo ""
echo "完成后执行: hermes chat"

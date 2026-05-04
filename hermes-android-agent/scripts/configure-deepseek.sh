#!/data/data/com.termux/files/usr/bin/bash
# Configure DeepSeek as model provider

echo "🔧 配置 DeepSeek..."
echo ""

# 创建配置目录
mkdir -p ~/.hermes

# 写入配置
cat > ~/.hermes/config.yaml << 'EOF'
providers:
  deepseek:
    api_key: <YOUR_DEEPSEEK_API_KEY>
    base_url: https://api.deepseek.com
    models:
      deepseek-chat: deepseek-chat
      deepseek-reasoner: deepseek-reasoner
      default: deepseek-chat

model:
  provider: deepseek
  model: deepseek-chat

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

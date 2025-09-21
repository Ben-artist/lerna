#!/bin/bash

# Verdaccio 私有仓库发布脚本

echo "🚀 发布包到 Verdaccio 私有仓库..."

# 检查 Verdaccio 是否运行
if ! curl -s http://localhost:4873 > /dev/null; then
    echo "❌ Verdaccio 未运行，请先启动: verdaccio"
    exit 1
fi

echo "✅ Verdaccio 运行正常"

# 发布所有包
echo "📦 发布所有包..."
pnpm run publish

echo "🎉 发布完成！"
echo "🌐 访问 http://localhost:4873 查看发布的包"

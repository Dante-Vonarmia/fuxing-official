#!/usr/bin/env bash

set -e

echo "🚀 开始构建..."
npm run build

echo "📦 准备部署到 Gitee Pages..."
cd dist

git init
git add -A
git commit -m 'deploy'

# 推送到 gitee pages 分支
git push -f git@gitee.com:dva89/fuxing-official.git main:gh-pages

cd -

echo "✅ 部署完成！"
echo "👉 现在去 Gitee 仓库开启 Pages 服务："
echo "   https://gitee.com/dva89/fuxing-official/pages"

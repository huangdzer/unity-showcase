#!/bin/bash
# Gitee Pages 部署脚本

echo "开始清理..."
hexo clean

echo "生成静态文件..."
hexo generate

echo "复制WebGL文件..."
# 确保Unity WebGL文件在正确位置
if [ -d "../webgl-build" ]; then
    cp -r ../webgl-build/* source/webgl/
fi

echo "部署到Gitee..."
hexo deploy

echo "打开Gitee仓库页面..."
start https://gitee.com/你的用户名/unity-portfolio-gitee/pages
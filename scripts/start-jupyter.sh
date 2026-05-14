#!/bin/bash
# 启动Jupyter Lab

echo "启动 Jupyter Lab..."
echo "访问地址: http://localhost:8888"
echo ""

cd /workspace

# 启动Jupyter Lab，允许root用户，不打开浏览器
jupyter lab \
    --ip=0.0.0.0 \
    --port=8888 \
    --no-browser \
    --allow-root \
    --NotebookApp.token='' \
    --NotebookApp.password=''

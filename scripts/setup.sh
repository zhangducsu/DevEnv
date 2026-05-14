#!/bin/bash
# 生物信息学开发环境设置脚本

echo "=========================================="
echo "  生物信息学开发环境初始化"
echo "=========================================="

# 设置时区
echo "设置时区为 Asia/Shanghai..."
ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
echo "Asia/Shanghai" > /etc/timezone

# 配置Git
if command -v git &> /dev/null; then
    echo "配置Git..."
    git config --global core.autocrlf false
    git config --global core.eol lf
fi

# 安装Perl模块（可选）
# cpanm Bio::SeqIO Bio::AlignIO

# 安装R包（可选）
# R -e "BiocManager::install(c('DESeq2', 'edgeR', 'limma'))"

echo ""
echo "=========================================="
echo "  环境初始化完成！"
echo "=========================================="
echo ""
echo "可用服务："
echo "  - Jupyter Lab: 运行 /workspace/scripts/start-jupyter.sh"
echo "  - RStudio Server: 需要额外安装"
echo ""
echo "验证安装："
echo "  python --version"
echo "  R --version"
echo "  perl --version"
echo "  rustc --version"
echo "  samtools --version"
echo ""

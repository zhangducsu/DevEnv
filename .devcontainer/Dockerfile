FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

LABEL maintainer="Bioinformatics Dev Container"

ENV DEBIAN_FRONTEND=noninteractive

# 安装系统依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    git \
    wget \
    gnupg2 \
    software-properties-common \
    libbz2-dev \
    liblzma-dev \
    zlib1g-dev \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    libncurses5-dev \
    libncursesw5-dev \
    libsqlite3-dev \
    libffi-dev \
    libreadline-dev \
    libsqlite3-dev \
    libffi-dev \
    cmake \
    pkg-config \
    htop \
    vim \
    less \
    unzip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 安装Perl
RUN apt-get update && apt-get install -y --no-install-recommends \
    perl \
    cpanminus \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 安装Go 1.25.1
RUN curl -L -o /tmp/go.tar.gz https://go.dev/dl/go1.25.1.linux-amd64.tar.gz \
    && tar -C /usr/local -xzf /tmp/go.tar.gz \
    && rm /tmp/go.tar.gz

# 安装Rust 1.92.0
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain 1.92.0 \
    && /root/.cargo/bin/rustup component add rustfmt clippy rust-src rust-analyzer

# 安装Java 21 LTS (通过Ubuntu官方仓库)
# 注：由于网络问题，Java 21暂时被注释掉。如需安装，请手动运行：
# apt-get update && apt-get install -y openjdk-21-jdk
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     openjdk-21-jdk \
#     && apt-get clean \
#     && rm -rf /var/lib/apt/lists/*

# 安装Ruby 3.4.4
RUN apt-get update && apt-get install -y --no-install-recommends \
    ruby \
    ruby-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 安装PHP 8.4 (Ubuntu 24.04最新可用版本)
RUN apt-get update && apt-get install -y --no-install-recommends \
    php \
    php-cli \
    php-common \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 安装Swift 6.2
RUN curl -L -o /tmp/swift.tar.gz https://download.swift.org/swift-6.2-release/ubuntu2404/swift-6.2-RELEASE/swift-6.2-RELEASE-ubuntu24.04.tar.gz \
    && tar -C /opt -xzf /tmp/swift.tar.gz \
    && rm /tmp/swift.tar.gz

# 安装Miniconda (Python 3.13 + R)
ENV PATH=/opt/conda/bin:$PATH
RUN curl -L -o /tmp/miniconda.sh https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh \
    && bash /tmp/miniconda.sh -b -p /opt/conda \
    && rm /tmp/miniconda.sh \
    && conda config --add channels defaults \
    && conda config --add channels bioconda \
    && conda config --add channels conda-forge \
    && conda config --set channel_priority strict \
    && conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main \
    && conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r

# 配置conda环境 (Python 3.13)
COPY environment.yml /tmp/
RUN conda env update -n base -f /tmp/environment.yml \
    && conda clean -afy

# 安装生物信息学工具
RUN apt-get update && apt-get install -y --no-install-recommends \
    samtools \
    bcftools \
    bedtools \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 安装 Node.js 24 和 OpenSpec
RUN curl -fsSL https://deb.nodesource.com/setup_24.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g @fission-ai/openspec@latest \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 配置环境变量
ENV PATH=/root/.cargo/bin:/opt/conda/bin:/usr/local/go/bin:/opt/swift-6.2-RELEASE-ubuntu24.04/usr/bin:$PATH
ENV LD_LIBRARY_PATH=/opt/conda/lib
ENV RUSTUP_HOME=/root/.rustup
ENV CARGO_HOME=/root/.cargo
ENV GOPATH=/root/go
ENV GOROOT=/usr/local/go

# 设置工作目录
WORKDIR /workspace

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD python -c "print('OK')" || exit 1

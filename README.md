# 生物信息学开发环境

基于 Docker Dev Container 的多语言生物信息学开发环境。

## 环境包含

### 语言环境
| 语言 | 版本 | 包管理器 | 状态 |
|------|------|----------|------|
| Python | 3.13 | Conda | ✅ 已安装 |
| Node.js | 24.15.0 | npm | ✅ 已安装 |
| Go | 1.25.1 | go mod | ✅ 已安装 |
| Rust | 1.92.0 | Cargo | ✅ 已安装 |
| Java | 21 (OpenJDK) | Maven/Gradle | ⚠️ 需手动安装 |
| Ruby | 3.2.3 | gem | ✅ 已安装 |
| PHP | 8.3.6 | Composer | ✅ 已安装 |
| Swift | 6.2 | Swift Package Manager | ✅ 已安装 |
| R | 4.5.3 | Bioconductor | ✅ 已安装 |
| Perl | 5.38.2 | cpanminus | ✅ 已安装 |

> **注意**: Java 21 由于网络问题在构建时被注释掉。如需安装，请进入容器后运行：
> ```bash
> apt-get update && apt-get install -y openjdk-21-jdk
> ```

### 生物信息学工具
- samtools 1.19.2
- bcftools 1.19
- bedtools 2.31.1
- BioPython, BioConductor

### 数据科学库
- numpy, pandas, matplotlib, seaborn
- scikit-learn, scipy
- polars, duckdb
- Jupyter Lab

### AI 开发工具
- **OpenSpec** 1.3.1: 规范驱动开发框架，面向 Claude Code / Cursor 等 AI 工具

### 服务端口
- **Jupyter Lab**: http://localhost:8888
- **RStudio Server**: http://localhost:8787

---

## 快速开始

### 前提条件
- Docker Desktop 已安装并运行
- VS Code（可选，推荐）

### 方式一：VS Code Dev Container（推荐）

1. 确保 Docker Desktop 正在运行
2. 在 VS Code 中打开本项目文件夹
3. VS Code 会提示 "Reopen in Container"，点击确认
4. 等待容器构建完成（首次约 30-40 分钟）

### 方式二：Docker Compose

```bash
cd .devcontainer
docker-compose up -d --build
docker exec -it bioinf-dev-container bash
```

### 方式三：Trae Solo

```bash
# 启动容器
cd f:\OneDrive\Documents\TraeSOLO\DevEnv\.devcontainer
docker-compose up -d

# 进入容器
docker exec -it bioinf-dev-container bash
```

---

## 验证环境

进入容器后运行：

```bash
# 检查各语言版本
python --version      # Python 3.13.x
node --version        # Node.js 24.x
npm --version         # npm 11.x
go version            # Go 1.25.1
rustc --version       # Rust 1.92.0
java --version        # Java 21 (需手动安装)
ruby --version        # Ruby 3.2.x
php --version         # PHP 8.3.x
swift --version       # Swift 6.2
R --version           # R 4.5.x
perl --version        # Perl 5.38.x

# 检查生物信息学工具
samtools --version
bcftools --version
bedtools --version

# 检查 OpenSpec
openspec --version

# 运行示例代码
python /workspace/src/example.py
Rscript /workspace/src/example.R
perl /workspace/src/example.pl
cd /workspace/src/rust_example && cargo run
```

---

## 数据持久化

容器内 `/workspace` 目录已挂载到本地磁盘，**在 `/workspace` 下产生的数据会自动同步到本地**，容器删除后数据不会丢失。

### 卷挂载配置

| 容器路径 | 本地路径 | 说明 |
|---------|---------|------|
| `/workspace` | `DevEnv/` | 项目文件、数据、代码（双向同步） |
| `/opt/conda` | Docker 命名卷 | Conda 环境（持久化） |
| `/root/.cargo` | Docker 命名卷 | Rust 工具链（持久化） |
| `/root/.rustup` | Docker 命名卷 | Rustup（持久化） |

### 数据分析工作流

```bash
# 原始数据放在 /workspace/data/（自动同步到本地）
# 分析结果输出到 /workspace/output/（自动同步到本地）
python /workspace/src/analysis.py --input /workspace/data/sample.fastq --output /workspace/output/results.csv
```

### ⚠️ 注意事项

| ❌ 不要这样做 | ✅ 应该这样做 |
|-------------|-------------|
| 数据放在 `/tmp`、`/root` 等未挂载目录 | 数据放在 `/workspace/` 下的子目录 |
| `docker rm` 删除容器（命名卷数据保留，但容器内未挂载数据丢失） | 使用 `docker stop` 停止容器 |

---

## 常用命令

### 启动 Jupyter Lab
```bash
/workspace/scripts/start-jupyter.sh
# 访问 http://localhost:8888
```

### 进入各语言交互环境
```bash
python    # Python
R         # R
node      # Node.js
irb       # Ruby
php -a    # PHP
swift     # Swift
```

### 运行项目
```bash
# Rust
cd /workspace/src/rust_example
cargo run

# Go
cd /workspace/your-go-project
go run main.go

# Java (安装后)
cd /workspace/your-java-project
javac Main.java && java Main
```

### 容器管理
```bash
# 查看容器状态
docker ps -a

# 进入容器
docker exec -it bioinf-dev-container bash

# 停止容器
docker stop bioinf-dev-container

# 启动容器
docker start bioinf-dev-container

# 重新构建
cd .devcontainer && docker-compose up -d --build
```

---

## 项目结构

```
DevEnv/
├── .devcontainer/          # Dev Container 配置
│   ├── Dockerfile          # 容器定义
│   ├── docker-compose.yml  # 服务编排
│   ├── devcontainer.json   # VS Code 配置
│   └── environment.yml     # Conda 环境
├── scripts/                # 实用脚本
│   ├── setup.sh           # 环境设置
│   └── start-jupyter.sh   # Jupyter 启动
├── src/                    # 源代码示例
│   ├── example.py
│   ├── example.R
│   ├── example.pl
│   └── rust_example/
├── data/                   # 数据文件
├── README.md              # 本文档
├── DEPLOYMENT-GUIDE.md    # 部署迁移指南
└── TRAE-SOLO-GUIDE.md     # Trae Solo 使用指南
```

---

## 添加新包

### Python 包
编辑 `.devcontainer/environment.yml`，添加包名后重新构建：

```bash
cd .devcontainer
docker-compose down
docker-compose up -d --build
```

### R 包
在容器中运行：
```r
install.packages("包名")
# 或 Bioconductor
BiocManager::install("包名")
```

### Node.js 包
在容器中运行：
```bash
# 全局安装
npm install -g 包名

# 项目本地安装
cd /workspace/your-project
npm install 包名
```

### Go 包
在容器中运行：
```bash
cd /workspace/your-go-project
go get 包名
```

### Rust 包
编辑 `Cargo.toml` 添加依赖，然后：
```bash
cargo build
```

### OpenSpec 使用
```bash
# 初始化新项目
openspec init

# 查看帮助
openspec --help
```

---

## 离线部署（基于本地镜像）

本项目已打包为本地镜像文件：`bioinf-dev-container-latest.tar`（约 10.4 GB）

### 从本地镜像部署

```bash
# 1. 加载本地镜像
docker load -i bioinf-dev-container-latest.tar

# 2. 验证镜像加载成功
docker images | grep bioinf-dev-container

# 3. 启动容器
docker run -d --name bioinf-dev-container \
  -v "f:\OneDrive\Documents\TraeSOLO\DevEnv:/workspace" \
  bioinf-dev-container:latest

# 4. 进入容器
docker exec -it bioinf-dev-container bash
```

### 使用 Docker Compose

```bash
cd .devcontainer

# 启动容器
docker-compose up -d

# 进入容器
docker exec -it bioinf-dev-container bash
```

### 重新打包镜像

如果修改了容器内容，需要重新打包：

```bash
# 1. 提交容器为新镜像
docker commit bioinf-dev-container bioinf-dev-container:latest

# 2. 导出为tar文件
docker save -o bioinf-dev-container-latest.tar bioinf-dev-container:latest

# 3. 压缩以节省空间（可选）
# tar -czvf bioinf-dev-container-latest.tar.gz bioinf-dev-container-latest.tar
```

---

## 安装 Java（可选）

由于网络问题，Java 21 在构建时被注释掉。如需安装：

```bash
# 进入容器
docker exec -it bioinf-dev-container bash

# 安装 OpenJDK 21
apt-get update && apt-get install -y openjdk-21-jdk

# 验证安装
java --version
```

---

## 常见问题

### Docker Desktop 未运行
确保先启动 Docker Desktop，等待托盘图标变绿。

### 容器构建失败
- 检查网络连接
- 尝试配置 Docker 镜像加速器
- 某些包可能因网络问题下载失败，可稍后手动安装

### 端口被占用
确保端口 8888 和 8787 没有被其他程序占用。

### Git 命令找不到
将 Git 添加到系统 PATH，或重启终端。

---

## 更多文档

- [部署迁移指南](DEPLOYMENT-GUIDE.md) - 环境迁移、离线部署
- [Trae Solo 使用指南](TRAE-SOLO-GUIDE.md) - 在 Trae Solo 中使用开发环境

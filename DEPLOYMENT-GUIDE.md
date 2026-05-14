# 开发环境迁移和部署指南

## 核心答案：可以！

✅ **`.devcontainer`文件夹可以复制到其他电脑**，但需要了解工作原理。

---

## 目录
- [工作原理](#工作原理)
- [完整迁移方案](#完整迁移方案)
- [快速迁移（推荐）](#快速迁移推荐)
- [离线部署方案](#离线部署方案)
- [注意事项](#注意事项)

---

## 工作原理

### 当前架构

```
您的电脑上：
├── .devcontainer/          ← 配置文件（可以复制）
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── devcontainer.json
│   └── environment.yml
├── src/                    ← 源代码
├── scripts/
└── ...

Docker运行时（构建后）：
├── 镜像层（Ubuntu + 工具）    ← 存储在Docker中，不可直接复制
└── 数据卷（Conda + Rust）    ← 存储在Docker中，不可直接复制
```

### 可复制 vs 不可复制

| 内容 | 是否可复制 | 说明 |
|------|-----------|------|
| `.devcontainer/` | ✅ 是 | 配置文件，文本格式 |
| `src/`, `scripts/`等 | ✅ 是 | 您的项目代码 |
| Docker镜像 | ❌ 否 | 需要重新构建或导出 |
| Docker数据卷 | ❌ 否 | 需要重新构建或备份 |

---

## 快速迁移（推荐）

### 方案A：复制配置 + 重新构建（最简单）

**适用场景**：新电脑有网络连接

#### 步骤1：复制项目文件

在旧电脑上，复制整个项目文件夹（包含`.devcontainer`）到新电脑：

```
# 需要复制的内容
AllEnricher/
├── .devcontainer/          ← 关键！
├── src/
├── scripts/
├── *.md
└── ...
```

#### 步骤2：在新电脑上准备

确保新电脑已安装：
- Docker Desktop
- VS Code（可选）
- Git（可选）

#### 步骤3：在新电脑上构建

```bash
cd 到项目目录/.devcontainer
docker-compose up -d --build
```

**优点**：
- ✅ 简单，只需复制文件
- ✅ 自动获取最新版本
- ✅ 网络好的话很快

**缺点**：
- ❌ 需要重新下载依赖
- ❌ 需要网络连接

---

### 方案B：导出Docker镜像（更快）

**适用场景**：网络较慢，或者想完全保留环境

#### 步骤1：在旧电脑上导出镜像

```bash
# 1. 先构建并启动容器
cd .devcontainer
docker-compose up -d

# 2. 导出镜像
docker commit bioinf-dev-container bioinf-dev:v1.0
docker save -o bioinf-dev-image.tar bioinf-dev:v1.0
```

#### 步骤2：复制文件到新电脑

需要复制：
- 项目文件夹（包含`.devcontainer`）
- `bioinf-dev-image.tar`（镜像文件）

#### 步骤3：在新电脑上导入

```bash
# 1. 导入镜像
docker load -i bioinf-dev-image.tar

# 2. 修改docker-compose.yml，使用本地镜像
# 编辑 .devcontainer/docker-compose.yml
# 将 build: ... 替换为 image: bioinf-dev:v1.0

# 3. 启动
docker-compose up -d
```

---

## 离线部署方案

如果新电脑完全没有网络：

### 步骤1：在有网的电脑上准备

```bash
# 1. 构建完整镜像
cd .devcontainer
docker-compose up -d --build

# 2. 导出镜像
docker commit bioinf-dev-container bioinf-dev:v1.0
docker save -o bioinf-dev-full.tar bioinf-dev:v1.0

# 3. 也导出基础镜像（可选，更保险）
docker save -o ubuntu-base.tar mcr.microsoft.com/devcontainers/base:ubuntu-24.04
```

### 步骤2：复制到离线电脑

需要复制：
- 项目文件夹
- `bioinf-dev-full.tar`

### 步骤3：在离线电脑上导入

```bash
# 1. 导入镜像
docker load -i bioinf-dev-full.tar

# 2. 修改配置使用本地镜像
# 见下方"离线版docker-compose.yml"
```

### 离线版docker-compose.yml

创建一个离线专用版本：

```yaml
version: '3.8'

services:
  bioinf-dev:
    image: bioinf-dev:v1.0  # 使用本地镜像，不构建
    container_name: bioinf-dev-container
    volumes:
      - ..:/workspace:cached
      - bioinf-conda:/opt/conda
      - bioinf-rust:/root/.cargo
      - bioinf-rustup:/root/.rustup
    ports:
      - "8888:8888"
      - "8787:8787"
    environment:
      - TZ=Asia/Shanghai
    networks:
      - bioinf-network
    restart: unless-stopped
    command: sleep infinity

volumes:
  bioinf-conda:
  bioinf-rust:
  bioinf-rustup:

networks:
  bioinf-network:
    driver: bridge
```

---

## 备份和恢复数据卷

如果您想保存已安装的包和数据：

### 备份数据卷

```bash
# 备份conda环境
docker run --rm -v bioinf-conda:/data -v $(pwd):/backup alpine tar czf /backup/conda-backup.tar.gz -C /data .

# 备份rust环境
docker run --rm -v bioinf-rust:/data -v $(pwd):/backup alpine tar czf /backup/rust-backup.tar.gz -C /data .
```

### 恢复数据卷

```bash
# 恢复conda
docker run --rm -v bioinf-conda:/data -v $(pwd):/backup alpine tar xzf /backup/conda-backup.tar.gz -C /data

# 恢复rust
docker run --rm -v bioinf-rust:/data -v $(pwd):/backup alpine tar xzf /backup/rust-backup.tar.gz -C /data
```

---

## Git版本控制（推荐团队协作）

如果多人协作，可以用Git管理：

```bash
# 初始化Git
git init
git add .devcontainer/ src/ scripts/ *.md
git commit -m "Initial bioinformatics dev environment"
git remote add origin <your-repo>
git push
```

在新电脑上：
```bash
git clone <your-repo>
cd AllEnricher/.devcontainer
docker-compose up -d --build
```

---

## 注意事项

### 1. 操作系统兼容性

- ✅ Windows → Windows：直接复制
- ✅ Windows → macOS：可以复制，重新构建
- ✅ Windows → Linux：可以复制，重新构建
- ⚠️ 注意：文件路径分隔符（Windows用\，Linux/macOS用/）

### 2. 硬件要求

- 建议至少16GB内存
- 建议至少8CPU核心
- 建议至少50GB可用磁盘空间

### 3. 端口冲突

确保新电脑上端口8888和8787没有被占用

### 4. 文件权限

Linux/macOS上可能需要调整文件权限：
```bash
chmod +x scripts/*.sh
```

---

## 推荐迁移流程图

```
有网络？
├─ 是 → 快速迁移方案A
│        └─ 复制项目文件夹
│        └─ 新电脑 docker-compose up -d --build
│
└─ 否 → 离线部署方案
         └─ 旧电脑导出镜像
         └─ 复制项目+镜像文件
         └─ 新电脑导入镜像
         └─ 使用离线版配置启动
```

---

## 检查清单（迁移前）

- [ ] 复制完整项目文件夹（包含`.devcontainer`）
- [ ] 确认新电脑安装了Docker Desktop
- [ ] 检查网络连接（或准备离线镜像）
- [ ] 检查磁盘空间（至少20GB可用）
- [ ] 备份重要数据
- [ ] 记录当前镜像版本（如需要）

---

## 总结

| 方案 | 难度 | 需要网络 | 速度 | 推荐度 |
|------|------|---------|------|--------|
| 方案A：复制配置+重建 | ⭐ | ✅ | 中 | ⭐⭐⭐⭐⭐ |
| 方案B：导出镜像 | ⭐⭐ | 初始需要 | 快 | ⭐⭐⭐⭐ |
| 离线部署 | ⭐⭐⭐ | ❌ | 快 | ⭐⭐⭐ |

**最简单的方式**：直接复制整个项目文件夹，在新电脑运行 `docker-compose up -d --build`

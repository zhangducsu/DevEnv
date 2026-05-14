# 在Trae Solo中使用Docker开发环境

## 方式一：先启动Docker，再在Trae Solo中开发（推荐）

### 步骤1：确保Docker Desktop运行

首先在Windows上启动Docker Desktop：
1. 在开始菜单找到"Docker Desktop"并启动
2. 等待右下角托盘图标变绿

### 步骤2：构建并启动容器

在Trae Solo中打开终端，运行：

```bash
cd c:\Users\Zhang Du\OneDrive\Documents\TraeSOLO\AllEnricher\.devcontainer
docker-compose up -d --build
```

等待5-10分钟，首次构建会需要更长时间。

### 步骤3：验证容器运行

```bash
docker ps --filter name=bioinf-dev-container
```

### 步骤4：在Trae Solo中开发

现在您可以在Trae Solo中：
- ✅ 编辑项目文件（文件会自动同步到容器）
- ✅ 使用Trae Solo的AI功能编写代码
- ✅ 在容器中运行和测试代码

### 步骤5：在容器中运行命令

使用以下命令进入容器：

```bash
docker exec -it bioinf-dev-container bash
```

进入后，您可以：

```bash
# 运行Python示例
python /workspace/src/example.py

# 运行R示例
Rscript /workspace/src/example.R

# 运行Perl示例
perl /workspace/src/example.pl

# 运行Rust示例
cd /workspace/src/rust_example
cargo run

# 启动Jupyter Lab
/workspace/scripts/start-jupyter.sh
```

---

## 方式二：在Trae Solo中直接管理容器

### 查看容器状态
```bash
docker ps -a
```

### 查看容器日志
```bash
docker logs bioinf-dev-container
```

### 停止容器
```bash
docker stop bioinf-dev-container
```

### 启动已停止的容器
```bash
docker start bioinf-dev-container
```

### 删除容器（保留数据卷）
```bash
docker rm bioinf-dev-container
```

### 完全重新构建
```bash
cd .devcontainer
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

---

## Trae Solo开发工作流示例

### 场景1：编写Python生物信息学脚本

1. **在Trae Solo中创建或编辑文件**
   - 编辑 `/workspace/src/your_script.py`

2. **在容器中运行**
   ```bash
   docker exec -it bioinf-dev-container python /workspace/src/your_script.py
   ```

### 场景2：使用Jupyter Lab进行数据分析

1. **启动Jupyter**
   ```bash
   docker exec -d bioinf-dev-container /workspace/scripts/start-jupyter.sh
   ```

2. **在浏览器打开**
   - 访问 http://localhost:8888

3. **在Trae Solo中查看和编辑**
   - Notebook文件保存在 `/workspace/`
   - 可以用Trae Solo直接编辑

### 场景3：开发Rust工具

1. **在Trae Solo中编辑Rust代码**
   - 修改 `/workspace/src/rust_example/src/main.rs`

2. **在容器中编译运行**
   ```bash
   docker exec -it bioinf-dev-container bash -c "cd /workspace/src/rust_example && cargo run"
   ```

---

## 快速命令参考

```bash
# === 常用操作 ===
# 进入容器
docker exec -it bioinf-dev-container bash

# 查看所有容器
docker ps -a

# 查看容器资源使用
docker stats bioinf-dev-container

# 复制文件到容器
docker cp local_file.txt bioinf-dev-container:/workspace/

# 从容器复制文件
docker cp bioinf-dev-container:/workspace/result.txt ./

# === Docker Compose操作 ===
cd .devcontainer
docker-compose up -d      # 启动
docker-compose stop       # 停止
docker-compose start      # 重新启动
docker-compose down       # 停止并删除
docker-compose logs -f    # 查看日志

# === 清理空间 ===
docker system prune -a    # 清理未使用的镜像（谨慎使用）
```

---

## Trae Solo中的实用提示

### 提示1：创建快捷别名

在Trae Solo终端中，您可以创建快捷命令：

```powershell
# PowerShell中添加函数（在profile中）
function bioinf-bash {
    docker exec -it bioinf-dev-container bash
}

function bioinf-python {
    param([string]$ScriptPath)
    docker exec -it bioinf-dev-container python "/workspace/$ScriptPath"
}
```

### 提示2：使用工作区任务

您可以要求Trae Solo为您创建运行任务，或者直接使用：

```
"帮我运行这个Python脚本：src/example.py"
"帮我在Docker容器中执行这个命令..."
```

### 提示3：数据持久化

- 项目文件：通过 `/workspace` 卷同步
- Conda环境：持久化卷 `bioinf-conda`
- Rust工具链：持久化卷 `bioinf-rust` 和 `bioinf-rustup`

即使删除容器，这些数据也会保留！

---

## Troubleshooting

### 问题：Docker命令找不到
- 确保Docker Desktop正在运行
- 重启Trae Solo终端

### 问题：容器无法启动
- 检查端口8888和8787是否被占用
- 查看日志：`docker logs bioinf-dev-container`

### 问题：文件修改没有同步
- 确保在正确的路径编辑文件
- 检查卷挂载是否正常

---

## 下一步

现在您可以：

1. ✅ 启动Docker Desktop
2. ✅ 运行 `docker-compose up -d` 构建容器
3. ✅ 使用Trae Solo编写和编辑代码
4. ✅ 在容器中运行和测试
5. ✅ 享受您的生物信息学开发环境！

需要帮助时，随时问我！

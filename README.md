# 刀盾剪辑项目 (Daodun Video Editor)

一个基于AI Agent协同的视频剪辑项目，使用Hermes Agent进行多Agent协同开发。

## 🎯 项目概述

刀盾剪辑是一个创新的视频剪辑项目，利用多个AI Agent协同工作，实现智能化的视频编辑流程。项目结合了前端开发、后端架构、视频处理专家和DevOps自动化，形成一个完整的视频编辑解决方案。

## 📁 项目结构

```
daodun-video-editor/
├── docs/                              # 项目文档
│   ├── 刀盾剪辑_Agent协同方案.md      # 完整Agent方案
│   ├── 刀盾剪辑_Agent需求分析.md      # 需求分析
│   ├── Karpathy技能安装报告.md        # 技能安装报告
│   ├── 云端迁移指南.md                # 云端迁移策略
│   └── 刀盾剪辑_GitHub上传指南.md     # GitHub上传指南
├── scripts/                           # 脚本文件
│   ├── monitor_daodun.sh             # 资源监控脚本
│   └── init_daodun_project.sh        # 项目初始化脚本
├── src/                              # 项目源代码
│   └── 刀盾剪辑/                     # 项目核心目录
│       └── project_config.md         # 项目配置
├── logs/                             # 日志文件
│   └── daodun_monitor_example.log    # 监控日志示例
└── README.md                         # 项目说明
```

## 🚀 快速开始

### 1. 环境要求
- Hermes Agent 已安装
- Python 3.8+
- Git

### 2. 初始化项目
```bash
# 克隆项目
git clone https://github.com/你的用户名/daodun-video-editor.git
cd daodun-video-editor

# 设置脚本权限
chmod +x scripts/*.sh

# 运行初始化脚本
./scripts/init_daodun_project.sh
```

### 3. 启动监控
```bash
# 运行资源监控
./scripts/monitor_daodun.sh

# 查看监控日志
tail -f logs/daodun_monitor_*.log
```

## 🤖 AI Agent 协同方案

### 核心Agent团队
1. **前端开发Agent** (`agency-frontend-developer`)
   - 负责用户界面开发
   - 视频预览组件
   - 剪辑工具界面

2. **后端架构Agent** (`agency-backend-architect`)
   - 服务架构设计
   - API开发
   - 数据处理管道

3. **短视频剪辑教练Agent** (`agency-short-video-editing-coach`)
   - 视频处理算法
   - 剪辑逻辑实现
   - 效果处理

4. **DevOps自动化Agent** (`agency-devops-automator`)
   - 部署配置
   - 监控系统
   - CI/CD流水线

### 协同工作流程
```
用户请求 → 前端Agent → 后端Agent → 剪辑Agent → DevOpsAgent
    ↓           ↓           ↓           ↓           ↓
界面设计 → 服务开发 → 视频处理 → 部署监控 → 完成交付
```

## 🛠️ 技术栈

### 前端技术
- React / Vue.js
- Video.js / FFmpeg.js
- 响应式设计

### 后端技术
- FastAPI / Flask
- 视频处理库 (OpenCV, MoviePy)
- 数据库 (PostgreSQL / MongoDB)

### AI集成
- Hermes Agent
- 多Agent协同
- Karpathy编码指南

### DevOps
- Docker容器化
- Kubernetes编排
- 监控告警系统

## 📊 系统监控

项目包含完整的资源监控系统：

### 监控指标
- CPU使用率 (阈值: 80%)
- 内存使用率 (阈值: 85%)
- GPU显存使用率 (阈值: 85%)
- 磁盘使用率 (阈值: 80%)

### 监控脚本
```bash
# 手动运行监控
./scripts/monitor_daodun.sh

# 定时监控 (每30分钟)
# 已配置Cron作业
```

### 云端迁移策略
当系统资源达到阈值时，自动提醒云端迁移：
1. **AWS迁移方案**
2. **Google Cloud方案**
3. **Azure迁移方案**

## 🧠 Karpathy编码指南集成

项目集成了Andrej Karpathy的LLM编码指南：

### 四大原则
1. **思考后再编码** - 先规划，后实施
2. **简单至上** - 保持代码简洁
3. **精准修改** - 小范围更改，避免副作用
4. **目标驱动执行** - 明确目标，专注实现

### 应用场景
- Agent任务分配
- 代码审查
- 开发流程优化

## 🔧 开发指南

### 1. 本地开发
```bash
# 安装依赖
pip install -r requirements.txt

# 启动开发服务器
python app.py
```

### 2. Agent开发
```bash
# 启动前端Agent
hermes delegate_task --agent agency-frontend-developer --goal "开发视频剪辑界面"

# 启动后端Agent
hermes delegate_task --agent agency-backend-architect --goal "设计视频处理API"

# 启动剪辑Agent
hermes delegate_task --agent agency-short-video-editing-coach --goal "实现视频剪辑算法"
```

### 3. 测试
```bash
# 运行单元测试
pytest tests/

# 运行集成测试
pytest tests/integration/
```

## 📈 项目进度

### 已完成
- ✅ 项目需求分析
- ✅ Agent协同方案设计
- ✅ 资源监控系统
- ✅ 云端迁移策略
- ✅ Karpathy技能集成
- ✅ GitHub仓库准备

### 进行中
- 🔄 前端界面开发
- 🔄 后端服务架构
- 🔄 剪辑功能实现

### 待完成
- ⏳ 部署配置
- ⏳ 用户测试
- ⏳ 性能优化

## 🤝 贡献指南

### 代码规范
- 遵循PEP 8 (Python)
- 使用ESLint (JavaScript)
- 提交前运行测试

### 提交信息
```
feat: 添加新功能
fix: 修复bug
docs: 文档更新
style: 代码格式调整
refactor: 代码重构
test: 测试相关
chore: 构建过程或辅助工具
```

### 分支策略
- `main` - 主分支，稳定版本
- `develop` - 开发分支
- `feature/*` - 功能分支
- `hotfix/*` - 热修复分支

## 📚 文档资源

### 项目文档
- [Agent协同方案](docs/刀盾剪辑_Agent协同方案.md)
- [需求分析](docs/刀盾剪辑_Agent需求分析.md)
- [云端迁移指南](docs/云端迁移指南.md)
- [Karpathy技能报告](docs/Karpathy技能安装报告.md)

### 外部资源
- [Hermes Agent文档](https://hermes-agent.nousresearch.com/docs)
- [GitHub上传指南](docs/刀盾剪辑_GitHub上传指南.md)
- [监控脚本说明](scripts/monitor_daodun.sh)

## 🆘 常见问题

### Q1: 如何在家继续开发？
A: 克隆GitHub仓库，按照快速开始步骤操作。

### Q2: Agent协同如何工作？
A: 使用Hermes的`delegate_task`功能分配任务给不同Agent。

### Q3: 监控系统如何配置？
A: 编辑`scripts/monitor_daodun.sh`调整阈值。

### Q4: 云端迁移何时触发？
A: 当资源使用率超过阈值时自动提醒。

## 📞 联系支持

### 项目维护者
- **GitHub**: [你的用户名](https://github.com/你的用户名)
- **邮箱**: 你的邮箱

### 问题反馈
1. 创建GitHub Issue
2. 查看文档
3. 运行监控脚本检查

## 📄 许可证

本项目采用MIT许可证 - 查看LICENSE文件了解详情。

## 🙏 致谢

- **Hermes Agent团队** - 提供强大的AI Agent平台
- **Andrej Karpathy** - 编码指南启发
- **所有贡献者** - 项目开发支持

---

**开始使用：** 克隆仓库并运行初始化脚本，开始你的刀盾剪辑项目之旅！
#!/bin/bash
# 简化版刀盾剪辑项目初始化

echo "🎬 初始化刀盾剪辑项目..."
PROJECT_DIR="/home/skydao/workspace/刀盾剪辑"
mkdir -p "$PROJECT_DIR"
cd "$PROJECT_DIR"

# 创建基础结构
mkdir -p {frontend,backend,video_processing,deployment,docs}

# 创建项目配置
cat > project_config.md << 'EOF'
# 刀盾剪辑项目配置

## 核心Agent
1. agency-frontend-developer - 视频编辑器UI
2. agency-backend-architect - 视频处理服务
3. agency-short-video-editing-coach - 剪辑功能
4. agency-devops-automator - 部署配置

## 启动命令
```bash
# 前端
hermes delegate_task --agent agency-frontend-developer --goal "开发视频编辑器界面"

# 后端
hermes delegate_task --agent agency-backend-architect --goal "设计视频处理服务"

# 剪辑专家
hermes delegate_task --agent agency-short-video-editing-coach --goal "设计剪辑工作流"

# DevOps
hermes delegate_task --agent agency-devops-automator --goal "配置部署环境"
```
EOF

echo "✅ 项目初始化完成: $PROJECT_DIR"
echo "📁 结构: frontend/ backend/ video_processing/ deployment/"
echo "📋 配置: project_config.md"
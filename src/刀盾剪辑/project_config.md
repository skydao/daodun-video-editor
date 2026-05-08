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

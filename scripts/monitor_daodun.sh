#!/bin/bash
# 刀盾剪辑项目资源监控脚本
# 保存为: /home/skydao/workspace/monitor_daodun.sh

echo "🔍 刀盾剪辑项目 - 资源监控"
echo "================================"

# 获取系统信息
echo "📊 系统状态:"
echo "时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "运行时间: $(uptime -p)"

# CPU信息
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
CPU_CORES=$(nproc)
echo -e "\n💻 CPU信息:"
echo "核心数: $CPU_CORES"
echo "使用率: $CPU_USAGE%"

if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    echo "⚠️  CPU使用率过高!"
fi

# 内存信息
MEM_TOTAL=$(free -h | grep Mem | awk '{print $2}')
MEM_USED=$(free -h | grep Mem | awk '{print $3}')
MEM_PERCENT=$(free | grep Mem | awk '{printf "%.1f", $3/$2 * 100.0}')
echo -e "\n🧠 内存信息:"
echo "总量: $MEM_TOTAL"
echo "已用: $MEM_USED"
echo "使用率: $MEM_PERCENT%"

if (( $(echo "$MEM_PERCENT > 85" | bc -l) )); then
    echo "⚠️  内存使用率过高!"
fi

# 磁盘信息
DISK_PATH="/home/skydao/workspace"
DISK_USAGE=$(df -h "$DISK_PATH" | tail -1 | awk '{print $5}' | tr -d '%')
DISK_AVAIL=$(df -h "$DISK_PATH" | tail -1 | awk '{print $4}')
echo -e "\n💾 磁盘信息 ($DISK_PATH):"
echo "使用率: $DISK_USAGE%"
echo "可用空间: $DISK_AVAIL"

if [ $DISK_USAGE -gt 80 ]; then
    echo "⚠️  磁盘空间不足!"
fi

# GPU信息（如果可用）
if command -v nvidia-smi &> /dev/null; then
    echo -e "\n🎮 GPU信息:"
    GPU_INFO=$(nvidia-smi --query-gpu=name,memory.total,memory.used,utilization.gpu,temperature.gpu --format=csv,noheader | head -1)
    IFS=',' read -r GPU_NAME GPU_TOTAL GPU_USED GPU_UTIL GPU_TEMP <<< "$GPU_INFO"
    
    echo "显卡: $GPU_NAME"
    echo "显存: $GPU_USED / $GPU_TOTAL"
    echo "使用率: $GPU_UTIL"
    echo "温度: $GPU_TEMP°C"
    
    # 解析显存使用百分比
    GPU_MEM_USED=$(echo "$GPU_USED" | grep -o '[0-9]*')
    GPU_MEM_TOTAL=$(echo "$GPU_TOTAL" | grep -o '[0-9]*')
    if [ -n "$GPU_MEM_USED" ] && [ -n "$GPU_MEM_TOTAL" ]; then
        GPU_MEM_PERCENT=$(( GPU_MEM_USED * 100 / GPU_MEM_TOTAL ))
        echo "显存使用率: $GPU_MEM_PERCENT%"
        
        if [ $GPU_MEM_PERCENT -gt 85 ]; then
            echo "⚠️  GPU显存接近上限!"
        fi
    fi
else
    echo -e "\n🎮 GPU: 未检测到NVIDIA显卡"
fi

# 项目特定检查
echo -e "\n📁 项目目录检查:"
PROJECT_DIR="/home/skydao/workspace/刀盾剪辑"
if [ -d "$PROJECT_DIR" ]; then
    PROJECT_SIZE=$(du -sh "$PROJECT_DIR" 2>/dev/null | cut -f1)
    FILE_COUNT=$(find "$PROJECT_DIR" -type f 2>/dev/null | wc -l)
    echo "项目目录: $PROJECT_DIR"
    echo "项目大小: $PROJECT_SIZE"
    echo "文件数量: $FILE_COUNT"
else
    echo "项目目录不存在: $PROJECT_DIR"
fi

# 云端迁移建议
echo -e "\n🌩️ 云端迁移建议:"
WARNINGS=0

if (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    echo "• CPU使用率过高 (>80%) - 考虑云端迁移"
    WARNINGS=$((WARNINGS+1))
fi

if (( $(echo "$MEM_PERCENT > 85" | bc -l) )); then
    echo "• 内存使用率过高 (>85%) - 考虑云端迁移"
    WARNINGS=$((WARNINGS+1))
fi

if [ ${GPU_MEM_PERCENT:-0} -gt 85 ]; then
    echo "• GPU显存使用率过高 (>85%) - 考虑云端迁移"
    WARNINGS=$((WARNINGS+1))
fi

if [ $DISK_USAGE -gt 80 ]; then
    echo "• 磁盘空间不足 (<20%可用) - 考虑云端存储"
    WARNINGS=$((WARNINGS+1))
fi

if [ $WARNINGS -eq 0 ]; then
    echo "✅ 当前配置良好，可以继续本地开发"
else
    echo -e "\n🚨 发现 $WARNINGS 个警告，建议考虑云端迁移"
    echo "推荐云配置:"
    echo "  1. AWS EC2 g4dn.xlarge (GPU实例)"
    echo "  2. Google Cloud e2-standard-8 (CPU实例)"
    echo "  3. Azure NV6 (GPU实例)"
fi

# 性能评分
echo -e "\n📈 性能评分:"
SCORE=100

# CPU评分
if (( $(echo "$CPU_USAGE > 90" | bc -l) )); then
    SCORE=$((SCORE-30))
elif (( $(echo "$CPU_USAGE > 80" | bc -l) )); then
    SCORE=$((SCORE-20))
elif (( $(echo "$CPU_USAGE > 70" | bc -l) )); then
    SCORE=$((SCORE-10))
fi

# 内存评分
if (( $(echo "$MEM_PERCENT > 90" | bc -l) )); then
    SCORE=$((SCORE-30))
elif (( $(echo "$MEM_PERCENT > 80" | bc -l) )); then
    SCORE=$((SCORE-20))
elif (( $(echo "$MEM_PERCENT > 70" | bc -l) )); then
    SCORE=$((SCORE-10))
fi

# 磁盘评分
if [ $DISK_USAGE -gt 90 ]; then
    SCORE=$((SCORE-20))
elif [ $DISK_USAGE -gt 80 ]; then
    SCORE=$((SCORE-10))
fi

# GPU评分
if [ ${GPU_MEM_PERCENT:-0} -gt 90 ]; then
    SCORE=$((SCORE-30))
elif [ ${GPU_MEM_PERCENT:-0} -gt 80 ]; then
    SCORE=$((SCORE-20))
fi

echo "综合评分: $SCORE/100"

if [ $SCORE -ge 80 ]; then
    echo "✅ 优秀 - 适合本地开发"
elif [ $SCORE -ge 60 ]; then
    echo "⚠️  一般 - 监控运行，准备迁移"
else
    echo "🚨 较差 - 建议立即迁移到云端"
fi

echo -e "\n📋 建议:"
if [ $SCORE -ge 80 ]; then
    echo "• 继续本地开发"
    echo "• 定期运行此监控脚本"
    echo "• 备份重要数据"
elif [ $SCORE -ge 60 ]; then
    echo "• 优化当前应用"
    echo "• 准备云端环境"
    echo "• 测试迁移流程"
else
    echo "• 立即停止高负载任务"
    echo "• 迁移到云端"
    echo "• 联系技术支持"
fi

echo -e "\n🔧 实用命令:"
echo "实时监控: watch -n 2 $0"
echo "详细报告: $0 > daodun_monitor_$(date +%Y%m%d_%H%M%S).log"
echo "定时任务: crontab -e (添加: */30 * * * * $0)"
#!/bin/bash
set -e

echo "=========================================="
echo "安装 lm_sensors 温度监控工具"
echo "=========================================="

sudo dnf install -y lm_sensors

echo ""
echo "正在检测传感器..."
sudo sensors-detect --auto

echo ""
echo "当前温度:"
sensors

echo ""
echo "=========================================="
echo "安装完成！"
echo "=========================================="
echo ""
echo "以后查看温度直接运行: sensors"

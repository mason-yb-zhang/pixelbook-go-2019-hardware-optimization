#!/bin/bash
set -e

echo "=========================================="
echo "Pixelbook Go 2019 硬件优化安装"
echo "=========================================="

# 复制 LED 和键盘背光脚本到系统目录
sudo cp pixelbook-led-control.sh /usr/local/bin/
sudo cp kbd-backlight-control.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/pixelbook-led-control.sh
sudo chmod +x /usr/local/bin/kbd-backlight-control.sh

# 安装 keyd 配置
sudo cp keyd-pixelbook.conf /etc/keyd/default.conf
sudo keyd reload

echo "[1/3] LED 控制脚本已安装"
echo "  用法: sudo pixelbook-led-control.sh {on|off|red|green|blue|yellow|white|amber|auto|status}"

echo "[2/3] 键盘背光快捷键已配置"
echo "  F11: 降低背光"
echo "  F12: 增加背光"

echo "[3/3] 温度监控"
echo "  运行 ./install-lm-sensors.sh 安装 lm_sensors"

echo ""
echo "=========================================="
echo "安装完成！"
echo "=========================================="

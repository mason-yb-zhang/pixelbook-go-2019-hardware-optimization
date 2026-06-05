#!/bin/bash
# Pixelbook Go 2019 LED 灯条控制脚本
# 机身两侧的多色 LED 灯条，支持 red/green/blue/yellow/white/amber

LED_LEFT="/sys/class/leds/chromeos:multicolor:left"
LED_RIGHT="/sys/class/leds/chromeos:multicolor:right"

set_color() {
    local r=${1:-0}
    local g=${2:-0}
    local b=${3:-0}
    local y=${4:-0}
    local w=${5:-0}
    local a=${6:-0}
    echo "$r $g $b $y $w $a" | sudo tee $LED_LEFT/multi_intensity > /dev/null
    echo "$r $g $b $y $w $a" | sudo tee $LED_RIGHT/multi_intensity > /dev/null
}

set_brightness() {
    echo "$1" | sudo tee $LED_LEFT/brightness > /dev/null
    echo "$1" | sudo tee $LED_RIGHT/brightness > /dev/null
}

case "$1" in
    on)
        set_brightness 100
        echo "LED 已开启"
        ;;
    off)
        set_brightness 0
        echo "LED 已关闭"
        ;;
    red)
        set_color 100 0 0 0 0 0
        set_brightness 100
        echo "LED 颜色: 红色"
        ;;
    green)
        set_color 0 100 0 0 0 0
        set_brightness 100
        echo "LED 颜色: 绿色"
        ;;
    blue)
        set_color 0 0 100 0 0 0
        set_brightness 100
        echo "LED 颜色: 蓝色"
        ;;
    yellow)
        set_color 0 0 0 100 0 0
        set_brightness 100
        echo "LED 颜色: 黄色"
        ;;
    white)
        set_color 0 0 0 0 100 0
        set_brightness 100
        echo "LED 颜色: 白色"
        ;;
    amber)
        set_color 0 0 0 0 0 100
        set_brightness 100
        echo "LED 颜色: 琥珀色"
        ;;
    auto)
        echo "chromeos-auto" | sudo tee $LED_LEFT/trigger > /dev/null
        echo "chromeos-auto" | sudo tee $LED_RIGHT/trigger > /dev/null
        echo "LED 已设为自动模式"
        ;;
    status)
        echo "左侧 LED 亮度: $(cat $LED_LEFT/brightness)"
        echo "左侧 LED 颜色: $(cat $LED_LEFT/multi_intensity)"
        echo "右侧 LED 亮度: $(cat $LED_RIGHT/brightness)"
        echo "右侧 LED 颜色: $(cat $LED_RIGHT/multi_intensity)"
        ;;
    *)
        echo "用法: $0 {on|off|red|green|blue|yellow|white|amber|auto|status}"
        exit 1
        ;;
esac

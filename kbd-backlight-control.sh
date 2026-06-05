#!/bin/bash
# Pixelbook Go 2019 键盘背光控制

BRIGHTNESS_FILE="/sys/class/leds/chromeos::kbd_backlight/brightness"
MAX_BRIGHTNESS=$(cat /sys/class/leds/chromeos::kbd_backlight/max_brightness)
CURRENT=$(cat $BRIGHTNESS_FILE)
STEP=$((MAX_BRIGHTNESS / 5))

case "$1" in
    up)
        NEW=$((CURRENT + STEP))
        [ $NEW -gt $MAX_BRIGHTNESS ] && NEW=$MAX_BRIGHTNESS
        echo $NEW | sudo tee $BRIGHTNESS_FILE > /dev/null
        echo "键盘背光: $NEW / $MAX_BRIGHTNESS"
        ;;
    down)
        NEW=$((CURRENT - STEP))
        [ $NEW -lt 0 ] && NEW=0
        echo $NEW | sudo tee $BRIGHTNESS_FILE > /dev/null
        echo "键盘背光: $NEW / $MAX_BRIGHTNESS"
        ;;
    status)
        echo "键盘背光: $CURRENT / $MAX_BRIGHTNESS"
        ;;
    *)
        echo "用法: $0 {up|down|status}"
        exit 1
        ;;
esac

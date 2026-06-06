# Pixelbook Go 2019 硬件优化

针对 Google Pixelbook Go 2019 (代号 Atlas) 刷入 Fedora Linux 后的硬件优化配置。

## 包含内容

### 1. LED 灯条控制

Pixelbook Go 机身两侧有多色 LED 灯条（支持 red/green/blue/yellow/white/amber）。

```bash
# 安装后运行
sudo pixelbook-led-control.sh red    # 红色
sudo pixelbook-led-control.sh green  # 绿色
sudo pixelbook-led-control.sh blue   # 蓝色
sudo pixelbook-led-control.sh white  # 白色
sudo pixelbook-led-control.sh off    # 关闭
sudo pixelbook-led-control.sh auto   # 恢复自动模式
sudo pixelbook-led-control.sh status # 查看状态
```

### 2. 键盘映射（keyd）

还原 Chrome OS 顶部按键图标功能，同时将 **Search 键**映射为 **CapsLock**。

| 顶部按键 | 功能 |
|----------|------|
| Esc | Esc |
| ← | 后退（Alt+左方向键）|
| ↻ | 刷新（F5）|
| ⛶ | 全屏（F11）|
| ⊞ | 多任务 / Activities Overview（Alt+F1）|
| ☼- | 亮度降低 |
| ☼+ | 亮度提高 |
| ⏯ | 播放/暂停 |
| 🔇 | 静音 |
| 🔉- | 音量降低 |
| 🔉+ | 音量提高 |

```bash
# 手动应用 keyd 配置
sudo cp keyd-pixelbook.conf /etc/keyd/default.conf
sudo keyd reload
```

> **注意**：键盘背光控制不再绑定到 F11/F12，如需调节背光请直接运行 `kbd-backlight-control.sh down|up`。

### 3. 温度监控

```bash
# 安装 lm_sensors
./install-lm-sensors.sh

# 查看温度
sensors
```

## 快速安装

```bash
cd pixelbook-go-2019-hardware-optimization
./install.sh
```

## 环境信息

- **设备**: Google Pixelbook Go 2019 (Atlas)
- **系统**: Fedora Linux
- **内核**: 7.0.10-201.fc44.x86_64

## 相关仓库

- [摄像头修复](https://github.com/mason-yb-zhang/pixelbook-go-2019-imx208-camera-fix)
- [喇叭修复](https://github.com/mason-yb-zhang/pixelbook-go-2019-max98373-speaker-fix)

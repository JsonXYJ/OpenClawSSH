#!/bin/bash
# OpenClawSSH - Mac/Linux 连接脚本
# 使用前请将 TAILSCALE_IP 替换为 B 电脑的实际 Tailscale IP

TAILSCALE_IP="YOUR_TAILSCALE_IP_HERE"
SSH_USER="YOUR_USERNAME_HERE"
LOCAL_PORT="18789"

echo "========================================"
echo "  OpenClawSSH - 跨设备访问工具"
echo "========================================"
echo
echo "目标主机：$TAILSCALE_IP"
echo "用户名：$SSH_USER"
echo "本地端口：$LOCAL_PORT"
echo
echo "正在建立 SSH 隧道..."
echo "按 Ctrl+C 可断开连接"
echo

ssh -N -L ${LOCAL_PORT}:127.0.0.1:${LOCAL_PORT} ${SSH_USER}@${TAILSCALE_IP}

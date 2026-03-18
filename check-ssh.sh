#!/bin/bash
# OpenClawSSH - SSH 服务检查脚本（在 B 电脑运行）

echo "========================================"
echo "  OpenClawSSH - SSH 服务检查"
echo "========================================"
echo

# 检查 SSH 服务状态
echo "1. SSH 服务状态:"
if command -v systemctl &> /dev/null; then
    systemctl status sshd --no-pager 2>/dev/null || systemctl status ssh --no-pager 2>/dev/null || echo "   未找到 systemd 服务"
else
    service ssh status 2>/dev/null || echo "   无法检查服务状态"
fi
echo

# 检查 SSH 端口监听
echo "2. SSH 端口监听:"
ss -tlnp | grep :22 || netstat -tlnp | grep :22 || echo "   SSH 端口未监听"
echo

# 获取 Tailscale IP
echo "3. Tailscale IP:"
if command -v tailscale &> /dev/null; then
    tailscale ip
else
    echo "   Tailscale 未安装"
    echo "   请访问 https://tailscale.com 下载安装"
fi
echo

# 获取用户名（用于 SSH 连接配置）
echo "4. 当前用户:"
CURRENT_USER=$(whoami)
echo "   $CURRENT_USER"
echo
echo "   ⚠️ 请在 connect.bat/connect.sh 中配置此用户名"
echo

echo "========================================"
echo "  在 A 电脑运行:"
echo "  ssh -N -L 18789:127.0.0.1:18789 <用户名>@<Tailscale_IP>"
echo "========================================"

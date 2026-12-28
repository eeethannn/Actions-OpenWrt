#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# 修改默认主机名（可选）
sed -i 's/OpenWrt/OpenR5S/g' package/base-files/files/bin/config_generate

# 创建自定义网络初始化脚本（首次开机自动执行一次）
mkdir -p files/etc/uci-defaults
cat << 'EOF' > files/etc/uci-defaults/99-custom-network
#!/bin/sh

# 0. 全局设置
uci set network.globals.packet_steering='1'

# 1. 设备 MAC 地址绑定（与原机保持一致，防止 IPTV 认证或 LAN 识别变化）
uci set network.@device[0].macaddr='72:f8:2c:d3:6e:59' # br-lan / eth1
uci add network device
uci set network.@device[-1].name='eth0'
uci set network.@device[-1].macaddr='72:f8:2c:d3:6e:58'

uci add network device
uci set network.@device[-1].name='eth1'
uci set network.@device[-1].macaddr='72:f8:2c:d3:6e:59'

uci add network device
uci set network.@device[-1].name='eth2'
uci set network.@device[-1].macaddr='D4:24:93:5E:4E:2F'

# 2. 配置 LAN 口（IP: 192.168.4.1，含 IPv6 eui64 与 /60 前缀分配）
uci set network.lan.ipaddr='192.168.4.1'
uci set network.lan.netmask='255.255.255.0'
uci set network.lan.ip6assign='60'
uci set network.lan.ip6ifaceid='eui64'

# 3. 配置 WAN 口（PPPoE 拨号，账号密码已隐藏，刷机后请在后台填写）
uci set network.wan=interface
uci set network.wan.device='eth0'
uci set network.wan.proto='pppoe'
uci set network.wan.username='YOUR_PPPOE_USERNAME'
uci set network.wan.password='YOUR_PPPOE_PASSWORD'
uci set network.wan.ipv6='auto'

# 4. 配置 IPTV 接口（eth2，DHCP 客户端，含原机认证参数）
uci set network.IPTV=interface
uci set network.IPTV.device='eth2'
uci set network.IPTV.proto='dhcp'
uci set network.IPTV.auto='0'
uci set network.IPTV.delegate='0'
uci set network.IPTV.clientid='YOUR_CLIENTID'
uci set network.IPTV.vendorid='YOUR_VENDORID'
uci set network.IPTV.metric='2'

# 5. 配置 tomoderm 接口（eth0，静态地址 192.168.1.44）
uci set network.tomoderm=interface
uci set network.tomoderm.device='eth0'
uci set network.tomoderm.proto='static'
uci set network.tomoderm.auto='0'
uci set network.tomoderm.ipaddr='192.168.1.44'
uci set network.tomoderm.netmask='255.255.255.0'

# 6. 配置 tailscale 接口（tailscale0，静态地址 100.64.0.6）
uci set network.tailscale=interface
uci set network.tailscale.device='tailscale0'
uci set network.tailscale.proto='static'
uci set network.tailscale.ipaddr='100.64.0.6'
uci set network.tailscale.netmask='255.255.255.0'

uci commit network
exit 0
EOF
chmod +x files/etc/uci-defaults/99-custom-network

# 在 diy-part2.sh 中运行（如果是直接 clone 到 package/ 目录的，路径会自动匹配）
UU_MAKEFILE=$(find package feeds -path "*/luci-app-uugamebooster/Makefile" 2>/dev/null | head -n1)
if [ -n "$UU_MAKEFILE" ]; then
  sed -i 's|chmod \([^ ]*\) /etc/init.d/uuplugin|\[ -n "$$IPKG_INSTROOT" \] || chmod \1 /etc/init.d/uuplugin|g' "$UU_MAKEFILE"
  sed -i 's|chmod \([^ ]*\) /usr/libexec/uuplugin/\*|\[ -n "$$IPKG_INSTROOT" \] || chmod \1 /usr/libexec/uuplugin/*|g' "$UU_MAKEFILE"
  sed -i 's|chmod \([^ ]*\) /usr/libexec/uuplugin/xt/\*|\[ -n "$$IPKG_INSTROOT" \] || chmod \1 /usr/libexec/uuplugin/xt/*|g' "$UU_MAKEFILE"
fi
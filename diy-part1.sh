#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source
#echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
#echo 'src-git openclash https://github.com/vernesong/OpenClash.git' >> feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default
# 拉取 sirpdboy 网速测试插件（含 homebox、speedtest 等依赖）
#git clone --depth=1 https://github.com/sirpdboy/netspeedtest.git package/netspeedtest

# 拉取 xiaodoudou UU 游戏加速器插件
git clone --depth=1 https://github.com/xiaodoudou/luci-app-uugamebooster.git package/luci-app-uugamebooster
sed -i 's/libstdcpp6/libstdcpp/g' package/luci-app-uugamebooster/*/Makefile
# 拉取 AdGuard Home（MinimaxFlora JS 新版）
git clone --depth=1 -b main https://github.com/MinimaxFlora/luci-app-adguardhome.git package/luci-app-adguardhome

# 拉取 OpenClash
git clone --depth=1 -b master https://github.com/vernesong/OpenClash.git package/luci-app-openclash

# 拉取 DDNS-Go
git clone --depth=1 https://github.com/sirpdboy/luci-app-ddns-go.git package/luci-app-ddns-go

# 拉取 Tailscale Community（Tokisaki-Galaxy 版，分支 master）
git clone --depth=1 -b master https://github.com/Tokisaki-Galaxy/luci-app-tailscale-community.git temp_tailscale && \
mv temp_tailscale/luci-app-tailscale-community package/ && \
rm -rf temp_tailscale

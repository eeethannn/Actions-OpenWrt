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
echo 'src-git helloworld https://github.com/fw876/helloworld' >>feeds.conf.default
echo 'src-git openclash https://github.com/vernesong/OpenClash.git' >> feeds.conf.default
#echo 'src-git passwall https://github.com/xiaorouji/openwrt-passwall' >>feeds.conf.default
# 拉取 sirpdboy 网速测试插件（含 homebox、speedtest 等依赖）
git clone --depth=1 https://github.com/sirpdboy/netspeedtest.git package/netspeedtest

# 拉取 xiaodoudou UU 游戏加速器插件
git clone --depth=1 https://github.com/xiaodoudou/luci-app-uugamebooster.git package/luci-app-uugamebooster


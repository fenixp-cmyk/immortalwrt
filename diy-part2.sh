#!/bin/bash
#
# File name: diy-part2.sh
# Description: OpenWrt/ImmortalWrt DIY script part 2 (After Update feeds)
#

LAN_IP="192.168.30.1"

# 1. 修改默认 LAN IP 为 192.168.30.1
if [ -f "package/base-files/files/bin/config_generate" ]; then
  sed -i "s/192\.168\.[0-9]\+\.[0-9]\+/${LAN_IP}/g" package/base-files/files/bin/config_generate
  echo "Updated default LAN IP to ${LAN_IP} in config_generate"
fi

if [ -f "package/base-files/files/etc/config/network" ]; then
  sed -i "s/192\.168\.[0-9]\+\.[0-9]\+/${LAN_IP}/g" package/base-files/files/etc/config/network
  echo "Updated default LAN IP to ${LAN_IP} in etc/config/network"
fi

# 2. 确保仅保留最基础插件与开源无线选项
if [ -f ".config" ]; then
  sed -i '/CONFIG_PACKAGE_luci-app-openclash/d' .config
  sed -i '/CONFIG_PACKAGE_luci-app-ttyd/d' .config
  sed -i '/CONFIG_PACKAGE_luci-app-diskman/d' .config
  sed -i '/CONFIG_PACKAGE_luci-app-dockerman/d' .config
  sed -i '/CONFIG_PACKAGE_luci-app-vlmcsd/d' .config
  sed -i '/CONFIG_PACKAGE_luci-theme-argon/d' .config
  sed -i '/CONFIG_PACKAGE_luci-theme-aurora/d' .config
  sed -i '/CONFIG_PACKAGE_kmod-mt_wifi/d' .config
  sed -i '/CONFIG_PACKAGE_kmod-warp/d' .config
  sed -i '/CONFIG_PACKAGE_kmod-conninfra/d' .config
  sed -i '/CONFIG_PACKAGE_kmod-mediatek_hnat/d' .config
  sed -i '/CONFIG_PACKAGE_luci-app-mtwifi-cfg/d' .config
  sed -i '/CONFIG_PACKAGE_luci-app-turboacc-mtk/d' .config
fi

echo "diy-part2.sh finished."

#!/bin/bash
#
# File name: diy-part2.sh
# Description: OpenWrt/ImmortalWrt DIY script part 2 (After Update feeds)
#

LAN_IP="192.168.30.1"

# 1. 修改默认 LAN IP（兼容 base-files 常见配置路径）
if [ -f "package/base-files/files/bin/config_generate" ]; then
  sed -i "s/192\.168\.[0-9]\+\.[0-9]\+/${LAN_IP}/g" package/base-files/files/bin/config_generate
  echo "Updated LAN IP to ${LAN_IP} in package/base-files/files/bin/config_generate"
fi

# 2. 若仓库内存在预设网络配置文件，一并同步替换默认 IP
if [ -f "package/base-files/files/etc/config/network" ]; then
  sed -i "s/192\.168\.[0-9]\+\.[0-9]\+/${LAN_IP}/g" package/base-files/files/etc/config/network
  echo "Updated LAN IP to ${LAN_IP} in package/base-files/files/etc/config/network"
fi

# 3. 可选：如需在 .config 中强制开启/关闭软件包，可在此追加
# if [ -f ".config" ]; then
#   sed -i '/CONFIG_PACKAGE_luci-app-openclash/d' .config
#   echo "CONFIG_PACKAGE_luci-app-openclash=y" >> .config
# fi

echo "diy-part2.sh completed."
